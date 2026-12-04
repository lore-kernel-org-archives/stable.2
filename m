Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356550;
	b=E/KvlREI7a4Tgoq00pKUtnFT2eVOonriBBxC17+2wisvaF1/GZGTj5LWF7VUusRalp6Q
	 ERZVzDVnQfs9fccBFpChcmtQOJ+JX+5UpAj1UoiQmuDZ4/m846AuPp2yp3/1e0BLrn22v
	 hq26wH0/7Kx/R3VLgBxbubtUYKJZ3jJL+bVssw3Z8gsYUtTzkoSVUx+hFS+KPQsjryrAc
	 15mesPpVfBnLW70eF5xM3sxQSk7RfXCkvwYdltdzxaN5uIBY/GqhJytGeD4AiuQFEpNmM
	 EAxXyyhDcawPHljKnFF5rfHgSfhTeGOLUSMH1q3chpYgtAut/Ov8BOFnUgsvH0AtlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O509MKzUZJi1KPVIG1saqF7zvFf2PHkQGRCkdHSQWGk=;
	b=P/RvWuMEsd6rzOzHKE3oM+6XTOWCvZzDDJ0fy4O9/TLZmbpP4RKJNuWOYJ8mqK/RR0Co
	 Rf4kFC7nMqojeCnK88PZ1fPoYZs0YxrpLpP+4nUe4xNrTaARELqUMA9NtENBbgjJINet/
	 NBVO8iAN4wBUEGir6KX50df2G3bV+i2k2cBsG4SbxlUJF94AhblZQ0i0yvYnH6cuPVpW0
	 hBnd8k4poEu2HVdY731yUXK0g+9KOWJrKkBD2nSxdUBLUnzr829/3/Ejo1UKvb+giO8Mp
	 perbokcqXg11zgIxZRcTwAyeSF4em7ofAx8PiEE8GEjickIvIxhQhSg1vzbGDO8hohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s3lkh/MQ";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F19606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3lkh/MQ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso261202a91.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 19:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356549; x=1796961349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O509MKzUZJi1KPVIG1saqF7zvFf2PHkQGRCkdHSQWGk=;
        b=s3lkh/MQi9WOXqhltyRyM+EFnW8cJqSP/WauOHrkVvEwppmmfDMKJMruIPWineMbQk
         vXosYLQ3wRjz6Mq0B2wSJ8zA4hKbQ/CrPTIA+nCgpKmnw33kbxLIjtEkst85rWQEDfUT
         nfzJAojLBotsbv5222iyb86L6aNVmRIFv9TZtZEISsOsvcJDMxhFkj7Y+9TTRRXolHsX
         nB8N+0yPdpJ+YYkqVtz222e2ijSu+VRJnDLPnN2aCRlbLegycScrtJ7GrKuqSLtzJbjP
         74NM5sS097hpxmuJ8WHXedwqgyoGprO9xobLJUhvaDf+x25KMWrneRYjTOWp/gbzuMpJ
         ozvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356549; x=1796961349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O509MKzUZJi1KPVIG1saqF7zvFf2PHkQGRCkdHSQWGk=;
        b=j/eAz5mm3864+Ori2DQ4RNYos3t+Zagqexbp24ZIOXinkNMWjCTSBsIKeUnTn37HvZ
         ywtkIaAtnJQa4UmVD9QVD7KnLsJsUWAvbrOT4KN9IBRJbX5TAdtQNat2dH/4/fimpNU2
         3qNVj7Bm6OmzQl/AIKv1d2L/2AME+D1+tfMgcowa034aDK/3LTwArqp/r8JatVaA0DC5
         RUVRSN4jXWbSfLze9E7RMNafFLT+bBO8Alkc4Jq8EdBrfjevtCXPnyVnp3EbnHnHuMbX
         p7S3Lqs0//TIJ3nxkkqsY9HG0jorn5PvlhJsDuUsnhMVL54KbuLlkf0GRtU5JlxM2G6l
         j/qA==
X-Forwarded-Encrypted: i=1; AL+hErH1zUB/hEe1x1+psjeJY3NMWkF+3XD3GDIKy+ePMwAs7NUOh3G+w0CJRj5+UmIYruBZOcevjCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YTTKPUTYOetfjAWLl+l6RH2MTw0jX8fhEIejZjvR6O4FJrcxW
	9SLKWg7XZP1uYArEyAuKHVRtwiZTiYqR+qDwAcQwhzMp9zr1qMCqrmRe
X-Gm-Gg: AZFdTZc8aIOsxQ2RQRhT5B5czL91vbKRUZG+2HUMMrnOTQbKCA7Ij/b55XGKQStSh9u
	scHLtqlEfVzS0+J3OIOJOP214/4MqcKkZmdSpiwmlJNI1N6QZGWzeOOJAchev9B+0ryq74X+FWr
	PgNOF4ZNwXA2xL2nml8CH+Ac5JBRFT3MFfbpgJWwH78eU9lnb1DBO636e3ggs3APb3IUsK1vqm+
	PEm+UEYZd7nJBKr4vB/Mk+f6k4OF3d3BflxYBSxn0X9fAd7z6++FyuFGBe4wMIm7+dVLVQkMZle
	Qn/mV7KtjZ3f3gX1M2KqwH0Q8/HE4JQcigbNw8VFg7E4e86oOTqfP1PHiy2Px0MytsTDAxS9zO3
	pDEiIO1z/lDoMwEmbM70umiKLkHup9Pyzrd9aBhCbig9uhUy2oY/fTnKH7dnogAXTJertN+hL7r
	nO2hPV4NjgrKm9waHcArCrjkBzSXQP9L1wzTbAsVNIErHtN1TjHCX6sOiaPrtEOe8kGVs6C0epm
	oPmJgFPtbinfYJeZtV5vO94fYbfIss4KQ3AWyW3Z8svNmmIlS2aktkg05HwSnEQHOpi3BZn+VKT
	QMAScLseuNwJpDbV+cd8JaKwvfN3pRbJxdpSftKySnOUMQ==
X-Received: by 2002:a17:90b:1642:b0:3b4:1a5f:8664 with SMTP id 98e67ed59e1d1-3b5e06913demr646253a91.65.1796356549024;
        Thu, 03 Dec 2026 19:55:49 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm1598648a91.15.2026.12.03.19.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:55:48 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v3] ntfs: zero up to a page that a shared mapping makes writable
Date: Fri,  4 Dec 2026 11:55:43 +0800
Message-ID: <20261204035543.2835520-1-zhanxusheng1024@gmail.com>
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
the invalidate lock, as a write past the initialized size does, and
write the zeroes back before the initialized size covers them, or an
O_DIRECT read that has already flushed the page cache reads the gap
from disk.  A truncate can shrink the file between the fault and the
zeroing, so have ntfs_extend_initialized_size() check the file size
under that lock, or the initialized size ends up past the end of the
file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v3:
- Write the zeroes back before the initialized size covers them; a
  direct read that flushed the page cache before the zeroing read the
  gap from disk (Namjae).
- Fail the fault on a shut-down volume before zeroing (Sashiko).
- Not changed: truncate_pagecache_range() in
  __ntfs_extend_initialized_size() drops the faulting folio, so the
  fault is retried once (Sashiko).  The retry reads the page again and
  finds the initialized size at the page, so it does not extend again.
- Not changed either: a direct read of the faulting page itself can
  still see disk contents, as iomap_page_mkwrite() moves the
  initialized size to the end of the page in ->iomap_begin() before it
  dirties the folio.  This is the same without the patch.
- Baolin's Reviewed-by on v2 is dropped, as the code changed.

v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next 660cb7022966 with 64K clusters, all free
space filled with a known pattern first.  Bytes of old data read:

                                            ntfs-next  v3
  the example above, [0, 64K) after remount  61440      0
  direct read of [4K, 64K) racing the store  61440      0
  direct read of [2M, 2M + 4K) racing it     4096       4096

The races use a test-only 300ms sleep in ->iomap_begin() of the direct
read, 3 runs each; v2 reads the same 61440 bytes as ntfs-next from
[4K, 64K).  With 4K clusters the example reads 0 in both.  The
truncate race of v2 still leaves 65536 for both sizes.  mmap, fsx
(buffered and O_DIRECT), insert/collapse range, aio, partial O_DIRECT
and the short write cases give the same results with and without the
patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 17 +++++++++++++++++
 fs/ntfs/inode.c | 19 +++++++++++++++++--
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05..1289fc9a18e2 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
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
+			err = ntfs_extend_initialized_size(inode, pos, pos);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..209f340f6dfb 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2634,6 +2634,16 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that has already flushed the page cache
+			 * would read the gap from disk once the initialized size
+			 * covers it: write the zeroes back first.
+			 */
+			err = filemap_write_and_wait_range(vi->i_mapping,
+							   old_init_size,
+							   offset - 1);
+			if (err)
+				goto out;
 		}
 	}
 
@@ -2647,10 +2657,15 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 				 const loff_t new_size)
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
+		err = __ntfs_extend_initialized_size(vi, offset, new_size);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }

base-commit: 660cb70229665c241b4ea5537491d7cd01c25ad8
-- 
2.43.0

