Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066293;
	b=R+JXhET4YyS8+0/IOJ47I+LqYcQDhEITbqurZ0a2mWx0auRMaTi0b1c4gTyM7EB3FSCi
	 URfTblUzRItxmMK+rQsiGie6rAw4eJLKji6EgbKYBDx+1RgC5GMf3sm13oPolyOE1BJ/J
	 qaTSNyPrFTCfAYtIZCTvJSY+OxKUurqWdunykEVX6X0qNRFSDnQpGzBHvP2Ad83PNNyqd
	 g98fW1/2IlbockviOZt4HqckOlbL2dRAQON2Y8Mc7tRQD8n2DSufym42zVKHiVmWIJhPo
	 ZihMVyAPNh9KcTBbha9etiwdmJmUAPxWT8n0pmQeiBmqYwIFWUY7Xq/sCun6VTBbTxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qVqtrJx4yS6N4q0q377Eam8dVXPtV7UwUjfaGm5ZvyI=;
	b=SkngcUl2CXdglBOoK9MdtPwlk1iySVyJyGBCiPdXzELoPBtb0Vr1TueveyiRhnCL+GPX
	 QErP5iajkWrws917jiovH2VVDk8l/BmSQRNeshqS8+kIdMuLJje0+tlzMsPCJbxQfyY7i
	 ZtdaA+Nh794x9qhoRNbgHCKYjHEzc5JH/xc6/xm/YeDIeRQ4IBAGCp9tNftR+xOMBiM/v
	 rou2gLrHvos5d0x+Ai5KxdKrJ8CAWLtl0/DUiiZR4vh13wUZixJasxAmnDL03clNFBSG3
	 g4MDzYWskzWkG9fPuUC5fW9w9CG+rmWebJnPrlq1Eb+pIK8rIZW2V32honJA3JeS9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRF5Xp9a;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24808606A68E
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24808606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRF5Xp9a
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56081eabcefso17424241cf.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066292; x=1798671092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVqtrJx4yS6N4q0q377Eam8dVXPtV7UwUjfaGm5ZvyI=;
        b=LRF5Xp9aUF7kTkiswLKrcuj0bDOZIaUoX18Uk+zinaEaDUco7DwKw72BWDWGP9YST1
         2sqs5hYEK7lLH5TogcnCTguSOt7hjczxkp/IltlNSSz6RqemEKx5/AmUrgnMI5Vvwm+w
         0ugMa9ibY1HrdDYAiraT48DIfoDiAllVP5cIcw68fEvCjM0iK8INqutBqX66PNcZmPUA
         iVrtk802xJfDuAhd9EM2RdKnR7zPmF/1CswIG1hc4Bur7PRNrEmXcqfGL89PHVOcZ6vo
         o5HMKxbC7GDctpcf5GlovB0Zxzb08WZjbJLqDcHUwfbNby5cFW33iEYU9RwmybPyChda
         GYyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066292; x=1798671092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qVqtrJx4yS6N4q0q377Eam8dVXPtV7UwUjfaGm5ZvyI=;
        b=lo9dslLCbX2ltftPADHF6u5aPy+T/Wt/q3ivzIckN7QVXG1FqLDE+cgqm/mqbHDvfs
         OOuW6XIDGPH7uSHGK4A/JjjQy2qH8+lJ5lnTdJmWbrI9vC4NWJbWHl4Q20RdOHSznlqV
         yFe5iG3iA0sda/9MiUnxPbVrPFoWMmhFnf4rpU4YI+x3eH1twStNJYmj5vWIrXXvQx47
         9IKLoqgSlDR4I+WQadEo8tf8uXVgpF9MuO0l1FnnrH9TA2MuBUDTAImJbsGZ1a4OQAvc
         Huka61jFzoegtfa33Yf8nbkwKASxsfXQz66t1aJwnpbePnLvMbbwZaLJadn7nKRicMnW
         hClg==
X-Forwarded-Encrypted: i=1; AL+hErHOVIsdPydcKrDp7/dhdEgTCkMd6q2UeJQFO83uI6bxyeLdGligjAb+qqzDc0A70XLV/gp4MdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqmBlbq6T/IY80SrOJljCecWPI+qYR6ty436rZRUqlkNvmhO6A
	wCQu1U5xte12EyQE943u9wIR8WwO7F4nO2Cevc3A8EujHze89z4quv0l00RNM1Pd4fo=
X-Gm-Gg: AZFdTZd9NN47BX1f7la0TW6KoFD9+RSheDEkborPrHFFa0KrPhhjst6Ws7l+55xnBrh
	66iFjULqG/tRuw9Bmhjjavzj9kRZuFQxvl4RxCmZUOCjxrJpEhjucT130HsdCV91bYrVbSun2Ac
	5aeF+06OO8mQrV0OWJ6DwDzjSMrTWd/288P0lFIqgrctECF9BVJdJhdiiEl0hoFw+B2dssVEARS
	bhd++KZUHwx37EFha7zvMmMtGIQaw4qx8aOrcGeL+UXZylCsFvjBkxSDvsOI8BXwZPxSkPUJMGC
	awEcz1gFrsHLxIkUmBs4HXjjQJ+M8RWEMPG7gggLGzic+LBKeyuA7O/nV2Ts3Pl/jbWaMETw9fD
	wpxyRe+SU48oGm2YzAHbKMRtUajps0hHSeprKvA4PEYikVW+CEv8HpMVM3TERIFMLpBXQ448/rn
	6/XShykBXdcOK4pxtLboReKjizYmeNda3vs5tMTjx+w/uk0z+SYWxVe2oCxPHsTImZgjnNoBQnN
	tJuF0G8u8PlRrqCo81b4wwmSGaIvOY0p+RiynKWEGNsOK/CSKmci56nf+5b2Ymbx6gZ71opvyWx
	H/ga5Qss3N5yZsxesfJl8/ifPw3c9DD4/2kT0pSp2lt6P9aKXjs5bowdr9cXPDd0t2g6Wyg2B4T
	yvQeIHikVURQ6cQ6ERGhXSym1cg==
X-Received: by 2002:a05:622a:14ce:b0:560:3107:4178 with SMTP id d75a77b69052e-5608f3d48a3mr124478221cf.4.1798066292025;
        Wed, 23 Dec 2026 14:51:32 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247eb077bdsm110611296d6.18.2026.12.23.14.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:31 -0800 (PST)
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
Subject: [PATCH v2 03/10] nilfs2: fix 32-bit truncation of directory page offset
Date: Thu, 24 Dec 2026 01:51:14 +0300
Message-ID: <20261223225121.304-4-ndokutovich@gmail.com>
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

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Compute the last-byte offset in u64 from one i_size_read() snapshot,
returning zero for a page at or past EOF; the ext2 fix later in this
series adds the same check.  Use i_size_read() in nilfs_check_folio()
and skip pages whose last_byte is smaller than the minimum entry size in
nilfs_readdir(), nilfs_find_entry() and nilfs_empty_dir(), releasing the
kmap with the original mapped address.  Use i_size_write() when
nilfs_rmdir() clears the directory size so the lockless exportfs lookup
path sees a consistent value.  Reject directory sizes that are negative
or exceed s_maxbytes in nilfs_read_inode_common().  On a failed page
read in nilfs_readdir(), advance ctx->pos to the next page or clamp it
to i_size on the final page so ctx->pos cannot wrap in loff_t.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + (loff_t)offs with %lld instead.  The
Eend diagnostic also read p->inode at an offset that can be fewer than
sizeof(p->inode) bytes before the folio end, crossing the folio boundary
when a malformed entry stops near the page end; print only the offset
there, as UFS does.

Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c   | 78 +++++++++++++++++++++++++++++++----------------
 fs/nilfs2/inode.c |  3 ++
 fs/nilfs2/namei.c |  2 +-
 3 files changed, 56 insertions(+), 27 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..30e2ffc13a33 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -71,9 +71,13 @@ static inline unsigned int nilfs_chunk_size(struct inode *inode)
  */
 static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	u64 last_byte = inode->i_size;
+	loff_t size = i_size_read(inode);
+	u64 last_byte;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	if (size <= 0 ||
+	    page_nr >= ((u64)size + PAGE_SIZE - 1) >> PAGE_SHIFT)
+		return 0;
+	last_byte = (u64)size - ((u64)page_nr << PAGE_SHIFT);
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -116,9 +120,13 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	size_t limit = folio_size(folio);
 	struct nilfs_dir_entry *p;
 	char *error;
+	loff_t i_size = i_size_read(dir);
 
-	if (dir->i_size < folio_pos(folio) + limit) {
-		limit = dir->i_size - folio_pos(folio);
+	if (i_size < folio_pos(folio) + limit) {
+		if (i_size <= folio_pos(folio))
+			limit = 0;
+		else
+			limit = i_size - folio_pos(folio);
 		if (limit & (chunk_size - 1))
 			goto Ebadsize;
 		if (!limit)
@@ -169,16 +177,14 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%lld, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + (loff_t)offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
-	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
-		    le64_to_cpu(p->inode));
+		    "entry in directory #%llu spans the page boundary offset=%lld",
+		    dir->i_ino, folio_pos(folio) + (loff_t)offs);
 fail:
 	return false;
 }
@@ -256,18 +262,22 @@ static int nilfs_readdir(struct file *file, struct dir_context *ctx)
 	unsigned long n = pos >> PAGE_SHIFT;
 	unsigned long npages = dir_pages(inode);
 
-	if (pos > inode->i_size - NILFS_DIR_REC_LEN(1))
+	if (pos > i_size_read(inode) - NILFS_DIR_REC_LEN(1))
 		return 0;
 
 	for ( ; n < npages; n++, offset = 0) {
 		char *kaddr, *limit;
 		struct nilfs_dir_entry *de;
 		struct folio *folio;
+		unsigned int last_byte;
 
 		kaddr = nilfs_get_folio(inode, n, &folio);
 		if (IS_ERR(kaddr)) {
 			nilfs_error(sb, "bad page in #%llu", inode->i_ino);
-			ctx->pos += PAGE_SIZE - offset;
+			if (n + 1 < npages)
+				ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
+			else
+				ctx->pos = i_size_read(inode);
 			return -EIO;
 		}
 		/*
@@ -289,8 +299,12 @@ static int nilfs_readdir(struct file *file, struct dir_context *ctx)
 			ctx->pos = ((loff_t)n << PAGE_SHIFT) + offset;
 		}
 		de = (struct nilfs_dir_entry *)(kaddr + offset);
-		limit = kaddr + nilfs_last_byte(inode, n) -
-			NILFS_DIR_REC_LEN(1);
+		last_byte = nilfs_last_byte(inode, n);
+		if (last_byte < NILFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - NILFS_DIR_REC_LEN(1);
 		for ( ; (char *)de <= limit; de = nilfs_next_entry(de)) {
 			if (de->rec_len == 0) {
 				nilfs_error(sb, "zero-length directory entry");
@@ -345,22 +359,27 @@ struct nilfs_dir_entry *nilfs_find_entry(struct inode *dir,
 	n = start;
 	do {
 		char *kaddr = nilfs_get_folio(dir, n, foliop);
+		char *limit;
+		unsigned int last_byte;
 
 		if (IS_ERR(kaddr))
 			return ERR_CAST(kaddr);
 
 		de = (struct nilfs_dir_entry *)kaddr;
-		kaddr += nilfs_last_byte(dir, n) - reclen;
-		while ((char *)de <= kaddr) {
-			if (de->rec_len == 0) {
-				nilfs_error(dir->i_sb,
-					    "zero-length directory entry");
-				folio_release_kmap(*foliop, kaddr);
-				goto out;
+		last_byte = nilfs_last_byte(dir, n);
+		if (last_byte >= reclen) {
+			limit = kaddr + last_byte - reclen;
+			while ((char *)de <= limit) {
+				if (de->rec_len == 0) {
+					nilfs_error(dir->i_sb,
+						    "zero-length directory entry");
+					folio_release_kmap(*foliop, kaddr);
+					goto out;
+				}
+				if (nilfs_match(namelen, name, de))
+					goto found;
+				de = nilfs_next_entry(de);
 			}
-			if (nilfs_match(namelen, name, de))
-				goto found;
-			de = nilfs_next_entry(de);
 		}
 		folio_release_kmap(*foliop, kaddr);
 
@@ -647,15 +666,22 @@ int nilfs_empty_dir(struct inode *inode)
 
 	for (i = 0; i < npages; i++) {
 		struct nilfs_dir_entry *de;
+		char *limit;
+		unsigned int last_byte;
 
 		kaddr = nilfs_get_folio(inode, i, &folio);
 		if (IS_ERR(kaddr))
 			return 0;
 
 		de = (struct nilfs_dir_entry *)kaddr;
-		kaddr += nilfs_last_byte(inode, i) - NILFS_DIR_REC_LEN(1);
+		last_byte = nilfs_last_byte(inode, i);
+		if (last_byte < NILFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - NILFS_DIR_REC_LEN(1);
 
-		while ((char *)de <= kaddr) {
+		while ((char *)de <= limit) {
 			if (de->rec_len == 0) {
 				nilfs_error(inode->i_sb,
 					    "zero-length directory entry (kaddr=%p, de=%p)",
diff --git a/fs/nilfs2/inode.c b/fs/nilfs2/inode.c
index 2fc3adac4955..2c9dd4503485 100644
--- a/fs/nilfs2/inode.c
+++ b/fs/nilfs2/inode.c
@@ -395,6 +395,9 @@ int nilfs_read_inode_common(struct inode *inode,
 	i_gid_write(inode, le32_to_cpu(raw_inode->i_gid));
 	set_nlink(inode, le16_to_cpu(raw_inode->i_links_count));
 	inode->i_size = le64_to_cpu(raw_inode->i_size);
+	if (S_ISDIR(inode->i_mode) &&
+	    (inode->i_size < 0 || inode->i_size > inode->i_sb->s_maxbytes))
+		return -EIO;
 	if (nilfs->ns_feature_compat_ro & NILFS_FEATURE_COMPAT_RO_ATIME)
 		inode_set_atime(inode, le64_to_cpu(raw_inode->i_atime),
 				le32_to_cpu(raw_inode->i_atime_nsec));
diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
index 4a65f37533c9..5190111f7a85 100644
--- a/fs/nilfs2/namei.c
+++ b/fs/nilfs2/namei.c
@@ -349,7 +349,7 @@ static int nilfs_rmdir(struct inode *dir, struct dentry *dentry)
 
 		err = nilfs_do_unlink(dir, dentry);
 		if (!err) {
-			inode->i_size = 0;
+			i_size_write(inode, 0);
 			clear_nlink(inode);
 			nilfs_mark_inode_dirty(inode);
 			drop_nlink(dir);
-- 
2.43.0

