Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066306;
	b=x7cae6BumCICiHhGrDLMcddgtI7qp/srPzvL3OBBdaP2LXjZIdtjvyijSHO9SumupQqX
	 WuC0WWvSSKw477LNfnQpcki5QFIjxKftOzutt6VW35XT6kzk85FMPeGFJKQ7ViD7w7G8h
	 9CiD6WdLUloziOO3CWk9S4RubJwlYHC5B2r5EJgdwx/SIYYJkwm39SalftXL8SJc67BK8
	 TRqLfIBnRHrnAthRIa/Cmy1fTCGTPLBrvLRZkbO4rnGnX2PPESpOzwjIBewsk9r1v9Lpw
	 iNERX2q1AJkijV6t+gPvBXYHqw1OZRj00dGjcdUNhsvtLV8/us7V0hh1Jy612SFHAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
	b=kNLAFDMGbF794JpMxNf2bE2hYziskKyDCzuyWJNkrrhbjJ/b9AmxXkGf8mMgsndJA05B
	 Sw4tibIxu2EL4CSW8aBZ7x4otlMRjNl8B0HPwzb8SrywLUJus2bYMqcL2DrCEGjawhgG5
	 M308PLgxr/AvXCD25IA/MJiwTefOf2bTNo/WlBptysyk314POV/q5JL3ynGZn1K44ivjH
	 PZJ9LpVqYB/sG2pJpacF9uBmAQpINW1uP5s62DMRaqlAXbLBQbCrZ559+zns900WQdB35
	 6AY4x416b9suP0OLCYr144+rS8ja7vpcRyWDfmoTy3xXzzNINFVdmI0JPpIrH4J9FMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+3cIR5t;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D729606A685
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D729606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+3cIR5t
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56070770cafso18253031cf.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066305; x=1798671105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
        b=x+3cIR5tfvG4lWbDJje1NYIEz8RKQ6zBgrfRXdQNUmCSLrTtEWzASGfkarEEurWtV2
         6v+VrtI2yWUrtaH10xsXwOxSrG1h5V1stqADAreU2s5WJAZS3f1K0OP6HZCmCg9L88VQ
         YjrpmN5ewgcaZSz9yrOry55DaVdFmmRunzk/ASHsC/d/rJ41y4TEdUFMI1MoWp3YQdDW
         G1K8ckoFpUfDBQdOkQghdJ5RpAJppNrwJ1zQoVvOSICBMAFR6/50DcVnO260YBDpjjaW
         UpixAuxcz7XfZXNukR+Zi1s495gtM5k1TeHrI5+xG2Hvpzf49awuk5qZ94Rzu+uhy/WY
         1iBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066305; x=1798671105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
        b=2xLptm+16lI1Re3XpnMBwkgbYiQIdulpEH+OWv2TcjPLHkI4PvQPzhe4MSeE3F6Qu1
         O/6clSOmitemrXy90sqv9Ag1sagSxB46Bou3mAQ0TtPjnMLqCSLVS73hyj9g9EmqdZ/s
         FNDyVPDmQMN3AFqG6UnEo/DffyW6boznRh1pr2LQZQBaA7hz4qmqm0DKD5lmrNtCuOwX
         kDi+7o8ouMUal9ai+p2SHte4CoNEuJzDX7t+Rv/PaEkSSPk9EwzhIRaOPSoVJjtivbAh
         4dBue4bgc6fP5fMT1OxB+5bKzImgQxyzAFH+iev3XHHviRyRq8KE2PlToOwNf1cbqrTd
         IveA==
X-Forwarded-Encrypted: i=1; AL+hErG2YTwLgkm5If4tkrpxTj+Lrs3aabQeyfCoYspHWtAXM/SyKINFLTJIo23tR3VRi9+H+buSOwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtomO9g513MLUD8oA7kBNX4sjMjXt9Kn+kny/in3/tD8l9LLjv
	MJjaUTv8gpflN8M6GC7djkhecMq97kNs4dVBOPZq+FqRCGZK8/fYeIZe
X-Gm-Gg: AZFdTZfC3CzifQMQFnnbntTDSop/erHkKt+0kW7o+qLApjthu7rCtXKxHK4OjFxfiwH
	1JAxdLY1uo9A0RYgLmawu+v359tgNuntjfC+v6SSgX0Dj4mY2d2MTxQvyl/ewprMQSWIEeeLFFV
	70Di7Hzx0aNvLGW/HB4dQcIwRCtLbqVbSNsDam/Qc7apthJOTHIhGLPl3fSylsdCc9zeSgCm5Fb
	nQ5PpIX/oPZWfEcjJEsFDbdTKvu5e6Yv5x4I3GWog4f3P7ZY3UCUm14eAdkB9InwvItn8RY5BeM
	LEHJkvFlBb5uw2fQdRinHqVu349iFIHVXnKiplSvJqjmvbboMDyBsP+VT5n62vAqr/64XifxRsk
	lK1nU1BWo16aS9AQd+MUJlcMfL0udwlkmdJq5x+qPGbHY2mAT0OHjHl/rkxWVZjUBtpri6+UVY5
	+L15Galbn6CUKy2cIcHxYVEAvwiAls/lWFkSVYCIUTCTdTOjrWL4dgt49lUJMwSRLZzdkWnOGrU
	rVLpDo0oBmZKzWUtjL7gk8VldcveILJx8VETkBJbKgwnclkIwNNhn0PBVfKPz2GqtvfaE706Irx
	w10nzvj5D6Ajs/KBW5egMKPLfino0lSW2LiriBOLu9euTwIU9m2MKstLi+Cu4fDVaCRv7iWMJT8
	KnSyDrkoFmvvtjmr80cOYryyWups=
X-Received: by 2002:a05:622a:1649:b0:560:29f8:d8aa with SMTP id d75a77b69052e-5608f3d439dmr119967481cf.7.1798066305171;
        Wed, 23 Dec 2026 14:51:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm121565341cf.13.2026.12.23.14.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:44 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 08/10] minix: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:19 +0300
Message-ID: <20261223225121.304-9-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

minix_readdir() stores ctx->pos in unsigned long, so on 32-bit kernels
positions above 4 GiB are truncated; aligning a position near ULONG_MAX
up to the directory chunk size can also wrap to zero and restart the
directory.  Use loff_t for pos and derive the page index and offset from
the full 64-bit position.  Reject directory inodes whose i_size is not a
multiple of s_dirsize in the V1 and V2/V3 iget paths, and skip pages
with fewer than s_dirsize bytes remaining in minix_readdir(),
minix_find_entry() and minix_empty_dir(), and release the kmap with the
original mapped kaddr on the dir_emit stop path.

Check the 32-bit on-disk size with IS_ALIGNED() so 32-bit builds do
not emit a 64-bit division helper for the variable record size.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/minix/dir.c   | 32 +++++++++++++++++++++++++-------
 fs/minix/inode.c | 12 ++++++++++++
 2 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/minix/dir.c b/fs/minix/dir.c
index 2ca16f849d5a..ba0dd17ea8e7 100644
--- a/fs/minix/dir.c
+++ b/fs/minix/dir.c
@@ -87,7 +87,7 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 	struct minix_sb_info *sbi = minix_sb(sb);
 	unsigned chunk_size = sbi->s_dirsize;
 	unsigned long npages = dir_pages(inode);
-	unsigned long pos = ctx->pos;
+	loff_t pos = ctx->pos;
 	unsigned offset;
 	unsigned long n;
 
@@ -95,18 +95,24 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 	if (pos >= inode->i_size)
 		return 0;
 
-	offset = pos & ~PAGE_MASK;
-	n = pos >> PAGE_SHIFT;
+	offset = (unsigned int)(pos & ~PAGE_MASK);
+	n = (unsigned long)(pos >> PAGE_SHIFT);
 
 	for ( ; n < npages; n++, offset = 0) {
 		char *p, *kaddr, *limit;
 		struct folio *folio;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(inode, n, &folio);
 		if (IS_ERR(kaddr))
 			continue;
+		last_byte = minix_last_byte(inode, n);
+		if (last_byte < chunk_size) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
 		p = kaddr+offset;
-		limit = kaddr + minix_last_byte(inode, n) - chunk_size;
+		limit = kaddr + last_byte - chunk_size;
 		for ( ; p <= limit; p = minix_next_entry(p, sbi)) {
 			const char *name;
 			__u32 inumber;
@@ -123,7 +129,7 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 				unsigned l = strnlen(name, sbi->s_namelen);
 				if (!dir_emit(ctx, name, l,
 					      inumber, DT_UNKNOWN)) {
-					folio_release_kmap(folio, p);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -167,12 +173,18 @@ minix_dirent *minix_find_entry(struct dentry *dentry, struct folio **foliop)
 
 	for (n = 0; n < npages; n++) {
 		char *kaddr, *limit;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(dir, n, foliop);
 		if (IS_ERR(kaddr))
 			continue;
 
-		limit = kaddr + minix_last_byte(dir, n) - sbi->s_dirsize;
+		last_byte = minix_last_byte(dir, n);
+		if (last_byte < sbi->s_dirsize) {
+			folio_release_kmap(*foliop, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - sbi->s_dirsize;
 		for (p = kaddr; p <= limit; p = minix_next_entry(p, sbi)) {
 			if (sbi->s_version == MINIX_V3) {
 				minix3_dirent *de3 = (minix3_dirent *)p;
@@ -364,12 +376,18 @@ int minix_empty_dir(struct inode * inode)
 
 	for (i = 0; i < npages; i++) {
 		char *p, *limit;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(inode, i, &folio);
 		if (IS_ERR(kaddr))
 			continue;
 
-		limit = kaddr + minix_last_byte(inode, i) - sbi->s_dirsize;
+		last_byte = minix_last_byte(inode, i);
+		if (last_byte < sbi->s_dirsize) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - sbi->s_dirsize;
 		for (p = kaddr; p <= limit; p = minix_next_entry(p, sbi)) {
 			if (sbi->s_version == MINIX_V3) {
 				minix3_dirent *de3 = (minix3_dirent *)p;
diff --git a/fs/minix/inode.c b/fs/minix/inode.c
index 9fb938ec5868..c939102abb22 100644
--- a/fs/minix/inode.c
+++ b/fs/minix/inode.c
@@ -559,6 +559,12 @@ static struct inode *V1_minix_iget(struct inode *inode)
 	i_gid_write(inode, raw_inode->i_gid);
 	set_nlink(inode, raw_inode->i_nlinks);
 	inode->i_size = raw_inode->i_size;
+	if (S_ISDIR(inode->i_mode) &&
+	    !IS_ALIGNED((u32)inode->i_size, minix_sb(inode->i_sb)->s_dirsize)) {
+		brelse(bh);
+		iget_failed(inode);
+		return ERR_PTR(-EIO);
+	}
 	inode_set_mtime_to_ts(inode,
 			      inode_set_atime_to_ts(inode, inode_set_ctime(inode, raw_inode->i_time, 0)));
 	inode->i_blocks = 0;
@@ -597,6 +603,12 @@ static struct inode *V2_minix_iget(struct inode *inode)
 	i_gid_write(inode, raw_inode->i_gid);
 	set_nlink(inode, raw_inode->i_nlinks);
 	inode->i_size = raw_inode->i_size;
+	if (S_ISDIR(inode->i_mode) &&
+	    !IS_ALIGNED((u32)inode->i_size, minix_sb(inode->i_sb)->s_dirsize)) {
+		brelse(bh);
+		iget_failed(inode);
+		return ERR_PTR(-EIO);
+	}
 	inode_set_mtime(inode, raw_inode->i_mtime, 0);
 	inode_set_atime(inode, raw_inode->i_atime, 0);
 	inode_set_ctime(inode, raw_inode->i_ctime, 0);
-- 
2.43.0

