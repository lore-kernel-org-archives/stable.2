Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843673;
	b=srcY/g1c7Ek27TrwXUUvsVLTYU1hOyGNnqwQL3dzJvsXsDtru5Xddu4t37z0hl8wan/O
	 chtXyAsywc3M4nmqQIhugb4Ka/OTYHHrfQlbHbGkKlHMv0137ZIHwnYCQRDrppMTVyDxN
	 L0kSQ345HLe8HzUq8OkmwW7aFIa6ckZAig1fadcXMcoUUtaT9WNIrUWVi/i0e7XXnf4vW
	 47xGTt18Bgt2l8chn7TjnpOnfgAlKKHTqQnJ+68oWFsXrD1Z01ocEBZxJjRWDC2L3p5NM
	 ztb8QpA3RU5gweVMn3TE+OEnwasMGWiPhHCd5x6vQu/4Ef6K3YBtLKKHvC/nKW3eJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZzD5Ow48JgOqgLByUEsHva8dXOM4yjUdLY6Fq8l5+m8=;
	b=qCMFB3LkxkQQn1Hur2OQQX54dvDj/s67Z00tByTRe32vVdBvL5bFxzmiONuopmHhJ5ZJ
	 T0tA/KuTJICQk31XxFT8YQvNA7twjsQWJXojXPvG24RGUalLiVMDgDplVbc9FM1lv9MSw
	 8q8b6UwaH4cMDIDDTCx6PPKDZrms/oVE8T7w6HiZS4efCyxkcz51T/BhxHZ/q9bzngN1s
	 LzFFDbzZvGkmvk1spH4z0CerzWR4pFlaPI26NdMmHMp5nyB8dTZy3Ng2nlOBnXiZtzSUL
	 V66LPZKDSQYYCZRsZq6F50VBJGWQ4prOFF6fX/jLh6CSfaAeuYPdsDHaLJYSBMxpaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVcfQb8y;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8013E606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8013E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVcfQb8y
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so21141125eec.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843672; x=1799448472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZzD5Ow48JgOqgLByUEsHva8dXOM4yjUdLY6Fq8l5+m8=;
        b=QVcfQb8yEwqUzhcDnNtLQQ9uhwqvvYC034za97Kbpph43a2nEMOrk95TG5qKrhBDH6
         q1nY2Zrv4vdEUyrxWru1/Tz+cF0bu8Corew5kOdQn6hUyUNRIs5oKqiNOWVVWuQr/S2W
         rAOXme5dBiHV52LCEwtig0omLDzn3BozgXLjJwrN6BCgscYogL9fm4b6VKFcpeixVMm5
         tro454om2vd13TYyIowaCpjWcCaXmDX08TTVeF2jJ3NqRGUXnKzKaCf1/6b76nEiw0F0
         TmOvOnkcM4y5YB5saQXx9qdhzsxKh8qFHO+gAiami597M53t98prlLR0v3VL+bTLrdIp
         2dfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843672; x=1799448472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZzD5Ow48JgOqgLByUEsHva8dXOM4yjUdLY6Fq8l5+m8=;
        b=ULhF3kVDpdt+fsjYYMvytoinXtsgK7RT1cWqGrLZA/rukG09qflmw0e/Af+qkHMIp5
         oJNpwmANea3y8lWGnGJTZOMMEIDwe3l2FgAtI2EDlQJtHkLfuY2/z+6KZTVpWrHbHT5P
         z/koR2iu93yv8acqY+JiuaCic0X6GeVENcVc7xp6WC9FoxX2QjXvrW9LZJFzD/MPcZh5
         hZS2OaKCMeAxXj9ib2I7X1ceVGlfn23W9Tm/8o4U0fm3kNzwpTINVuLkNkSWpMv3LZmV
         x//a1XAboRcJssS4QHLIV4RG43gVzgCggYhEoHOmmvahHQxASeh8ZOo2mXAHgtBY79Fh
         2QgA==
X-Gm-Message-State: AB4q+uF2ImtOIW+E2IL2Cfc/ADqyWaCs9NUVbFxJo0/07dU6Fmpkg84R
	wFnRrUSDsfb4FG8McylmwD1ymcn18i7NYoojL2ate0HfSzFtba0saEA/bfsKXkGG
X-Gm-Gg: AZFdTZcYQI8OrcmvMSM6DRv9aybQPZMFDBcrv7jlvq6r+1GKBpzxG7IA72TfvogycGf
	agptXbefAOxIN+2bkbi5odQoFxGMivdvDz3vWeR4mIlumEhlnU36VRZsBf44VG4znkCT+DwETSM
	WOD68NkhT3zzvlGxHcne7tsoUpjDcXeQ6D9GF53d70yUpN3O9TVHvBdm/BcEqoIlwoJj7mbG06S
	EDclzzIsBAYrL6mcWqAZUW1oVO87u5uHIO4rYZMcZ0Etme5VGjdJfpGNYK5qKUQo3Y8Y3Li5d4m
	8JzgqWLg864VS6VOMfi966RstNQ4Bn+9YHaBzsVvVSYOXjtB+lqiZeYDPbTW/QtkYgKXxppg+TO
	+QOicwdYGSZvOBcPygHgYBRVd9du8Z/1q5nKWSEPmf6Whn2kSLiBVBnWJWa2LDYqjKIZzabgXqw
	diqWQhALremydEGrHpHN3DNv086SH6lRSV/SIg80g7wbDiLGYttetQm5jSnmO+1CfGRaeic1WCZ
	5jhIJXB6a5tjkDB7DCs+IkeqZYW91IxXDtPfFAaNnaSd1i9rKybCExCpopLIXTCKo1ARbHjSdCO
	n8bMqXsHczMwoVrR0wrkE4QmUIFFy0FZojPeTaUBYHpDcX2tVvf43aSf/JHj0JQ70YsSfPDYA2f
	XdjEMtL1GtnBm6CW019s/QCRVywdJWdaxKXhfhFv7HWSLCMiOMSj6f5E3/2AFz03seA==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr47515098eec.29.1798843671685;
        Fri, 01 Jan 2027 14:47:51 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:51 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.6.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:25 -0800
Message-ID: <20270101224627.352445-3-macncheesetay@gmail.com>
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
[ Backport to 6.6.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.6.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.6.y needs the check without compression too: ksmbd_verify_smb_message()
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
- No functional change.

Tested on 6.6.167 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 2f5c0e4..c361373 100644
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
