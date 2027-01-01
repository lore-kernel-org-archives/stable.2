Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793989;
	b=LSjx4PflLfuA70GXem9dfDMHFTUtvSmcd5Vmo0lzoscF6WjHn26Whq3nRQ+odGIiO+nw
	 OtfVMYiQLd0+wESmEVoO6ABnBE+yw0fVcalXQTMK252q2PtMyWf5b2dfAuRpalpz+LODc
	 6fYVx0hDa2+F5WsB39nSefLTxuLN2ZwGrZ7K5dBypMlVz4eZ6mcWOF0FMj+XZ3iEOGQvF
	 5GtkQu0p/gN8Rg27Sy88jAapUENSR2vNzG7Wxb5ij5K//1c8KSfFV13agitdUsMXGUln0
	 dwd0yK7JHJfzsV2GSsww0IPv7wDTJJ032FzoIp55e5uaB/N1cWRwAEssbtvfScBanfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+YblewkpswyYNj653Bf4vpzxfhz7Cp+o4FMegNEHxu4=;
	b=ZRPR/wiLdoMuObcOqnpW0rOA/goiJETc7kMpnM/J87k7PCsTQ5qGRYni1FBZ83a47JFh
	 g5VrTq6G5eiAp5gSNbEi8mIDjGi9b8uzj0pk4zNatPgxhfjUYdysKSMnmg+lyaC70j7au
	 zlMQtHLYSgrLIlV9o/VjVxWSlDfIySTw2oIBMK2yQQ+IHCEedLeu5rI1CeL2h2TiLl26n
	 eb7pAQoefoCAuFi/qR74qE5Pz7SIJxEcfX4js/KLZ/qihmI00fUtossNtDfCClgqO0KWY
	 40sMCATHuzfvx03Ry6f0F4d4dUIA6Ozaedl/YEoFXIv4e9e+J3rJ4rX0BcgnomoeLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIk8RdIL;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01241606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01241606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIk8RdIL
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so17967638eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793988; x=1799398788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YblewkpswyYNj653Bf4vpzxfhz7Cp+o4FMegNEHxu4=;
        b=TIk8RdILWecrgfGNzJOo9WKHNtNxqYviHwt1nRfKc68NlRNaDW0XbS4plxO6xbkNNZ
         66Ez+MeRtEW1veg0uniZbA9pcWJ/GS4h6S2FAPkR+CJZ3EpJJ5Z4QgT6x0aPJ2XxQWYV
         2JQ2Rb0JeuJfDgD1WYY6RCdSCZehPvEQ9nou85ydR/nWjIWDozlqI8bBO2aU/E0CBw7T
         7HBBOsktuR/mvCHfsCiLPqYaP3M4Tdftz1R5txd6/4xNLSVu7nZwdxfh3XohzGpfvQFp
         ri1TQGzNIEp1cegjDJdY+sXI8BAk77p4gbKyRkMLh4K6fuBYjALanfoDb1mKcXzGuqbg
         Lf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793988; x=1799398788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YblewkpswyYNj653Bf4vpzxfhz7Cp+o4FMegNEHxu4=;
        b=0UxRLGZTL0+TrPoLVOsRBxTeoDT2EV4t2FJDdT/AywPFJ7YUVHL2a4MvvpptOuiTHg
         Gg8kPFw/6nzkGSPsznq/y3Y1hZKIGaZtPan+JvB3MUw7hb9o5ktBWGeGYgBjAzbwtlAq
         5uK205T+SAquisDBCmW2NKDqXbtZHwfIP4M3nRE+DdBVyMNpwdjqlZhy/CTELqqc9FfU
         pFRpmWf5Nkf2AdO8ZKzSxhgNSZ3LxWTvAEdtmq10gFks450HdLHRxXkX62eJu7fKD62s
         n5AsnP40U3iVInD53nEPoV35ulNIoydP/PJjA8Dz1t52PvbeN6nximfoy+5tMSjNlLtg
         FGbA==
X-Gm-Message-State: AB4q+uFxtolv6v0JPrPVJzpjKu8sLg+11VvSMDtigLfHzEOTAAMgjDfc
	mk/oxuj482qdb2QqdHxFIVHbvjalKrhxDn1uL/4M976Q9GGgGXFRs4KIlALHIOnt
X-Gm-Gg: AZFdTZfqf1BNDJaEC3zVzivTX5Ma4k/hT3UL/ZsM0fV+/P+cKJtfs7/hOsEyVcOeAQr
	d2RZv+0GDZfb7UQWrBwZilvCH6ei92y1yLmNXCVGuSgh3aTWe2kW23xbbnv3Un4EnnsWM1OMZYs
	BNcRua5piFzFhPE+H63YMPSiN6XDw7TX0YIFju4QD/MWODVKJnWyfXyb0HEbqny0hd8oxfKsWBp
	ASThTFpt6U/6XGvfGXMomTb8ijG1/1JOBBAB6xWLnrj4LuG8gj48n2QSWZixnfoWiwiQ4pjyLjq
	nd9TS93u5ngZjGiWJwPHN+OHdH2aJjpCCV5VAbVGSJZzuMc07FrIN/gwwU4+XEJ6v2pbh3CFSTw
	+CdMDShtAqJKr+p106G0QJ5ZUw9LqxGZ4rbmGznQ2XKUwG+5HpkQ2mihOT3kF20YhpVytD4LN3G
	HKDF2UYHA5maKhnDgNo3yIbEx2/Sf1lADgSvf8hScXBNf85xQaOg1eomWUDQbF8ckNCNkg7DwuS
	WBprR9JYwBbdxYG6hqPwB2svW9nxwgTaJrerRIk9Ls32Ykn+k76WQo+Y8Ajibw/vYgMi8wapOuB
	NC3nyj/+U/INDdSmRwI9yUfEjA9q7vh/abjtWyXKevjcamO//RVlwFePHssiitAeaFob2k/X5Lq
	26PMOQfhXIt/N64UtttvD0HVdbWZ8JqtjlJOSlEbs/+s=
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id 5a478bee46e88-38b2791031emr51467832eec.17.1798793988243;
        Fri, 01 Jan 2027 00:59:48 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:47 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.1.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:17 -0800
Message-ID: <20270101085917.24795-4-macncheesetay@gmail.com>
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

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

ksmbd_verify_smb_message() accepts a message that starts with an SMB1
NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
connection that is already negotiated, ksmbd_init_smb_server() refuses
such a message, but it only sees the outer header. If the SMB1 header is
inside an encrypted message, nothing refuses it after decryption. The
request is then dispatched as an SMB2 request, although its offsets and
lengths were never checked against the size of the message. The command
handlers rely on that check and read past the request buffer.

Drop such a message and mark the connection as exiting, as the checks
around this one do in this tree, which has no ksmbd_conn_abort().

This is a partial backport. Upstream got the check in
commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
whose changelog does not mention this problem. The rest of that commit
extends SMB2 compression, which this tree does not support.

The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
use-after-free during request decompression") is not needed for this
backport. It fixes the part that replaces the request buffer, which is not
taken here.

An AI tool was used to help test and make this patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Tested on 6.1.197 with KASAN: requests that caused reports before are now
refused. File sharing with smbclient and the kernel client works as
before. That test also had the pending "ksmbd: fix NULL pointer
dereference in opinfo_put()", which this tree needs for normal use.

This tree has no transport shutdown for TCP, so the message is dropped at
once, but the connection may close only after the 7 second receive
timeout.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 3ca7fa8..46e2595 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -184,6 +184,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 			return;
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_set_exiting(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_set_exiting(conn);
