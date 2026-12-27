# TWRP 3.0.x (omni twrp-6.0) product config for Samsung SM-G9198 (philippe)

$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product-if-exists, vendor/omni/config/common.mk)

PRODUCT_RELEASE_NAME := philippe
PRODUCT_DEVICE := philippe
PRODUCT_NAME := omni_philippe
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G9198
PRODUCT_MANUFACTURER := samsung
