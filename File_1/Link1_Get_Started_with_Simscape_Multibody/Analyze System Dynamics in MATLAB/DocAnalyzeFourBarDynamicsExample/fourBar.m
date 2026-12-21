function [fourBar, op]  = fourBar(bottomLength, topLength, leftLength, rightLength, isGrounded)
% FOURBAR Construct a four-bar multibody with the specified link lengths.
% Each parameter should be a Simscape value specifying a scalar length.
% The link widths and thicknesses are hard-coded as 2 cm and 1 cm,
% respectively.  The four-bar is constructed so that the X-Y plane is the
% plane of motion, with gravity in the -Y direction. Output op is an
% operating point that sets the bottom left joint angle to a nominal value
% with high priority.
%
% The last parameter, isGrounded, specifies whether or not the four-bar
% should be grounded.  If true, the reference frame at the midpoint of the
% bottom link is connected to world.  This is typical for a stand-alone
% four-bar multibody.  If false, the reference frame at the midpoint of the
% bottom link is exposed as a connector "ref" on the returned fourBar
% multibody.  This is typical for a four-bar that is to be incorporated
% into some larger multibody.  The isGrounded parameter is optional; if
% omitted, it defaults to true.
%
% Example invocation:
%   [fb, op] = fourBar(Value(12, 'cm'), Value(10, 'cm'), Value(5, 'cm'), Value(8, 'cm'))

%   Copyright 2020-2021 The MathWorks, Inc.

    import simscape.Value simscape.op.* simscape.multibody.*;

    % Is isGrounded not specified, default it to true
    if ~exist('isGrounded','var')
        isGrounded = true;
    end

    fourBar = Multibody;

    % Add links
    addComponent(fourBar, 'Bottom_Link', link(bottomLength, [0 0 .8], true ));
    addComponent(fourBar, 'Top_Link',    link(topLength,    [1 .8 0], false));
    addComponent(fourBar, 'Left_Link',   link(leftLength,   [.8 0 0], false));
    addComponent(fourBar, 'Right_Link',  link(rightLength,  [0 .8 0], false));

    % Add joints
    joint = RevoluteJoint;
    addComponent(fourBar, 'Bottom_Right_Joint', joint);
    addComponent(fourBar, 'Top_Left_Joint',     joint);
    addComponent(fourBar, 'Top_Right_Joint',    joint);
    addComponent(fourBar, 'Bottom_Left_Joint',  joint);

    % Make connections
    connectVia(fourBar, 'Bottom_Left_Joint',  'Bottom_Link/neg_end', 'Left_Link/neg_end' );
    connectVia(fourBar, 'Bottom_Right_Joint', 'Bottom_Link/pos_end', 'Right_Link/neg_end');
    connectVia(fourBar, 'Top_Left_Joint',     'Top_Link/neg_end',    'Left_Link/pos_end' );
    connectVia(fourBar, 'Top_Right_Joint',    'Top_Link/pos_end',    'Right_Link/pos_end');

    if isGrounded
        % Connect the reference frame of the bottom link to the world frame.
        addComponent(fourBar, 'World', WorldFrame());
        connect(fourBar, 'World/W', 'Bottom_Link/reference');
    else
        % Expose the reference frame of the bottom link as a connector.
        addConnector(fourBar, 'ref', 'Bottom_Link/reference');
    end

    % Reorient gravity from -Z direction to -Y direction.
    fourBar.Gravity = circshift(fourBar.Gravity, -1);

    % Construct operating point
    op = OperatingPoint;
    op('Bottom_Left_Joint/Rz/q') = Target(60, 'deg', 'High');

end


function link = link(length, color, exposeRefFrame)
% Construct a four-bar link of the specified length and color.  Frames at the ends of the link are
% always exposed as connectors for connections to joints. The reference frame in the center of the
% link is exposed only if the final argument is true.

    import simscape.Value simscape.multibody.*;

    % Build frame hierarchy
    link = RigidBody;
    offset = length / 2;
    addFrame(link, 'neg_end', 'reference', RigidTransform(StandardAxisTranslation(offset, Axis.NegX)));
    addFrame(link, 'pos_end', 'reference', RigidTransform(StandardAxisTranslation(offset, Axis.PosX)));

    % Add components
    solid = Solid(GeneralExtrusion(roundedRect(length, Value(2, 'cm')), Value(1, 'cm')), ...
                  UniformDensity, SimpleVisualProperties(color));
    addComponent(link, 'Body', 'reference', solid);

    % Connectors
    addConnector(link, 'neg_end');
    addConnector(link, 'pos_end');
    if (exposeRefFrame)
        addConnector(link, 'reference');
    end

end


function xs = roundedRect(length, width)
% Return the cross section of a rectangle with rounded ends
    angles = (-90:10:+90)' * pi/180;
    semi = width/2 * [cos(angles) sin(angles)] + repmat([length/2 0], size(angles));
    xs = [semi; -semi];
end

% LocalWords:  fb Rz
