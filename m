Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553562;
	b=v8BlxQSjtLwRi5Pr4K8i0gGOFGitJBDNo96EPtSAWN/7kXNCGCsrDR2O4eJDn+CiGryH
	 YKcjHiWkoPyTXnV8krw7YcXQIxFIRDRh9dG7fwvdvD2zsHV00ZQ1AqZ1fL266iznix38D
	 ixUbOISgkx95zKdVe7ZEIFFqJ1wF/NBO3MYgbOMXwssKGNPyDymNl49wO4wwQSqMsMHz7
	 K6Wuyx5UkNrdeNJo4HtgQ/Nb4qbQYAifx17PxOBYCJAWRAsqGbuMB+p0XF9gCnArfhOGv
	 mVr8UI5wg3/Q+EXva3rb474SHwfwZfL+W4zrMBVoqo+4QgXjceG0Dv6LAM6hN9k1H3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
	b=aNLOZvMMAXN/jHRut9ZKbltLvFFMCUCMLhgfv3EyNUKSK83UdC6iF80FUtv5UVO6/EOR
	 YvX7yLx/ZXvyhv8BVFttTVTHpG6fYn0ohfaUme4c5kxJHPakseiayZG7lwXWGv8x11Ubh
	 1FZyuJhn++p9oshpX5+GDfOQDSecIqWZQ8bVNWisnIbDd4Z4aX1a6zpqw0XSXUc863F+f
	 +TYsEPcBz89P9YYKyuzz4lXJlfY91VF50w0/Veeux5XOoptBYWlYHRNFq0Doo2+WDZQZH
	 EMLp+sVEFI7UMvHkTuOxGUDCjuFXOaRvg4NVjm1Mk1rbUcjxvexqXDR8fRcd7jIUGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYdPuhuu;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE72606A68D
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE72606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYdPuhuu
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f71330bc20so53786385ad.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553561; x=1799158361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
        b=wYdPuhuuhjRsMO8wvQISkQWYZvgbBIHi+xj1OyaCKOa+9ZGNbz1NDZtGKtp+zDyvGX
         JorvCnjJ9FKlGZff/0NvHmgrwkdoP9irP9J1/TSYEbsdkqlDuiz6HisoKzWsLAm9+mB4
         8k6vCeeN4BqVdlrQVLtzkjd4vZpc0CJL9jxEUO9SS8Ix6KEN5Hf7nSQVHSq7o3c5WEKu
         pRrF9w4mzHviwfavr2Qub6YGNfpUmKwOy3KH8BNYgGewlNI2wtnpPASmdEnotqWEE19i
         LDQPE1ev11ZW5NUFZuwy8uPr7Z/m1J8O/t8pGfCI+l7YkJfTbnAc9LiIV2hv3LLtDH7k
         zMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553561; x=1799158361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
        b=f9W/zzkz4m0PTshk3MDMLNg7H6H1qbzdS4nPJat5e/omHSKa5k7AZs4Jtf37rZjw/1
         0J8cdsIo3/KpIIcDpqgQXHo6US00RYKwl9UIEJvD7HHhNNlZEgSSEJ7rxjMqXsJx5nwl
         SdQWc4lph1KDXnrMNdR/g1g+Yoxw8SD7j8BTDrqBZL44gm5uAbitEFjhGzOHKAz/PmH6
         yBzwtked0Yfw++ILGMBv8oxRSFO8CGDjcF0nFlnvhLQ3PJlHQpNuSdnubXLCYROd67z9
         ZuU513fDww83ftdQaihxejEHjNLs+nTfWgMAQEg6Ma1+Tr21/PBWmTU7Cnw1i7iipnVM
         EdWg==
X-Forwarded-Encrypted: i=1; AL+hErFqbrqFMi1KXq13QPkOwHoUDzu88nzk0iEhH1t5nyTjrqJGjYl3vuaGQ1do4THOUZzsdgpg2uI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXWroVbAoeeO/nFFovhyVGIgGpfa35BPiIXEmuebudFUGS2cV0
	opwdYYgzrp+KYP4HX+QwCz07UcWt9p4qiVkph9iCLK/wmlVURWrG/P+Q
X-Gm-Gg: AZFdTZcPazjMjPmemXYMZDtAnWtlWmDn2KEeooLgDIFpPWOfgcjmwZSJ/mw7xGd61Tz
	XVyt5KwN4KQzQ4Fj3ZQLJZl1fsiqEWU/hWTUVzSuzVetys59TiGBd5scJ1guGgl81LlmdXphSo/
	zKMUagNN6bF8ayRVFpz5k7vg5TcNoFtzmjs9QSnFQOhl8IA3Abe3lp+/q3D4inISKwODfS+ck/e
	Mcgc42IfHd3C/V/uVEF3JW6qzuKt7Vl+0JbxVVVt5pmIZAirgBx6OjKvZYIXwOoW4GXnZIKoqfi
	Vp70Am9zJG4Dw0NBlMoBgE20GIv99DtVkdNsCyC6uocX+RvvboagCFtV5MH/iEoTJ5JXm1Qllec
	To1236jIsY6rLLIaYdmqniW0x8E2uI8T9+U1XNCbVfHauXzN0IbYBXVBVgj0xj5D9NqCTPgzRUO
	kigrJ39zynsmNCVZv50rAhQbeLQFmiQ/W1+eRxcC7EbUn6aTKivKk0qCLpV6JUKVzlPwRd1plSm
	f/wNDJFHSoIEkU2SQxPALp93WD0IYskXiQ551YMquS0Yiq7yPoV6X+MYD+giyFBLJqDQoJpkB5C
	Wa2qTdl3J4JuS4g5TLyijRFgJKEB7XIVCuE7xaWMiuN2ad3rXEduQ5XtOh89Y0Tqw+0f
X-Received: by 2002:a17:902:ec86:b0:2f8:4ac2:ef7 with SMTP id d9443c01a7336-2f84ac20f9dmr20810575ad.59.1798553561142;
        Tue, 29 Dec 2026 06:12:41 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm176808625ad.74.2026.12.29.06.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:12:40 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v10 2/2] ntfs: write back the zeroes before a fault initializes them
Date: Tue, 29 Dec 2026 22:12:30 +0800
Message-ID: <20261229141230.1692015-3-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
References: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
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

A fault does not hold i_rwsem, so an O_DIRECT read that flushed the page
cache before the fault zeroed the gap reads it from disk once the
initialized size covers it.  The initialized size can also reach the
disk while the write-back of the zeroes fails.  With 64K clusters, map a
4K file 48M, fallocate() it to 48M and store at 32M while O_DIRECT reads
of [0, 64K) fail: after a remount, [4K, 64K) holds old disk contents in
2 of 4 runs.

Write the zeroes back before raising the initialized size, in mmap() as
well, and fail if that fails.  An earlier write-back error that nobody
has seen yet is reported there too.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 fs/ntfs/file.c  | 12 ++++++++++--
 fs/ntfs/inode.c | 47 +++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 51 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e68214b8af4..e639187276cb 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1367,8 +1367,16 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
 
-		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to, false);
+		/*
+		 * This writes to the disk like a write fault does, so take the
+		 * same freeze protection, which nests inside mmap_lock.  On a
+		 * read-only volume leave the range to the write faults.
+		 */
+		if (NTFS_I(inode)->initialized_size < to &&
+		    !sb_rdonly(inode->i_sb) && !ntfs_emergency_state(vol)) {
+			sb_start_pagefault(inode->i_sb);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
+			sb_end_pagefault(inode->i_sb);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index a6357f675a6d..8a10cb7d3152 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2712,11 +2712,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
-		 * A fault makes nothing past @new_size visible, and its own
-		 * page holds zeroes, so keep it.
+		 * A fault or mmap() makes nothing past @new_size visible, and
+		 * the page of the fault holds zeroes, so keep it.
 		 */
 		clear_size = fault ? new_size :
 			     max_t(loff_t, i_size_read(vi), new_size);
@@ -2725,10 +2733,37 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
+			if (fault && did_zero) {
+				int err2;
+
+				err = filemap_fdatawrite_range(vi->i_mapping,
+							       old_init_size,
+							       offset - 1);
+				/*
+				 * Report the error through the error sequence,
+				 * which also catches an earlier one that nobody
+				 * has seen yet, and mark it seen.  Clear AS_EIO
+				 * and AS_ENOSPC as well, as fsync() does, or the
+				 * next flush of the file fails on them again.
+				 */
+				filemap_fdatawait_range(vi->i_mapping,
+							old_init_size, offset - 1);
+				err2 = errseq_check_and_advance(&vi->i_mapping->wb_err,
+								&since);
+				if (!err)
+					err = err2;
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2746,9 +2781,9 @@ int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 
 	filemap_invalidate_lock(vi->i_mapping);
 	/*
-	 * A write fault looks at the file without this lock, so a truncate
-	 * may have shrunk it since, or made it resident: don't initialize
-	 * past the end or a resident attribute.
+	 * A page fault or mmap() looks at the file without the lock, so a
+	 * truncate may have shrunk it since, or made it resident: don't
+	 * initialize past the end or a resident attribute.
 	 */
 	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi)) {
 		loff_t size = new_size;
-- 
2.43.0

