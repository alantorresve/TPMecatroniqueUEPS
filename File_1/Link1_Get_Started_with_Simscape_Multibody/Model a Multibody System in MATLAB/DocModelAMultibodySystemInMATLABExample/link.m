function link = link(length,color,exposeRefFrame)
% Construct a four-bar link of the specified length and color.  Frames at the ends of the link are
% always exposed as connectors for connections to joints. The reference frame in the center of the
% link is exposed only if the final argument is true.

    import simscape.Value simscape.multibody.*;

    % Build frame hierarchy
    link = RigidBody;
    offset = length / 2;
    addFrame(link,"neg_end","reference",RigidTransform(StandardAxisTranslation(offset, Axis.NegX)));
    addFrame(link,"pos_end","reference",RigidTransform(StandardAxisTranslation(offset, Axis.PosX)));

    % Add components
    solid = Solid(GeneralExtrusion(roundedRect(length,Value(2,"cm")),Value(1,"cm")), ...
                  UniformDensity,SimpleVisualProperties(color));
    addComponent(link,"Body","reference",solid);

    % Connectors
    addConnector(link,"neg_end");
    addConnector(link,"pos_end");
    if (exposeRefFrame)
        addConnector(link,"reference");
    end

end


function xs = roundedRect(length,width)
% Return the cross section of a rectangle with rounded ends
    angles = (-90:10:+90)' * pi/180;
    semi = width/2 * [cos(angles) sin(angles)] + repmat([length/2 0], size(angles));
    xs = [semi; -semi];
end