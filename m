Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974141;
	b=X/0W7Gocs2aGFMjpgV96OTiwF288Prkl5DHtIIef8S0O1dKfMRERfWJZ+/hzs9vir7Qg
	 12dvsgjQduGEk/mQlx6lfHWYY3hQ2vls8OX1ZRxef3bmcDvTvu8xjq8yY1e7p/zp7ZjwJ
	 nlyL/CvKmJMwD5/TF2s3nEZOyC9GMk56lQJ0HMOaGTBCjJyEJRD4+PTz4VzEFVAdoGMds
	 isnt1enRQetqwJczwV1bVIIkYtDkcp0qF1NbI+eUAkb1DgbM4J8xnx8NTUf7pWy+W+TgH
	 jszMKeESLQjP7WLzu4M7HIk4Xr+3SM2FkKnbPHs4yAspOR9lG10+p9QcHrbtK8zqyYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hb7A1EWIEMxnv8nElWMjZVegoOWWCEnx3AV8AKKk3g8=;
	b=bXHUdGD/SrjODbUQ9WoI/Df7RmEFu2SQ3ReO8UUAqdH2WESSVloWWfqAUEedmF+vJr8d
	 RnsFQnVolPXQTmzMFEWH7QY7httT96xGM96QbPtui2dC4u+Z+WC7c8TI3/z/FkF6uFkXL
	 WVBMLEe3EEF8dddsrpI6LFIVJoszqPH2jE+7QPM0zfVyoOw/G10bGBF0lp9Yb4Tryc5fd
	 BYoX/V83lVEyKB85xn2/q0g/N6MkoqbPqgtCEEKEYjdDAsRuCO5X6zOhAHCbj88ul0zXc
	 42cVj2ZPAHpM3Y6XS98mQAIuJ6Jolp/2pEFSHNQfE4Ht8jFSyl2lW3LhyBLtKYcJyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DIMgg/Hj";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE45606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIMgg/Hj
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so525493a12.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974140; x=1797578940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hb7A1EWIEMxnv8nElWMjZVegoOWWCEnx3AV8AKKk3g8=;
        b=DIMgg/Hjz9sLA6+Km6wnihLKMabpsJBG1sHSmCgM6vkZIrSD24YnE370TK6AGe7nrH
         ny2Id9gvcq3ZATKRapnGHpwxIDfdxKbWoX1xgwMNYi+RDSEl3tZDlo628teoESXDNy/u
         lQBx9/IRxoNFjCPx1sm28XhM5EnCuUPshhfQXPmiuTgaWWiVtroIkK74rR4L+KxhNgBi
         aYShKpcaDk7lJgEnAAvWcpDG7VgqJ9clhd3rB+dumr8MfOrMvSMkMqoSbUIBkz8wQIoA
         xJyQSxawt79Nx5MVy7jd9aql4uwE1ESIoweQ+5rRRECnWcdJEupDIjV/pPRoaJrx9XKM
         IDDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974140; x=1797578940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hb7A1EWIEMxnv8nElWMjZVegoOWWCEnx3AV8AKKk3g8=;
        b=x0oq1nteFPLWmo+Qutsalf4QR41kgVqSsvZmGAXpBDYlTX3uVeOS2oHvfSoUBBzI4e
         M5ErpPgPqxNg345T/bLNn6j+CMpyLHSrWCPMUcnh/CoItqn9r8bkn3UtRZVGPw4AdnpF
         1zZnKwhj+QEqQFrCc+vcu8oxX6bfyBan4EJVOlWXLIcagXD3Xbl4PbQG4kOpFcjuP7DN
         B4OtvmKjMLz/Ru+jOeccTt9uJPPSfxg8e2QeXBdZtdfWpTBSZ4DA3ddoHDgQkPUAnvlI
         nRqq+iJFF7VbDK8NUuoEMBonvdcF6sEaqliZD/zc030sEw64CiIC8HK7jV03Jyp5ml3N
         KV9w==
X-Forwarded-Encrypted: i=1; AL+hErFk2vhsddTFSADjf4oCT/wgyVMYWhLhY65PaJFUDRdYrEpbAYFXjZ97KQ3Wal2tGc7SRtr/0iw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9viIsxeFIExbWg3KV0zTcWRpbKCfcxm83L1eprk/77HBfRLRQm
	J1xDb8widIgjCQ96YVbG1n2KY6zbp3FUCgCQ+uTQ7tGPqY5aHxBNxYLw
X-Gm-Gg: AZFdTZeljC6251MflVuQyPx6dnEIq9hYfulhNQHsN0t2mRGYe80TIxdeIzs2Sryutw3
	TbLGD4y/1N0Ea9+gdl6Q4o/SjJMHLEXaMlkzID+4Na8XB88MXEHptqi+aJDk8TOGFgRY9X6IMsf
	jJcej8PR7bEH/tcqitCyHijIA4p3Pnj5rxyTPjS6WGjM6IItyyGpurVS8/CTV8WGZONn3ZHnCML
	B0TSWKn9hy1BFQyWIMJlu6c8EAPnRDwHTW/65gnXhjyFa+5XWFxLC7Bt1icydL855b+oUFmrbr+
	DqI8yrQFel6zoYM6FVnfs86qcsRFwOL2tGoxS/aSe9htJcoG77ilqKSwG8fZD2FSVKoyBZMKiHJ
	RLviRGS6i6AkODd7ksFB09grb/XSc1VQP1gDXOODjifKWxxoYwGJ/ja3NihbBXdPwALIhgl2F4q
	YnBaYcSmggob3p1iw7+o2avzkcK0GPUpqGkJJekGG7d1BZR9cyw1T59LarcVi1+GOFpLat5wzw9
	fd1Oq4G1OY1WC6wklsJB7D4JvIhrgIKPHcp9AfAZKm+YfH8VJXogEnDdPZo3h2XFkM0JpdjfRop
	3dzSMbKuciPQznKyrqrQ4MKS4OFzC27nmtlLr7n70DT5kQ==
X-Received: by 2002:a05:6a21:6116:b0:408:d8f0:5424 with SMTP id adf61e73a8af0-41f330b48d2mr1993491637.68.1796974140143;
        Thu, 10 Dec 2026 23:29:00 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce196b00706sm821786a12.30.2026.12.10.23.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:28:59 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v6] ntfs: zero up to a page that a shared mapping makes writable
Date: Fri, 11 Dec 2026 15:28:53 +0800
Message-ID: <20261211072853.1659836-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A page fault that makes a page of a shared mapping writable moves the
initialized size to the end of that page.  If the page starts past the
initialized size, nothing zeroes the range in between, and the
allocated tail of the cluster holding the old initialized size becomes
readable with whatever the disk held before.  This needs clusters larger
than a page.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M
through the mapping.  After msync() and a remount, [4K, 64K) reads back
the old contents of the cluster.

Zero the gap with ntfs_extend_initialized_size() before the fault takes
the invalidate lock, as a write past the initialized size does.

Unlike a write, the fault does not hold i_rwsem.  An O_DIRECT read that
has already flushed the page cache would then read the gap from disk
once the initialized size covers it, so have the fault write the zeroes
back first.  If that direct read writes them back itself and fails, it
clears AS_EIO, so check for an error against the writeback error
sequence taken before the zeroing.  mmap() of a shared writable range
also extends the initialized size without i_rwsem, so do the same
there.

A truncate can shrink the file between the fault and the zeroing.  Have
ntfs_extend_initialized_size() check the file size under the invalidate
lock, or the initialized size ends up past the end of the file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v6, the four points Sashiko raised on v5 (Baolin):
- Read the initialized size in the fault under size_lock.  Hongling's
  "ntfs: update the in-memory sizes under the size lock" puts the
  stores under it, so with that series the read cannot tear.  Its
  "ntfs: read initialized_size under size_lock in the mmap prepare
  path" changes the same lines of ntfs_file_mmap_prepare().
- Write the zeroes back only when iomap_zero_range() zeroed something,
  and drop the cached pages only up to the faulting page, not to the
  end of the file.  63 forward stores 1M apart into a 64M file that
  is grown after it is mapped: 3235 ms with v5 and 762 ms with v6 on
  4K clusters, 3265 and 810 ms on 64K clusters, with the same write
  I/Os.
- Mark an earlier write-back error seen before taking the error
  sequence, instead of using filemap_sample_wb_err(), which returns 0
  for an unseen error.  With v5, after one failed write-back of the
  zeroes the file could not be mapped again until an fsync().  With v6
  a later store goes through, 4 of 4.  Files already open still report
  the earlier error, and a file opened later does not, as after an
  fsync().
- Not changed: mmap() still writes the zeroes back under mmap_lock.
  The gap has to be on disk before the initialized size covers it.
  I tried dropping the extension in mmap(), and the same write-back
  moved into the faults.

Ernest's "ntfs: zero the old end-of-file folio before the file grows"
v2 conflicts with this patch in ntfs_file_write_iter() and in the
declaration of __ntfs_extend_initialized_size().  The fix is to pass
false for the new argument at its call sites.  The results below are
the same on top of that series.

v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/
v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next 4c99144c5e44, with all free space filled
with a known pattern first.  With 64K clusters there are 0 old bytes
for the example, for a direct read racing the store or mmap(), and for
the failed write-back of v5, where the store now gets SIGBUS.  The
truncate race leaves 65536 for both sizes, and 200 gapped writes do no
write I/O.  With 4K clusters the example reads 0 old bytes with and
without the patch.  mmap, fsx (buffered and O_DIRECT), insert/collapse
range, aio, partial O_DIRECT and the short write cases give the same
results with and without the patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 24 ++++++++++++++++++++--
 fs/ntfs/inode.c | 53 ++++++++++++++++++++++++++++++++++++++++++-------
 fs/ntfs/inode.h |  2 +-
 3 files changed, 69 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index a026459281bc6..b35549e7603dd 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1138,7 +1138,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	if (NInoNonResident(ni) && !NInoCompressed(ni) &&
 	    end > old_init_size) {
-		ret = ntfs_extend_initialized_size(vi, pos, end);
+		ret = ntfs_extend_initialized_size(vi, pos, end, false);
 		if (ret < 0)
 			goto out;
 	}
@@ -1179,6 +1179,8 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos, init_size;
+	unsigned long flags;
 	int err;
 	vm_fault_t ret;
 
@@ -1197,6 +1199,24 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
+	init_size = NTFS_I(inode)->initialized_size;
+	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
+	if (NInoNonResident(NTFS_I(inode)) && pos > init_size) {
+		err = -EIO;
+		if (!NVolShutdown(NTFS_I(inode)->vol))
+			err = ntfs_extend_initialized_size(inode, pos, pos, true);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
@@ -1239,7 +1259,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f8..077f82f946841 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2595,7 +2595,8 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
  */
 static int __ntfs_extend_initialized_size(struct inode *vi,
 					  const loff_t offset,
-					  const loff_t new_size)
+					  const loff_t new_size,
+					  bool flush)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
@@ -2620,20 +2621,52 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 		goto out;
 
 	if (!NInoCompressed(ni)) {
+		errseq_t since = 0;
+		bool did_zero = false;
+
+		/*
+		 * Another flush of the range, such as a direct read, can
+		 * clear AS_EIO before this one checks it, so check against
+		 * the error sequence.  Mark an earlier error seen first, or a
+		 * failure below with the same errno would not change it.
+		 */
+		if (flush)
+			errseq_check_and_advance(&vi->i_mapping->wb_err, &since);
+
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
+		 * Past @new_size, a fault makes only its own page visible and
+		 * mmap() nothing.
 		 */
-		clear_size = max_t(loff_t, i_size_read(vi), new_size);
+		clear_size = flush ? new_size + PAGE_SIZE :
+			     max_t(loff_t, i_size_read(vi), new_size);
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
 		if (old_init_size < offset) {
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
-					       NULL, ntfs_seek_iomap_next,
+					       &did_zero, ntfs_seek_iomap_next,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that is not excluded by i_rwsem and has
+			 * already flushed the page cache would read the gap from
+			 * disk once the initialized size covers it.
+			 */
+			if (flush && did_zero) {
+				err = filemap_fdatawrite_range(vi->i_mapping,
+							       old_init_size,
+							       offset - 1);
+				filemap_fdatawait_range_keep_errors(vi->i_mapping,
+						old_init_size, offset - 1);
+				if (!err)
+					err = filemap_check_wb_err(vi->i_mapping,
+								   since);
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2645,12 +2678,18 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 }
 
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				 const loff_t new_size)
+				 const loff_t new_size, bool flush)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A page fault or mmap() looks at the file size without the lock, so
+	 * a truncate may have shrunk the file since: don't initialize past it.
+	 */
+	if (new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size,
+						     flush);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
@@ -4176,7 +4215,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index 8c1929bebe44a..622c89a021ee0 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -381,7 +381,7 @@ static inline void ntfs_commit_inode(struct inode *vi)
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-		const loff_t new_size);
+				 const loff_t new_size, bool flush);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);

base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
-- 
2.43.0

