Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455323;
	b=Odcjw2fHmsZ+s35FTPONec2yMzQN2umD3MW+7C6nSN/g8dUCAmMglaNZWZQxvx9XWbur
	 oj59kQbmL3FKK/gKin3YEtpwrOGGIBCi2grAG2D4W2W6h4O9AJbl3XdPBlhf3kG/XDhzF
	 ipKEOdHI7RPNmk83ndWV8pJGgEFnc/OxYpWMGYrLuGU7tii/bpP/ACrOdgrbA74Krfqch
	 Qq7OvZFBvULr6O7EY7pQR8TLs98MdxA/UUBc1lv14ICpm6t/2EUc3C3myga86fH+DWTqh
	 0pXnJKPoGjXB6koog3LmivzoEkHBtsMCPChXNpQllyPOvoskixHRqqMl1LCPw00iFGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JpkhDUwU5X4F4cChWteC6oH6MNVJuqCKFUgYe2435vI=;
	b=huvG1X8Bo0co1mDhig2NfNUv9gMy/xSoFu0G8jaa3tJ0zxFNUcppP2QXzMQhg3Kgy98w
	 TaWskkYi64kiXaoEvSfv1DEOC/Eq5NJHt5lTRLv7Cj/tSXw6TR9gz1fpYAjWI6lwuOZ3q
	 GU0q92IZwOcnSbpXdoDQpP89YuR/3RPY+pztyWfAnrb+sPSP9K7FC6UvsF64NutUTFCG9
	 hyUoshk+k0zug/ucY7pcC7fO0E6LAOKz1wRJqYwH4ukXRq6E8XruRRxodJkAtZUK32O0d
	 +Ih8SvhuB8ckrh2j6OqRM/RIasajXbOPh88HIwctuhWd5R9E9rMf2AksKMatHTBblqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raVqJFnO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3522D606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3522D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raVqJFnO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so30640775e9.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455321; x=1799060121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JpkhDUwU5X4F4cChWteC6oH6MNVJuqCKFUgYe2435vI=;
        b=raVqJFnOTlPJQACyc1/REBSR9LWd1I1pQXg3z7iS3F0HEhMw4sfkjkYFLqxHTQ1E86
         OveoRFJWaNhpZmwmeuOcLH3Y6gf6cQ/Ig/o0NrWKXwIgb+SBetW10Le6vJ9AXaptGNJ8
         4dfetpcU4pw8T02h+eMNM9snoO5c6+DkDH6e5mUWAaswYYh6V3+jUm4uOwUY23h/GJ/a
         8GdRZDMpCuVqDWJ/EDjZnI+fW0+wH+D3OtkGqZ36TmpgFqSTfq2JNXkUlmGs+anpL2ob
         G+Xil3vluye1DLhkPAgJ0BFo5t+M8oc9pGYVQoQGKFAO4ZflmwnM98NPMKpt2QYj5056
         k4tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455321; x=1799060121;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpkhDUwU5X4F4cChWteC6oH6MNVJuqCKFUgYe2435vI=;
        b=Mh1LpEw3vBi2Z8JbvzIX3r1bAf6fETyHx+dg1ZRvzAiMyl01s6Ov68ndBck49GO+Gz
         zDxR4vcWubYOaX608J5X9YU4ooC4Gn6N3nESxZ7e8hUyWhb3lRl8addBqhzVbSjZkKYG
         SyWufBZo5XZ85nvOi0BMJ5w2bWOF4Rwt5B1H5WYAQNXmn4RaV1lC6ZFEAMAdHVjMdivI
         sJ8F8FliCKhfBgt9Qqt+ui8x+z+GLqRjjZWXqWxZdLceGXBxveWkAJNZ4uBabLyQgm/E
         ZPM6mPrEh5o9bm2XjquNpZiUtS0S7AfdP+0mTBldayh+z/EoSSkYcd50PTfp/I+7VHj1
         ZvGA==
X-Forwarded-Encrypted: i=1; AL+hErH2ekfnvjUeOqwCUdif4sa2SdlFb1IMwkHGzoNMUNs8gNQ/XSGBxCkfnS2SU2+yn/E7NPNwsJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYSETA9wU2FpZ77jn+TbVtsNoPRl8mHxyQhEn4ObPQuDfCx0pH
	N9mOJcmCCSMsv6vOHLdwc5niCel9rOR+sH6hU9jzs3Nd4p3FCzMh2Bb6wcEWSYL5
X-Gm-Gg: AZFdTZdJ5qezIVnCfiDnOSA/SntkDh2X6SrRFpvc4Dd/Ez8EScIr/9gGSEq0bDE47ft
	3my5kQKKfbBpazayRCnnAugJBYNwKyZBu7gcm4LJegqDw91RWmnHU4l+yFBRtK9vlkY1vBZPnqy
	idDo99YO78neD2JATzoGWB5qU6aQV/GvZEHYGaV9F9oS+VYqMd/VBtaZpujc8Fn+ky9C/Qe0I68
	riPxlXqBiBwVA/SaPQdwcytKTOCFQnQI8yv+MV6mC3B3+m9e9gFe0W7o4v8vgnWSANBMEHRbOvE
	A2OhDBMGfDAGRDBp9zcQiP+btcxI4fTYxhC8fqeOGzCgatTdngOAClOrFxXGcMbG5lwwck6aV53
	EIyM0SMyflTxkltOwTBF+LfyHkfXj0XlXOW/d60NWhUYOvsHPeLMr27F0HsQ9pfAM472MFIxWxw
	0E4sF40mPPhztWIoCWPiJk40LtiKscQyL3Sn5HSrNli8peavt6iX85jbPT/Xt40uVRSgFG5jnE3
	WhUKcYqMmwGkkAjj20pkHDm5R3IRFPnql0TvMyNt8usL9d2BffTkB5t/YbHI9jqwfKeA+a/U8yd
	+QNTqggLW+eCSSdvt7bSeRyeH3dUf8F/rcV8tj+JDr0aUI+zRRwvIMQ+YXYuvbN4yQS21LvFNs9
	JpSoLTTu0DK+eQ5J+HoYo3tTl7OQFa95a1I5hgUILdEqS6wJOhHMdDyLRKcPbnF4WK7U=
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdcf8e49b7mr312830845e9.28.1798455321400;
        Mon, 28 Dec 2026 02:55:21 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:981b:9a00:ddc5:829:3ef1:ea7f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm654484105e9.15.2026.12.28.02.55.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 02:55:21 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not queue the reply of a failed tree connect twice
Date: Mon, 28 Dec 2026 01:35:30 +0200
Message-ID: <20261227233530.85880-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

smb2_tree_connect() adds a tree connect response to the iov of the work
even if it is going to fail. smb2_set_err_rsp() then adds the same buffer
once more as an error response, so the reply that is sent has two copies
of the SMB2 header.

Encryption works in place on the buffers of the iov. This one is encrypted
twice, and the client cannot decrypt the reply. If the reply is signed, the
signature covers both copies, and the client cannot verify it. For a share
that does not exist, smbclient reports NT_STATUS_DECRYPTION_FAILED or
NT_STATUS_ACCESS_DENIED instead of NT_STATUS_BAD_NETWORK_NAME.

Add the tree connect response only if the tree connect succeeds.

Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
To reproduce it, connect to a share that does not exist:

  smbclient --client-protection=encrypt //server/nosuch -U user
  smbclient --client-protection=sign //server/nosuch -U user

Before: NT_STATUS_DECRYPTION_FAILED and NT_STATUS_ACCESS_DENIED
After:  NT_STATUS_BAD_NETWORK_NAME for both

Tested in a VM with smbclient and impacket. Not tested with a Windows client.

 fs/smb/server/smb2pdu.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3d4045176db..8eef897583f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3346,13 +3346,15 @@ int smb2_tree_connect(struct ksmbd_work *work)
 		rsp->ShareFlags |=
 			cpu_to_le32(SMB2_SHAREFLAG_ENCRYPT_DATA);
 
-	rc = ksmbd_iov_pin_rsp(work, rsp, sizeof(struct smb2_tree_connect_rsp));
-	if (rc) {
-		if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
+	/* smb2_set_err_rsp() adds the response if the tree connect failed */
+	if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
+		rc = ksmbd_iov_pin_rsp(work, rsp,
+				       sizeof(struct smb2_tree_connect_rsp));
+		if (rc) {
 			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
 			status.tree_conn = NULL;
+			status.ret = KSMBD_TREE_CONN_STATUS_NOMEM;
 		}
-		status.ret = KSMBD_TREE_CONN_STATUS_NOMEM;
 	}
 
 	if (!IS_ERR(treename))

base-commit: 77633aa6d1cdda99a1279d2697a6c525937a5b56
-- 
2.43.0

