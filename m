Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066123;
	b=oGwfZmUrm9RjYqe5ET3qqFtriMnm9enITg/QqD+9sqvQsPqVgok6zu1EsjuxHOiG8ACx
	 QHlLnlEmJwXE1+pSLfKvjRTwW0LmCeqpovvBEvoaSKg3Ix1BL8Qhzo+tj1k8yUwer+hn2
	 tnGbtwh6DMxaZF9GWpUk+xBEadeloe5vnnBSV0mVfsYJFu2Bigc5kF6WuDOdqAyQ234CS
	 S4XgXwmYMvmjW2LvuZPcusiMUHdTGo0C9cn4YjAibxY1zp+wH7HfFyfNvpFYo8jezBwj3
	 Wt3XJqvSOVSJbzGfK3WX9pfpM1l7VraTlYVXAdl37FMC8cKywQD562JhKX+nmBEDnzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3VCCAlBqBSmUwvRndsmNPNC6tkne47ZZZWDAvDVi0UI=;
	b=CbKNicypKSOCNWflFFSKR28Ru0jYIFyzFKPbbhAUK1vLqogveFP4gg6Oaji0VhU4mUcB
	 C1Saa4FisOtbGHNlv2bmZJP61LnTut9N3dKFq6XFDQazL7QC3q2PHgz878xED303uBcvX
	 B6d5Q15vRW2f2TGeytWKvtsQKik7uTnhm6id5sri0siiiHpK8LANH8snYaOEPMRCetNj2
	 6LeGm1LIWXtVCjtHBPwQZpPB9eF1CFhnAyVLZfh+ZXdqhjAgZfLySZnP4Tw1dUQDw+rqc
	 RBY1eZij6zpn2hnUlYak/PZIzKhnVjPaAP6y+QR98OHDZXQ1Ku/YEe6qbpQXb0MedLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUKN6nNt;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7B2606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUKN6nNt
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1349115a12.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066122; x=1797670922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VCCAlBqBSmUwvRndsmNPNC6tkne47ZZZWDAvDVi0UI=;
        b=NUKN6nNtwM8S3DdRE7jU+iivs6+fXROh6HRPaNL1qoFiM7DXECNC5XPNKsT4B25BSk
         l1BygRMcbjBFkOV/Ec5lgkiHwXNOyhKD/v9Y2CLAw/LKbzooMNjI7h8+Gyya+JaVn7wg
         pqMTp+DD76a34PvRskOLia4RhbFR5jynPe/qekiVbQ2slJFZlg0XfOeVLJJh8qCJlvPi
         VVDvLd0+ZPNr8RDrDGVQlEQcGLz1nXIF3m/2Ok7uVwo9DJCt2HZG3XXvQIn2sBtJT5dS
         N84tDxDonTPL7nv67wd+FaVu97t1SGY1LYJnJyQUtYsKGGgbxya5Ptb3wlqHWDkI1h3i
         cB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066122; x=1797670922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VCCAlBqBSmUwvRndsmNPNC6tkne47ZZZWDAvDVi0UI=;
        b=IkV/rXAZ9p18lCk3en0zYIgg5e4puMf9cbQ6gnClCqyQTtnYRBpauxrK9wiM8phaR9
         BPkSpdBbtBlChIvS5hTFlLKQ2demOE0g92Gg05wMGtag1yfvph5By/RDHuWXvRZvpTU0
         hH/2Aud+GgT+vdmOZTPK+Ss+5cV9xTxcXhuRhiX0C1NYstghWZQADh/xtQDsK7me36Zf
         iTVAzao3kb46CcEWEV+fiJG5bRXlLeDToZAs549a0AuOISZD744EIrURAYYp2XqbhQx4
         eBHx0KXojzMSvHUMPtDU1AsrTd2BRUt5W+fvdJfADoWjwdahz+S3qiPGxaKEWT7L/Evj
         ym9Q==
X-Forwarded-Encrypted: i=1; AL+hErF1LKeqzjGIIorhJQP0gMjsQ1WM2Nlj5PDA1TLV/GVcdcSfTRTwyfDI+CvHsF50qZ72XQPAq9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoG/mtuL7WMn88Lx4NebJfFiX/kXuC6SQH0iD1Xz+u+sJScBdi
	Rlr81pxjdPBpz4zxg7t+d4r81M3u3q/rSztsTYBYajIANZfk0CuxOUvo
X-Gm-Gg: AZFdTZeVsu3DSlprtfK4jPxok92tv9+77JFvUWrtC3o4XJpiWLr6dyUw3h1YT5K8vkv
	h0tyZ0wr6Y1wpY2F5UouHZi8l389PqD5rQXpFteFPbsacCJC9sHYPZ61C7T3nJqqii4RYmB1uwF
	o8DkZZuUFJ39xCWUGXPoYq2gq6mJ26IyfXZm/4TM+u27mG4jB51whOM4ZcbidRZHZjalU9C2MJB
	Uq+2GWmNSsjRdT3c52j6+s2Uqz5so+4RWrr26HI/0j7YiDG1hqKVFilFZdQ2++c5PCQ5wBsf7RZ
	7TgW2k8d/xZzJMj43gIEWSIREOwWx1eStCT3uvz3zsRyX77Rlw/7ZN4MAHyRyEf8eXnerqgrkYF
	PxUFctxeo0Srvofdgujon9CKRecrDSIAouM1f7SgcYeJDa4FzDN74O3KGTFo2wVVqoeUj6uhpEw
	3Z4eLXuogFbKgbCm//diKGPWJycCxTJh4xC3CZ22lUVw67qvUyd8Vcmrye1e6PCh0AhVjz0EOWQ
	JKW4KFHYDM13Nb1oxoFhU2UQpFhPK08fcASJAYdbUC27bkt/UqAPw3euhJ+goT+3Iig100M0jAg
	SU6BBM9w4zFGEdKWKJm+WjllnXR9v2oqbZQEkgBZuwICxg==
X-Received: by 2002:a17:90b:2e03:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b8e9d2bd4bmr227944a91.7.1797066122068;
        Sat, 12 Dec 2026 01:02:02 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf343cfesm7354360a91.3.2026.12.12.01.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:02:01 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v7] ntfs: zero up to a page that a shared mapping makes writable
Date: Sat, 12 Dec 2026 17:01:57 +0800
Message-ID: <20261212090157.2034968-1-zhanxusheng1024@gmail.com>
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

A write fault on a page of a shared mapping moves the initialized size
to the end of that page.  If the page starts past the initialized size,
nothing zeroes the range in between.  With clusters larger than a page,
the allocated tail of the old last cluster then reads back whatever the
disk held.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M.
After msync() and a remount, [4K, 64K) holds old disk contents.

Zero the gap with ntfs_extend_initialized_size() before the fault, as a
write does.  The fault does not hold i_rwsem, so an O_DIRECT read could
read the gap from disk once the initialized size covers it.  Write the
zeroes back first, and check the writeback error sequence taken before
the zeroing, since a direct read that writes them back and fails clears
AS_EIO.  mmap() of a shared writable range extends the initialized size
without i_rwsem too, so do the same there.

A truncate can lower the file size after the fault looked at it, so
check the size again under the invalidate lock.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v7, on Sashiko's review of v6:
- Report a write-back error that nobody has seen yet to the fault or
  mmap() that writes the zeroes back, and mark it seen there.  v6
  marked it seen first and dropped it: after a failed background
  write-back, fsync() on a file opened later returned 0.  Now that
  mmap() fails with -EIO and a later store goes through.
- Keep the page of the fault in the page cache.  v6 dropped it, so
  each store past the gap faulted twice.  63 stores 1M apart into a
  64M file: 774 and 813 ms with v6, 296 and 385 ms with v7, on 4K and
  64K clusters, with 63 and 0 major faults.  This also removes the
  addition of PAGE_SIZE that could overflow.
- Rebased on Ernest's end-of-file folio patches, now in ntfs-next.
  Their two calls pass false.
- Not changed:
  - The read of the initialized size can still tear on 32-bit, as
    most stores to it do not take size_lock.  A torn read can only
    skip the zeroing, which is what happens without this patch.
    Hongling's size_lock series puts the stores under the lock.
  - mmap() still writes the zeroes back under mmap_lock.  Without
    the extension in mmap(), the write-back moves into the faults.
  - Capping a direct read at the initialized size it saw first would
    cover the direct read, but not a failed write-back of the zeroes,
    Baolin's case on v3.

v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/
v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next d885b1f17f38 with the free space filled
with a pattern first.  With 64K clusters, 0 old bytes for the example,
for a direct read racing the store or mmap(), and for Baolin's failed
write-back, where the store gets SIGBUS.  The truncate race leaves
65536, and 200 gapped writes do no write I/O.  mmap, fsx, insert and
collapse range, aio, partial O_DIRECT and the short write cases match
the base.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 26 +++++++++++++++++++++---
 fs/ntfs/inode.c | 53 ++++++++++++++++++++++++++++++++++++++++++-------
 fs/ntfs/inode.h |  4 ++--
 3 files changed, 71 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108cecf8..af8acebff8b41 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1164,13 +1164,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ret = ntfs_expand_for_write(ni, end);
 		if (!ret && NInoNonResident(ni) && !NInoCompressed(ni) &&
 		    end > old_init_size)
-			ret = __ntfs_extend_initialized_size(vi, pos, end);
+			ret = __ntfs_extend_initialized_size(vi, pos, end, false);
 		filemap_invalidate_unlock(vi->i_mapping);
 		if (ret < 0)
 			goto out;
 	} else if (NInoNonResident(ni) && !NInoCompressed(ni) &&
 		   end > old_init_size) {
-		ret = ntfs_extend_initialized_size(vi, pos, end);
+		ret = ntfs_extend_initialized_size(vi, pos, end, false);
 		if (ret < 0)
 			goto out;
 	}
@@ -1211,6 +1211,8 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos, init_size;
+	unsigned long flags;
 	int err;
 	vm_fault_t ret;
 
@@ -1229,6 +1231,24 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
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
@@ -1271,7 +1291,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe06..250a61c095f1c 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2608,7 +2608,7 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
  * The caller must hold @vi's mapping invalidate lock.
  */
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size)
+				   const loff_t new_size, bool flush)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
@@ -2633,20 +2633,53 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		goto out;
 
 	if (!NInoCompressed(ni)) {
+		/*
+		 * Another flush of the range, such as a direct read, can
+		 * clear AS_EIO before this one checks it, so check against
+		 * the error sequence.
+		 */
+		errseq_t since = filemap_sample_wb_err(vi->i_mapping);
+		bool did_zero = false;
+
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
+		 * A fault or mmap() makes nothing past @new_size visible, and
+		 * the page of the fault holds zeroes, so keep it.
 		 */
-		clear_size = max_t(loff_t, i_size_read(vi), new_size);
+		clear_size = flush ? new_size :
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
+				/*
+				 * This reports an earlier error nobody has seen
+				 * yet as well, and marks it seen, so that the
+				 * next fault does not fail on it again.
+				 */
+				if (!err)
+					err = errseq_check_and_advance(
+						&vi->i_mapping->wb_err, &since);
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2658,12 +2691,18 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
@@ -4189,7 +4228,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb90376846d..8930a0f3fb10d 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -381,9 +381,9 @@ static inline void ntfs_commit_inode(struct inode *vi)
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size);
+				   const loff_t new_size, bool flush);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-		const loff_t new_size);
+				 const loff_t new_size, bool flush);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);

base-commit: d885b1f17f3892fc1a065ddb7399d70e71b3c85e
-- 
2.43.0

