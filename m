Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401550;
	b=AZNEhIwZVMRgybCZqV6IT2McxIKbqvCp1KSufohxUbsVFCGTwIEdrORLiMkS+0zNBVTo
	 gIH5G9INjnTJiKOQ9VAZ+MsWlkB9X+3WuxWa3RWCghHwYGcbzE87AKuxNazwJ7kxoNJOF
	 a9mlAFzNrYybI1b5xK0TSFUFIbK5OVpvcJj1Tf4mfqycLVyJdrspdJrhCC7ltxm4qonG0
	 w+0sjiyZZNaLOSm6PRt/wdMzpDNTGQFpWcOWHwX2zUdi/J+OJap49Yv6NFOX2Wm8I+P6b
	 VBUxdZlQdE+ow+6s9asA0wk+wXFx8j4rbNNB6hwCAXsUw7CmihXdknZSVcm3n+OIwsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wlq90X+17DcbByRBw5qUrzu3Gtz1iv99kx2EGknqVB4=;
	b=ICsTJGFtNilhKW5neH9OdBccxyo/pxV61/QydLeAE7zVCrpw2L+6s08MKinAxWSe4n5C
	 7nSAbhS7d6EygtO4rnBF7c88XrODuBkIevuyedfEQh0FfpSIlnOUYTlsVMmJZHFgoNgyW
	 HSO7ioMgCZyWUbkwJ6onasLY4KfH6t9dNoujGAe/8/JcZzBCgTZiclXu+q5/XlsIiAqgt
	 W/oc8WubnkmcxVGwTCMBZy/kxZ3yzWnkVlWAcoFEDYwMzf7pKqG4oSDr3ZH7umLtOEAXU
	 9bhy9+QdxME38kZbvqF3+Old3lQ5vkIQQ8j3DpUeTrbisSQXYxlOxcmBp3ZschKESLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPLLVnFp;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9092E606A32C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9092E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPLLVnFp
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fd7f75ff2so16992401cf.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401549; x=1798006349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlq90X+17DcbByRBw5qUrzu3Gtz1iv99kx2EGknqVB4=;
        b=IPLLVnFpbPjplxXL61HPphk1K7ZuKIeFZ6iVoHwJyikxRpFL1yRLclvwy9ktTFlBOv
         dPVkXeAhtLmDDsisTNRgYxkENokq/5oJV0rq/smi3IjNmOg4Yp4kWsiH/kDqMDMVKF8x
         z/PXoS6mdBuTTlBkQtJo6O/GNDa9C1qOLcgeVbicgmPMtOypeMxCDAl9VlDJz2KNK9H/
         L4NxRpkSBIjg6Vz5O19NYj9KrF/ckvinoXMYELfqkUjCRaM9QdEgFuxrfT95cH6lmclh
         uxZXwwyDU5Fp6V5hRcdTAA5vVgz8Yik06oA2Qoc26z88oQ9WR61B9mWGm4/GbNlhvlmb
         vXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401549; x=1798006349;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlq90X+17DcbByRBw5qUrzu3Gtz1iv99kx2EGknqVB4=;
        b=zmZPZfp4CJA4fbe3gHc4Bg4emGGJ79H99XpNWG90ZwjiSK+Q4qjYntwTNOfTo/4Dpy
         m/Heevv++9zJcGDILxJMeUfEhb5jO2V18M4pQDaGeKmAeLt69ta8r6MxgRvsmxGWjDN9
         Lo+XxQL++B45Md5hsMDwtwuELxXGc+82Jj6mY7bx8nW2nR7WuVcmfO11Dn0UuxqW/TWP
         1BcR6rWSYbN1f5bVlvVJSZjADKvxurNmOxTfqHd1fIM+Y5XcOa8L3KHpUBGI7ymQ2Y8t
         NNDEDm2EItz4yLtZZBex0iDJE7Qbpq49pvQ4uoJKVBVf2aktD6VqgAxgKI3hPdpDX8Ir
         o4/Q==
X-Forwarded-Encrypted: i=1; AL+hErE5yruVczRMuE1og0cppSxD6eszb40T9IzsYQ+evz5jHMYyovOJ8Kol93LxM4NS02SD9qFXlyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHl7bVbEb/cQFK3SzM8cZMBCA8eOxiUsuTiAS1aJ779TaNwEPr
	t7IbKHTc2mkMABSjxhbSGDX2CigZ+VA3hLoM5YrpJIt+OyhlxIY5Klgf
X-Gm-Gg: AZFdTZcyY1JrLvMH2GGmbizYEZTljBhkTs2RgIycnGL3dQ7iXkxBUbpAfWs+EV8dFOC
	1vpcM9Mll4cOxIGSGL8ryyIYueEO8AhR7gkd6kNOwNbiBBuX1cRvf7yv5jiFoEFZQrMhBWfsCfF
	lMOhHhjmSSneyTySPGR6LNHS36dvrkq1OomPpMRT0M4N9CVtgtX8Hk8g1AlYzzfAqXMnQDlbCqL
	3JZm/tMlYvBEGob1yTsdNmKL/dwXnfZLC/S0bvogZ5h14+q7IsSqRw65jn/zxBJF5MYtULSLf+n
	AgWQA3ZFt+OIWo4LPyaXuhq3Gjt85of8Cn+7+nby647lLVD+8NVM2fwibXt9nNMq6laqunAlRmW
	Bt6OLOvETlYEM/XqVKq4sFb6I4RN2iErCOdQhabYwBENHF5yQbcik9HRnPTYGPYmeSvmFkwcotU
	EOquALR8/kZq+hdpxLk7UIfEuITgTYBPbbuwk8Rv55IYp94WRNDW/9rObCJZazLX8AZIzeQunUM
	I/B8idzD9nDstw7DXz9NF4EW0Ed9GuMLrfNn4mTvh69NudkvSJbt0oCQuZjzT82305ZvsEe40Rq
	Ibkp4ggDuVaMu4WtKugU6vsjx3SYl7E63UmtR9xbFQtk00GIM1eAQPit
X-Received: by 2002:a05:622a:5a18:b0:535:9686:b9e9 with SMTP id d75a77b69052e-5603fd763bamr18207681cf.11.1797401549479;
        Tue, 15 Dec 2026 22:12:29 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-5603e09dd98sm12333361cf.10.2026.12.15.22.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:12:29 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v4 1/3] smb: client: flush dirty pages on writable handle release
Date: Wed, 16 Dec 2026 01:10:41 -0500
Message-ID: <20261216061041.1316dd57245463b3@gmail.com>
In-Reply-To: <20261216061041.be6eb077c79257af@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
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

Dirty MAP_SHARED pages can be silently lost on munmap, process exit or
unmount when the writable file descriptor was closed earlier, because
later writeback finds no writable handle and fails with -EBADF. Start
writeback with filemap_flush() in cifs_close() while the writable handle
is still open and the mapping has dirty pages. Each submitted request
pins a writable handle in cifs_begin_writeback() until completion, so
cifs_close() does not wait for it. Using WB_SYNC_NONE avoids waiting on
writeback already in flight, with the known limit that dirty pages can
still be lost when another writeback holds the inode writeback lock or a
folio is already under writeback.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.10.x: 1d1981b7910c: smb: client: fail writeback sends and reopens fast when the server is gone
Cc: stable@vger.kernel.org # 6.10.x
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/file.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 2cc54cc15..3c35f2f97 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1990,6 +1990,14 @@ int cifs_close(struct inode *inode, struct file *file)
 	struct cifs_deferred_close *dclose;
 	struct cifs_tcon *tcon;
 
+	/*
+	 * Start best-effort writeback while a writable handle is still open;
+	 * each submitted request pins its own handle until completion.
+	 */
+	if (file->private_data && (file->f_mode & FMODE_WRITE) &&
+	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
+		filemap_flush(inode->i_mapping);
+
 	cifs_fscache_unuse_inode_cookie(inode, file->f_mode & FMODE_WRITE);
 
 	if (file->private_data != NULL) {
-- 
2.53.0
