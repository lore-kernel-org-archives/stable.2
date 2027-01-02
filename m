Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853216;
	b=gh0J71g78Fa/UH8/vF5wEKAINOkgEayxYvAjQ3ABYKW+9kZ32VRO5tLjHxUiIQdW2Xiu
	 bAaijVEXRRDNpKFNBa0XjfAJgkzUUrfqrlTbrK+AV5m0v5tougR1q+k7CJ62U5wSPgZ06
	 yHfbWxQYlFtZYoBu1erdtNACthWal7LQG0VLuEEPph5L1Q0FjVpKVkASKtsi+p1NcqctU
	 7O6W2WZB8yrRH4jI1Gp61QFv5Wp9dwai0XrMFGGJ6mzQu8lK5FkhhmY+honZZDzLXZwEv
	 dZf+5SpPh9gcOW/wbNMAWFolNaKIEO82OarHB5g/gKhXR+AZJRRrR+apOlUX4HnC4FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8OpfbRugPalw1BmCypHYMNMBnfbrx7FDXvl4JhbF3wY=;
	b=bF5pJmZrTecnUu8noVmuvGxLWG11TVDdO4UQDkTEf3FPwYYNZ7bqvrCoqFoMU4Dx/4Nx
	 TGk1rEadP47XKea0okKqlp9lCw/auclGUnZbXLPsrbAhN9aDjYLGQWSNrz8O71FF2Or4W
	 nQUD94ES7FlujzaNuZjE9ql33Ko16UkfwVfzu2MA1xoKRcemuuZmApoNCNJsT0j/cE7mQ
	 wz5yA0DqMkEmCDw2XnhslY9uRaHFhGSZ80B/vMie/sZRYIUO6GdElyvO1w3ni5y3sbyNE
	 os7JXEmaYrEIOBWiZFlf8CkEyFLYK+IxdtEU/Li9zk3OyoCuJKnnu24tdEIF/mSwa5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgXORMAw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74236606A68E
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 01:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74236606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgXORMAw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so13641751eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 17:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798853216; x=1799458016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8OpfbRugPalw1BmCypHYMNMBnfbrx7FDXvl4JhbF3wY=;
        b=lgXORMAwF+bfmQ3JcstQV0qxEYOLf9exxEJ0uHYZYPJ+Q+1NPTELLza5WTQ+0ifvtl
         CUzuXIiSLuthkKAtWgAFuYXpWj8KI/LdezewyMJBdM2u3pfLeysijamyFV8znrgab2ur
         Y6PbBh1z40Cy7aNiQ7RAlsyu7t1Gx4o7G1IRf1joRjPC+wd6ZLKzRsHHJbpn9wpZ+zCb
         0QQQr6n8GXMMa+uQLl+MqDBGGASyf44yL3XDyH5ry2DnYTC0/a0QaX4GFRoCPWpuQO7o
         Er0fsSLPJ0lB84dowJe31kl4Ly2EXqXDQsJwJ/I4mapCArqeliBu+qOfUaR3UxbCucJ7
         vkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798853216; x=1799458016;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OpfbRugPalw1BmCypHYMNMBnfbrx7FDXvl4JhbF3wY=;
        b=fkIOtBFGQkJsZsxoaYwsJQ+uELa98WjplYoeGj4fWpJCD2zTQs23p2PrHPBV9CUKj8
         zllfGECJBx3Wm9wgVi5lGoPci510iXhnKb0IJuwKRV5ywl3zqCN+ogxeCKtpuKWzfz1v
         NQCbQK9qjuLVQIbfcoTG4zepxbtYQRv0FTA4XalpLLpu/itUmrO+4mZVmbUuOT5dq1kh
         d/MA/sOTnaxz+PyiQaV83kymbhHg8/nVcMpUAFCtgCRG0KOzv4IGLZufl+8yQ8gDVOQ0
         frFPV23AgufoaQOr96+E9jdq62zkIvweQgj/yAD2H0UXhLG8XnlieUsVhXl6dbRad8Il
         4q/Q==
X-Gm-Message-State: AB4q+uGqq6CZ4kCoLjf93F2yzOTRXgGwwc+1T11IKtCMjgHYnvWsX6h0
	YyPLTXrOk5jq9z3Jerr+MwBh5iTddLvR21UQzuvQ1aA1/BUX30kxH4o5s3kHGQdS
X-Gm-Gg: AZFdTZeNxow6t8ZmkL1Iv5wx6pwQpT6DI93hbngIg/yfIRPGHx3MlALdMcIcL1SaFNk
	yRUPAkiKAdJRMM2uKZ0B+GSwQtG3mToHKs9G9w463PBnH47wPouc2UtaiW4AhI4HqqoK+ZCYF0S
	Ez2rdyRRD9DxsfP7aiX1c01lngq58rZpWWIcR8r3D3pfvU1ha7qGImhZUKwZHcSlLuxXcxQT75P
	sBbMNFGxqccjmTAlLm5JA031TRDsOmp6zvXcqC5YzZf139nCTwpMFx04GvoxTy78ubWKLGvWTpQ
	LrrZT0oAkBiyBs25rah0KeeRMdUCsCWAr9UlwW7LuWxvuVBCVbdbX59QzEEwKoQ1fuwmutqpgRZ
	9nmE48IVzqDn5YCRBYeWMxwWmtUPU8rR81V92qLGxfquHwd3VcUjCHwocL9YoZTmMNa9p3S4WCq
	kBBYS/roh3+/A+MncvlhoVnBgtfuQEW6pXlQrJqkxyyRcZkk+kd1E8vpAYPsfhJ2e3vwFjmUuhv
	gm3ZbDi2n8xkWabXcGRlraGxtNGwMjkQwB+/ac5vg6ivmgHpWh1vjrQlzNFZPNM4nPHEuHEcXxk
	UNlnHQdP7uP3+oDcOMG9QIXpGSAAJXROMWziCRYnlczjrrwCYhAx6Rsg+7HGjonDC2RZRIi41On
	VThrzQyTK4Hel07fCZvAEG+AYlGLM6opFPCfm7X5Opyce
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr50956954eec.3.1798853215421;
        Fri, 01 Jan 2027 17:26:55 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm130693783eec.4.2027.01.01.17.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:26:55 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.1.y v3] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 17:26:47 -0800
Message-ID: <20270102012647.370076-4-macncheesetay@gmail.com>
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
[ Backport to 6.1.y: drop the decompression, because 6.1.y does not support
  SMB2 compression. Keep struct smb2_hdr as the minimum size in
  smb3_decrypt_req(), as a smaller payload is only valid when compressed.

  6.1.y has no ksmbd_conn_abort(). Only drop the message, as
  __handle_ksmbd_work() does when decryption fails.
  ksmbd_conn_set_exiting() is not a safe replacement, because it can
  overwrite KSMBD_SESS_RELEASING.

  6.1.y needs the checks without compression too:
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
- Only drop the message instead of calling ksmbd_conn_set_exiting(), which
  can overwrite KSMBD_SESS_RELEASING (Sashiko).

Tested on 6.1.197 with KASAN: requests that caused reports before are now
dropped, and the connection still answers the next valid request. Bytes
behind OriginalMessageSize are now ignored, and a request whose body is
not part of the encrypted data is dropped. Before, ksmbd processed it.
File sharing with smbclient and the kernel client works as before. That
test also had the pending "ksmbd: fix NULL pointer dereference in
opinfo_put()", which this tree needs for normal use.

 fs/smb/server/server.c  |  6 ++++++
 fs/smb/server/smb2pdu.c | 22 ++++++++++++++++------
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 3ca7fa8..02c8ae9 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -184,6 +184,12 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 			return;
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu))
+			return;
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_set_exiting(conn);
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 8501df4..9f58fd8 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9233,12 +9233,12 @@ int smb3_decrypt_req(struct ksmbd_work *work)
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
@@ -9250,7 +9250,16 @@ int smb3_decrypt_req(struct ksmbd_work *work)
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
@@ -9271,8 +9280,9 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 	if (rc)
 		return rc;
 
-	memmove(buf + 4, iov[1].iov_base, buf_data_size);
-	*(__be32 *)buf = cpu_to_be32(buf_data_size);
+	/* Drop the AEAD authentication tag from the inner RFC1002 frame. */
+	memmove(buf + 4, iov[1].iov_base, original_msg_size);
+	*(__be32 *)buf = cpu_to_be32(original_msg_size);
 
 	return rc;
 }
