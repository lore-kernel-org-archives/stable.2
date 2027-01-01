Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843673;
	b=LrffddM7h6atDlcHF5oAVxvu8B8odhn48D1w/oMimN2LbWlYcGLKURqlf4s2RSsHKR0O
	 PJku1lBPdt8CekdiQ9FUOswsGKLrteOEfad28U2VscVh+TKpi2BtVBk//wUD/pVv99gOg
	 YG+u5Lo1ENPcKJJrrwFrGkQ82DV5nzNbQg8J8QuwEcfgQpN3rAssIbvc+XlQdJhBSWJtt
	 AwmzASZbGmheEvs47Eb3GZSEDpLpA8KP+V/HiRwHcMVwcL3fPEw/C/7YIx0IZHiO/49d5
	 VK4+7B9tvnnNodxbURhKtlaU6JCyjL+vtGNme7SWEwZf1LpYJ0kyz5ctmN0HnwdoMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5KivLE6miEibq80Qz0Pfrw9D9lKKrEM2DYoZFWyo1Qw=;
	b=L6ZMtAe8s1H3v8EPIHq6zUkhkRpjGuq/3NDponEyqdxAGR24s930EyT83Rn4IBZQc8QC
	 LBF5fIpJfbbVANf095ndZ0S3VcgfAbhPK9gRmcgrzcYM3E7AIe+3EMfxjoxmwqRPxPCAH
	 9MJEYeLUKgxvfrdyBAV+y4WR0X8sGSTYFQ70+l0f885AHVgS+oa+g+pD7LA8y1L9zll+Z
	 gyzYpcjsidz11ZqQo+PDBtHBNK7IUpr1RcgrIGxVk1ekwCPLVUSpWXo6ahYzx+SPDj+it
	 mf7G+N7AoA2znWglC7x+6176EikkP3dgdJ05/TtiWZETI0mgjyDr0NU5SNrTzp7qxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KktSmKxa;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A549606A68A
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A549606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KktSmKxa
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so13559894eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843672; x=1799448472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KivLE6miEibq80Qz0Pfrw9D9lKKrEM2DYoZFWyo1Qw=;
        b=KktSmKxaLtCo6DwjhadeWzQGP+yF/NSruDwl31t6WCFzblejJyYobidks2cfepvguU
         80GEUxXzXvyIOObWgcC5Qk/JEVcVneXJZf06T/lTux7myRJahggImAy/DmVpwTAp7q8U
         vF9X2saHEYOb8Oes26X5Y6WZAiU1cDgWmaCQKcxP+nBuV4Y3/f01qGgX7ODCGkvJAcr7
         84uIpqlXkr7nad439CD3ZzbIOIHwvoi9jPA99ajhEzUecenJgqnZFqlgYdfUCaSgZEzR
         XPexEwsyDYvScoIamZZMZcqFxc0PpaPG7Onyglk37a27PAjzh89OYzReJS1yC5KiJN/U
         G3Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843672; x=1799448472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KivLE6miEibq80Qz0Pfrw9D9lKKrEM2DYoZFWyo1Qw=;
        b=x3SAg0mQZ2mRVDV1FyoKaJCdgJzA9zd/9bQhDuqreg16DUim3LcOPIO8J3VToJ0ZKk
         1UA8Cmh8ivdk0uIph/1KhEjYkawhxpUXM7vs2YtDmQ36EQdAoMamk5fjz1UNn8aB3jkZ
         M+S/yKOx2ElFh6OQILkgoixiP3k3WYbG3GTvz8AzFpkDP2Hn0PD7HulhOOUIAeuMq8H1
         3qOgzoNCF5LxWT6t96tRJ6eKe+eZv2uDiBd+jeZZ7yRUnfLuk3COaWDJasta9asX088e
         6YBuzubG4JPvXtT+t47cWx6yc4aLFQcpbpkh15legZsNQODuFyKgakvHu06vInJ8FQIe
         DYlw==
X-Gm-Message-State: AB4q+uHVkI1e5PAMrtKjupAeBAog6jO3EA5DW3EqHO/OAGx5lPMRSGfZ
	GH3aoRnZJe24nCowJO5e+q698rhopfTsh7oDWVRf6Lefhh8+1oVS4S4iNiG/h+4w
X-Gm-Gg: AZFdTZf35JtVoT1cjn5odUPP2CwORTW7dw5qjdRQ1eCcOywgFywS73/NL19CJ7wfMm4
	aSO5kHcIRgwEmhff6Rv8EN0dQDoe5n6s6CEJCEaDRYq9B0DbIDhp5q6vNc1oxn8dIzSp/jkEts9
	31dzq/7/Kl+IfXcJcLzZEztaA7X1UzQkclqsy3+QTxMjYN/t8H1yCB8PongazcAPyBf1FDvbKKo
	34e5S+F0mw3JiL0R7KTb7LaXD2BDEJA10AkjJPqu8cl+RJ2Dpti5+nXDakayGNW7B6uT/DO8jfd
	C+QGusndahk3/earG5+cqnYN6skmz1rjPANKwbBPoQ9FjaqO1d3QjkA37ofmY2Klh3OCdxkAgIt
	2aGsmZhH2QKVLGlThHkqd8znscK2AFo0eghEy5moS5UmGzvYCRYiCzim7X5LGxNUrUzlWBrrdh9
	78YvrXK9BlK25CJiCA/jsjaxqaO7t1mY8mHLrlEfX6H3MueprOnfYbDoY0kwqk0AnT0FOBtBHBa
	k4zQEwmo0TuPi0BaLMjYZIv5JGeKYrkJYZPdZbughckMR3ze8ACfD9eRLgBfweBKbeDNR9k0c+B
	TeZMoZe/c1fex5F24/kp9Qf+lcStSXn7KtJuYC8BvFMv14BXerSjTeJmLefy/wFwiaWBqPlV2Wr
	v8hn+vnPImktrhzB+lPzMs98aCEAk2DovEtMb1wTfV+Ozh6Ad0HKT5Gw8vBnr8v3E
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr49902792eec.10.1798843672370;
        Fri, 01 Jan 2027 14:47:52 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:52 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.1.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:26 -0800
Message-ID: <20270101224627.352445-4-macncheesetay@gmail.com>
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
[ Backport to 6.1.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.1.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.1.y has no ksmbd_conn_abort(). Only drop the message, as this function
  does when decryption fails. ksmbd_conn_set_exiting() is not a safe
  replacement, because it can overwrite KSMBD_SESS_RELEASING.

  6.1.y needs the check without compression too: ksmbd_verify_smb_message()
  accepts an SMB1 NEGOTIATE header without validating the message. Inside
  an encrypted message nothing refuses it, so it is handled as an SMB2
  request with unchecked offsets and lengths, and ksmbd reads past the
  request buffer.

  An AI tool was used to help make and test this backport. ]
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Changes in v2:
- Restore the original subject, commit message, author and Signed-off-by.
- Document what was left out or changed, and why.
- Only drop the message instead of calling ksmbd_conn_set_exiting(), which
  can overwrite KSMBD_SESS_RELEASING (Sashiko).

Tested on 6.1.197 with KASAN: requests that caused reports before are now
dropped, and the connection still answers the next valid request. File
sharing with smbclient and the kernel client works as before. That test
also had the pending "ksmbd: fix NULL pointer dereference in
opinfo_put()", which this tree needs for normal use.

 fs/smb/server/server.c | 6 ++++++
 1 file changed, 6 insertions(+)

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
