Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484345;
	b=bkxuyC6ynwrN9/DW0OXVXSG0Smb6OfDMpH+P7u4KHKOg70mOekjR7HlRW/pTRA+lyLxB
	 9T9yh4DomXoc1ZR3HeyCWIg5WpTkfF5ZWrOGKcUDAdjRR/RkH9leMm4Eb4ZXz46Ns5czs
	 UQoiVe3sURaJIX/1C+24eF+gFt1H3fR9p+ALJc9f8bkDx/9iijDanCiAqmdmcm71geibi
	 AJh+TXgiyAosLCaUKToIhGN8IAGAxp4HcQQqv3NjrmlICZYxhxgUuTPEZnYGz/Lisu02M
	 psf42lNIhsmAckyzK8zKIcxiQEGJBT84D6ghlFTwDbAvrdBK48ElSTItZiE9Utj1NOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i6PxaPJIS4XWZtINh4R8wOBChHuUSTe8Fp0rQHxBmjc=;
	b=FoTQti9EmIuyPd0ERPjYPXGUIlhyJWp0SUiURWK3dmtb6cgY5Dnf4I4Q9HoO8U8m78rd
	 QWY5s5E+nr0VOyBKU9hx5g0xV5PoQatxaCkzZpE1QCJjRUuZoc3HcRrPM4bd9k+kMmQtA
	 CE2iAwXxojBg+L9YgWRI05j9qChgNDQuFJSKL7+fTWfQCHU+Z1C1n/vdDj7NaXrp0AwXz
	 mr1vo+xHoYAD52G8T1kg5mkazd5ZKbHDTjgajepEwqRVHn7cpjGaVTJdQotUi7lcWSF7Q
	 1AwcVthsoHUyfz5la7pSra3NujkYni2JqD9WrkiizD1suQgdGedUtlg2xVsZtRGkcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="gaGWew/n";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC37606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gaGWew/n
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so156123a12.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797484344; x=1798089144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i6PxaPJIS4XWZtINh4R8wOBChHuUSTe8Fp0rQHxBmjc=;
        b=gaGWew/nPZcV+HAhaYneo9BLPA4e1SVyltEjRmurM4njbn/A7KRH4p9Zty3zcVNZWE
         3HfVNO6G0ABYOyKXP7i44U5SsjYTCgRl7HyRv3XOtpcCgN4PtRs0ISVYkiJnUFAHHcYW
         XMh9rLNikiOhu682MS7Vr2OKLuhq7hOZOLaI0pFpOAyfamVgxCT2Z9jVxLMazDtcsjDY
         DRVHwfuQXQJxcvT1CkRa/0XkHX8kkgycLi/r21dBOu9GYT/OnQiRJjJP0hVFaBDfB/HG
         6zG+WQAUvxa1j/dxGIyQ0KWhp3qX1dYLLgcCsfuEycioPyTafDrK/ySuxOxk+vSf+d7V
         +RpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484344; x=1798089144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6PxaPJIS4XWZtINh4R8wOBChHuUSTe8Fp0rQHxBmjc=;
        b=Nw6yHgLrvrj5ssnNJRmC3R0AScyaRrz0zQCQ+Vbbeiv/go+lr8EejhPD6IlB2CcE6q
         hR0EThFhkD8NmzJys6ochu8rIlja9DAmgkhcOlgPP+2Mobw6OEU40vRKrasG6Q0xlgox
         y3ml/HiGwD5Tv1jJjzzIYuk7PcCRE4iazdFGjYKd7Em3DwXiMwHeIT14gnEIV9N9KrNs
         evnCkDJBIx40ndjpE0KDPHrpy5jVHnuAlUNVmFcHIGVjqwMHab5EKz3LSEgXZuVNs2LE
         1K87Skt2howYXE5+bVxoQvXum5rwo33I1pdUIGCv47sAOREKLz47D7Hej0jhHFRz71WC
         VfMQ==
X-Forwarded-Encrypted: i=1; AL+hErFU9MB3PA/lsi4HjFqePGZMogfLgWoWl6bXSy8pgUDhZLnNrNVmyMpDkEmP1Gj4n1kPYdsfIco=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBHodsHPuTmidpM7lu9Zj51kKF9YYSKJuKMx61gYP8CE01iA9x
	rx2S/9XDy6DE1cRAKiyRjlVeRku5qww77OKcU6w481sIjyoElQf2M0cRh9BmbQ0pew4=
X-Gm-Gg: AZFdTZewgiHiDP8Md90hviXWEVHT0drind1nS+5Vq8av/0PBrXQlSCAlZnJB7yh04l0
	wX++FxlHFBQOezr5sdaKb5kX+IHv6OUDsrF3M7jbWRK8kQpCCHajJ6Sxjtf0bwv/iXl8Sfwiy9I
	ugQEeddsQs68k84O7l/uPIpQYZ7XwF0FMcCqhi/zmEd1injBvvivdiF92pI9/UnVWxhuTEGlG8z
	+4S5nZUwpZDM5doESiIQpYz57PR819cgS88Q/1Lg2hISjVOIMZFeK5U/GfUR3eGQ5I2Sfq4a3pL
	svWb5Zud6yebTqbhwETG/xCaDvtQf1upbgsq3alCZB3zWyh8ih15giSy6HRGNotM+w7khf0o0h3
	9kQMoqvtplG5s8FxPaRlCJNezFggungnOEp76Zo1aHOTDh8bYf8PFj3eJbngj0dRUS+5Gn+Vfvf
	JbsDOAvrU7j/NB+fNj8wVTQf7KdLicwnyw5Ux1aDnDbKL8r00jnHh552me8R1PB4xFvnz2oDVY8
	gX/vim7G70jr/n9Be7gzHZQl5ndKQxU66CZzxM9/cdDpOIrWuoQY0gc/ZwRLwiYhj7uK+Ma+9k9
	GW1OLppp4lWrUj0hjxGZMbWhU1GYe/P/QAXUIdvJRR1aMl+F65GDidV+L9qPeEHA2s9eKjAZaHP
	mG1Clh+KAyvvz5DHpqXs1ig==
X-Received: by 2002:a05:6a20:7f9c:b0:3f9:9114:8045 with SMTP id adf61e73a8af0-429e97a8da5mr901781637.43.1797484344329;
        Wed, 16 Dec 2026 21:12:24 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm4358631a12.10.2026.12.16.21.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:12:23 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: asmadeus@codewreck.org,
	ericvh@kernel.org,
	lucho@ionkov.net,
	linux_oss@crudebyte.com
Cc: v9fs@lists.linux.dev,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH] 9p: raise the netfs zero point when the file grows on the server
Date: Thu, 17 Dec 2026 14:12:10 +0900
Message-ID: <20261217051211.288485-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

With cache=readahead or cache=mmap, a file that grows on the server
while a client holds it open reads back as zeroes on that client in the
new range, and a read-modify-write of the file then replaces the data on
the server with those zeroes.

netfslib does not read from the server at or above the inode's zero
point and fills such ranges with zeroes locally instead. The zero point
is set from the file size when the inode is set up, and after that it is
only moved by local writes, truncation and folio release.
v9fs_stat2inode() and v9fs_stat2inode_dotl() update i_size and
remote_i_size when the server reports a new size, but leave the zero
point at the old size. A read of the range the server added is then
filled with zeroes without sending a Tread, and the zeroed folio stays
in the page cache as uptodate.

For example, with a 4096-byte file held open on a cache=mmap mount and
4096 bytes appended to it on the server, fstat() on the open fd reports
8192 bytes, but pread() of [4096, 8192) returns zeroes. Writing the
whole file back stores those zeroes on the server.

Move the zero point up to the size the server reports whenever that is
above it, as AFS does when it sees a third-party change. New inodes are
skipped, as v9fs_set_netfs_context() sets their zero point right after
the first stat. Data that is already in the page cache is still not
revalidated; in particular, if the old size was not folio-aligned, the
zeroes cached past the old EOF in the last folio are still returned.

Tested on current mainline (7.4-rc7+) with KASAN and a QEMU 10.0
virtio-9p share, growing the file from the host while the guest held it
open (old sizes 4096 and 65536). Without this patch the new range read
as zeroes and the server copy was overwritten in 9 out of 9 cache=mmap
runs and 8 out of 8 cache=readahead runs. With it, all 10 cache=mmap
and 10 cache=readahead runs read the server data and the server copy
was kept. cache=none was unaffected, and basic read/write/truncate/mmap
checks gave the same results with and without this patch.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: 100ccd18bb41 ("netfs: Optimise away reads above the point at which there can be no data")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 fs/9p/v9fs_vfs.h       | 16 ++++++++++++++++
 fs/9p/vfs_inode.c      |  2 +-
 fs/9p/vfs_inode_dotl.c |  4 ++--
 3 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/9p/v9fs_vfs.h b/fs/9p/v9fs_vfs.h
index 5e7b60042..e928405a2 100644
--- a/fs/9p/v9fs_vfs.h
+++ b/fs/9p/v9fs_vfs.h
@@ -88,6 +88,22 @@ static inline void v9fs_invalidate_inode_attr(struct inode *inode)
 	v9inode->cache_validity |= V9FS_INO_INVALID_ATTR;
 }
 
+/*
+ * Note the file size the server reported.  Must be called with i_lock held.
+ *
+ * If the file grew on the server, it may now hold data above the netfs zero
+ * point, so move the zero point up; otherwise netfslib fills reads of that
+ * range with zeroes instead of fetching the data.  A new inode gets its zero
+ * point from v9fs_set_netfs_context() instead.
+ */
+static inline void v9fs_set_remote_i_size(struct inode *inode, uoff_t size)
+{
+	netfs_write_remote_i_size(inode, size);
+	if (!(inode_state_read_once(inode) & I_NEW) &&
+	    size > netfs_inode(inode)->_zero_point)
+		netfs_write_zero_point(inode, size);
+}
+
 int v9fs_open_to_dotl_flags(int flags);
 
 #endif
diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 737764169..6b90862ba 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -1169,7 +1169,7 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 	inode->i_mode = mode;
 
 	spin_lock(&inode->i_lock);
-	netfs_write_remote_i_size(inode, stat->length);
+	v9fs_set_remote_i_size(inode, stat->length);
 	if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
 		i_size_write(inode, stat->length);
 	/* not real number of blocks, but 512 byte ones ... */
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893..ce375a41e 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -656,7 +656,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 		inode->i_mode = mode;
 
 		spin_lock(&inode->i_lock);
-		netfs_write_remote_i_size(inode, stat->st_size);
+		v9fs_set_remote_i_size(inode, stat->st_size);
 		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
 			i_size_write(inode, stat->st_size);
 		inode->i_blocks = stat->st_blocks;
@@ -688,7 +688,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 		spin_lock(&inode->i_lock);
 		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
 		    stat->st_result_mask & P9_STATS_SIZE) {
-			netfs_write_remote_i_size(inode, stat->st_size);
+			v9fs_set_remote_i_size(inode, stat->st_size);
 			i_size_write(inode, stat->st_size);
 		}
 		if (stat->st_result_mask & P9_STATS_BLOCKS)
-- 
2.47.3

