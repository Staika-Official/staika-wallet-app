import 'package:solana/dto.dart';
import 'package:solana/solana.dart';
import 'package:solana_web3/solana_web3.dart' as web3;
import 'package:staika_app/core/firebase/remote_config.dart';
import 'package:staika_app/flavors.dart';

Message getSolTransferMessage(Ed25519HDPublicKey fundingAccount, Ed25519HDPublicKey recipientAccount, int amount, int feeAmount) {
  final instruction = SystemInstruction.transfer(
    fundingAccount: fundingAccount,
    recipientAccount: recipientAccount,
    lamports: amount,
  );
  // return Message.only(instruction);
  return Message(
    instructions: [
      instruction,
      ComputeBudgetInstruction.setComputeUnitLimit(
        units: 100000,
      ),
      ComputeBudgetInstruction.setComputeUnitPrice(
        microLamports: feeAmount,
      ),

      /*,
        if (memo != null && memo.isNotEmpty)
          MemoInstruction(signers: [owner.publicKey], memo: memo),*/
    ],
  );
}

Future<Message> getSplTransferMessage(SolanaClient solanaClient, Ed25519HDKeyPair sender, Ed25519HDPublicKey destination, Ed25519HDPublicKey mint, int amount, int feeAmount) async {
  const commitment = Commitment.confirmed;

  ProgramAccount? associatedRecipientAccount = await solanaClient.getAssociatedTokenAccount(
    owner: destination,
    mint: mint,
    commitment: commitment,
  );
  ProgramAccount? associatedSenderAccount = await solanaClient.getAssociatedTokenAccount(
    owner: sender.publicKey,
    mint: mint,
    commitment: commitment,
  );

  // Throw an appropriate exception if the sender has no associated
  associatedSenderAccount ??= await solanaClient.createAssociatedTokenAccount(
    mint: mint,
    funder: sender,
    owner: sender.publicKey,
    commitment: commitment,
  );

  // Also throw an adequate exception if the recipient has no associated
  associatedRecipientAccount ??= await solanaClient.createAssociatedTokenAccount(
    mint: mint,
    funder: sender,
    owner: destination,
    commitment: commitment,
  );

  print('associatedSenderAccount: ${associatedSenderAccount.pubkey}');
  print('associatedRecipientAccount: ${associatedRecipientAccount.pubkey}');


  final instruction = TokenInstruction.transfer(
    source: Ed25519HDPublicKey.fromBase58(associatedSenderAccount.pubkey),
    destination: Ed25519HDPublicKey.fromBase58(associatedRecipientAccount.pubkey),
    owner: sender.publicKey,
    amount: amount,
  );

  // final sendFeeLamport = await getConfig(dataType: ConfigType.int, configKey: 'send_fee_lamport');

  // int sendFeeLamport = (feeAmount - 50000);
  // print();
  return Message(
    instructions: [
      instruction,
      ComputeBudgetInstruction.setComputeUnitLimit(
        units: 100000,
      ),
      ComputeBudgetInstruction.setComputeUnitPrice(
        microLamports: feeAmount,
      ),

      /*,
        if (memo != null && memo.isNotEmpty)
          MemoInstruction(signers: [owner.publicKey], memo: memo),*/
    ],
  );
}

Future<String> getSeedPhrases(String secretKey) async {
  final SolanaClient solanaClient = F.solanaClient;

  web3.Keypair keypair = await web3.Keypair.fromSeckey(web3.base58Decode(secretKey));
  return '';
}
