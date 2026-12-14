Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253540;
	b=w6HpuidVfL5nt6pN7aiV4dmw0oWvyjR7rMZ1f6BoNENKo5yOENcwSOu28y81lZkX/TTu
	 PMMoQMJlYkbK2curTRY/2GIoKjuJ5cBZs2O9TBcjfnnM3/ccoWUhFua+CLs4CvHgnBMrh
	 gCrRiLQ8ngmkMMyHU5ZN1eZRO4DjQYq/kqdJwRhYE74uO2RYdP5MNw6JWM6ChbBleyR0p
	 Gb1YP/SrOnoenyeJZZtmP3/V2X6KKXG0T3eG6lb39XAeFCT1+vfnOy1Yy6Zda8eM5IcNy
	 Jvk9tn8OChYEmAjB7Q3TI1fQsWG/zyxf0sdJ6kPw4xXuM0T5Kxb3WLoy/0v9XWC2Ppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8zNSww2Jb+a24xn3/fUbVXWtIgZz6NNqwfAvewS2h24=;
	b=3+Z3CowZphVgh5Tczy3e5At420CV/IdPBgIcbQm3LGlRwhfpPfcpWhmOWvtr6ORCBR9x
	 ZiuitbIwpabTImC2sT/GnRUOIpNKH1osZ6s2pN8mV4n5h110PAYLjj27u2D4Bl2jqD5MZ
	 ys7l//uOwPgWgYxsBzbHiZAs/d5hGkSRgaOnUeU+QniovFFQletoyNjWpJ284KUsl4Y4E
	 9GyI9utZmlikKKQEKQyp8DJGUvI2Bm8qqLz2gvMd00r9Dr5vdrjkTUUPSzPdO4baaVg8/
	 Bra/YUknZzpwyXP5N+HAbWrzVxcOZw+voGtxVqRNg/V9K8bIa9SGP87hWqEKDR7dnkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b="it1b/yLA";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C58606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C58606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=it1b/yLA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so40631525e9.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253538; x=1797858338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zNSww2Jb+a24xn3/fUbVXWtIgZz6NNqwfAvewS2h24=;
        b=it1b/yLASC8YcRcv4vW1/sBC1dIxRWOWkZf/Fpov5GCfWTbCy/WlOsy72w4aN4N7PQ
         ecwI9XY7xmADtRMPC8jgZgnv7eyLgTGWt1xFoZ7Ns4FiVdJepjLat+eisH9+dbtwWvet
         DDg33h+TkJkXVDxfEceUGoRn1NCZbrTCBTjMyqbeP7xZ/A7jm8pGGTJwKTa/5OlWfHkU
         gx3GD6W8L8qzEAS3m4VUikLkRsf6tymLLyRaDBR+EbUq10itvQ1gdofETkj5oNn4pcV8
         CmFIFyAtyNhXB5woNlwR5vrmcz7gdZpHYy6dGrkthPgnDi41nhI6bzhYB5/l/1jrzzB2
         QO5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253538; x=1797858338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zNSww2Jb+a24xn3/fUbVXWtIgZz6NNqwfAvewS2h24=;
        b=vYyiqynPJW0X5TmALrRF0nAAkV+oM5+Y/nCGsEha/0ySIEJYol7UIuVvZEvBtrDdsL
         9X6BZzT1UdJP8L2XUiB3xYHylDwJ0emjtBOfCj76MYQNUYn5OCsT923fvtB2jl0Y/HZv
         rj0+hMPaFFEnBef5GHepjRS6vFKAVpDso+6gXkGgxoxqrZ5zIEitLJucyxbPrAG9Nu4e
         6U510GNq5cEO2uGL9fyxcDBSXNAI8SxGq+nMe0k5DlTWNSCpVyzs52VX1qIHG71qh4gL
         fBvocjEsTE+yN7PFxh7HGM862O5VoWSdhcEJTO0eGEW4mX6XYyKDL30xCrYaiuWIwpPp
         VWwQ==
X-Forwarded-Encrypted: i=1; AL+hErEGB8F+N11Jw0TzJ1ADwgigvE9D8tAlw7BVTIu6OgQ3miWa7qxy8tBD4dFbquasFzRRhZi0x+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/m/GSqdfNsjTgovW1XWEL8jx7yKIpM24mqGVjz3lwP37B7ieId
	gf8+UikAvZ4BIWYQv/uywo+7zqPap5jSWZWBXpcd9A3G1Rn8Sgpn4ojYtcNBjjK/5zQ=
X-Gm-Gg: AZFdTZdVnXCJM0/RRdyrU59QQF/vyekU5XGdtCeP7UYy7FiIwotpXjb4qwrmLS5itnm
	FBCL+8eT4Z/LkfiI4lK+PgsOooY1JEVV9rVIx4aqYiKSq4a7pIq7InrHbj6zXNxxIQmYe/HnoHn
	LD/k574s86EQdWh6ED4HJcrLmpCEW5GRLmR3WVBeQjs/8avBPL8+geWu9JV9pEnFdGJyBkBisXt
	JvPBrrYLVJiWrJPKHRYCx0gpqTdqSpw0CK9MUkot+pyqTPuUqh5uhA4OGUUncWUjiP5XxG83/me
	NCN/QMRHeDHZfsvSEBlF5uWpxgZ5pQQF4uxOkiq1hqSSg6C61D5UAY9tvlnoOcv4nEwYoDVI2PT
	WMoSQv9oFd0Kr5JYBiKEkct5LQIWDAlc5K3+sKuyz2I9zz6RaImNu68Wwh9r3FNb/hgUChlfmin
	04zEa0C5tkDnquEF1tGG4KR15NhYuNMVW/G84l7pXiLrfSJbPzJi1iNX/sOtp876DM4RcjP4Rrk
	P1NhQp3hMijD0yRfnYGYNHyoby6FF4EFNJGPdEybN3dSXKvKyjBSWJNkH2eGBwPk+N00MQRuI8p
	zzNyL5y4UyAkP7ayEuZiALUs
X-Received: by 2002:a05:600c:8717:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc368a2601mr100019515e9.17.1797253537975;
        Mon, 14 Dec 2026 05:05:37 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:37 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 5/8] ext4: convert regular file inline data through the page cache
Date: Mon, 14 Dec 2026 14:05:23 +0100
Message-ID: <20261214130526.1892040-6-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext4_convert_inline_data() moves a regular file's inline data to a new
block by journalling a block device buffer for that block as metadata.
The file's later writes reach the same block through the page cache,
and when the journal checkpoints the stale buffer, it overwrites them.

Since commit ed9356a30e59 ("ext4: convert inline data to extents when
truncate exceeds inline size"), every truncate that grows an inline
file takes this path, so an ordinary sequence loses data:

  mkfs.ext4 -O inline_data /dev/vda
  mount /dev/vda /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/f
  sync; echo 3 > /proc/sys/vm/drop_caches
  xfs_io -c "truncate 0" -c "truncate 77" -c "pwrite -S 0x62 0 77" /mnt/f
  sync; echo 3 > /proc/sys/vm/drop_caches
  od -c /mnt/f    # 77 zero bytes instead of 77 'b'

fallocate, page_mkwrite and fs-verity lose data the same way.

Convert regular files with ext4_convert_inline_data_to_extent(), as a
buffered write does: the data goes to folio 0 and reaches the disk by
writeback, and only metadata goes through the journal.  Directories
keep the old path, since their blocks are metadata.  The helper needs
three changes for its new callers:

 - Don't truncate on error.  ext4_truncate_failed_write() takes
   invalidate_lock, which page_mkwrite already holds, and since the
   inline data is restored on failure, there is nothing to remove.
   The orphan handling only protected the truncate.

 - Map a written extent even with dioread_nolock.  The old path
   journalled the data so that it survived a crash before writeback.
   The helper does not use delayed allocation: it allocates block 0 in
   the transaction that drops the inline data, and a written extent
   puts the block on the ordered list, so in data=ordered mode the
   commit writes the data first.  data=writeback gives no such
   guarantee, as for any other allocation in that mode.

 - In data=journal mode, journal the folio's buffer, since there is no
   write_end to do it.

Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate exceeds inline size")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 7a0a18efb753..66dd74eed5b9 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -661,12 +661,11 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	if (ret)
 		goto out;
 
-	if (ext4_should_dioread_nolock(inode)) {
-		ret = ext4_block_write_begin(handle, folio, from, to,
-					     ext4_get_block_unwritten);
-	} else
-		ret = ext4_block_write_begin(handle, folio, from, to,
-					     ext4_get_block);
+	/*
+	 * A written extent goes on the ordered list, so in data=ordered mode
+	 * the commit that drops the inline data writes block 0 first.
+	 */
+	ret = ext4_block_write_begin(handle, folio, from, to, ext4_get_block);
 	/*
 	 * Block 0 is not mapped, so put the inline data back: a retry would
 	 * find nothing to convert, and the data would survive only in the
@@ -686,20 +685,10 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		folio_unlock(folio);
 		folio_put(folio);
 		folio = NULL;
-		ext4_orphan_add(handle, inode);
 		ext4_write_unlock_xattr(inode, &no_expand);
 		sem_held = 0;
 		ext4_journal_stop(handle);
 		handle = NULL;
-		ext4_truncate_failed_write(inode);
-		/*
-		 * If truncate failed early the inode might
-		 * still be on the orphan list; we need to
-		 * make sure the inode is removed from the
-		 * orphan list in that case.
-		 */
-		if (inode->i_nlink)
-			ext4_orphan_del(NULL, inode);
 		kfree(buf);
 		buf = NULL;
 	}
@@ -708,8 +697,14 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
-	if (folio)
+	if (folio && ext4_should_journal_data(inode)) {
+		/* There is no write_end to journal the buffer, so do it here. */
+		folio_mark_dirty(folio);
+		ret = ext4_handle_dirty_metadata(handle, NULL,
+						 folio_buffers(folio));
+	} else if (folio) {
 		block_commit_write(folio, from, to);
+	}
 out:
 	if (folio) {
 		folio_unlock(folio);
@@ -2048,6 +2043,14 @@ int ext4_convert_inline_data(struct inode *inode)
 			return 0;
 	}
 
+	/*
+	 * A regular file's data block is written through the page cache.
+	 * Converting it as metadata would leave a journalled copy that a
+	 * checkpoint writes over the file's later writes.
+	 */
+	if (S_ISREG(inode->i_mode))
+		return ext4_convert_inline_data_to_extent(inode->i_mapping, inode);
+
 	needed_blocks = ext4_chunk_trans_extent(inode, 1);
 
 	iloc.bh = NULL;
-- 
2.56.1

