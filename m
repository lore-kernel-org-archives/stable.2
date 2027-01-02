Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853215;
	b=sEnCOFWeXV+75VXZjhtoVtWXKBJnVn1WsKvHJj4kqXHMFwjts2gn/IwTumQ5IMZHD4wW
	 6GU7xETk3pX4wp29NC/pnUhdm3rI9IuRc27rgw6l6RIH0Eqr+XMSTwtm6OysOo5r6wgf6
	 IUdUdyyK+uAX6crY212A6EzynKHeTTOUZ7BoBBTdBpdyH/FN+7kqczVtLWhsGGghnF7Kp
	 SSarACDqzZAZyrvSMrraONAbRcsmCd9CCjyPU/LjnoB6oCljRKCQdvtENAlx278USLSQM
	 cp5Lbh+2/vLQJ2HfhAY8cNGF8Yq+uresA10Dsx7WPQG2mAcyH0pG9xpX8aXQPNI0tLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yae+C9UX7gMR91/AcaCKqfR0FgXugQUsNnZZNbLx/nQ=;
	b=uvseE3e6ZVDYS/k+0l6sLCG1C7DhtRprbzbek+g2y+stQk/Z+NOiM6yTnt/te51oBVKW
	 Q0XN40DVRadAX52iq6+OxNpMy7ZU7TVdrh8VbGqyddr/v3lp4/mLAQHxL2gXxnx2YPtCZ
	 6IAvuiASj4riJAnfIJSQs74hnZPxmEuiSrnmLhM6GTDmdP/dtslcLgy5XsPdGiMV6NtzJ
	 vNIL+hiS1/mPrlYagIQqHzAhIgI/8Vs7Fdf2YOmmvav3ETq/v+nk22lIVWHquitU+H+Ce
	 ITSLoqsZiOxfTrAySvfm04VgDFci5GLYUw2WNVbZ7jqIuODqU+SxA9+blDLokSeVAbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ibsss1sP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07EC606A684
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 01:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07EC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ibsss1sP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9955458eec.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 17:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798853214; x=1799458014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yae+C9UX7gMR91/AcaCKqfR0FgXugQUsNnZZNbLx/nQ=;
        b=Ibsss1sPTW1Ns/2XPk76ju+ncgflVi5/40yId9NBJLATVsid08VPdTu+F4gGslO14Y
         bFsub2O1tqM2YGRDV5CB78rwSObj7w3kZ1SaINsJjb2yxCvPGdAfgzVBvc30EjsG6EYZ
         R4XsD6k19bUb4imnyE5wIy1rZyqMoaBwWena1BkdyekUuo4yMMOBG2PKl0G6qwgmOyId
         pQ4U5pkh5QOD+tHPbLqg54TDwiqgytTZVH6XudRRmiPV6Vk/7pXpU+FTFfPUNFJ2Jnu8
         /+xLNrboX3+VEXrjF4JJp1I2AZZMF45GYOHB8c1j0dfOA/KPsHXYooD9KrX27kS2BrfC
         30Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798853214; x=1799458014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yae+C9UX7gMR91/AcaCKqfR0FgXugQUsNnZZNbLx/nQ=;
        b=uXS4z5UAv8PVcqrlWZIuoXU6sChURlUvJdKNlpwhMWVJ4JNmJ3wgH5962dut1miEsL
         UHypPT1RjhuQZmqEDz3/qY9lHb5mvRTv8iQsosNPnV2Vz63mrVmJpIIuW18BZA59t1Nh
         OIMPfHWsWKkk6CtpXhTUPav5uA1pntOalTkOub5zuT0Nl9rUaLS/+xvJ4fZxZ/qdU0vb
         QKKQXJYhVShBRRQnQcon4KxiFaKUO5yUADMvXsQZKRz9chx3jxh7+yQZEGuXOE9xYc70
         NMgfGWHTaFmbQ/k7iOf0MVzgZuv9FMh7oh3lhDp0r083vGPjhl/UdEdkbYjD0qv44WVQ
         KjYw==
X-Gm-Message-State: AB4q+uH9wekCJcHXd1YEcPpmvMkcj57vGyQrjhTvYGaLjRMXS2LrEG1B
	3KEuXmtEHuNvsON2Il0O1OcuWydatVibEH3IqYbArLi1jz0hjVx42ftdiUDeI8dZ
X-Gm-Gg: AZFdTZePxDQlTp06F5AW6kkwcteQLJYdXEKTg/ou55rjYFqAL3RB64iWBcOZz0AkCeY
	hlYJDuwrP6ovazsRpx2PrWlNuFKKMdE6UtEdITzYwqSWzSKH+v3/ea5JuAC43uYEvaa9luRf/ae
	mUSkNMBdAC4+Q2JEjMRJv3DvitX0LvfmVIMKcyjBgWqcSUIQBUARor2LGwe1bkO/VaqO0baD068
	q/lJL1Vg0RJUE2GOuQElZaNaLLzHckdqEotctxrL103oBFAeh8XAQ4RY3PEQjO2yDUuH05jXAr3
	JKFkQGJ7N7XSgf0oK/hjJEpCJwbaLwGtnMjN+PzTsMw8T0dBAqvN3P/oW52Mo4YQbOrnQ8yR0jV
	GPx3NiEIAwT6RUCUI1xj3ePyUXSh8q7lGwMHfjAqk0IMm1tPonmi2Z2cklZGFjDoxoPdewaZYOe
	lWdoB8W1Flz/bh8SKc1sjEkUdd6jg3I3A6uQ/oT2mjP4iC8C7SdG3KCiN9JCN8oR/qDqxfj5Coe
	ilnpzuwnyiQv8e3yMElv4qzBFKPSpTuomQl/8Bp8I2pPaUMu5eVAKS2rHzI6/NPfL/0EFXENmnr
	rGizBdcsgo0SUUR9TzseU3BsLm+dh1XKqMuHATxTIz5kAl24aJ8KQ1WHhalK+BIACBpyXPunHGa
	EEl+Fqlo/T+pEBgVmteSV57QyFX7UaAv92i8qDwerKnA=
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr41893451eec.26.1798853214076;
        Fri, 01 Jan 2027 17:26:54 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm130693783eec.4.2027.01.01.17.26.53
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
Subject: [PATCH 6.12.y v3] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 17:26:45 -0800
Message-ID: <20270102012647.370076-2-macncheesetay@gmail.com>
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
[ Backport to 6.12.y: drop the decompression, because 6.12.y does not
  support SMB2 compression. Keep struct smb2_hdr as the minimum size in
  smb3_decrypt_req(), as a smaller payload is only valid when compressed.

  6.12.y needs the checks without compression too:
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

Tested on 6.12.124 with KASAN: requests that caused reports before are now
refused. Bytes behind OriginalMessageSize are now ignored, and a request
whose body is not part of the encrypted data is refused. Before, ksmbd
processed it. File sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c  |  8 ++++++++
 fs/smb/server/smb2pdu.c | 22 ++++++++++++++++------
 2 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 11d5c33..25a2f3b 100644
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
index aec95c9..d5870f7 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9647,12 +9647,12 @@ int smb3_decrypt_req(struct ksmbd_work *work)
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
@@ -9664,7 +9664,16 @@ int smb3_decrypt_req(struct ksmbd_work *work)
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
@@ -9685,8 +9694,9 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 	if (rc)
 		return rc;
 
-	memmove(buf + 4, iov[1].iov_base, buf_data_size);
-	*(__be32 *)buf = cpu_to_be32(buf_data_size);
+	/* Drop the AEAD authentication tag from the inner RFC1002 frame. */
+	memmove(buf + 4, iov[1].iov_base, original_msg_size);
+	*(__be32 *)buf = cpu_to_be32(original_msg_size);
 
 	return rc;
 }
