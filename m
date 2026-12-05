Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462696;
	b=DvzhFVVjCyfV6ZQbIkoGxCpovMECMiS0e5gKe/06whmieKSod7j/QjzdQbOwMp/1O2nx
	 20SXNodh71wSMGE0/WUOK2ZtAc3pFM4QaEvJ1pf7dRrTiOLgJ/a1Jmd5V//pDN76DdYwm
	 BHRmwzzc1Zj1Qqc0hr5IRq+5jcRklRiUNECgYxXQv+wqWXOgqmadRO3LHR6FFJyuacegd
	 bzO7V+yVtbL673ca1HG/tJNsC6E8isAmcwZs5U9lPFvmUg2Lp/yJHs3sMLyDYlC8Q86GO
	 dzHOmxc6OqWmxyNpga7BQ60lUsNQO51Hb5Yof217EM1ZZGvFndwktNEiaHBw4wiWE2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nMKAQWVkWyPE5xveU6LkTpQSuLOw0pFobJWO68SYa+s=;
	b=seIElE0IhDXiZ7k6kkNKUBbIOYlLwRZHS40aTAruCiQNo9w4ZeC9205bLBVfYgmNpvOo
	 waXsVSeeydHpaFzbblvVjrnByUX9RyozXL3qX7X1QFVfcGC3pHKUVIdFle9yHgDwnYUT8
	 SYygBJBH7M3REZl2dvfEaUa/GCaIazqlfrOgcxhvAvjwNhbFXSGuic41Esig+PttH3nW2
	 4J6d0FvaX6dZGa0mI2duaBST3KfHx8dcjKdIYgx0MCTXxLzztO1jNInD0zLcGxU9HaG6F
	 f43Q/+5WHQqN25LIzqK6wAqAB1nFjDbamVCAQOWQxmWGTzbTRZUtneNp4UDcRA1LfkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JdqnPHQz;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DE4606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 09:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JdqnPHQz
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8df56ef2a1aso307315b3a.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 01:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462695; x=1797067495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMKAQWVkWyPE5xveU6LkTpQSuLOw0pFobJWO68SYa+s=;
        b=JdqnPHQzTQeRekRMk8diKBPHkh3sKuWA9C77NyrnvmhS7P9tU5GM2kiMNp/0pn1ahZ
         XVISBjOM/IfSVPI73VObQEzw4ghwbBp2lSzMlk+nn/B+QHIjmPaaC5TBRj+0fmzxhrGZ
         qEcn4Bt12ELoRMYwJjcu3NjLgIGCv3STCKBvw48OTwQ/qKEaaiU2PUyze/PdS9+YQzIC
         /giIA5dpg8BFL8+ZmQTvn26Mf50+LfPg7LoD2Eq7sM6Da8ji7LhrcCD73MoqkcvSJDMe
         yfdn2FMhKPFrfWLEiCMwsFYG2GH9uAC/htWAVaGfeWmsOs3n9DNHJR1VEuRGGJzXOy1L
         kmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462695; x=1797067495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMKAQWVkWyPE5xveU6LkTpQSuLOw0pFobJWO68SYa+s=;
        b=NO2uc0G5qpZFWlYGdLJxlg40t1YeCIj5AaOAH4JkV7EjiWe0qUd4D8rTv5d7nsA6fB
         sQnGuJAeY7lDc2Ofo0ZTlkf8PP4fx4cGfo1F7vV7QumMcvbwkr6LBlbVjrGKMmLSw2fO
         ufNvuTpYEuPxggtRg3ipuLOUKzbjJRqGKan21tkFELLfv5kiXkk8NtEOT5GVNwZ4L66g
         CqNVLISePaDQ8PPNQiO6QQTRKSj0TVLM+OODT/6G1VyK3hHPZdosWqhIEMD8MzbwNpU7
         VIjvfAkB/2nIopSa/aCGv4RTbwI+ipoJ7LK1pkhD5uQV1jZo+QD8TAIlnF6HinUq1kCQ
         TyuQ==
X-Forwarded-Encrypted: i=1; AL+hErFrpFrRmUaC59ktie8chdbOSZGURyv60vigs/hr6tXgylHXC1oZ1UGuYYfJmLSImVooIV/ASaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e9j0KQ4gkx2ZiTwJj+WgakFsC+Q++kSGTLD5RQS3R1bz3J4Ev
	6dLhRBZ100atBegxEs4A88d3Y9ReQNycQw4BbJz40WDvhDiaZKN37qYw
X-Gm-Gg: AZFdTZf+AGf8+3IYVm8lnCbU4YGlmfb/QH65Q+FPmKAjk1AZp8eLus9qSQQOdi7MyYp
	Bg9mgkpkPyk6xX3e6ZGOBluM+I2njSFIJl13AWlsrrGN+tSA/rLAYiLlebnnkGjubuhHq55bp+w
	6cjk6i3ZCthj+ZlVfYvmzI2S5uK3rgYTdvYdpG1iKgliZ38gCty9zGqaeJUzcmY0FZlwYv5kAB8
	YtdlTguaSzsOX21XK4g6PMc6JcawPGgOW4a8PL4k5SDfXrqTq3JjVbQTzBAYEC7+4SfS4cvConC
	AscceqUDWsZSS4/o1dBhXaNCkWo9IRrbMtM6dEH32IbpOBZEi66Mnfl1LwXxzwJrdRqZ7VgWmC8
	3htnampSKHvYYp08gI/YknAw+2FmqnLMANEvVyqcy7F5+pGq4AUD1A3OaZKY2F/kvpBSOHVqhZN
	X3k0pSpcgPee/h3LIblly2BMtR+OHzd1hxZA+0RbpctpCzugzkLRunySfuXH9xbSPM+zaa834ji
	fiC/gO7oAephbdXhsV9azlST6S6aCkGK1f6y40me5+CWxnBDIVNbLag5eK9kF+CaA317R3cd4/l
	b2k54wKCPaLoA1rCIy4Tm3LFhSNxLwMVElEnoclKmF+H7g==
X-Received: by 2002:a05:6a00:bd10:b0:8a3:df84:4c14 with SMTP id d2e1a72fcca58-8de2ebaf8e7mr3962943b3a.57.1796462694821;
        Sat, 05 Dec 2026 01:24:54 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm3221621b3a.34.2026.12.05.01.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:24:54 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v4] ntfs: zero up to a page that a shared mapping makes writable
Date: Sat,  5 Dec 2026 17:24:48 +0800
Message-ID: <20261205092448.3416486-1-zhanxusheng1024@gmail.com>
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
mmap() of a shared writable range extends the initialized size without
i_rwsem as well, so do the same there.

A truncate can shrink the file between the fault and the zeroing, so
have ntfs_extend_initialized_size() check the file size under the
invalidate lock, or the initialized size ends up past the end of the
file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v4:
- Write the zeroes back only from the fault and mmap().  Writes hold
  i_rwsem exclusively, which already keeps direct reads out, and with
  v3, 200 one-byte writes 256K apart each waited for a write of zeroes:
  199 write I/Os where ntfs-next does none (Sashiko).
- mmap() had the same race with a direct read, also without this
  patch; it now writes the zeroes back too.
- If the write-back fails, the initialized size stays below the gap
  and the fault gets SIGBUS (Baolin).
- Not changed: the unlocked read of the initialized size can tear on
  32-bit (Sashiko).  ntfs_attr_set_initialized_size() stores it without
  size_lock, so the other unlocked readers have the same problem; that
  wants its own change.
- Not changed: dropping the faulting folio (Sashiko), as explained for
  v3.  It only happens to a fault past the initialized size; faults in
  order find the initialized size at their page.

v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next 94ebffe9b5d7 with 64K clusters, all free
space filled with a known pattern first.  Bytes of old data read:

                                            ntfs-next  v4
  the example above, [0, 64K) after remount  61440      0
  direct read of [4K, 64K) racing the store  61440      0
  direct read of [4K, 64K) racing mmap()     61440      0
  direct read of [2M, 2M + 4K) racing the    4096       4096
  store (see v3 notes)

The races use a test-only 300ms sleep in ->iomap_begin() of the direct
read, 3 runs each.  With 4K clusters the example reads 0 in both.  The
truncate race of v2 still leaves 65536 for both sizes.  mmap, fsx
(buffered and O_DIRECT), insert/collapse range, aio, partial O_DIRECT
and the short write cases give the same results with and without the
patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 21 +++++++++++++++++++--
 fs/ntfs/inode.c | 29 ++++++++++++++++++++++++-----
 fs/ntfs/inode.h |  2 +-
 3 files changed, 44 insertions(+), 8 deletions(-)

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
index 3aac1d7d310f..4a99d1c56168 100644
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
@@ -2634,6 +2635,18 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that is not excluded by i_rwsem and has
+			 * already flushed the page cache would read the gap from
+			 * disk once the initialized size covers it.
+			 */
+			if (flush) {
+				err = filemap_write_and_wait_range(vi->i_mapping,
+								   old_init_size,
+								   offset - 1);
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2645,12 +2658,18 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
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
@@ -4176,7 +4195,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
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

base-commit: 94ebffe9b5d71d008bff5ff3c202d4980a6f2a55
-- 
2.43.0

