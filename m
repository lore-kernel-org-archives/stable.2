Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701228;
	b=UevG37+MircOlow52cry9RVdq6H+3X1RglarHg9m32IhjjrdIfqqq6UrVttFiWTAguRR
	 mmZn/KswVoJFmE09gEP3BMUYZD3PI9nfFlXBZaCupC3q9bjckVEBaXxfUpi/2KWSJJHsU
	 2pkVBy2/ngc1uz4A0vdFikE4/E8TM90zloWjoCsIDLRgrZHN6RF03AILzzV+eoqPX0K4e
	 HFwrwwJEXDVO5SxPMFRdb0EKP1eThTNfU9R9UScYCcUU9gFj8Vv23KbWm6av8m57zbVq3
	 RDRCOcxy72awWAavjdkO0+WlKWrl9sEertElhy9lhd8OWYh/aosBmODB7SJSq+nYd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sIOHaoXb0Lp/fqK43nf1KrcceEdQhFtbVE1yIOUep2M=;
	b=0/jLXHGRrdXxmluk+0u/oHEDY1UMdEfEyf3wUauc6tPKVbDKM4BpfqE0zADysriZb3TT
	 PFL2HyKMNQJlfa57V4Sqa0ZTUNopAx+fLgeZ0GNCxyN2jdfnkF/Pwz5tLXRliLR+sV9a/
	 0dltS+i/b0yYmfPxXdDrjY7rnwr/Jf92wz6VtfrFLUPGLDhG8aczRx+5rgwYxdXIaX+Lk
	 xs9EHOF+/1bD+85XdC+lWjrFOhXKjY9B1OJQKlaUsuwelc2RD2njOgYECnK4qYFcB/frh
	 1gO8ijlOw4EU9CDvrkfQJmYo+Cxgc05iLhgbDPIY/2lq1MpwP2EcwKrF8r5FxqXhYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HThD5IML;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710E4606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 03:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HThD5IML
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso2522506a91.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 19:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701228; x=1797306028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIOHaoXb0Lp/fqK43nf1KrcceEdQhFtbVE1yIOUep2M=;
        b=HThD5IMLLUQT4avssQpBuDhnbkj3KBMHYitK9iCBvWnVqRW3w7dLgafgqtKgWEoXGN
         9xVAXK/cnFLjlvtLk7LQyrfZHvemI+TtrMt3O3iV5oHObSHmymMiQLHXnwGQOmrw7DT3
         6cSBmesbsJC+7iEsdYzm8f5jzPPxgf80tiP3/rngM+B00r9eLRfpCU+Yq7JLCu07AjO7
         2HY5Gqj/FEuNRmbRCJB4G7VSOlEwe7Sas/2jNFTJPCMbIOfE6oVQegWrbYeCq2WGJBtx
         ap6Aae21cn08H8Id/8x54IcwGojM0rliA/axoeMXNuG/k++bgJuWTohA9zIkAfV5ZhGR
         OSHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701228; x=1797306028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIOHaoXb0Lp/fqK43nf1KrcceEdQhFtbVE1yIOUep2M=;
        b=Trs8e4c5Jwm2R93VI9TgyGBACSAIfDF5zyf0K6c+nInfyqlXH/WViw+cVob469luOu
         Mq5qC/VXzqf5Q3zydErN7zT4tyP3vdP15Z3qBVcSdSFtyClxQVF15c/6kaSSPfNDSQHO
         sl16EAE58qpUCC3vI9/NVEOFi5aaruGIwrEarvz1PpBtBJqUxgpe4svPA+wkh74XWgq0
         2AEZOoW46O0xT9IWXxM14aUwENfiHCCmGCDDiyULrTaDTvW7Cu1obSQHIcPfBLzxsZL0
         /Cr6nwoMg66w971p8Wjp7CVKUHIqSqsfWQA2H+6JB1QQ+C/uRkvYYybC4JVVUwCLdPVS
         lhTw==
X-Forwarded-Encrypted: i=1; AL+hErEH8M6M/v3gLa4iAN3Hcgq7zBbuYlvOlQZh7YcXVl7YCnkIruGTwD7HEjqQCvLncKQxRX+vpWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmjmclbUJh8fgJmjqyB6cwlS2RIuUzbHCMUfx2f3K1st7RacVt
	IWE0We7nxKNC9VjGqs7an81YtW5Ik3d4CSRpVPTrux/lKf3jrtmahrKQ
X-Gm-Gg: AZFdTZdOVMpe5I2b/Dd66ucdHB8pTBLhBPUJrb/AbJOZ5DJ6YwUzzyML/82ONm5zPRQ
	Gy918ASeWqqVF4PHuAFJot4YV5FyfBAlKRWdQnDzB//qxrh4n0vazGUPctPHLGJ87fwn/pMRLSM
	ji7DRs9usHZbYn0HGaK0s3PQZCUvtVy/1CJ0Gje5QzvJb8JL8gjj6cQ1rhqNguyzam3vz0neC+e
	aYp4I7TuZ75/ceZTSYza+quOm59j/zRX6Ssdf0FkFEfkQgWvWU3COyEhlX8o+iwYfLXnH1bpbdd
	KtRpZtuvhGyyYzqLQzfgKbvby9y0CykBLRYyEb4pzMDzeP7PozWyFomuVwAdiT12uHt4FXsmCgw
	yEH4onbfHAaeh/PnFme89+SWy4wKldRUA4OSkA/RKp/bFwZv2grQCOTArRriZsbmpCWo02lLSkk
	ObRxKcyrakiew+k7SCydFbIGuSGSORrYf7l/b6nlz3wu+mf7Vj1Oe3O2y8Y0J3fzbWdRpCol36m
	NPnadGhpvAupfOwrphVqJuTZcvOuNh4lfdQP9EzVpixKsuSdQAOSkEWovMU0kpem4LrAtvE38LU
	rWq0nKpFptc8f3LSN3dKcWbRA8i0TsIHiDVs4VSWAO+lw/XZMVU6p3pI9GRuMqeHtxw=
X-Received: by 2002:a17:90b:4b02:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b5e063ed4cmr10955900a91.21.1796701227612;
        Mon, 07 Dec 2026 19:40:27 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54416sm1914277a91.13.2026.12.07.19.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:26 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v5] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue,  8 Dec 2026 11:40:21 +0800
Message-ID: <20261208034021.349671-1-zhanxusheng1024@gmail.com>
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
the invalidate lock, as a write past the initialized size does.  Unlike
a write, the fault does not hold i_rwsem, so an O_DIRECT read that has
already flushed the page cache would read the gap from disk once the
initialized size covers it: have the fault write the zeroes back first.
That direct read can also clear AS_EIO when it writes them back and
fails, so check for an error against the writeback error sequence
sampled before the zeroing.  mmap() of a shared writable range extends
the initialized size without i_rwsem as well, so do the same there.

A truncate can shrink the file between the fault and the zeroing, so
have ntfs_extend_initialized_size() check the file size under the
invalidate lock, or the initialized size ends up past the end of the
file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v5:
- Check for a failed write-back of the zeroes against the writeback
  error sequence sampled before the zeroing, not with
  filemap_write_and_wait_range().  A direct read that flushes the same
  folios and fails clears AS_EIO first, so the fault went on and moved
  the initialized size over the gap (Baolin).  The sample also
  reports a write-back error on the file that nothing has reported
  yet, so such a file fails the fault as well.
- Not changed, raised again by Sashiko on v4:
  - The unlocked read of the initialized size can tear on 32-bit.
    About a dozen stores to it do not take size_lock either, so that
    wants its own change.
  - A fault past the initialized size drops the folio, is retried and
    waits for the write-back of its gap.  The gap has to be on disk
    before the initialized size covers it, so each fault that skips
    ahead pays for its own gap; faults in order do not skip ahead.
  - mmap() now waits for that write-back under mmap_lock.  It already
    zeroed the gap there without this patch, and only does so for a
    shared writable range past the initialized size.

v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next dfefdcb22d58 with 64K clusters, all free
space filled with a known pattern first.  Baolin's case: a 4K file
mapped 48M, fallocated and grown to 48M, a store at 32M while another
thread does O_DIRECT reads of [0, 64K) that fail through fail-nth and
make-it-fail, 4 runs:

          store        old bytes in [4K, 64K) after remount
  v4      went through 61440, 61440, 0, 0
  v5      SIGBUS       0, 0, 0, 0

The cases of v4 give the same results: 0 old bytes for the example
and for a direct read racing the store or mmap(), 65536 for both sizes
after the truncate race, and no write I/O for 200 gapped writes.  mmap,
fsx (buffered and O_DIRECT), insert/collapse range, aio, partial
O_DIRECT and the short write cases give the same results with and
without the patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 21 +++++++++++++++++++--
 fs/ntfs/inode.c | 40 +++++++++++++++++++++++++++++++++++-----
 fs/ntfs/inode.h |  2 +-
 3 files changed, 55 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05..4183e8cbf543 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1135,7 +1135,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	if (NInoNonResident(ni) && !NInoCompressed(ni) &&
 	    end > old_init_size) {
-		ret = ntfs_extend_initialized_size(vi, pos, end);
+		ret = ntfs_extend_initialized_size(vi, pos, end, false);
 		if (ret < 0)
 			goto out;
 	}
@@ -1177,6 +1177,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos;
 	int err;
 	vm_fault_t ret;
 
@@ -1195,6 +1196,22 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	if (NInoNonResident(NTFS_I(inode)) &&
+	    pos > NTFS_I(inode)->initialized_size) {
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
@@ -1237,7 +1254,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..c0cce6a56434 100644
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
@@ -2620,6 +2621,12 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 		goto out;
 
 	if (!NInoCompressed(ni)) {
+		/*
+		 * Sample before zeroing: another flush of the range, such as
+		 * a direct read, can clear AS_EIO before this one checks it.
+		 */
+		errseq_t since = filemap_sample_wb_err(vi->i_mapping);
+
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
@@ -2634,6 +2641,23 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that is not excluded by i_rwsem and has
+			 * already flushed the page cache would read the gap from
+			 * disk once the initialized size covers it.
+			 */
+			if (flush) {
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
 
@@ -2645,12 +2669,18 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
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
@@ -4176,7 +4206,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index 8c1929bebe44..622c89a021ee 100644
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

base-commit: dfefdcb22d581ba4606caf43720efbca72d6dd59
-- 
2.43.0

