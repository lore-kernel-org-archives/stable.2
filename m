Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843672;
	b=bPb4nmlzUlas35mzDFUIqy0CJ2DKsFOHBxkjT0L461dfuCLqJScyJcEBnoPTjcQ6YQEQ
	 TezoIsnivWV3Zq8Ia1jyBNPQOs4zPG3s8GMU1D5nRCfa6t8/0mm32A9rw7H34rU1hqJrI
	 YY3aN2kUWNkiYHePwKeY4+1gkAq5sXribSmttnJTJz1H7RfdSyY7xkOiHrUMzT69VLY7F
	 oFgaPBwhBDlUwSZG7YoRW9PqrStZ5N1qZPe12+gX1Dbvm4ndBMkwPoFyzQqYIADWd0f/Z
	 fjoMqKU7h4M+KkA5OVMUA0/OuOFHDBSxq2qTUvTJMQZ5GiLi0XaVh2IdWOkN9quPgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pgbiyhDTs02n/t0rIh/huB6uO6Z4QFaota1ciQ1jwFw=;
	b=TPEdTeMCL32se8A/XrCaeIbSieAJME6buVLWGAGk/+TL92boWQxwxVg2dFzgAoBNJ3xh
	 QTJFxpBCSIE5eHFZzNXgQzZoF4oMKlJSTgpW974/CTAi0qHcLEnhdiVGUBwIV686uhEt4
	 4IhAHJXPl2QeVtDeQRPhdtjFSo9kODosGio2p90liDSE/T7nOJJ+v6tWXSh3Ciq2jRy1x
	 y7FrGZH2faTraCX6RQY+bCWR4I393VjvGj1TrUEJuMjCHzRYcElbZ8vD3dQzvsl1NNvk8
	 SXNi7ulr5c4CUrmGPz97TEYdjVCl4/+n4bUxyei3iDpLyoEZEQiZiIQAE+ZaIuiU36w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7Qp08Gl;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D91606A68F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D91606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7Qp08Gl
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so215644eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843671; x=1799448471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgbiyhDTs02n/t0rIh/huB6uO6Z4QFaota1ciQ1jwFw=;
        b=n7Qp08GlXA3yfDPNbS5t+Ebo2w6ZSl9iBjqblKO+OqIP1JGeuXs7TZ0YwkeKL9Ye8K
         /LZvbaN8uk1IbxRNcqATgU8dP9rLHnbx1/mK13po1v9cCvBVZID0A7iniOvzsdc4WRe+
         q1S+A0v3wFMv7iUu2Plm3WZ5KrTRhy0M0a6v40v1DRTkfML28hlgLQVudVfC0NAOlBkT
         51lx2qpLgSIsoLXIy1/kF/oiwKYSasAFjWXOBrs0B+mcmEV5MAzWKoeZ3k5fuZ9KkNR/
         viGOp4du80CBcaNbQ80XSgyOEf5dCZfE6ewNlbpxycDM9RWMbfU9MLIFFANoQapFnBBm
         wKXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843671; x=1799448471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgbiyhDTs02n/t0rIh/huB6uO6Z4QFaota1ciQ1jwFw=;
        b=wqKlp2W9Y57lXggtNARmC1UElyyVR0kUZsqXDt5euzD8OmjFjxc36VJja5nZxa3md9
         yHhva6ZOjf+wMKAECXqBN5LrL1YsLq8hxwKZXYeiEJO6SeYvyUJjJL7WsV8ayu9gk8Uj
         eLP/eEJm6YH0zIJ/7iqYepKhk75VkytNkOvjR13WN/x9UuuiKO59F50pyXIQqSvaUoG+
         9EHJV1gWqEGm4IqTnqNs8krsKeESdsfWTMmyFKcwituHpN8+IC8qAqooeBK72UKqt4g8
         rOHVxd50AEVZ04ytyj4GQOat9/B5vUd3qnxYFIDWi5VvIU2NPBhdOVnJf2kHzBGPpd84
         ZEGA==
X-Gm-Message-State: AB4q+uEHE22hZkXuqI9+iGlv5Kw46FIyzn4t2Y2xJ2WA2aByi79ioIqt
	6UQ4XPiT3ZD0RuSqdMxnWTRQgbHyREN3grZfWboVWylK00/+9u1D6LtY3oL3//k2
X-Gm-Gg: AZFdTZf8Pn6RNXVnr+c2mwzMuAGFcjP1oBKld8NPm7K+dmXMhlYyGewhTxFcvkVbUfQ
	Pgp0jV+RyAftVDyTK3ZSW7mVaFWJrzDn0iUxOFV/88cwlGx6zdgJanHupcAe9YDn06aAuiMFn2H
	71x/tGojGfJSRV9/tMSEO+yZYjaTxdD4VUjIqQO1gccpM+BkYzeF5tXE5Gd6MxpEHeeGxFV5fUa
	BPTr9ypPFeF6TnPq+HKS9HNkGQlbE7i+Q/uPS+vYecF9qW3FJknyHd9n+ldfzu1bxZa3sj3Fr2d
	zoowK+VbS3w9PAITbmzkesREibN9t3VQ99TTFBW3LZiR2/etOU5eDm6a1FdbaK6mGs0FEx73FQg
	lLAoaTk6t0JTGb5Oz+0kE27zLkZP2nSnOGY/KwcdB2PhVkAO+P2bu67m6QfZZaxARM0E5e4ylCK
	QDnIsLi8Y+sTX7NxE2hqFDBNALdZ2eVcQting0PAct3x8OK2b3cjukdVNsiWodV3jXA19AqDL6E
	SsBaOkOn1yUdfzNf93ieYQ/CKH07d6l8CZEsEVqtJPAUuP0nRy83wtCGehxf4ZWKwG5LzWlruRP
	EJF5pK2aUdrrLMSDDAAd8ELC83mzvJ4FhR1QGPj3SVRiKYZK60mV2o4hPQwd60VtM2p4lEgIrC4
	qZFULnxHqlRIj4JxC7gyoFBZY7i6UpFNIWUY493EZ0vY=
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr50971242eec.4.1798843671029;
        Fri, 01 Jan 2027 14:47:51 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:50 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.12.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:24 -0800
Message-ID: <20270101224627.352445-2-macncheesetay@gmail.com>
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
[ Backport to 6.12.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.12.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.12.y needs the check without compression too: ksmbd_verify_smb_message()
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

Tested on 6.12.124 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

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
