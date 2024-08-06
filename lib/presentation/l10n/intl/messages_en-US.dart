// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en_US locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en_US';

  static String m0(count) =>
      "${Intl.plural(count, zero: 'Dollar', one: 'Dollar', other: 'Dollars')}";

  static String m1(testVar) => "${testVar} test strin";

  static String m2(count) =>
      "${Intl.plural(count, zero: 'Total ${count} NFT', one: 'Total ${count} NFT', other: 'Total ${count} NFTs')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "accept_marketing_info": MessageLookupByLibrary.simpleMessage(
            "Agree to receive marketing info"),
        "account_already_exist": MessageLookupByLibrary.simpleMessage(
            "Account linking is complete because there is existing member information. The linked account can be viewed in \'Account Information.\'"),
        "account_creation_fee":
            MessageLookupByLibrary.simpleMessage("Account creation fee"),
        "account_info":
            MessageLookupByLibrary.simpleMessage("Account information"),
        "add": MessageLookupByLibrary.simpleMessage("Add"),
        "add_address_to_favourite": MessageLookupByLibrary.simpleMessage(
            "Add frequently used addresses to favorites"),
        "address": MessageLookupByLibrary.simpleMessage("Address"),
        "address_copied":
            MessageLookupByLibrary.simpleMessage("Address copied."),
        "agree_to_all":
            MessageLookupByLibrary.simpleMessage("Agree to all items"),
        "agree_to_required_items":
            MessageLookupByLibrary.simpleMessage("Agree to all required items"),
        "agree_to_required_terms": MessageLookupByLibrary.simpleMessage(
            "Please agree to all the \nrequired terms to use the service."),
        "agree_to_withdraw": MessageLookupByLibrary.simpleMessage(
            "Do you agree to withdraw finally? "),
        "alert": MessageLookupByLibrary.simpleMessage("Alert"),
        "all_benefits_disappear": MessageLookupByLibrary.simpleMessage(
            "All the benefits provided by \nStaika will disappear. \n\nAre you sure you want to withdraw?"),
        "allow_photo_access": MessageLookupByLibrary.simpleMessage(
            "To change the photo, please grant photo access. \nWould you like to do it now?"),
        "asset_management_with_staika": MessageLookupByLibrary.simpleMessage(
            "Now you can start comfortable \ndigital asset management with Staika."),
        "backup_key":
            MessageLookupByLibrary.simpleMessage("Private Key Backup"),
        "balance": MessageLookupByLibrary.simpleMessage("Balance"),
        "balance_after_transaction":
            MessageLookupByLibrary.simpleMessage("Remaining Balance"),
        "balance_by_coin": MessageLookupByLibrary.simpleMessage(
            "The remaining balance for each coin is as follows."),
        "blockchain_network_error": MessageLookupByLibrary.simpleMessage(
            "The wallet creation could not be completed due to \nthe instability or temporary error of the blockchain network. \nWe apologize, but please try again later."),
        "burn": MessageLookupByLibrary.simpleMessage("Burn"),
        "camera_access": MessageLookupByLibrary.simpleMessage("Camera access"),
        "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "cannot_find_email":
            MessageLookupByLibrary.simpleMessage("Unable to verify email"),
        "cannot_find_email_desc": MessageLookupByLibrary.simpleMessage(
            "In Settings > [your ID] > iCloud > Hide My Email, search for Staika then disable the function then try again."),
        "cannot_send": MessageLookupByLibrary.simpleMessage("Cannot send."),
        "carrier": MessageLookupByLibrary.simpleMessage("Carrier"),
        "check_before_withdraw": MessageLookupByLibrary.simpleMessage(
            "Please be sure to check before withdrawal."),
        "check_internet": MessageLookupByLibrary.simpleMessage(
            "Please check internet connection"),
        "collection": MessageLookupByLibrary.simpleMessage("Collection"),
        "commission": MessageLookupByLibrary.simpleMessage("Commission"),
        "complete": MessageLookupByLibrary.simpleMessage("Completed"),
        "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "confirm_password_before_create": MessageLookupByLibrary.simpleMessage(
            "Warning before registering password"),
        "confirm_password_for_safety": MessageLookupByLibrary.simpleMessage(
            "For the security of your wallet, \ntransfer password \nneeds to be verified."),
        "confirm_recipient": MessageLookupByLibrary.simpleMessage(
            "Please confirm the recipient"),
        "confirm_transfer_password":
            MessageLookupByLibrary.simpleMessage("Confirm transfer password"),
        "confirmed": MessageLookupByLibrary.simpleMessage("Confirmed"),
        "confirmed_content": MessageLookupByLibrary.simpleMessage(
            "I have reviewed all the contents below."),
        "contactable_email": MessageLookupByLibrary.simpleMessage(
            "In that case, please enter \nan email address so that we can contact you."),
        "copy_address": MessageLookupByLibrary.simpleMessage("Copy address"),
        "copy_clipboard":
            MessageLookupByLibrary.simpleMessage("Copy to Clipbaord"),
        "creating_wallet":
            MessageLookupByLibrary.simpleMessage("Creating a wallet."),
        "currency_dollar": m0,
        "currency_won": MessageLookupByLibrary.simpleMessage("Won"),
        "date_of_birth": MessageLookupByLibrary.simpleMessage("Date of birth"),
        "domestic": MessageLookupByLibrary.simpleMessage("Domestic"),
        "easy_sign_up": MessageLookupByLibrary.simpleMessage(
            "Easy and convenient registration"),
        "edit": MessageLookupByLibrary.simpleMessage("Edit"),
        "email_address": MessageLookupByLibrary.simpleMessage("Email address"),
        "enable_camera_for_qr": MessageLookupByLibrary.simpleMessage(
            "Camera access must be enabled to scan QR codes. \nWould you like to enable it now?"),
        "enter_address": MessageLookupByLibrary.simpleMessage("Enter address"),
        "enter_address_and_favourite_name":
            MessageLookupByLibrary.simpleMessage(
                "Please enter the address and favorite name"),
        "enter_email_again":
            MessageLookupByLibrary.simpleMessage("Enter email again"),
        "enter_invitation_code": MessageLookupByLibrary.simpleMessage(
            "Go to enter friend invitation code >>"),
        "enter_name":
            MessageLookupByLibrary.simpleMessage("Please enter your name"),
        "enter_receiving_address": MessageLookupByLibrary.simpleMessage(
            "Please enter the receiving address"),
        "enter_transfer_password": MessageLookupByLibrary.simpleMessage(
            "Please enter the transfer password"),
        "enter_user":
            MessageLookupByLibrary.simpleMessage("Please enter the username."),
        "enter_verification_code":
            MessageLookupByLibrary.simpleMessage("Enter verification code"),
        "enter_without_hyphenes":
            MessageLookupByLibrary.simpleMessage("-Enter without hyphens"),
        "estimated_transaction_fee":
            MessageLookupByLibrary.simpleMessage("Estimated transfer fee"),
        "event_in_preparation": MessageLookupByLibrary.simpleMessage(
            "Events are coming soon. \nPlease wait a moment!"),
        "exceeded_file_size": MessageLookupByLibrary.simpleMessage(
            "The selected file exceeds the upload limit. "),
        "exit": MessageLookupByLibrary.simpleMessage("Exit"),
        "favourite": MessageLookupByLibrary.simpleMessage("Favorites"),
        "favourite_added":
            MessageLookupByLibrary.simpleMessage("Added to favorites."),
        "favourite_name": MessageLookupByLibrary.simpleMessage("Favorite name"),
        "favourite_removed":
            MessageLookupByLibrary.simpleMessage("Removed from favorites."),
        "fee": MessageLookupByLibrary.simpleMessage("Fee"),
        "female": MessageLookupByLibrary.simpleMessage("Female"),
        "foreign": MessageLookupByLibrary.simpleMessage("Foreign"),
        "fortnight_login_recover_account": MessageLookupByLibrary.simpleMessage(
            "If you log in within 14 days after withdrawal,\nyour account will be restored with your existing member information.\nDo you want to proceed with the restoration?"),
        "gender": MessageLookupByLibrary.simpleMessage("Gender"),
        "identity_verification":
            MessageLookupByLibrary.simpleMessage("Identity verification"),
        "identity_verification_completed": MessageLookupByLibrary.simpleMessage(
            "Identity verification is complete."),
        "in_use": MessageLookupByLibrary.simpleMessage("In use"),
        "incorrect_password":
            MessageLookupByLibrary.simpleMessage("Password is incorrect"),
        "incorrect_password_reenter": MessageLookupByLibrary.simpleMessage(
            "The transfer password is incorrect.\nPlease re-enter."),
        "insufficient_char": MessageLookupByLibrary.simpleMessage(
            "Please enter at least 3 characters."),
        "insufficient_fee": MessageLookupByLibrary.simpleMessage(
            "Insufficient fees. Cannot proceed."),
        "insufficient_sol_balance": MessageLookupByLibrary.simpleMessage(
            "Insufficient SOL balance for the transfer"),
        "key_copied": MessageLookupByLibrary.simpleMessage("Copied"),
        "key_malformed": MessageLookupByLibrary.simpleMessage(
            "The wallet private key has been damaged and the account wallet needs to be reissued."),
        "key_verified": MessageLookupByLibrary.simpleMessage(
            "The transfer password has been successfully verified.\nYou can use your wallet safely."),
        "later": MessageLookupByLibrary.simpleMessage("Later"),
        "locked_up_token_no_detail": MessageLookupByLibrary.simpleMessage(
            "Token lockup does not provide detailed information."),
        "logged_in_another_device": MessageLookupByLibrary.simpleMessage(
            "Other devices using the same ID for duplicate login have been automatically logged out. Please check."),
        "login_failed": MessageLookupByLibrary.simpleMessage("Login failed."),
        "login_with_apple":
            MessageLookupByLibrary.simpleMessage("Sign in with Apple"),
        "login_with_google":
            MessageLookupByLibrary.simpleMessage("Sign in with Google"),
        "logout": MessageLookupByLibrary.simpleMessage("Log out"),
        "main_tab_menu_coin": MessageLookupByLibrary.simpleMessage("Coin"),
        "main_tab_menu_event": MessageLookupByLibrary.simpleMessage("Event"),
        "maintenance_desc": MessageLookupByLibrary.simpleMessage(
            "We apologize for the inconvenience."),
        "maintenance_title": MessageLookupByLibrary.simpleMessage(
            "Service is under maintenance."),
        "male": MessageLookupByLibrary.simpleMessage("Male"),
        "marketing_consent":
            MessageLookupByLibrary.simpleMessage("Marketing consent"),
        "member": MessageLookupByLibrary.simpleMessage("Member"),
        "minimum_update": MessageLookupByLibrary.simpleMessage(
            "The latest version has been released.\nPlease update and use it."),
        "mint": MessageLookupByLibrary.simpleMessage("Mint"),
        "more_char": MessageLookupByLibrary.simpleMessage(
            "Please enter at least 3 characters."),
        "move_to_verification_desc": MessageLookupByLibrary.simpleMessage(
            "Verification is required to send coins. Redirecting to the verification page."),
        "name": MessageLookupByLibrary.simpleMessage("Name"),
        "nationality": MessageLookupByLibrary.simpleMessage("Nationality"),
        "need_to_recreate_wallet": MessageLookupByLibrary.simpleMessage(
            "After storing the balance of the existing wallet safely,\nIt will be transferred to your new wallet.\nClick OK to issue a new wallet."),
        "need_update":
            MessageLookupByLibrary.simpleMessage("Update is needed."),
        "need_update_desc": MessageLookupByLibrary.simpleMessage(
            "Update is needed for\nsmooth app usage."),
        "need_verification":
            MessageLookupByLibrary.simpleMessage("Verification is required."),
        "never_share_key": MessageLookupByLibrary.simpleMessage(
            "Never share your private key!"),
        "never_share_key_desc": MessageLookupByLibrary.simpleMessage(
            "If someone knows your private key,\nthey can have complete control of your account."),
        "news_event_notification": MessageLookupByLibrary.simpleMessage(
            "New app & event notification"),
        "next": MessageLookupByLibrary.simpleMessage("Next"),
        "nft_collectable":
            MessageLookupByLibrary.simpleMessage("NFT Collectable"),
        "nft_description":
            MessageLookupByLibrary.simpleMessage("NFT Description"),
        "nft_transactions":
            MessageLookupByLibrary.simpleMessage("Transactions"),
        "nft_transfer_confirm_title":
            MessageLookupByLibrary.simpleMessage("Confirm NFT Transfer"),
        "nickname_more_char": MessageLookupByLibrary.simpleMessage(
            "Please enter at least 2 characters to search."),
        "no": MessageLookupByLibrary.simpleMessage("No"),
        "no_account_fee_desc": MessageLookupByLibrary.simpleMessage(
            "The recipient does not have a token account. The fees for creating a new account will be incurred. Would you like to proceed?"),
        "no_change": MessageLookupByLibrary.simpleMessage("No changes"),
        "no_device_id":
            MessageLookupByLibrary.simpleMessage("DeviceId cannot be found"),
        "no_nft_transaction":
            MessageLookupByLibrary.simpleMessage("No NFT Transaction Hitstory"),
        "no_nfts":
            MessageLookupByLibrary.simpleMessage("No NFTs in possession"),
        "no_photo_picked":
            MessageLookupByLibrary.simpleMessage("No selected photo."),
        "no_recent_list":
            MessageLookupByLibrary.simpleMessage("No recent list."),
        "no_search_result":
            MessageLookupByLibrary.simpleMessage("No search results found."),
        "no_transaction":
            MessageLookupByLibrary.simpleMessage("No Transaction History."),
        "no_user_information": MessageLookupByLibrary.simpleMessage(
            "User information does not exist."),
        "no_wallet":
            MessageLookupByLibrary.simpleMessage("Wallet does not exist"),
        "no_wallet_error":
            MessageLookupByLibrary.simpleMessage("Wallet does not exist error"),
        "not_want_to_share_email": MessageLookupByLibrary.simpleMessage(
            "Oops! It seems you didn\'t want to \nshare your social login email."),
        "notice": MessageLookupByLibrary.simpleMessage("Notices"),
        "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
        "optional": MessageLookupByLibrary.simpleMessage("Optional"),
        "password_not_matched":
            MessageLookupByLibrary.simpleMessage("Password did not match."),
        "password_not_stored": MessageLookupByLibrary.simpleMessage(
            "Staika Wallet does not store your password, so password recovery is not possible. Please make sure to keep your set password securely."),
        "password_validation_info": MessageLookupByLibrary.simpleMessage(
            "Please use a combination of 8 to 16 characters with English letters, numbers, and special characters."),
        "paste_address": MessageLookupByLibrary.simpleMessage("Paste address"),
        "phone_number": MessageLookupByLibrary.simpleMessage("Phone number"),
        "photo_access": MessageLookupByLibrary.simpleMessage("Photo Access"),
        "platform": MessageLookupByLibrary.simpleMessage("Platform"),
        "please_check":
            MessageLookupByLibrary.simpleMessage("Please, make sure to check!"),
        "please_confirm": MessageLookupByLibrary.simpleMessage("Please check"),
        "please_enter_confirmed": MessageLookupByLibrary.simpleMessage(
            "Please enter \'confirmed\' if you have acknowledged"),
        "privacy_policy":
            MessageLookupByLibrary.simpleMessage("Privacy Policy"),
        "proceed_account_restoration":
            MessageLookupByLibrary.simpleMessage("Proceed"),
        "quick_transaction": MessageLookupByLibrary.simpleMessage(
            "Fast and secure digital asset transfer"),
        "receive": MessageLookupByLibrary.simpleMessage("Receive"),
        "recent": MessageLookupByLibrary.simpleMessage("Recent"),
        "recipient": MessageLookupByLibrary.simpleMessage("Recipient"),
        "recommend_update": MessageLookupByLibrary.simpleMessage(
            "The latest version has been released.\nWould you like to update now?"),
        "recover_account": MessageLookupByLibrary.simpleMessage(
            "Your account will be restored with your existing member information."),
        "register_password_for_safety": MessageLookupByLibrary.simpleMessage(
            "For the security of your wallet,\ntransfer password\nneeds to be registered."),
        "request_withdrawal": MessageLookupByLibrary.simpleMessage(
            "Apply for membership withdrawal"),
        "required": MessageLookupByLibrary.simpleMessage("Required"),
        "resend": MessageLookupByLibrary.simpleMessage("Resend"),
        "reset": MessageLookupByLibrary.simpleMessage("Reset"),
        "retry": MessageLookupByLibrary.simpleMessage("Retry"),
        "scan_qr": MessageLookupByLibrary.simpleMessage("Scan the QR code"),
        "search_member": MessageLookupByLibrary.simpleMessage("Search Members"),
        "secure_asset_management": MessageLookupByLibrary.simpleMessage(
            "Comfortable and secure digital asset management"),
        "select_carrier":
            MessageLookupByLibrary.simpleMessage("Select carrier"),
        "select_display_currency":
            MessageLookupByLibrary.simpleMessage("Select display currency"),
        "select_language":
            MessageLookupByLibrary.simpleMessage("Select Language"),
        "send": MessageLookupByLibrary.simpleMessage("Send"),
        "send_request_fail":
            MessageLookupByLibrary.simpleMessage("Send request failed"),
        "send_request_success":
            MessageLookupByLibrary.simpleMessage("Send request completed"),
        "send_token_confirmation":
            MessageLookupByLibrary.simpleMessage("Do you want to send coins?"),
        "send_verification_code":
            MessageLookupByLibrary.simpleMessage("Send verification code"),
        "settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "share_address": MessageLookupByLibrary.simpleMessage("Share address"),
        "sign_up_completed":
            MessageLookupByLibrary.simpleMessage("Registration is complete. "),
        "skip": MessageLookupByLibrary.simpleMessage("Skip"),
        "sns_login": MessageLookupByLibrary.simpleMessage("SNS login"),
        "staika_wallet_decentralised_password_not_saved":
            MessageLookupByLibrary.simpleMessage(
                "Staika Wallet is a decentralized wallet.\nThe transfer password is a \"private key\" and is not stored anywhere in our service. \nThe wallet cannot be restored once password is lost.\nPlease be sure to record and store the transfer password in a secure place!"),
        "start": MessageLookupByLibrary.simpleMessage("Start"),
        "start_staika":
            MessageLookupByLibrary.simpleMessage("Start with Staika"),
        "subscription": MessageLookupByLibrary.simpleMessage("Subscription"),
        "terms_of_service":
            MessageLookupByLibrary.simpleMessage("Terms of Service"),
        "testString": m1,
        "thank_you_for_using": MessageLookupByLibrary.simpleMessage(
            "Thank you for using our service. See you again!"),
        "token_address_invalid_desc": MessageLookupByLibrary.simpleMessage(
            "There is an error in the recipient\'s address. Unable to proceed."),
        "total_nft_count": m2,
        "transaction_history":
            MessageLookupByLibrary.simpleMessage("Transactions"),
        "transaction_in_progress":
            MessageLookupByLibrary.simpleMessage("Sending"),
        "transaction_same_address_error": MessageLookupByLibrary.simpleMessage(
            "You cannot send or receive to the same address."),
        "transaction_type_failure":
            MessageLookupByLibrary.simpleMessage("Failed"),
        "transaction_type_fee":
            MessageLookupByLibrary.simpleMessage("Commission Fee"),
        "transaction_type_in_progress":
            MessageLookupByLibrary.simpleMessage("In Progress"),
        "transfer_irreversible": MessageLookupByLibrary.simpleMessage(
            "· Once the transfer is complete, it cannot be canceled. \n· If you send it to a service that does not support the above assets or to another blockchain address outside Solana, you cannot recover the assets."),
        "transfer_notification": MessageLookupByLibrary.simpleMessage(
            "Deposit/Withdrawal notification"),
        "transfer_password":
            MessageLookupByLibrary.simpleMessage("Transfer password"),
        "transferable_balance":
            MessageLookupByLibrary.simpleMessage("Available for transfer"),
        "try_again_later":
            MessageLookupByLibrary.simpleMessage("Please try again later."),
        "try_later": MessageLookupByLibrary.simpleMessage("Try again later"),
        "under_14_not_allowed": MessageLookupByLibrary.simpleMessage(
            "Users under the age of 14 are unable to \nuse the authentication service."),
        "unknown": MessageLookupByLibrary.simpleMessage("Unknown"),
        "update": MessageLookupByLibrary.simpleMessage("Update"),
        "update_notification":
            MessageLookupByLibrary.simpleMessage("Update notification"),
        "update_word": MessageLookupByLibrary.simpleMessage("Update"),
        "user": MessageLookupByLibrary.simpleMessage("User"),
        "valid_account": MessageLookupByLibrary.simpleMessage("Valid account"),
        "verification_cert_code_title":
            MessageLookupByLibrary.simpleMessage(""),
        "verification_code":
            MessageLookupByLibrary.simpleMessage("Verification code"),
        "verification_code_sent": MessageLookupByLibrary.simpleMessage(
            "A verification code has been sent \nto the email address you provided."),
        "verification_code_sent_again": MessageLookupByLibrary.simpleMessage(
            "The verification code has been resent."),
        "verification_completed":
            MessageLookupByLibrary.simpleMessage("Verification completed"),
        "verification_completed_desc": MessageLookupByLibrary.simpleMessage(
            "We will transfer the balance from your old wallet to your new wallet as soon as possible.\nOnce the transfer is complete, you will be notified by app push notification.\nWe apologize for the inconvenience."),
        "verification_detail_title": MessageLookupByLibrary.simpleMessage(
            "Please Enter Required\nInfomation For Verification"),
        "verification_expired": MessageLookupByLibrary.simpleMessage(
            "The verification code has expired. Please try again."),
        "verification_needed_before_use": MessageLookupByLibrary.simpleMessage(
            "You can use your wallet after confirming your password. We ask for your understanding."),
        "verification_needed_title": MessageLookupByLibrary.simpleMessage(
            "For the security of your wallet, \ntransfer password \nneeds to be verified."),
        "verification_terms_title":
            MessageLookupByLibrary.simpleMessage("Need For Verification"),
        "version_info":
            MessageLookupByLibrary.simpleMessage("Version information"),
        "wait_a_moment":
            MessageLookupByLibrary.simpleMessage("Please wait a moment!"),
        "wallet_address":
            MessageLookupByLibrary.simpleMessage("Wallet address"),
        "wallet_created":
            MessageLookupByLibrary.simpleMessage("Wallet has been created."),
        "wallet_need_to_be_empty": MessageLookupByLibrary.simpleMessage(
            "All coins must be used\nbefore proceeding to withdraw"),
        "wallet_no_save_password": MessageLookupByLibrary.simpleMessage(
            "Staika Wallet does not store your password,\nso password recovery is not possible.\nPlease make sure to keep your\nset password securely."),
        "want_to_logout":
            MessageLookupByLibrary.simpleMessage("Do you want to log out?"),
        "welcome_to_staika":
            MessageLookupByLibrary.simpleMessage("Welcome!\nThis is Staika. "),
        "wish_to_logout_from_other_device_and_login":
            MessageLookupByLibrary.simpleMessage(
                "You are logged in on another device. Would you like to log out from that device and log in?"),
        "withdraw": MessageLookupByLibrary.simpleMessage("Withdraw"),
        "withdrawal_completed": MessageLookupByLibrary.simpleMessage(
            "Membership withdrawal completed"),
        "withdrawn_account": MessageLookupByLibrary.simpleMessage(
            "New registration is not possible with the email address of a withdrawn member. Please use a different email address."),
        "yes": MessageLookupByLibrary.simpleMessage("Yes")
      };
}
