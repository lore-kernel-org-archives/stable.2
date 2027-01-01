Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803676;
	b=jQ504au3Ql5y0XsUu8jaylqufvcnUtImE57Sa+pnDBioVnBkxJ9GmvkAnJXkwHOGFpib
	 e1oOdk9UVqUZR9Kt3AcqVjTLzUse9HPaAI2u1NwgOgu2bF4ncPpriwCthSq8olZW6TFVz
	 UocXp1x8YtY0eB4s1eBh3oOwho2FIfNf6b/Fs7gwGF44+6r5c+n5Rxx3p19RiuhjiTa4b
	 8JH9/KjbLFv2YMLGoDQ+mh0XSoEGdLhrSdSsv6KGhb9WoD1MMmEuQDCV7hvpTcDXQFKtF
	 frz5pcLvuNJq+oPFtTg7fxGiQ5Xckb51lECtLU1s8LvmklGaCs5zm7fK0e+jlgUho/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
	b=I+G39AP+QPlR0HxkFZsOgkR3aRuAL7VbmWOco1dEIf0uiSYMnZz7xYZlJWPlm8M7UfWA
	 p2lH23SjldZ20U5/fCajXYyBAgdAnORv6ViyF9R1lo1RQkaDAnckSazlo+vIHOfrqan02
	 rvbwSpk45g6H2iKAqbnOVg9j8CYXkioyxM1MP3SUWKxinWGioCin9tUTEIB48nGbXKXlX
	 E88qAQSWNpMYxY9JLW/XIlpn3w4WyjhLhaADinR4TEBOZRWw6/heRP+OAAcNnW/meSY1P
	 bWpj4lv7pHqjHuY6RNcNCrGOaYa1GIo6flor4r3hMt148fXqoPWd8ExnGnFpz41eW5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwQ6b4Gh;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDB1606A688
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 11:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDB1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwQ6b4Gh
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so44520835e9.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 03:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803674; x=1799408474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
        b=cwQ6b4GhHdmt/9HJGvqoN8iOc1aCiBSTrNPQcLDrP70Jz8ExhbZTJHaQVzpGNRu5S+
         pY6dKHYOvAEdpc6leJDre4benLNx8IkrIcpaUXSXuSO66twiImMdTs1lASR2tV5e38lP
         4EfvpCgDWgPkvMAg+mHXKCvFu3Stfw/+UDDvqH8xNAGM471Ft3qu2F/e/NDgcAncxH3B
         MfoVf4oZCJeQZQeHgexVL0RmxdJqG8hqiripIuUt1Vs7THo+93ZWsIjiEoUw1bg3zra+
         IoroPwDXw9vYR+RMRxsr+jhyUYD7fSjGy6VNAk87X686D0TcH3KC7k/231gr1Hb5qvuq
         GOyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803674; x=1799408474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
        b=dmyEjajXA74fLdhHEaTzLLRYBjUwYAmMnYHUifOsrggE/OjSUcCr+YpK6cJ4V6qVF4
         b36H/EomoPXYukUBw8Qfn4vczmH1sIAq0isHWq5UOZFrWK2BqhjJ5Y/7pxXmYkVb2Z/f
         4CTVhxcmjo+rgURYgts+TlNCVo5vc/OOC26EHDGL+NBNzZ+TtRFBIwJPOaOBPFDbDFJY
         4riAgUSqR0AclPZperiL8hi5qJjx65OTW2RnsaGTZ0RoUcfRjuUhbu9fJ8z25Rhif7A6
         tPJT/1eCQ70l/65MKttsOlJJCdSqWmZHy+uTrZglwlCm+wYulfSuwO89FQaGN+Ga/fBh
         TaMg==
X-Forwarded-Encrypted: i=1; AL+hErFU9kKzmsyCUWdlPqG7qgk/4na4v0k9EdfgWVcW8SYyGPo0l4fsoUbmTq8nRkSIpAn0ojYYaZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ4ljrmIfZzJp+lPI+a8nxKj/ypEdvENAQkNE9yJU+Y/kuFWPK
	Kju7OImVHYGbzzNEBt0IfooY++nAUb8TgQlVJ/l0X6xxgqDfstvGjLRa
X-Gm-Gg: AZFdTZeRSUxT4O1851od4GabyLW2oxUgx0wF4Wwav6kLl95Fb9D3o0jd6ot1sDQUeii
	AAk7vVtU4xFE49dAbeGsH5gLDNGrum0s6iXMLClflZ85UPoXQgDxbnrmvRsttYuAPFJjGtRM+qs
	sRkr+gjLdZlrKwtd5HJRsIeT1AkEn94JL3C8gVQN4Tu/ZGLQ+qbVtXyGJj6hmCeMs7nk2Yfl9I/
	3rfLiDj+cPIutQvkXcxeeDnHLXz5sk05tQ1NqvyVdSD84xwNtGGkUoC5c9Vkhmiu5IgvzusQqF4
	if6jVbLfwa0Ah5Pa4nVxScusRCHwgozGQt0LiojxMB59sa2DKyYr2ZQb4+D5E9xZGzA4MTXchHD
	4ELiVCk9H9RrLH9R7oT6cD0LL288tWz3mTgk/gCcY4oAlw2IlJapFnUHXAG3lmfdyxQUkAAANB+
	DnjtCQqDPAZpSW07Uk75uMl1zrqwUHIMNh3M+b1jDbkV92wUkSSzgrwBZN7JpdFVhcudsFEhP5k
	MvumRp0+vzT/u4kUaEQcCJ6aDdPpeLNcbyMr4rcABSSXRRDUStVp1QYVDQn/ww7n7k9WHEUGTyJ
	p3yhHW4s21IzDPFFV1rV5jCIukw/ailPEys=
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id 5b1f17b1804b1-4bdd2beca89mr426336505e9.0.1798803674207;
        Fri, 01 Jan 2027 03:41:14 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1198588255e9.3.2027.01.01.03.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:41:13 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] f2fs: don't reserve a block beyond i_size when punching a hole
Date: Fri,  1 Jan 2027 13:41:09 +0200
Message-ID: <20270101114111.455182-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101114111.455182-1-karimjobeily@gmail.com>
References: <20270101114111.455182-1-karimjobeily@gmail.com>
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

fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) must not change
the file size.  On f2fs the file is larger after a power cut when the
hole starts inside the file and ends, not block aligned, in a block
that lies beyond i_size:

  # mkfs.f2fs -q -f /dev/vdb; mount /dev/vdb /mnt
  # xfs_io -f -c "pwrite -q 0 500000" -c fsync /mnt/f
  # sync
  # xfs_io -c "fpunch 0 1000000" -c fsync /mnt/f
  # stat -c "%s bytes, %b sectors" /mnt/f
  500000 bytes, 8 sectors
  # xfs_io -x -c shutdown /mnt; umount /mnt; mount /dev/vdb /mnt
  # stat -c "%s bytes, %b sectors" /mnt/f
  1003520 bytes, 8 sectors

The hole ends in block 244, which lies beyond i_size.
f2fs_punch_hole() calls fill_zero() to zero the first 576 bytes of that
block, and fill_zero() reserves the block to do so.  fsync writes the
node block with the reserved block, and do_recover_data() extends
i_size to the end of that block, because the inode does not have
FADVISE_KEEP_SIZE_BIT set.  With a hole that ends 16G further, the
file is 16G large after recovery.  Without a power cut, the reserved
block stays allocated beyond i_size: these are the 8 sectors above.

Commit e8ed90a6d9a4 ("f2fs: keep isize once block is reserved cross
EOF") stopped setting the bit for every FALLOC_FL_KEEP_SIZE request
and set it where blocks are preallocated.  Commit 17cd07ae9507 ("f2fs:
fix to set KEEP_SIZE bit in f2fs_zero_range") set it again for zero
range.  Punch hole was left out.

A block that lies entirely beyond i_size has no data to zero, so do
not call fill_zero() for it.  Nothing is reserved then, and the size
stays as it is.  Today only the last block of a hole can be such a
block, because f2fs_fallocate() returns early for a hole that starts
at or beyond i_size.  The helper checks all three callers, so that it
stays correct when that early return goes away.

An AI coding assistant (Claude) was used to write the power-cut test
that found this, to find the cause, and to write this patch and its
description.

Fixes: e8ed90a6d9a4 ("f2fs: keep isize once block is reserved cross EOF")
Cc: stable@vger.kernel.org
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
 fs/f2fs/file.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 52d645c3a..23a77ddf2 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1517,6 +1517,20 @@ static void f2fs_truncate_pagecache_range(struct inode *inode,
 	truncate_inode_pages_range(mapping, start, end - 1);
 }
 
+/*
+ * Zero the part of a block that a hole covers.  A block that lies entirely
+ * beyond i_size has no data to zero.  fill_zero() would reserve it, and
+ * roll-forward recovery would then extend i_size to cover it.
+ */
+static int punch_fill_zero(struct inode *inode, pgoff_t bidx,
+					loff_t start, loff_t len)
+{
+	if (F2FS_BLK_TO_BYTES(F2FS_I_SB(inode), bidx) >= i_size_read(inode))
+		return 0;
+
+	return fill_zero(inode, bidx, start, len);
+}
+
 static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
@@ -1539,19 +1553,19 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 	off_end = (offset + len) & F2FS_BLKSIZE_MASK(sbi);
 
 	if (blk_start == blk_end) {
-		ret = fill_zero(inode, blk_start, off_start,
+		ret = punch_fill_zero(inode, blk_start, off_start,
 						off_end - off_start);
 		if (ret)
 			return ret;
 	} else {
 		if (off_start) {
-			ret = fill_zero(inode, blk_start++, off_start,
+			ret = punch_fill_zero(inode, blk_start++, off_start,
 						F2FS_BLKSIZE(sbi) - off_start);
 			if (ret)
 				return ret;
 		}
 		if (off_end) {
-			ret = fill_zero(inode, blk_end, 0, off_end);
+			ret = punch_fill_zero(inode, blk_end, 0, off_end);
 			if (ret)
 				return ret;
 		}
-- 
2.43.0

