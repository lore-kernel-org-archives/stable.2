Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427597;
	b=uakAlzhjUFZK8An29fe6DhUnwshoDy0Uyn+ERC3+p24Lxk2uHECnI2eKDi/vCRdShndu
	 +Xhl4fOa6tPmYv6EsQgRJoTgBjFkXm24ZVPFac2eOtglos+5nIZiYRImrfQkl59mDvaNu
	 L0uXfi5IVBN+vCeyr4ma7o6RYbSLMZ3DJ1WT4W9KSjsTHIjpWCbZbD8Hzdu8lOhSI1zCr
	 alhU0wqgXl1gEAi3Ob4L+3S5EGHlp6LMWcVNmhzwCb+XtnyCKPoh1Yb0Td4g/iwUNsbth
	 vZLHbkTBxMWnTGQWiCDdCON3fOetKJ8Fc03L1/+V8qcITfQNa91dEqA1Hfk+iQEGgtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427597;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oBdmTfs5zImhZj0/0JEj5xGWpHN0hLVp2GdMGKdsWRw=;
	b=hyUCJWJGi1XkEqOvRbqdyznEjuS9hSPPGAOMzImq0amy/WlQvJVnt60xVuxVcASaFzpb
	 EfngGJSAEES1l07weaesLnbkP4l94QY3UoUGOxDHbhEGfAi2jhrct+fNsugU2PoRlOF1v
	 C6KAb8SdG0DPOZc1g/lI1T7N6eHtee4Ff72aMoAZRjG60BUw5xy+4HjTZhshAQCYZmfPQ
	 //+sQILlt7R29liWg8ksku/h34LGwPZhgxDJuNN8ZN6rQXfMRoxDY/yILcmQuLCCqVeOs
	 NRAfDcr1zzMWIlzdn7SzRNSHSuXofjQRdxDexCaKO3eu5BkwmNvBpANnb+zr4habA9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="o/yUEKik";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9BF606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o/yUEKik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58B691F00936;
	Wed, 16 Dec 2026 13:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797427596;
	bh=oBdmTfs5zImhZj0/0JEj5xGWpHN0hLVp2GdMGKdsWRw=;
	h=Subject:To:Cc:From:Date;
	b=o/yUEKikVVz9UoGBckdz6XkFkP9ULIEpdKN49DI0K88O8/8km7SW2cxqjM2nB98ho
	 KrA37Tbg1F1mKgqCsZ8PpuBjzdR9rwwFCqIj1Jbyn6XsXRKUJXaLhjEsiO5uxTXny8
	 doemYmCtitLw8YNVDd41vMAVIk0SyzcIQe/CGjNk=
Subject: FAILED: patch "[PATCH] smb: client: use a counter for the nonce of encrypted" failed to apply to 6.1-stable tree
To: metze@samba.org,bharathsm@microsoft.com,linkinjeon@kernel.org,pc@manguebit.org,ronniesahlberg@gmail.com,sprasad@microsoft.com,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 14:22:51 +0100
Message-ID: <2026121651-gargle-moneyless-4220@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 00f21240b7d35885ecc74437232e56523e04ad3f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121651-gargle-moneyless-4220@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 00f21240b7d35885ecc74437232e56523e04ad3f Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Fri, 27 Nov 2026 13:41:41 +0100
Subject: [PATCH] smb: client: use a counter for the nonce of encrypted
 messages

The nonce of an encrypted message must not be used for any other
encrypted message within the session (MS-SMB2 3.1.4.3).
fill_transform_hdr() filled it with random bytes, which only makes a
collision unlikely: with 11 random bytes for AES-CCM and 12 for AES-GCM
the probability of a collision after n messages is about n^2 / 2^89 or
n^2 / 2^97. But with AES-CCM and AES-GCM a reused nonce reveals the XOR
of the two plaintexts and, for AES-GCM, the authentication key, which
allows forging messages.

Like Samba, use a 64-bit counter of the session for the first 8 bytes
of the nonce, followed by random bits chosen when the session is
allocated, 32 bits for AES-GCM and 24 bits for AES-CCM. This makes the
nonce unique for the session, also
when several channels encrypt in parallel, see smb3_new_enc_nonce().

fill_transform_hdr() now fails if the session isn't found, like
crypt_message() does when it looks up the encryption key.

Fixes: 026e93dc0a3e ("CIFS: Encrypt SMB3 requests before sending")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 4e16347886ed..3bfa9b1bacf5 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1100,6 +1100,9 @@ struct cifs_ses {
 	__u16 session_flags;
 	__u8 smb3signingkey[SMB3_SIGN_KEY_SIZE];
 	__u8 smb3encryptionkey[SMB3_ENC_DEC_KEY_SIZE];
+	/* see smb3_new_enc_nonce() */
+	atomic64_t enc_nonce_low;
+	u32 enc_nonce_high;
 	__u8 smb3decryptionkey[SMB3_ENC_DEC_KEY_SIZE];
 	__u8 preauth_sha_hash[SMB2_PREAUTH_HASH_SIZE];
 
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index a8f4c8644562..355b35f5fc63 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -84,6 +84,8 @@ sesInfoAlloc(void)
 		spin_lock_init(&ret_buf->iface_lock);
 		INIT_LIST_HEAD(&ret_buf->iface_list);
 		spin_lock_init(&ret_buf->chan_lock);
+		get_random_bytes(&ret_buf->enc_nonce_high,
+				 sizeof(ret_buf->enc_nonce_high));
 	}
 	return ret_buf;
 }
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index f7da5bcfdc4e..8783738a31ad 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4721,9 +4721,64 @@ smb2_dir_needs_close(struct cifsFileInfo *cfile)
 	return !cfile->invalidHandle;
 }
 
-static void
-fill_transform_hdr(struct smb2_transform_hdr *tr_hdr, unsigned int orig_len,
-		   struct smb_rqst *old_rq, __le16 cipher_type)
+/*
+ * The nonce of an encrypted message must not be used for any other encrypted
+ * message within the session (MS-SMB2 3.1.4.3), a random nonce only makes a
+ * collision unlikely, but with AES-GCM and AES-CCM a reused nonce reveals the
+ * XOR of the plaintexts and allows forgeries.
+ *
+ * So, like Samba, the nonce is a 64-bit counter of the session followed by
+ * random bits chosen when the session is allocated, 32 bits for AES-GCM and
+ * 24 bits for AES-CCM.
+ */
+static int smb3_new_enc_nonce(struct TCP_Server_Info *server,
+			      __u64 ses_id, __le16 cipher_type, u8 *nonce)
+{
+	struct cifs_ses *ses;
+	bool found = false;
+	u32 high = 0;
+	u64 low = 0;
+
+	if (SERVER_IS_CHAN(server))
+		server = server->primary_server;
+
+	spin_lock(&cifs_tcp_ses_lock);
+	list_for_each_entry(ses, &server->smb_ses_list, smb_ses_list) {
+		if (ses->Suid == ses_id) {
+			low = atomic64_inc_return(&ses->enc_nonce_low);
+			high = ses->enc_nonce_high;
+			found = true;
+			break;
+		}
+	}
+	spin_unlock(&cifs_tcp_ses_lock);
+
+	if (!found) {
+		trace_smb3_ses_not_found(ses_id);
+		return -EAGAIN;
+	}
+
+	/* the counter can't wrap in practice, but never reuse a nonce */
+	if (WARN_ON_ONCE(low == 0))
+		return -EIO;
+
+	put_unaligned_le64(low, nonce);
+	if ((cipher_type == SMB2_ENCRYPTION_AES128_GCM) ||
+	    (cipher_type == SMB2_ENCRYPTION_AES256_GCM)) {
+		put_unaligned_le32(high, nonce + 8);
+	} else {
+		nonce[8] = high;
+		nonce[9] = high >> 8;
+		nonce[10] = high >> 16;
+	}
+
+	return 0;
+}
+
+static int fill_transform_hdr(struct TCP_Server_Info *server,
+			      struct smb2_transform_hdr *tr_hdr,
+			      unsigned int orig_len,
+			      struct smb_rqst *old_rq)
 {
 	struct smb2_hdr *shdr =
 			(struct smb2_hdr *)old_rq->rq_iov[0].iov_base;
@@ -4732,12 +4787,10 @@ fill_transform_hdr(struct smb2_transform_hdr *tr_hdr, unsigned int orig_len,
 	tr_hdr->ProtocolId = SMB2_TRANSFORM_PROTO_NUM;
 	tr_hdr->OriginalMessageSize = cpu_to_le32(orig_len);
 	tr_hdr->Flags = cpu_to_le16(0x01);
-	if ((cipher_type == SMB2_ENCRYPTION_AES128_GCM) ||
-	    (cipher_type == SMB2_ENCRYPTION_AES256_GCM))
-		get_random_bytes(&tr_hdr->Nonce, SMB3_AES_GCM_NONCE);
-	else
-		get_random_bytes(&tr_hdr->Nonce, SMB3_AES_CCM_NONCE);
 	memcpy(&tr_hdr->SessionId, &shdr->SessionId, 8);
+
+	return smb3_new_enc_nonce(server, le64_to_cpu(shdr->SessionId),
+				  server->cipher_type, tr_hdr->Nonce);
 }
 
 static void *smb2_aead_req_alloc(struct crypto_aead *tfm, const struct smb_rqst *rqst,
@@ -5010,7 +5063,9 @@ smb3_init_transform_rq(struct TCP_Server_Info *server, int num_rqst,
 	}
 
 	/* fill the 1st iov with a transform header */
-	fill_transform_hdr(tr_hdr, orig_len, old_rq, server->cipher_type);
+	rc = fill_transform_hdr(server, tr_hdr, orig_len, old_rq);
+	if (rc)
+		goto err_free;
 
 	rc = crypt_message(server, num_rqst, new_rq, 1, server->secmech.enc);
 	cifs_dbg(FYI, "Encrypt message returned %d\n", rc);

