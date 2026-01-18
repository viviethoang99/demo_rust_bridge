use image::{GenericImageView, ImageBuffer, Luma, Rgba};

#[flutter_rust_bridge::frb]
pub async fn gray_image(src: &str, dst: &str) {
    let img = image::open(src).expect("Failed to open source image");
    let (width, height) = img.dimensions();
    let mut gray_image = ImageBuffer::new(width, height);

    for (x, y, pixel) in img.pixels() {
        let Rgba([r, g,b, _a]) = pixel;
        let luma = (0.299 * r as f32 + 0.587 * g as f32 + 0.114 * b as f32) as u8;
        gray_image.put_pixel(x, y, Luma([luma]));
    }

    gray_image.save(dst).expect("Failed to save image");
}