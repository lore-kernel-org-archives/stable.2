Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129606;
	b=WniNg1QuH0XheggfVZoHOSwPW/Np92gZCbFECGtNrYSaiwSRg9UUiSsW43atCt32da3Z
	 5coJFCefQVEifOej2crRbMSkRZmlwO2pYTdt+LdPPFk7VREaKGHdHqx1OxWf6ld+eNVgo
	 v47TmYSXZMgTI1sWIe11bbVX9bCV1sLRmqUXJoCUQSyFDfbxbZUwUrVuIn62BXJXdy9oH
	 xLQu0QdhoAV7FfIzdNbdwPenXEBRfpNEsegDxPNxBXKYOT/bVKFOE+8UYtUxlobAgNG6z
	 t5vWm6c9+wMqHOUqHzKVAFhMt0Ya4yVgyeBVXQMjyEjnI9q3TnnxzAcvUqssFbLVQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ne4RkN76aJtmPms0su0feI421lYXVNYlU/v8/V3Wl4c=;
	b=Er7LD9gdyUFXFRgSIXdKmuRrFbGLd81Be3ZNhBRtHDy63C60wSaivzSRbk4V5qaFXM5v
	 /sBz380oM2ZcfKmZO+VHFyFrd0fMqfI83H05yw/TG6KOePy5C9xynLN/1Z4QZ6aTROLz4
	 Doy9tmKrt8xer+A4WdgGVWTFBdYhsVGum+DSkjyDg2ic88LycX9ngVcvB+f502SXv8IMn
	 HtPdBtr8GDbNDISZMaDnrDGg8b+Dd5TnDXtWqLTXEkKJnnlAmYYEKhzsTrSrW9uB3ZgvG
	 7RS/opI5j2jGT/zlUJfB60uIy8K30GbHjyVbBUJljsaqJriKknv/g8avrHXoeY+ShGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjQOulb8;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66182606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66182606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjQOulb8
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55eaf398dd6so2862071cf.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129605; x=1797734405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ne4RkN76aJtmPms0su0feI421lYXVNYlU/v8/V3Wl4c=;
        b=gjQOulb8q74iMUy9Z0JVgTnDopSIs9R0mMd/6tfuETl5aRE5u2my6yOwp88AUfpEsS
         rRHcFgKiAQV3xZvVciuaxw1uACvtlMbO6fewEhg7DPfve7UYUN5+55I7VMbazcZLBWxY
         1qnZYG4n558/h0jUQOwi2/TxYffnb4c8bNCbL18TQV9AZVsJuXohQ+ugeXURzYCYA8eS
         L55z15rq+CptR0yZFwSmT9bIlb57gs5F5pcRC6dpgOylYpM1dVcDJU13oYvf2RRwsuee
         h5NqihfDFY3X1qfYT/Sob+BwncXtsTN0CdANxN4qnjGxjDbZnvd8KrpoEmXCHDwcvnkd
         Wtaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129605; x=1797734405;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ne4RkN76aJtmPms0su0feI421lYXVNYlU/v8/V3Wl4c=;
        b=xMA/srBaDq57TMRcJl3+rzqNNgZ6+EZhYgC6gQOoTPoiCV0dsSkuqi+AbeMUGMgSds
         7IHVlalOQJzaQ8+zg364p8ksReBuFeUDxzpfaDoeG8ZIB3f4UQxx+HQlncEQtly9IkZc
         a/gHCJUug5IXOkcZD3xnM5s3smGLOPiUrMo1S7RzTmYNTpe5JcmVLDS+ceSiBoMzhyce
         NLDgAj9VYreFMLvG8W0i0gNbH6n/51w1tbd2vzm7Q7RRxFyD4M0QRZOewHlF+ywZfGp1
         PHfJ+VT0GTzw+JJbjiiDaaQa/RzPF3JYJ7HxJYS5cLJ0krleZQAJ2C3fPF4ObHSdsgmS
         eVKQ==
X-Forwarded-Encrypted: i=1; AL+hErG2kFnYqkzxmWKd+s4YwCDRPJfJpvdHh77ophpJq34USYDbvrqlysCDjJXy6YItXi49CjxYPCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jgbf8l1/JJYJD1ESIpNjWMZD0R0zJBr0GBrXSXYdqrbkP4QIc
	ND3jfba9a4XIZN1Nvo06ObV4Q6lqFge1DWUPfgset2Nsc7Tuzhvgoxs5
X-Gm-Gg: AZFdTZcnuFL/SDWvk/nkbUp2OO2xeSF0zo3vWDmZhGyoFK3nixbgHZQuQp+hwyHmEAG
	r1CzLQCW+KfN1ROU1z5vAAqwJjYHxEjjgXAoOwb3rGmdzqVsQdna8DpFslANRGc8lybgeJpoHZz
	10b5JA+Ltez8N8Q6+60bc3U+pD+MpU94zmmGrHiZpE+4N2//XVpzxXTP6gJrjiPy0xl4OIb+4R6
	7FhGFu3rQvcmrsVPFTPDwZzBzJ6yL08WNhD2T8uiKjWLmaVzLU6TWC0ssdBm/fA2yXZWLQ6FJK+
	WbOAjV7t9+CC27HvFcf4MVrK5EPT82qnIVr9VVdrA33hdwgS5Cnq2+WpoYMb7FTsCSumq0DfGPZ
	5/syYPVg83F9BCDEsGd0ZuNGR00zzS6rHAlw2n40s37JHu0egW62h7r/Ks+3+hqHOYa1YMMNOui
	NSqm6L/yxIgUpLTK0EER+zetv7dh/ebPBDqI6h0JX539nw12Jlm66jiU5jTnNmbOGrzJph8BG9M
	aXYW5yopuDfpCWCUDK+wyAtKjg2x6NkJMDiG2uHDbLeHVWXt3Ack2NXRZIqfLbFyO9OsToUDz9+
	Gmd+wwtucMgPZ6mcd1HZ79l8YUvNrHTrE00=
X-Received: by 2002:ac8:1098:0:b0:55f:92e1:1920 with SMTP id d75a77b69052e-55f92e11baamr1078651cf.11.1797129605311;
        Sat, 12 Dec 2026 18:40:05 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2fd49a91sm4662781cf.13.2026.12.12.18.40.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 18:40:05 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH] smb: client: act on a pending mapping invalidation before caching on open
Date: Sat, 12 Dec 2026 21:26:40 -0500
Message-ID: <20261213022640.22ab5b4477977644@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When an open or reconnect refreshes attributes while the client holds no
read caching, cifs_revalidate_cache() only sets CIFS_INO_INVALID_MAPPING.
Nothing acts on it before read caching is granted: a reopen within
actimeo ran cifs_revalidate_mapping() in d_revalidate before the refresh,
cifs_atomic_open() of an uncached hard link skips d_revalidate even with
actimeo=0, and cifs_reopen_file() refreshes attributes before set_fid().
Reads then trust the stale page cache and netfs's old zero_point,
returning zeros for peer-appended data and writing them back on write.
Act on any pending invalidation in cifs_new_fileinfo() before granting
caching, and decline caching if that fails or is pending on reconnect.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested in arm64 QEMU VMs on cifs-next (a1cf2d52a8ec) against ksmbd with
two mounts (leases on/off, actimeo 0/1, reopen, hard-link atomic_open,
reconnect, and LOCKDEP): zero reads and data loss no longer reproduce.
A minimal reproducer is available privately to maintainers on request.

 fs/smb/client/file.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 2cc54cc15..36b12faf4 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1175,6 +1175,10 @@ struct cifsFileInfo *cifs_new_fileinfo(struct cifs_fid *fid, struct file *file,
 		oplock = 0;
 	}
 
+	/* Invalidate a stale mapping before read caching is granted. */
+	if (cifs_revalidate_mapping(inode))
+		oplock = 0;
+
 	cifs_down_write(&cinode->lock_sem);
 	list_add(&fdlocks->llist, &cinode->llist);
 	up_write(&cinode->lock_sem);
@@ -1945,6 +1949,10 @@ cifs_reopen_file(struct cifsFileInfo *cfile, bool can_flush, unsigned int flags)
 		oplock = 0;
 	}
 
+	/* Do not grant read caching while a mapping invalidation is pending. */
+	if (test_bit(CIFS_INO_INVALID_MAPPING, &cinode->flags))
+		oplock = 0;
+
 	scoped_guard(spinlock, &cinode->open_file_lock)
 		server->ops->set_fid(cfile, &cfile->fid, oplock);
 	if (oparms.reconnect)
-- 
2.53.0
