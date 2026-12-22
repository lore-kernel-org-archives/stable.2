Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904786;
	b=4DQwaMJTChjLoraNUNeK54LzLl6vVKZddPw2LqFzDaEYJqS6liyBnT/U6HaOl2v2oukx
	 4chRWLS5lipUFvnmeG855JABw7mecsC++So7SIGy3+yHC7G/28mTp2nKw6ZG9kQS+2p4e
	 C3MG8d6HrHQRTjDlfp9LQqRR2CTdv+Xd/SwTTxPMpjFuWChJ9E7NvsvWmSpaOrGhpH0Ja
	 m2lNCvGnzFQLvz72W0c2lEUwwf0KXzTi2nSuTl+vRIRuDZiMG4iCZksrN2s/OuqZr8sto
	 Yo8ArZXH+mxQWB4HH42siijG+/dN4gW0TF0LcU2diSPGTyWio1httZn0b2Smpa0EGWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c14TB1RodaggU8eOa9+oP3+A5RdcK7FsWeGyZXHqWcY=;
	b=uM6mCBfHbJyTHzWlaQm7YQLft8g+8LwfADepRw9P99CRhi/mIetteWKHtsoNxuKKj7hZ
	 K+qbo8YsBPRoylqPID6yxOSNyv94MjCIOkRWrxoTpGfESZHbzOyApvtXXqfuoVB8Mo26x
	 8CbtEXYn6NCOj+Qdzbt94+F/5RI9IubAQwY1wHSMo6LrGcWwoCTm2Uct/cjsydvpubY4O
	 k7uOPjwuzaIbv6mCVRgIp5mdPz6by0RpfDyzIravznoiatMJkPgwauT9Aou8QbAWa9VpE
	 34YfvFf3Ro+4Nrtwggc4F9fg4/FPCQeXnU735YH08qAQ50XOSQ4Xobl2mrLlKRfPhzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTivFNey;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5C6606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTivFNey
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so231348a12.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904786; x=1798509586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c14TB1RodaggU8eOa9+oP3+A5RdcK7FsWeGyZXHqWcY=;
        b=lTivFNeygEH27dcZxAJeB2DwwQlV62JKHNKR+77D5n4n4VcJQjBviNf+e+1oPJwdJT
         qzJRNWV/5LhNQIYLDgAUqYAomfcFxDXa53Kwf08iEPg3BuxLudNMyw+QOhxll36NxNg2
         iCFZUakWtAXydRewDKhJeMeLS2oz9fnNyEkCvLLcD+Wa6Tv2OnD4Ij6Agp0GOrTf8iOl
         WFKgFA0lOb8rz+HAoRDZ64hvRKsSMuUBWmZQ5RqZm4EJuCWXZzyQCwOO3u8c/Szbrxoi
         H4OYGTpYHz9yq25azk4ssBEa0cTBKMAIZEE+gr++OFAYbHUgQqmI4YTr9D95FN4vi5FC
         MwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904786; x=1798509586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c14TB1RodaggU8eOa9+oP3+A5RdcK7FsWeGyZXHqWcY=;
        b=gE0LKlaJ+eY/Q+Amv0nGTAPfWfq8dUkyqVtnSBmgApYVEpvTsilUJHWHVf0ZzKuQHP
         3Y50wimEQd/uW8JFa8hCEKeHlWErSj3Kr6SX1LwmseYySlDB8VAkFSilQJ6vHK/2ggK+
         qrb/vutoV2nwNettAZL2eoZn40gT+2p2ypLqIR7cDv1D7DTeVim+cib3CTROPP+gsga9
         j2Bmd/T2XIuy4H3ZN1bePt1uera1rSfAvxiVpzZvTW3WDQ4xDUZ1aYQTDt73zABlxrEk
         4Uw1A8o+27oYKs7aewBpfrviIWqBR6yP2FoYNXPpLCpWnYbG1TQSYqNqE1o9H8BlU47e
         4QSA==
X-Forwarded-Encrypted: i=1; AL+hErEjmJ6TASY9TVq+ZeQPRuxJoqu4FY4fNSuxKFcLe+3Ylk0drNcAsIWOE+EPZ4l/bugzCVA5c+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuv1w+95thxONUwc7DVcqXlmPSvjpJzRpXACU/SpV/LdsKdpLk
	QbKQxXTyGnCS37Fga+mLgS3sa3oygdXxzQsfWbxTxTlwHFSQwPSPXTZqwGQlibJDSlo=
X-Gm-Gg: AZFdTZdgBfVEbFRSubFYHY+4sKjCP0mI2vLvq6xsZERVJCgtRu52yWAQwM0SD6G91i0
	TGn5Ox9BFS1sjoYK6UnKLwyMSzKwvdbVd9tGhg84GzArzijL1mNdNSKfxTAGiuF2MfZ/N90+U6S
	U/8huQd+bl9X2q5bwL02XmR3SNVQtv+UeLw6a1kEA2Fk2bFk6MXweQa/2CNYEGYcoaV47Xu3CF1
	Zh526U5xMc2VAs7dHWuEE6T4IHrwC4nRMe/AmPH8MtDReCYYw2UJU54omWtRFN8tr9kHLJyD67x
	L7g5bAnk/1AAovYIlPBjGu3wy9hFDhni9j5nLwP+h5uuoUofDuTKMaDizOCLcTL/Ff7H7twr9Kt
	M38UVxuoVfriYV2FfA6UYzEJtAAcXxdJ9iV7R4fQWS9ukxxyrBKU5JOrIUXMCivtIGLWmy2PFpt
	kZkyAKBlhvlTpWiMFbpm8dvw1QUmP7k79k82aIVgWv7H2J5n2WKnHQFvPaZH5Kiyj+hdW9BU6k9
	G5S+fm5eLG6Qt1W/PXPEJQ8P+Q8AkOWNMQH/NW1KcQcwCHvH2v2iTty20MkaCAVDODk68BpYgYU
	9MHQ2aVmu3R4KYpadzB4QDmwssPruuHcgHpwccnkwIyhTyMKoMuzXBm9fGAk9SXyA5G4ubIde8+
	LKU7e8qBh8fVDRDt7XgTkBKdzGibcj8PB/OC9BksbTIjyvExe+piVe5E=
X-Received: by 2002:a05:6a20:e293:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-430df6d0f3amr566294637.37.1797904785512;
        Mon, 21 Dec 2026 17:59:45 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm7205245a12.21.2026.12.21.17.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:45 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Tue, 22 Dec 2026 10:59:09 +0900
Message-ID: <20261222015909.1215-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222015909.1215-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222015909.1215-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to set
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

When posix_open is true, set_info_sec() applies the full 07777 mask
(including S_ISUID/S_ISGID/S_ISVTX) from NFS mode ACEs. This should
only be allowed when POSIX extensions are genuinely active.

Thread the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_sd_buffer() to set_info_sec(), so the 07777 mask
is used only when the client has negotiated POSIX extensions.

Tested on ksmbd-for-next at kernel.org
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..9a3f673200c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct smb_ntsd *pntsd;
@@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
-- 
2.53.0

