*** Variables ***
${AUTOMATIONEXERCISE_URL}                   https://automationexercise.com/
${BROWSER_CHROME}                           chrome
${ACCEPT_COOKIE_BTN}                        //button[contains(@class,"fc-cta-consent")]
${PRODUCTS_BTN}                             //a[@href="/products"]
${VIEW_PRODUCT_1}                           //a[@href="/product_details/1"]
${ADD_TO_CART_BTN}                          //button[contains(.,"Add to cart")]
${MODAL_WINDOW}                             //div[@id="cartModal"]
${VIEW_CART_BTN}                            //div[@id="cartModal"]//a[@href="/view_cart"]
${FEATURES_ITEMS}                           //div[@class="features_items"]
${PRODUCT_INFORMATION}                      //div[@class="product-information"]
${TABLE_RESPONSIVE}                         //div[@class="table-responsive cart_info"]
${PRODUCT_DETAILS_IN_TABLE_RESPONSIVE}      //div[@class="table-responsive cart_info"]//a[@href="/product_details/1"]
${QUANTITY_IN_TABLE_RESPONSIVE}             //div[@class="table-responsive cart_info"]//td[@class="cart_quantity"]//button

${LOGIN}    BandaElkina@gmail.com
${PASSWORD}    Elkin666
${SINGAP_LOGIN}    //a[@href="/login"]
${INPUT_LOGIN}    //input[@type="email"]
${INPUT_PASSWORD}    //input[@type="password"]
${LOGIN_BUTTON}    //button[@data-qa="login-button"]
${FA_USER}    //a[contains(text(),"Logged in as")]

${MESSAGE_INCORRECT}    //p[contains(.,"Your email or password is incorrect!")]
