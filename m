Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456469;
	b=WADlWe9hvJbLNwsTyUYXG18MJB5OZXCuPqoQb8C3p2y84LqqIp2oyQO7Y1Qbu99smtnw
	 IzdJpTgojyE1mqcR5uausyzb8Ub7xjUiEE4I++dqXilegtUOf1hoR08ozONWxf9poWzu2
	 YY1lKdrg7P1kKlZ9cYJbukyBrQMnQ6NOMZ/Z47aObiZ+4/FdxYEzzz5Ek6smiy6uzxQQK
	 cY+3irCBHZYFWRu9d8x88txMppxYT/dOQ2qLL5H+lfHA1JlKxe9u+Ik7QBSWgWh6rqaES
	 pOXcoUr3Krs1afY61hjHkbYs0j3RcHhd9IqFPyGV+a/QSaDVZn5+Tnqt081uKstn8aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456469;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2CAngB7N4fHHsNbwGoKOlT1ZJRh+uCd0U4YDLDcj4hE=;
	b=KofT04vEY/+tAQeY+ujel3Hk3IqiWdphIRnpflHtgDIz+nGbwRmHFdj17Plbl9ClqCux
	 lVpPnJmN59cbUFQkRUwWYgbwSe3E8m8pXbnjNLPGqYW8/hMV6QAXEQxmKP0XLHttbMad3
	 cJP28r5xnHu6CEDgBwODosBPSaSGBnPkgLW+SVBazjpIjFWWlfS4YKCBmJYQairyf8mG8
	 t++2SpIPpkEadTykO5gCEigpETBfXXWDaum2c4hQEXR2KvmoKXP92WWsBgb3DCZ6fxfqz
	 GuVZvR4ZU5mWEo/Y5fvfOf/dUwS1E/aOPhTmmUgvTY+AbsW7ZA3JUs+L/3q7uhDlfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IP875w52;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72EF606A31F;
	Mon, 28 Dec 2026 11:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IP875w52
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798456460; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=2CAngB7N4fHHsNbwGoKOlT1ZJRh+uCd0U4YDLDcj4hE=;
	b=IP875w52dSNAQ1OxPdSAUCJPv1R44SH/pZrcw98auIzOWKoefGFbGMG80hCtWNzYJM3lEmbHOQQOv58L9al9SpAYe9jPqf5PR8htCvYixGPwUr880bM85lJ0Cr5SAOyCgF+yNAGE/LlXwQsYcMYlpC/8gEywoE1CVb1sXIm/n5A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XIur0oT_1798456458;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XIur0oT_1798456458 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 19:14:19 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Yifan Deng <cucdylandeng@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: fix inline xattr space accounting for fast symlinks
Date: Mon, 28 Dec 2026 19:14:12 +0800
Message-Id: <20261228111412.3681598-1-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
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

A fast symlink stores its target in id2.i_symlink, which is the same
inline area that inline xattrs use, and it stores the terminating NUL as
well.  The target therefore occupies i_size + 1 bytes, but
ocfs2_xattr_has_space_inline() computes the free space as
ocfs2_fast_symlink_chars() - i_size, one byte too many.

With 4096-byte blocks and the default 256-byte s_xattr_inline_size,
ocfs2_fast_symlink_chars() is 3904 and the inline xattr header starts at
dinode offset 3840.  For a 3648-byte target ocfs2_symlink() copies 3649
bytes, so the NUL lands exactly on 3840, yet the free space is computed
as 256 and inline xattrs are still allowed.  ocfs2_xattr_ibody_init()
shrinks nothing for a fast symlink, so writing the first entry sets
xh_count, whose low byte overwrites the NUL.  After a remount
ocfs2_dinode_has_unterminated_fast_symlink() then rejects the inode:

  strnlen((char *)di->id2.i_symlink, i_size + 1) != i_size

For longer targets the free space does drop below s_xattr_inline_size,
but ocfs2_calc_security_init() never learns the target length: it
predicts inline space from the parent directory's blocksize and the
xattr entry sizes alone.  So it reserves no external xattr block, while
ocfs2_xattr_ibody_init() returns -ENOSPC and __ocfs2_xattr_set_handle()
falls back to creating one with the allocation context that was never
reserved:

  kernel BUG at fs/ocfs2/suballoc.c:2213!
  BUG_ON(!ac)
  ocfs2_claim_metadata
  ocfs2_create_xattr_block
  ocfs2_xattr_block_set
  __ocfs2_xattr_set_handle
  ocfs2_xattr_set_handle
  ocfs2_init_security_set
  ocfs2_symlink

Both need an actively labeling LSM (Smack or SELinux).  The NUL is
overwritten at a target length of exactly ocfs2_fast_symlink_chars() -
s_xattr_inline_size, and the BUG_ON triggers from one byte above that up
to ocfs2_fast_symlink_chars() - 1.  With 4096-byte blocks and the default
256-byte inline size those are 3648 and 3649..3903 respectively.
512-byte blocks already reserve the block unconditionally, and a slow
symlink uses an extent list which leaves plenty of inline space, so
neither is affected.

Count the NUL in ocfs2_xattr_has_space_inline(), and pass the target
length that will become i_size into ocfs2_calc_security_init() so that it
reserves using the same expression.  Reserving the metadata block alone
would not be enough, because the set path would still prefer the inline
area and overwrite the NUL.  The reservation takes the existing branch,
so the block and OCFS2_XATTR_BLOCK_CREATE_CREDITS are reserved together
and the fallback no longer runs with a NULL context or on an unextended
handle.  ocfs2_symlink() already frees xattr_ac on both the success and
error paths.

The runtime setxattr path does not have the reservation problem because
ocfs2_calc_xattr_set_need() conservatively reserves a metadata block
whenever the inode has no xattr block yet, and ocfs2_calc_xattr_init()
likewise forces an external block for a new inline-data directory.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/ocfs2-devel/20261226064408.564922-1-cucdylandeng@gmail.com/
Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Fixes: 534eadddc1de ("ocfs2: add ocfs2_init_security in during file create")
Cc: <stable@vger.kernel.org>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/namei.c |  3 ++-
 fs/ocfs2/xattr.c | 32 +++++++++++++++++++++++++++++---
 fs/ocfs2/xattr.h |  3 ++-
 3 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/fs/ocfs2/namei.c b/fs/ocfs2/namei.c
index f3ec348eb709..d6f324c79ee6 100644
--- a/fs/ocfs2/namei.c
+++ b/fs/ocfs2/namei.c
@@ -1917,7 +1917,8 @@ static int ocfs2_symlink(const struct mnt_idmap *idmap,
 
 	/* calculate meta data/clusters for setting security xattr */
 	if (si.enable) {
-		status = ocfs2_calc_security_init(dir, &si, &want_clusters,
+		status = ocfs2_calc_security_init(dir, &si, l - 1,
+						  &want_clusters,
 						  &xattr_credits, &xattr_ac);
 		if (status < 0) {
 			mlog_errno(status);
diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 6019744df719..92e7b2779f26 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -683,6 +683,7 @@ static int ocfs2_xe_entry_usage(struct ocfs2_xattr_entry *xe)
 
 int ocfs2_calc_security_init(struct inode *dir,
 			     struct ocfs2_security_xattr_info *si,
+			     unsigned int symlink_len,
 			     int *want_clusters,
 			     int *xattr_credits,
 			     struct ocfs2_alloc_context **xattr_ac)
@@ -691,19 +692,39 @@ int ocfs2_calc_security_init(struct inode *dir,
 	int ret = 0;
 	struct ocfs2_super *osb = OCFS2_SB(dir->i_sb);
 	int s_size = 0;
+	unsigned int fast_chars = ocfs2_fast_symlink_chars(dir->i_sb);
+	bool want_meta;
 
 	for (i = 0; i < si->count; i++)
 		s_size += ocfs2_xattr_entry_real_size(
 				strlen(si->xattrs[i].name),
 				si->xattrs[i].value_len);
 
+	want_meta = dir->i_sb->s_blocksize == OCFS2_MIN_BLOCKSIZE ||
+		    s_size > OCFS2_XATTR_FREE_IN_IBODY;
+
+	/*
+	 * A fast symlink keeps its target, including the terminating NUL, in
+	 * the same inline area that inline xattrs use, so a long target leaves
+	 * less than s_xattr_inline_size bytes free there.
+	 * ocfs2_xattr_has_space_inline() then refuses the inline area and the
+	 * security xattr has to go into an external block, which the set path
+	 * cannot create without a context reserved here.  symlink_len is the
+	 * target length that will become i_size, and the free space computed
+	 * below must match ocfs2_xattr_has_space_inline() exactly, NUL
+	 * included.  A slow symlink uses an extent list instead and has plenty
+	 * of inline space left.
+	 */
+	if (symlink_len < fast_chars &&
+	    fast_chars - symlink_len - 1 < osb->s_xattr_inline_size)
+		want_meta = true;
+
 	/*
 	 * The max space of security xattr taken inline is
 	 * 256(name) + 80(value) + 16(entry) = 352 bytes,
 	 * So reserve one metadata block for it is ok.
 	 */
-	if (dir->i_sb->s_blocksize == OCFS2_MIN_BLOCKSIZE ||
-	    s_size > OCFS2_XATTR_FREE_IN_IBODY) {
+	if (want_meta) {
 		ret = ocfs2_reserve_new_metadata_blocks(osb, 1, xattr_ac);
 		if (ret) {
 			mlog_errno(ret);
@@ -3036,8 +3057,13 @@ static int ocfs2_xattr_has_space_inline(struct inode *inode,
 		struct ocfs2_inline_data *idata = &di->id2.i_data;
 		free = le16_to_cpu(idata->id_count) - le64_to_cpu(di->i_size);
 	} else if (ocfs2_inode_is_fast_symlink(inode)) {
+		/*
+		 * The target is stored with its terminating NUL, so it takes
+		 * i_size + 1 bytes.  Counting only i_size would let the inline
+		 * xattr header start on the NUL and overwrite it.
+		 */
 		free = ocfs2_fast_symlink_chars(inode->i_sb) -
-			le64_to_cpu(di->i_size);
+			le64_to_cpu(di->i_size) - 1;
 	} else {
 		struct ocfs2_extent_list *el = &di->id2.i_list;
 		free = (le16_to_cpu(el->l_count) -
diff --git a/fs/ocfs2/xattr.h b/fs/ocfs2/xattr.h
index 1dd08f979e3c..63751cd20a0f 100644
--- a/fs/ocfs2/xattr.h
+++ b/fs/ocfs2/xattr.h
@@ -62,7 +62,8 @@ int ocfs2_init_security_set(handle_t *, struct inode *,
 			    struct ocfs2_alloc_context *);
 int ocfs2_calc_security_init(struct inode *,
 			     struct ocfs2_security_xattr_info *,
-			     int *, int *, struct ocfs2_alloc_context **);
+			     unsigned int, int *, int *,
+			     struct ocfs2_alloc_context **);
 
 struct ocfs2_acl_state;
 void ocfs2_calc_xattr_init(struct inode *dir, umode_t mode,
-- 
2.39.3

