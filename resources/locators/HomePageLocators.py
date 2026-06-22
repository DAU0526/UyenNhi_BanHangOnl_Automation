# resources/locators/HomePageLocators.py


# ===============================
# HOME / PRODUCT LIST
# ===============================

INPUT_QTY_FIRST_PRODUCT = "xpath=(//input[contains(@id,'qty-')])[1]"

BTN_ADD_CART_FIRST_PRODUCT = "xpath=(//button[contains(@id,'add-cart-btn-')])[1]"

BTN_FAV_FIRST_PRODUCT = "xpath=(//button[contains(@id,'fav-btn-')])[1]"


# ===============================
# CART
# ===============================

BTN_PLUS_CART = "xpath=(//button[text()='+'])[1]"

BTN_DELETE_CART = "xpath=(//button[contains(@id,'delete-')])[1]"

BTN_REMOVE_CART = "xpath=(//button[contains(@id,'delete-')])[1]"


BTN_CHECKOUT = "id=checkoutBtn"


# ===============================
# CHECKOUT FORM
# ===============================

INPUT_RECEIVER_NAME = "id=receiverName"

INPUT_RECEIVER_PHONE = "id=receiverPhone"

INPUT_RECEIVER_ADDRESS = "id=receiverAddress"


RADIO_CASH = "id=paymentCash"

RADIO_WALLET = "id=paymentWallet"


BTN_CONFIRM_CHECKOUT = "id=btnConfirmCheckout"

BTN_CANCEL_CHECKOUT = "id=btnCancelCheckout"


BTN_BACK_TO_HOME = "id=backHome"
# Định vị cho Form Thêm sản phẩm mới (Admin Product Management)
TXT_NEW_PROD_NAME = "id:prodName"
TXT_NEW_PROD_PRICE = "id:prodPrice"
TXT_NEW_PROD_DESC = "id:prodDesc"
TXT_NEW_PROD_IMAGE = "id:prodImage"
RAD_SALE_YES = "id:saleYes"
RAD_SALE_NO = "id:saleNo"
TXT_NEW_SALE_PRICE = "id:prodSalePrice"
BTN_SUBMIT_PRODUCT = "id:btnSubmitProduct"
