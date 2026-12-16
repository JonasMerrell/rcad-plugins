// The part of the request both commands share: how to measure from the photo.
fn measuring(reference) {
    `Measure the tool from the attached photo. The scale reference in it is: ${reference}. Find the reference first and work out millimetres per pixel from it (read the ruler's numbers, or use the object's known size); correct for perspective as well as you can, measuring along the reference's own direction. Then trace the tool's outline as seen in the photo, as points in millimetres (a closed polyline with enough points to follow its curves, 30–80 is usually right), and note its overall length and width. If the photo is taken at an angle or the tool's edge is unclear, say so in your reply and err on the generous side.`
}
