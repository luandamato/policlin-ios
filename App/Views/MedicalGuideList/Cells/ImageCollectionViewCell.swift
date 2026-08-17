//
//  ImageCollectionViewCell.swift
//  Policlin
//
//  Created by Policlin on 08/01/19.
//  Copyright © 2019 Victor Catao. All rights reserved.
//

import UIKit

class ImageCollectionViewCell: UICollectionViewCell, UIScrollViewDelegate {

    @IBOutlet weak var scrollZoom: UIScrollView!
    @IBOutlet weak var pictureImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func setup(img: String?, rotate: Bool = false) {
        scrollZoom.delegate = self
        
        if (rotate) {
//            guard let str = img else { return }
//            guard let data = Data(base64Encoded: str) else { return }
//            let image = UIImage(data: data)?.rotate(-.pi/2)
//            self.pictureImageView.image = image
            self.pictureImageView.setRotadedBlobImage(string: img)
        } else {
            self.pictureImageView.setBlobImage(string: img)
        }
    }
    
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return pictureImageView
      }

}

extension UIImage {
    
    func rotate(_ radians: CGFloat) -> UIImage {
        let cgImage = self.cgImage!
        let LARGEST_SIZE = CGFloat(max(self.size.width, self.size.height))
        let context = CGContext.init(data: nil, width:Int(LARGEST_SIZE), height:Int(LARGEST_SIZE), bitsPerComponent: cgImage.bitsPerComponent, bytesPerRow: 0, space: cgImage.colorSpace!, bitmapInfo: cgImage.bitmapInfo.rawValue)!
        
        var drawRect = CGRect.zero
        drawRect.size = self.size
        let drawOrigin = CGPoint(x: (LARGEST_SIZE - self.size.width) * 0.5,y: (LARGEST_SIZE - self.size.height) * 0.5)
        drawRect.origin = drawOrigin
        var tf = CGAffineTransform.identity
        tf = tf.translatedBy(x: LARGEST_SIZE * 0.5, y: LARGEST_SIZE * 0.5)
        tf = tf.rotated(by: CGFloat(radians))
        tf = tf.translatedBy(x: LARGEST_SIZE * -0.5, y: LARGEST_SIZE * -0.5)
        context.concatenate(tf)
        context.draw(cgImage, in: drawRect)
        var rotatedImage = context.makeImage()!
        
        drawRect = drawRect.applying(tf)
        
        rotatedImage = rotatedImage.cropping(to: drawRect)!
        let resultImage = UIImage(cgImage: rotatedImage)
        return resultImage
    }
}
