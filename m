Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531575;
	b=BGVKugOGRZ5/CyPj+5SU3mY9piE2gNDcp0odKp/O/KnA/F05o8lvTNikoydKBvVPfnCv
	 YYQ9W+QhXlG6jRS78A8XQV+GSIHHcE4jyo/lJiFikBHtlSXKnha2C5gFY9GZc+FJykKGa
	 Te6KLpmjhIzgTkEjKNIf0uJvJ1mmkFp1YIqeowUE7quI26qV6BdWq8a8iYzo5HYYVOIKT
	 mR/+Y5FnR4UKcTKOpi1jcWb3sg/kz2iC22Gwsf1ZnQcpJeePHwaCAlePIg3LEdWmxBy3+
	 lMsR8r9ZqGHCBSRlLQSMNgoO0hHiATn/k9odDyGfJ9uXsj4Ud9LFQFOjA0Hd6bW/i/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nWPM72gM3dVOO2s1WdSMQ0LPGV7WJxWc2n/hTKmtBUA=;
	b=1HZC34Rjxsd9yUznwLvbbawIEBisSSJNPS123l2q2DTzi9H1TOEFKPzrtwXl5BGmKyG8
	 j1V9kY8yYMd5AGcPfw+rLzER2MSetzkKWVYivBE0ERf5GiAsCpv+TPhBq9sy0LVfelj0o
	 3kG2kxoGiTvlYBwrgCWeVyo5Oh0TFF42hG9lqXV8rmBumt0hXcnzd1JKfs0A/uaF9Hv/X
	 ZoMOo5d10/367jB/AUsaLQ1KEYIwyKlre1dKKXi7yra9ZgryW8JyUU89/iCuP8MTzFmfb
	 d+DWG+9FEbfp+CvAJ/HeG3oIhu4Cw/0n30IiWK65bWAwe/WJPfBqerBdseOFHU4c9+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAPbElC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C37D606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAPbElC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924BE1F000DC;
	Thu, 17 Dec 2026 18:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531575;
	bh=nWPM72gM3dVOO2s1WdSMQ0LPGV7WJxWc2n/hTKmtBUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iAPbElC6Nig5v42wbHuPmyyo6iw741bkuxswqNYvjs8Q5aRPxp5Ig3VkmCsGEDhgl
	 trjV6DMNvA+6B9BEcbuMXA+GcVqMcZrbSDTyOSsQRYwGuM5qXj23kM1sIMXM84xqo4
	 9oHq2cxGYC3+4Kxrh8Gq/atz2O+eYL0d/5ZhGAmlWoVaA3+xVyaaoAp+Hlqtu/eG3Z
	 f4TQNzHN+wcppI2urSUvPsfF1QyFfVdEv59f6/bYgdLO62QPQDj5d7wY5m/ePdCIdH
	 a7SSLZkjqwB/q51+BDpbaUdmPGDYPbIlk1T25s4IXwub9s/QiZXV0rU1danGLvIajN
	 YAeq4rFBb+GsQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] fuse: use "vdax" naming for virtiofs DAX
Date: Thu, 17 Dec 2026 13:19:32 -0500
Message-ID: <20261217180150.3273006-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121657-giddiness-swivel-baf1@gregkh>
References: <2026121657-giddiness-swivel-baf1@gregkh>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit b6397651e5ef00968fe690bfcf1f03da2c0cc31e ]

We are introducing DAX functionality largely unrelated to the virtiofs
code.  Rename dax -> vdax for the virtiofs case for clarity.

Also rename CONFIG_FUSE_DAX -> CONFIG_FUSE_VDAX.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>

Use the virtiofs-specific name for the DAX predicate and inode cleanup
routine. Keep the existing configuration option and other DAX interfaces.

Prepare inode eviction for unconditional lookup cleanup. Release the
inode's DAX ranges even after SB_ACTIVE is cleared, since no other path
returns those ranges to the free pool. Undo the lookup count taken by
fuse_iget() for the root so that eviction cannot queue a spurious FORGET
on a failed mount.

Stable-dep-of: 19b83abcff62 ("virtiofs: fix forget leak on submount unmount")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/dax.c    |  2 +-
 fs/fuse/dir.c    |  2 +-
 fs/fuse/file.c   | 12 ++++++------
 fs/fuse/fuse_i.h |  4 ++--
 fs/fuse/inode.c  | 24 ++++++++++++++++++++----
 fs/fuse/iomode.c |  2 +-
 6 files changed, 31 insertions(+), 15 deletions(-)

diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index b7912362b4355..34e145db7aa0a 100644
--- a/fs/fuse/dax.c
+++ b/fs/fuse/dax.c
@@ -384,7 +384,7 @@ static void inode_reclaim_dmap_range(struct fuse_conn_dax *fcd,
  * that fuse inode interval tree. If that lock is taken then lock validator
  * complains of deadlock situation w.r.t fs_reclaim lock.
  */
-void fuse_dax_inode_cleanup(struct inode *inode)
+void fuse_vdax_inode_cleanup(struct inode *inode)
 {
 	struct fuse_conn *fc = get_fuse_conn(inode);
 	struct fuse_inode *fi = get_fuse_inode(inode);
diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 8cb09aa8edc86..e3ad2cac7f3f9 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -2178,7 +2178,7 @@ int fuse_do_setattr(struct mnt_idmap *idmap, struct dentry *dentry,
 		is_truncate = true;
 	}
 
-	if (FUSE_IS_DAX(inode) && is_truncate) {
+	if (FUSE_IS_VDAX(inode) && is_truncate) {
 		filemap_invalidate_lock(mapping);
 		fault_blocked = true;
 		err = fuse_dax_break_layouts(inode, 0, -1);
diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 0e8858ceafbf8..77abe2c562027 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -119,7 +119,7 @@ static void fuse_file_put(struct fuse_file *ff, bool sync)
 			 * DAX inodes may need to issue a number of synchronous
 			 * request for clearing the mappings.
 			 */
-			if (ra && ra->inode && FUSE_IS_DAX(ra->inode))
+			if (ra && ra->inode && FUSE_IS_VDAX(ra->inode))
 				args->may_block = true;
 			args->end = fuse_release_end;
 			if (fuse_simple_background(ff->fm, args,
@@ -256,7 +256,7 @@ static int fuse_open(struct inode *inode, struct file *file)
 	int err;
 	bool is_truncate = (file->f_flags & O_TRUNC) && fc->atomic_o_trunc;
 	bool is_wb_truncate = is_truncate && fc->writeback_cache;
-	bool dax_truncate = is_truncate && FUSE_IS_DAX(inode);
+	bool dax_truncate = is_truncate && FUSE_IS_VDAX(inode);
 
 	if (fuse_is_bad(inode))
 		return -EIO;
@@ -1861,7 +1861,7 @@ static ssize_t fuse_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (fuse_is_bad(inode))
 		return -EIO;
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_read_iter(iocb, to);
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
@@ -1882,7 +1882,7 @@ static ssize_t fuse_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (fuse_is_bad(inode))
 		return -EIO;
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_write_iter(iocb, from);
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
@@ -2425,7 +2425,7 @@ static int fuse_file_mmap(struct file *file, struct vm_area_struct *vma)
 	struct inode *inode = file_inode(file);
 
 	/* DAX mmap is superior to direct_io mmap */
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_mmap(file, vma);
 
 	/*
@@ -2896,7 +2896,7 @@ static long fuse_file_fallocate(struct file *file, int mode, loff_t offset,
 		.mode = mode
 	};
 	int err;
-	bool block_faults = FUSE_IS_DAX(inode) &&
+	bool block_faults = FUSE_IS_VDAX(inode) &&
 		(!(mode & FALLOC_FL_KEEP_SIZE) ||
 		 (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_ZERO_RANGE)));
 
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index 5f8616c9eceee..e3519e554b87a 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1219,7 +1219,7 @@ void fuse_free_conn(struct fuse_conn *fc);
 
 /* dax.c */
 
-#define FUSE_IS_DAX(inode) (IS_ENABLED(CONFIG_FUSE_DAX) && IS_DAX(inode))
+#define FUSE_IS_VDAX(inode) (IS_ENABLED(CONFIG_FUSE_DAX) && IS_DAX(inode))
 
 ssize_t fuse_dax_read_iter(struct kiocb *iocb, struct iov_iter *to);
 ssize_t fuse_dax_write_iter(struct kiocb *iocb, struct iov_iter *from);
@@ -1230,7 +1230,7 @@ int fuse_dax_conn_alloc(struct fuse_conn *fc, enum fuse_dax_mode mode,
 void fuse_dax_conn_free(struct fuse_conn *fc);
 bool fuse_dax_inode_alloc(struct super_block *sb, struct fuse_inode *fi);
 void fuse_dax_inode_init(struct inode *inode, unsigned int flags);
-void fuse_dax_inode_cleanup(struct inode *inode);
+void fuse_vdax_inode_cleanup(struct inode *inode);
 void fuse_dax_dontcache(struct inode *inode, unsigned int flags);
 bool fuse_dax_check_alignment(struct fuse_conn *fc, unsigned int map_alignment);
 void fuse_dax_cancel_work(struct fuse_conn *fc);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index e9552be3637bc..ddb98f036b814 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -148,16 +148,21 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		dax_break_layout_final(inode);
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_VDAX(inode))
+		fuse_vdax_inode_cleanup(inode);
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_DAX(inode))
-			fuse_dax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
 					       fi->nlookup);
@@ -1038,12 +1043,23 @@ dev_t fuse_conn_get_id(struct fuse_conn *fc)
 static struct inode *fuse_get_root_inode(struct super_block *sb, unsigned int mode)
 {
 	struct fuse_attr attr;
+	struct inode *inode;
+
 	memset(&attr, 0, sizeof(attr));
 
 	attr.mode = mode;
 	attr.ino = FUSE_ROOT_ID;
 	attr.nlink = 1;
-	return fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	inode = fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	/*
+	 * The root is not looked up, so the server holds no lookup count for
+	 * it and must never be sent a FUSE_FORGET for FUSE_ROOT_ID.
+	 * fuse_iget() incremented nlookup, though, so undo it here.
+	 */
+	if (inode)
+		get_fuse_inode(inode)->nlookup--;
+
+	return inode;
 }
 
 struct fuse_inode_handle {
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index b31da3b021a5c..f2a01b288f60e 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -200,7 +200,7 @@ int fuse_file_io_open(struct file *file, struct inode *inode)
 	 * io modes are not relevant with DAX and with server that does not
 	 * implement open.
 	 */
-	if (FUSE_IS_DAX(inode) || !ff->args)
+	if (FUSE_IS_VDAX(inode) || !ff->args)
 		return 0;
 
 	/*
-- 
2.53.0

