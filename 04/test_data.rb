BarcodeData = Data.define(:barcode, :instructions)

$barcode_01_3 = BarcodeData.new(barcode: 'rgbrgbrgbr', instructions: 3)
$barcode_02_2 = BarcodeData.new(barcode: '?rv', instructions: 2)
$barcode_03_5 = BarcodeData.new(barcode: 'o??v???y', instructions: 5)
$barcode_04_4 = BarcodeData.new(barcode: '??bg?v?', instructions: 4)
$barcode_05_1 = BarcodeData.new(barcode: '??b????', instructions: 1)
$barcode_06_1 = BarcodeData.new(barcode: '??', instructions: 1)

$barcodes = [
  $barcode_01_3,
  $barcode_02_2,
  $barcode_03_5,
  $barcode_04_4,
  $barcode_05_1,
  $barcode_06_1,
]
