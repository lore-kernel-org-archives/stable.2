Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853214;
	b=aOYV51rkIFs+eETyW7HbekXxTaC777EDHVHoL5sI8Als0hoZPNkg453hFQmW4G+i7fll
	 afp+cLogBRolHEL7s41y+yjfXI0Muh3RsfkSdxLT8ycdojjcRboyK0VUrUrVtcEE/3hQm
	 2hzBeS5PUsXtEBCzN3pQWVuY5xXdVlpT8ehwSucB0m1Q+IEI5Byb9CrGAUx6PLv3R5FKX
	 1CxHan4k2Qky6WXVOD8Jw8bRh3STKknHRLT3JdzG0eCUGnZqBcyl3wyTBCa6pm3vd5vtz
	 bfb/owLYhW7nvbTDvW+gmTGQ3OXXw27OCdEVAC+MZKDZX5TMeMGj8G1wucS2BV0BV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DRLizsPxIl6bGdpj2SZSxmvQ96C5/haGPSAEgr55pas=;
	b=e0Ba4xHQx7jW+ez8VJpzcvWcAUqDfR6F2U2HmZhuZsEmSJsjTznZF7x2GLOGJMRvqQbt
	 PSQwprryEF5HgUbEIB+crvsnEUwKOzzknSG1nnEvkCRvCz9o+I5rTC56DZj05ekZGO10U
	 SvrnRSNf7ULW+sDMnLDYn4ozY2wvwKKaJo8L7e6pNzgKHYPjrv5WmodfaxwHhMj/QngfF
	 zieI3auI85x2x91sTuerQTYg/kQFxu6TwxqC0MHrC1K0K5GyYoyprB/tuSCtJYhfqiN0m
	 VorwraKe4zKHXQ/4/+kFUd3GNcx/mzjd1+7StPAcbBoMem5ZAQpFdOl7R4oYu2k/Rzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZTgfS+3;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726E4606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 01:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZTgfS+3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so13641731eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 17:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798853213; x=1799458013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRLizsPxIl6bGdpj2SZSxmvQ96C5/haGPSAEgr55pas=;
        b=jZTgfS+3IBuy1/3Imii5ZLRZ9xqtLS6abDiGUiCpKOjej20uROteKPTeEDT2Qq2iGc
         8HbC+qaDw1SNkyQAJeTd2imoeW/tHR8rhL4MvBgOovDeH+ROyJ0DyNBKDUBtvPuMqBOk
         C80QVJXcBms0T+4pADNy4uVAefunBEvrmbxG22Ym/FYRzIoBbqeDHHyqdNykR8FNObYH
         V9t841ekl3ulBoS8BZr3SktTDJc2JAkI/tzBAVxt8gXBPRs2yuFZ31+3xDHrjNtv/eKT
         pHnBYLySTO/3h4GrSB/U5tbKfJbXYCsTXyztvDL652Rf7JYsrJY4UupHWpaQEim6A0A2
         CNww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798853213; x=1799458013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRLizsPxIl6bGdpj2SZSxmvQ96C5/haGPSAEgr55pas=;
        b=RCQ2imTCFLhaXM925nGDycDe3z3rHZpS06bN4dHVQyVMRBYifTogP/y0RLcZarQ5JY
         ZMMtC7xl4shcvgG0tiUItnCLmoeiFdZiVccBB4+WM1bodGzEdi46ocLNUvCTfiQbBLin
         RqQXYr7wwjIJPHDAapIfps70erdGZ8TjEmB5NFi6etuszXLarI1lDEhq/O2yeMtHsN2D
         IKlNvqduvk/71kO76w80PLup79t0VDBX1t6SqX3jiCQUqXEetFyUc85L/ZBQ0vwvl8Uv
         90V29RZeXiVnRUBIH82MdOCaB25SSsxuyW8nVkCS/ZjYWIAc7YV3xXxPNZbaVi5PQy+H
         7Omw==
X-Gm-Message-State: AB4q+uFQZv/UnzDwLdqVYIctbUI9mzG0jt+PxFLUmhbCH6iIUzRQFvgC
	0nxVHZNHnmj4PaHsZ9p9netZYAHG0/xB9GF5za0KOmLp6yte0w0YgJPYdHoZkrxM
X-Gm-Gg: AZFdTZftdFnw8N6rrpstLRZgsaiH2aUJyi7OylMCe3ttRgyt913ablFuOjJG6wdodzA
	LsM3NFbRI0ccwxEsXgd3cW0mtvTBHNKnAvxVgx2wBlZWMAfYcpHSCmQdS9BNOpigPKqXxccFF5R
	i0Bkmuj0V+u56KtH5Iycs5JjtTX/24BSMce8xfYYPSxOJ3RaSwh2y+Oi5dOq35aTnyRNyR6Zy8M
	NTKrEIqLd9joxVr/BLHZTrYy6d/lXVQdsApQ1zGzZVJy2N3l6Nxm+qirJVrl+U5y/U+Wcy21MDx
	4/7ED9UfZZUoV2toYdAEAEvL7387qkmO2b58Qdto6cfDB4r+y36hGpv1SlZtIzALfZBjWeUNDAc
	RdgjmucQ6sqv4OMAhmTYPNJeey+kF/2y8VYOfM5rsAaYAG9KlN6kqnweE61by7naY8VDUlm+NZ9
	WVPmD+hiVemj1twiFTP3vze0Mp8AjqRMwrF+nO3GTHVZaelsvhnHdGtBtdWFKK7n5bp3yxVpqSW
	G+BBP8grUnBq9SngU1q/MQq1W+mS5C5pVPdHRWJEvKgJtJGpLF3ZqAv0goLeBesqht9Eq17ROJU
	dZQtbWSE9OKtHCfoK8KgbadW8qQhNIzf3L+gzsZQ7Sa0OibVdTFGMirYkIy4zpNQhINAbcTVrer
	PBf3EN6+PQoVwWsc5T8uLdPXtrtY7S6hsMTqOWdkjvP8=
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr46501871eec.27.1798853213398;
        Fri, 01 Jan 2027 17:26:53 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm130693783eec.4.2027.01.01.17.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:26:53 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.18.y v3] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 17:26:44 -0800
Message-ID: <20270102012647.370076-1-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

SMB3 permits a message to be compressed before it is encrypted. After
decrypting such a request, ksmbd must trim the AEAD tag using
OriginalMessageSize, decompress the nested compression transform, and
validate the resulting SMB2 PDU.

Share the decompression helper between the connection receive path and
the post-decryption work path so unencrypted and encrypted compressed
requests follow the same validation.

Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ Backport to 6.18.y: drop the decompression, because 6.18.y does not
  support SMB2 compression. Keep struct smb2_hdr as the minimum size in
  smb3_decrypt_req(), as a smaller payload is only valid when compressed.

  6.18.y needs the checks without compression too:
  ksmbd_verify_smb_message() accepts an SMB1 NEGOTIATE header without
  validating the message. Inside an encrypted message nothing refuses it,
  so it is handled as an SMB2 request with unchecked offsets and lengths,
  and ksmbd reads past the request buffer.

  An AI tool was used to help make and test this backport. ]
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Changes in v3:
- Also take the OriginalMessageSize check and the trimming in
  smb3_decrypt_req() from the original commit, and correct the note about
  it (Sashiko).

Changes in v2:
- Restore the original subject, commit message, author and Signed-off-by.
- Document what was left out or changed, and why.

Tested on 6.18.71 with KASAN: requests that caused reports before are now
refused. Bytes behind OriginalMessageSize are now ignored, and a request
whose body is not part of the encrypted data is refused. Before, ksmbd
processed it. File sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c  |  8 ++++++++
 fs/smb/server/smb2pdu.c | 22 ++++++++++++++++------
 2 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index ba625b5..6a66654 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index c5b3ed4..d52a2bd 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9732,12 +9732,12 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 	char *buf = work->request_buf;
 	unsigned int pdu_length = get_rfc1002_len(buf);
 	struct kvec iov[2];
-	int buf_data_size = pdu_length - sizeof(struct smb2_transform_hdr);
+	unsigned int buf_data_size;
 	struct smb2_transform_hdr *tr_hdr = smb_get_msg(buf);
+	unsigned int original_msg_size;
 	int rc = 0;
 
-	if (pdu_length < sizeof(struct smb2_transform_hdr) ||
-	    buf_data_size < sizeof(struct smb2_hdr)) {
+	if (pdu_length < sizeof(struct smb2_transform_hdr)) {
 		pr_err("Transform message is too small (%u)\n",
 		       pdu_length);
 		return -ECONNABORTED;
@@ -9749,7 +9749,16 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 		return -ECONNABORTED;
 	}
 
-	if (buf_data_size < le32_to_cpu(tr_hdr->OriginalMessageSize)) {
+	buf_data_size = pdu_length - sizeof(struct smb2_transform_hdr);
+	original_msg_size = le32_to_cpu(tr_hdr->OriginalMessageSize);
+	if (buf_data_size < sizeof(struct smb2_hdr) ||
+	    original_msg_size < sizeof(struct smb2_hdr)) {
+		pr_err("Transform message is too small (%u)\n",
+		       pdu_length);
+		return -ECONNABORTED;
+	}
+
+	if (buf_data_size < original_msg_size) {
 		pr_err("Transform message is broken\n");
 		return -ECONNABORTED;
 	}
@@ -9770,8 +9779,9 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 	if (rc)
 		return rc;
 
-	memmove(buf + 4, iov[1].iov_base, buf_data_size);
-	*(__be32 *)buf = cpu_to_be32(buf_data_size);
+	/* Drop the AEAD authentication tag from the inner RFC1002 frame. */
+	memmove(buf + 4, iov[1].iov_base, original_msg_size);
+	*(__be32 *)buf = cpu_to_be32(original_msg_size);
 
 	return rc;
 }
