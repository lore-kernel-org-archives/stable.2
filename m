Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.189.189.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433619;
	b=wLKbdH1pH7VDWocTYmS9JnBw5Tb4W3ltBDoIDhVXyBnciKM7br2WCcSd9tyTDD4V++RC
	 kxbbpOlIbsnYT601APdNQdrCUeGkOgzr4Mcij67pmUwuAVtnTNSlyV9tdxttTW7NmtaoR
	 Y+XKDpVoRHadCJNM3R4G4z9YkpVHsZmT0GQbiigRC7C231t90qs/nU8+iyN5K29tvu6Qc
	 1XSmIVPhljnEBv8bK8TBQBca9uipPuw0Rao7hfVYWJ4vjCwxgM2dVTz6h6FAjZNULHLF1
	 OoqGR87WamedTaROO6mO9GuL7Kxs/XJOP1ijAJfElcxU+bFenN1zf5J7takrFBx8djg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433619;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jguIlTf4K9yl46a/PkWzo6uhiMFVePhvbukd8F08eZE=;
	b=2Nhye3DUs5lgXf32o/ekUfT0E6/zv1E8FR0agxm6CqHwY60SXO130XEZ23JHno8seluy
	 mXYM721drDGB9Blu/JnqsUMlFqG9njcd9FZDWSkUfld2qf4cqvW56fLtjrFQ5D+Hz6t9+
	 QRrdmqJkHjqe3snT8V56R9fbOrRGXMNbBqtqHfGyXRJ9zsdsNHboyQArJXnKsCplC1Apz
	 pV1x8vnjf3ac7FGaikH5OPus19W22sHqyUkcHKbXj5dgO10Mz2U3e7V17pM2w7JGm7LHu
	 gakvF7B/YLQt3G9JQ8Eg3aYjeRta2hnohiWXPmNF3JU/yCmsWxVyEe6WxURYs6naoAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ten.jp;
	spf=pass smtp.mailfrom=ten.jp;
	dkim=pass header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=myAuDgXj;
	arc=none smtp.remote-ip=103.189.189.57
Received: from b.same.jp (b.same.jp [103.189.189.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9129606A682;
	Mon, 28 Dec 2026 04:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9129606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ten.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ten.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=myAuDgXj
Received: from b.same.jp (localhost [127.0.0.1])
	by b.same.jp (HAKO) with ESMTP id 2DFF9164CED;
	Mon, 28 Dec 2026 13:53:37 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ten.jp; h=cc:cc
	:content-transfer-encoding:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=hina;
	 bh=jguIlTf4K9yl46a/PkWzo6uhiMFVePhvbukd8F08eZE=; b=myAuDgXjeKZZ
	MKxaDsOtq5z9iarRTOtVb3sH3uUehaEu9h7QFrmiBtcGjzpZuEPeYhnaJYD84Mu1
	F54z69fkPmuOEoSY0tX1Lc+saHvj7oi/7+fwl3iFvjSx2s1VopeQQCP1UCvRYrID
	4M1w7+yX/1qMI6KOr7G85iVAZzA/P0Cu70HJRZz5U0dgj6P99EDDK8inJvgGOpvP
	/b0Pcy4ZFm8x+Cw09qVDESAXp8we0onP56HRU/GM7rWApVafrg1C9H9HypJ+XBFQ
	qmoAOesOhhHRpRn4XZ7+ggJZb08fh3lSgihR3KXp+kU2lzt153IRH9in0Kp0Ahio
	T2NX/VSEQg==
From: Haru Yang <haru@ten.jp>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Marcin Sznurkowski <kerszx@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] fs/ntfs3: do not expose old data when a mapped file grows
Date: Mon, 28 Dec 2026 13:53:03 +0900
Message-ID: <20261228045304.36608-3-haru@ten.jp>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228045304.36608-1-haru@ten.jp>
References: <20261228045304.36608-1-haru@ten.jp>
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

ntfs_filemap_close() raises i_valid to the end of the mapping, but only
the part of the file that existed at mmap() time has been zeroed. If a
file is mapped while it is empty, then made longer with ftruncate() or
fallocate() and unmapped, all of it counts as written and shows what the
disk held there before:

  fd = open("f", O_RDWR | O_CREAT, 0600);
  p = mmap(NULL, 1 << 20, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
  ftruncate(fd, 1 << 20);
  munmap(p, 1 << 20);
  /* after a remount, f has 1 MiB of old clusters */

So anybody who can write to the volume can read deleted files. Also, what
is stored through the mapping is lost if fsync() is called before munmap()
and the system goes down then, as i_valid is still 0.

Do not raise i_valid in ntfs_filemap_close(). mmap() has already done it
for the size at that time. When a file that has been mapped shared grows,
zero the new part. Do this under the invalidate lock, so that no page of
it can be faulted in and written before it is zeroed. For the same reason
ntfs_setattr() must not set the new i_size before the lock is taken, so
call truncate_setsize() only when the file shrinks.

rw_mapped is set before mmap() reads i_size, and tested after the size has
changed. mapping_writably_mapped() is not enough, as it only counts the
mapping after ->mmap_prepare().

mremap() can still make a writable mapping longer without calling
->mmap_prepare(). So far ntfs_filemap_close() raised i_valid for that part
as well, which kept what was stored there but also showed old data. Now
i_valid stays, and what is stored there is lost. So this patch needs
"ntfs3: prevent expansion of writable mappings" by Marcin Sznurkowski,
which makes mremap() refuse it.

Two older cases remain: a write() that stops halfway leaves i_size beyond
i_valid, and a mapping that becomes writable with mprotect() has not
raised i_valid. What is stored there is lost at munmap().

Found with Claude.

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Haru Yang <haru@ten.jp>
---
 fs/ntfs3/file.c    | 67 ++++++++++++++++++++++++++++++++++++++++++++++--------
 fs/ntfs3/ntfs_fs.h |  2 ++
 2 files changed, 59 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 5fca8da..c26352d 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -356,19 +356,51 @@ static void ntfs_zero_tail(struct address_space *mapping, loff_t from)
 	folio_batch_release(&fbatch);
 }
 
+/*
+ * i_valid is not raised here: nobody has zeroed what is behind it, and the file
+ * would show what the disk held there before.  It covers the mapping already,
+ * see ntfs_file_mmap_prepare() and ntfs_grow_mapped().
+ */
 static void ntfs_filemap_close(struct vm_area_struct *vma)
 {
 	struct inode *inode = file_inode(vma->vm_file);
+
+	ntfs_zero_tail(inode->i_mapping, ntfs_i(inode)->i_valid);
+}
+
+/*
+ * ntfs_grow_mapped - Make a file longer that may be mapped.
+ *
+ * A mapping made before the file was this long can store there from now on,
+ * and only up to i_valid is it kept: zero what the file gains, before anybody
+ * can have a page of it.  The caller holds the inode's lock.
+ */
+static int ntfs_grow_mapped(struct inode *inode, loff_t new_size)
+{
+	struct address_space *mapping = inode->i_mapping;
 	struct ntfs_inode *ni = ntfs_i(inode);
-	u64 i_size = i_size_read(inode);
-	u64 from = (u64)vma->vm_pgoff << PAGE_SHIFT;
-	u64 to = min(i_size, from + vma->vm_end - vma->vm_start);
+	loff_t old_size = i_size_read(inode);
+	int err;
 
-	if (ni->i_valid < to) {
-		ni->i_valid = to;
-		mark_inode_dirty(inode);
+	filemap_invalidate_lock(mapping);
+
+	err = ntfs_set_size(inode, new_size);
+	if (err)
+		goto out;
+
+	/* Pairs with ntfs_file_mmap_prepare(): it sees the size, or we it. */
+	smp_mb();
+	if (!READ_ONCE(ni->rw_mapped) || is_compressed(ni))
+		goto out;
+
+	err = ntfs_extend_initialized_size(NULL, ni, new_size);
+	if (err) {
+		truncate_setsize(inode, old_size);
+		ntfs_set_size(inode, old_size);
 	}
-	ntfs_zero_tail(inode->i_mapping, ni->i_valid);
+out:
+	filemap_invalidate_unlock(mapping);
+	return err;
 }
 
 /* Copy of generic_file_vm_ops. */
@@ -417,6 +449,13 @@ static int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		file->f_ra.ra_pages = 0;
 	}
 
+	if (vma_desc_test(desc, VMA_SHARED_BIT) &&
+	    vma_desc_test(desc, VMA_MAYWRITE_BIT)) {
+		WRITE_ONCE(ni->rw_mapped, true);
+		/* Pairs with ntfs_grow_mapped(). */
+		smp_mb();
+	}
+
 	if (rw) {
 		u64 from = (u64)desc->pgoff << PAGE_SHIFT;
 		u64 to = min_t(u64, i_size_read(inode),
@@ -656,7 +695,9 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 			/*
 			 * Allocate clusters, do not change 'valid' size.
 			 */
-			err = ntfs_set_size(inode, new_size);
+			err = mode & FALLOC_FL_KEEP_SIZE ?
+				      ntfs_set_size(inode, new_size) :
+				      ntfs_grow_mapped(inode, new_size);
 			if (err)
 				goto out;
 		}
@@ -740,14 +781,20 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		newsize = attr->ia_size;
 
 		if (newsize != oldsize) {
-			truncate_setsize(inode, newsize);
+			if (newsize < oldsize)
+				truncate_setsize(inode, newsize);
 
-			err = ntfs_set_size(inode, newsize);
+			err = newsize > oldsize ?
+				      ntfs_grow_mapped(inode, newsize) :
+				      ntfs_set_size(inode, newsize);
 			if (err) {
 				i_size_write(inode, oldsize);
 				goto out;
 			}
 
+			if (newsize > oldsize)
+				pagecache_isize_extended(inode, oldsize, newsize);
+
 			ni->std_fa |= FILE_ATTRIBUTE_ARCHIVE;
 			ni->ni_flags |= NI_FLAG_UPDATE_PARENT;
 			inode_set_mtime_to_ts(inode,
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 16e7eab..734ed90 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -371,6 +371,8 @@ struct ntfs_inode {
 	 * Usually i_valid <= inode->i_size.
 	 */
 	u64 i_valid;
+	/* A shared mapping that may write was made, see ntfs_grow_mapped(). */
+	bool rw_mapped;
 	struct timespec64 i_crtime;
 
 	struct mutex ni_lock;
-- 
2.47.3

