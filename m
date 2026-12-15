Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319577;
	b=q0323MWFiC9kJeRR4oiGLTfnOdg1uIwdsvIZTWuiIraf2qn0iY8Uyjy44QgcWOysRSEi
	 cNK9kTv+Zr96L5qjfZ+4wqtafxGmnSOC4Ti/n7+4SsFj2Uh0xevoGCySHd5V7wmCLAYG0
	 PtkTpnXLQrDNuh21JoFNGN/hGAAaQKkhBMiDjim73JCWus/DTYQltr1zUHlam7Xn8lVHr
	 IIN0il2VFofZQWJYrQVcAzxC3xk6j8HSruXRhNnh5dGa/v1iXtlHzvW8c7MS78z1Ysaef
	 /mu3vp2r/uSdo+2pAoVm32AjO01Iiu7Mnn65fXRDFRdABNx+KmAZeZjycEqCVLVW6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1GbnnHVOdVk37Ib9QFvwKat90IepXasLMvC04YmTsgY=;
	b=JLbwnQHBW3HDB757lV4J6trFRQ+/oiOQe0zB0wSXJ99NtXPj/eBDuH8SQYIyThEpnISt
	 QcRi1HeeSPYEk/gMJGPirb+uDKKU9iIilrAy6LhSGl87Eoj3QYtdWIog4XNuiMoQXBFY1
	 EeJgY6hki5QurDKUH/iJY+GkM2GgsRuZqPPY/dcUJUwiMfGQ/0vfHBsrTMxzmEMFp3MKP
	 zTAmyC4dWcyDGZSPAXhyZ/mcwc95gFVCYQ668yZPqu30YBhPJnOIHVr5L/UT775eLhWF2
	 RKcWbxQWSRmSbJiYOui33oLYP9OJ0IHnOVwDxhFtJD3NBAtWcPTsy7aSMUO71GnsLkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUp42M5B;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878BE606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUp42M5B
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so3127335ad.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319577; x=1797924377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GbnnHVOdVk37Ib9QFvwKat90IepXasLMvC04YmTsgY=;
        b=NUp42M5B3VhqdbvIJsyuA8SXKbZKXNCQw1gnjFPjeiMmbUFvf/g7GJVAm9hsWQEl2P
         1qGgHV1RvuH3sY36n2DlyLjpCDWNMKqdAcjaKNUW0F5ZXnlkpXiobNWR1SETsUjnUCOs
         vJul1vnIq2+vk1ts9/f81xL3m+rxDbpV+LqvG0V2To25OUbJZtcDY27mNqdLzu6G+SNA
         qZiozTC7HmPGIQQqF+rbpPOe7QfoOW1e3QPZ+uFOPTKnx3s5/hg4uajPLnfNEOOs+Dqk
         grtaEe+WBcuxq+M6ggwBxTZx+e+wPUV9n2ZxXvERAVE4ypQDxfz65Kld+WsMRf8frTgp
         BwmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319577; x=1797924377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GbnnHVOdVk37Ib9QFvwKat90IepXasLMvC04YmTsgY=;
        b=w4ehYQ3hX2vNwqCeaidQI7nqFHgIShHrjaS+5TC2sY2ghw/7FnksRVy5e6BAZAOXtt
         lUR+alh4BCNbBjOFaAvBwbkL7m22BlBh219hJnmb7nhmDQto6P/SpHoat/gCryKYLByJ
         6a+1aZNzcqVYNgT2+ba0Wv9IzSI9Brs7Qr1k0dQ33DlNjLN5zcJou3HXXDYa8rFdclJ7
         N0UiRdn99WtffvEOc+MpgDGFjonSOVe5na/UIoeOuSWl4Zgr8kOm7/qJ8g89j65IMOem
         4MmtKSu+hBFMqw5gcLfu78plFijNkSyq0LyFB+XeePGg6dfuFpNgZGS0IIGSLs4BWpIA
         +GCQ==
X-Forwarded-Encrypted: i=1; AL+hErGO1M/SuZhK2rUGT0nrQImDlY8ueu8CWgr2W1H/kvu4NL3hlqX7Q/W1IKbX5SCFacmSSIPIJwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7iKisudptt/qJog7pZKu4NcS7GaIrpcwobP2TgOiFCugu2n69
	M2mcccclbmDuq8beX7ZDmsA2glExEgtlrO0zJdwFPKqsGdfd+XNn7IiH
X-Gm-Gg: AZFdTZdh7JB6e/HnjxMRk2XyTGp2f6FtL3yeKal08lrscQ95hdhyhcHRymWG3A0svTl
	hZuDtnTV5h55QPOy8Cz2Q/DNXyOADF6u6fTKpkHzPQxAcgPVTzcOaUdCygE14xFBGEtGebtzy2e
	jez21kh3nYSnXN8ZhtkI4O2wDbctc40tKRvdgzII3QWOvtGXyuux62DFqbakC8USkY3qZEIdboo
	Qh7y4LT/GQDunJ/fu7f1TSSh8B9w2M7/tACaPspS4QHS7z0lpUMzenziUCInjNYMcIwZKlC+NYI
	kNSMqS9Pn4VwBFOu/dQf5tQeG5W44cxEY0040rx4eykJ/l3DJBDa1ac/w1kjqAFDAxxqml/CNnC
	ajBfcGSMAGuj5I4QBV5liu52awNUOWfOVG52p1s55o5WEJOcxNBNg5eWjRDJr//oN0jwWfg2kOh
	0hAFMco/03FmS3erXxGN0GPpB3a+uZiGrk8PW10M7NaTjNQ/nkwrAp8SurxCMserdKXQCE9QJ0V
	d2bkYNmMww3kjh2RA70AnKssESPNJfEQ+WajeBC9ucSVDglVKatENeeyJPzov4NamkP3xvVzSW6
	rzn5bc+UHCfdXyOGoGBzO5NYIOXIdG4VwMVJ2owsW9Xk1oX+F1iDkp0c9g8hQbOiHXo=
X-Received: by 2002:a17:902:ecce:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f50459f8e9mr12409405ad.13.1797319576851;
        Mon, 14 Dec 2026 23:26:16 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfd1d0sm9392995ad.76.2026.12.14.23.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:26:16 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v9 2/2] ntfs: write back the zeroes before a fault initializes them
Date: Tue, 15 Dec 2026 15:26:05 +0800
Message-ID: <20261215072605.3052861-3-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
References: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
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

A write fault does not hold i_rwsem, so an O_DIRECT read can run while
the fault zeroes the gap in the page cache.  If that read has written
back the page cache before the zeroing, it reads the gap from disk once
the initialized size covers it.  The zeroes also reach the
disk only when writeback runs; if that writeback fails, the initialized
size on disk still covers the old contents.

For example, with 64K clusters, map a 4K file 48M shared, fallocate()
it to 48M and store at 32M while another thread does O_DIRECT reads of
[0, 64K) that fail: after a remount, [4K, 64K) holds old disk contents
in 2 of 4 runs.

Write the zeroes back before raising the initialized size, and fail the
fault if that write-back fails.  A direct read that writes them back
itself and fails clears AS_EIO, so take the error from the writeback
error sequence sampled before the zeroing.  Clear AS_EIO and AS_ENOSPC
there as well, as fsync() does, so the next flush of the file does not
fail on them again.

mmap() of a shared writable range extends the initialized size without
i_rwsem too.  Do the same there, inside sb_start_pagefault() like a
fault, and skip the extension on a read-only volume.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 fs/ntfs/file.c  | 17 ++++++++++++++---
 fs/ntfs/inode.c | 49 ++++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 56 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index b3393147c962..c9ce2522cfad 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1272,7 +1272,9 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 			return VM_FAULT_NOPAGE;
 		}
 		err = -EIO;
-		if (!NVolShutdown(NTFS_I(inode)->vol))
+		if (sb_rdonly(inode->i_sb))
+			err = -EROFS;
+		else if (!NVolShutdown(NTFS_I(inode)->vol))
 			err = ntfs_extend_initialized_size(inode, pos, pos, true);
 		if (err)
 			goto out_error;
@@ -1316,8 +1318,17 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
 
-		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to, false);
+		/*
+		 * This writes to the disk like a write fault does, so take the
+		 * same freeze protection, which nests inside mmap_lock.  On a
+		 * read-only volume leave the range to the write faults, which
+		 * fail.
+		 */
+		if (NTFS_I(inode)->initialized_size < to &&
+		    !sb_rdonly(inode->i_sb)) {
+			sb_start_pagefault(inode->i_sb);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
+			sb_end_pagefault(inode->i_sb);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 8eecb5e007e0..21234983c3ce 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2605,7 +2605,7 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
 }
 
 /**
- * ntfs_init_size_limit - how far a write fault may initialize
+ * ntfs_init_size_limit - how far a fault or mmap() may initialize
  * @vi: non-resident inode
  * @size: the initialized size wanted
  *
@@ -2662,11 +2662,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
@@ -2675,10 +2683,37 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
 
@@ -2696,9 +2731,9 @@ int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 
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

