Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523040;
	b=B7Xz2SGC1Jf9eJFbrRJPuhQ+5xOWxgrW4JogTfsFNSmafDF0WoDTOXLIbNF4JMWZGjhE
	 +7qLvUcYiRzyZJtsIGFtOLUyQCIc0OR5TRBpnJ1FuDOtup93idVgRFFh6En8qQBfdK/b4
	 D/KwNL2L19A5MNUUKpprWsWQBExlQwqorRcYbPCwIworGIcpUHQiLA7qdZE5EcfNGK1ln
	 X2fGB4OjeiHd9hahDtN0PO0uUYCnOuOqBuAFv76/fDE/q8EnACPmBqbS0YnPG/XnUgigS
	 Tiuo5BrqVt5aVrKxp8Mtcc2yscw7lWGKHd6MRWIbaqSEJ+K7Xf2Dt9LobkIL/vdRa2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TbZtbKKr4qlheqIEp4G/SkhiUjbLDYj1r84f6Un13o8=;
	b=OhMb1nhkvbpuy8x5lXvxvqxHDyShQ9HM2I7SKY/SfdGaFNPYjcxqyZmqsDFTF8yZ5cFR
	 v+i6BW8Uj5u+UELxXjbLCthOiomhqjc+yySPhY7vuQ4RXNsRbrpjRcfx6//gqE4cfE3lf
	 xFCX2ZwPsxdEm1S+DwhGplysq6TUH75uRZI6+/BL/r0g0/BsclCD8HTIMPWLKJfPcJzID
	 TeDzRWk+stLpkhuqXVffnWjPGNaEzZA+If805eyb8BpDIMBgf8LswFJ0jrWxN/zUh+iCD
	 NKix5o7vcbpMoa1FxXPdoL3QJbNjKSWoiBjzLikWikfyPopm+YAvqGnHA4FpvHg61aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRfE8mHX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43001606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRfE8mHX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777DB1F000D9;
	Thu, 17 Dec 2026 15:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523040;
	bh=TbZtbKKr4qlheqIEp4G/SkhiUjbLDYj1r84f6Un13o8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KRfE8mHXSZB68sB85QSS1Bw/od8v7YWEI3DEU4eLkEBwIjbjEukKVkzniqR6pa/X6
	 XtUK/vcUVlCH2hin/pdIL6+fNiicf424YdEx0FtHf6H+aQ+GV1LeLla+dV9yDOiprn
	 PI6R+TlHGYfuzaEzAXxKlw3mfLKAJe/W4MEarTke5IuX5urJFEe6HzeIVgLqQyInnd
	 3ms45uLtr2k8c7VrcbeHNxGk6FaPVN4uvr8lQatcQxdyYHkh5ldkvOlSFcjo9O303v
	 7PzK+MZ3MSzJCgKasrIcGDEufEOuHP6c2tJPHr7cxWxwqf87709rkjsk6No1KGp7al
	 r5+iIKd9deZYg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] fuse: use "vdax" naming for virtiofs DAX
Date: Thu, 17 Dec 2026 10:57:17 -0500
Message-ID: <20261217155705.3224586-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121649-onyx-negligee-0ab9@gregkh>
References: <2026121649-onyx-negligee-0ab9@gregkh>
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

Use the virtiofs DAX names for FUSE_IS_VDAX() and
fuse_vdax_inode_cleanup() so the unmount fix can move the cleanup
call out of the SB_ACTIVE check. Keep CONFIG_FUSE_DAX and the other
DAX identifiers unchanged.

Stable-dep-of: af26326fe131 ("virtiofs: fix DAX range leak on unmount")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/dax.c    |  2 +-
 fs/fuse/dir.c    |  2 +-
 fs/fuse/file.c   | 12 ++++++------
 fs/fuse/fuse_i.h |  4 ++--
 fs/fuse/inode.c  |  6 +++---
 fs/fuse/iomode.c |  2 +-
 6 files changed, 14 insertions(+), 14 deletions(-)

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
index e9552be3637bc..3cb5f5a25b964 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -148,7 +148,7 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		dax_break_layout_final(inode);
 
 	truncate_inode_pages_final(&inode->i_data);
@@ -156,8 +156,8 @@ static void fuse_evict_inode(struct inode *inode)
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_DAX(inode))
-			fuse_dax_inode_cleanup(inode);
+		if (FUSE_IS_VDAX(inode))
+			fuse_vdax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
 					       fi->nlookup);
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

