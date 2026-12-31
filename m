Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712054;
	b=LDWS70b5lUkPr2N5H+4smcOuPtvIRZIxexSEApKLD2Q/OzCd6KnCUFMD4vq7JqlwxzVN
	 d+ANRn4Tw7Qzw6/2+hDfhyegfVT70e90Eoqr9uzuQKvnMe+ezPax0OZkUUKELfjOjaNas
	 R3CwAOaEOPYWLMVn+CYeMi0aTHo3eUJ7JmDSg6SyTFk5s01pW/nV4l7xQU8+9GiRBG1n3
	 5/q1u1YSLACx4T8VJEhOcRNIRxKSkMywGfJn4C2fHAXVnt89ScMOu4w/qmSzDedbFeBUJ
	 IZ79mF7amtZocAiA9VZbDBTh4nGxPgSvUkYmk3feiohVy8PoHZUjrl9g4xGSxrE+vGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=4FBGKR9fYEFgbEAtMypeoGnD6ztBWRkI3GOh501R4q4=;
	b=Zk5tAhFld8uooo9A5uqPkWhEVIVOvKCueS5Q+XMY/KhIs0NmB4mRtjsdsy2Af8zo0pQM
	 RbwhUtup7jRoMdshwKLT9TRARUdRh6iszzehnk4EiPu6paGSvPZfjmXKGuWigFiusNGY9
	 pkn6HQ+yr9AmsTLBO8qrrs75uMBPLJc603pGMHKye0U4z8eAc5fhIrAd6ILkX4679/bKt
	 JZKgmIjcb1a/njOb9QO43K2agB0kpWzJTcT+YkK6M0yqwZglVr5OlP6w9yF5/eslrwc/t
	 XjlzuYPIroKSPEyz7GpJX9C+u/pjkt/WEa1V1tksGf/zWDPsaJ46S6tqsAyrHAjc5/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np8ibwD8;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66F1606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66F1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np8ibwD8
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-868794f0e21so1221579a34.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712053; x=1799316853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FBGKR9fYEFgbEAtMypeoGnD6ztBWRkI3GOh501R4q4=;
        b=np8ibwD8HnCaFeXibtWQ303mU3yrdGGVIt1+ddnaZw9XFH2Rgaxm392Cl6yrd0iJEC
         aanXPyCcJat7L843jx2Dm5HH/SWrlpXvFp5/v441HuhZ8SOs8oQIYcF0OBZ+s+6C2wlo
         lrwF/YBC5RpMJywngO6X6+SPA6NVWWOYrZ32bGsAJIzzICqBfpYh9sXjSUJq4yjjZNWo
         Vyl8P8Qqu0JR6+D6XkeHRjHeNKFrnXdhxGOQca8EfZ9XC8Z0eZBmoHZopA7UJRtJLP2G
         TL8D8cLuMzm2tbbje76LwwB1lFI0X4xTij11zYicCWiQpMhY1jjAm+EEa+QskVjftGfM
         0xdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712053; x=1799316853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FBGKR9fYEFgbEAtMypeoGnD6ztBWRkI3GOh501R4q4=;
        b=VDQ+o/6WcKj0H8IAZrP0Y6aC2oC5PMUbRuid5kaqiMwvIemYx+XnLNgnzXiS/jqFat
         ZQ77uzjxJcL8xNRGoBeVeugx+TGBDD07ou6XPic1b+z5m2YUc2S3Xo3hQvkdwBhA6dIc
         hOjLuAIdRbnca9nqq5GynanRpkNX3e8OLkHP9tNXMZR/eXEbxAScWOPBywO/ltG2yt4W
         X6xveSCMrRAYPHzoUfR5PmrOOsNnslomnTkX5yZCFmyB97FidfDcwiOt/e8rEh2DQHNh
         103G2pA5KPN7ip3UX0e1NqPff2LIiVP5HogUspZl1LLnJnP2K+n0NKQJDPksY+4zMS6j
         X22A==
X-Forwarded-Encrypted: i=1; AL+hErFHjndi3ZV+/PeKdx+EPBylBA5rA30WuiWyMkC/dOoY41jCjlXkoAIaqcGYDnN0nl/4H4HhpC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCjYeLys3SHRwJ79jpYMw0Pad8VsP3dtxc66Cc7EnOCKGzkCp0
	nLT1eND/exK8rZ+67paPyOk8FGjhGnt6fgZMmHMZ9wup4SfGEoz51Jj/
X-Gm-Gg: AZFdTZcKQlTTn58FA05mnt17xCX3ebHuE8Vjr2+Dj8+lSxFMfpykDWcjRzhBC4amfIN
	7/Wo/gsm2z9qbiLd6Bx4FU/5ZynFjLHH6ez3H10ONX6wegveEYe8wYoIenZEw1Bup1ahtW50vtO
	bE0k2waAR23FdjiIT07Yeam5rPBxXc/R2QBB2WJW8UhcoK6rIvSmgcmn7yw6aEso9px7n3OQoNw
	VffMKWCg0x6n37/PrOd1zAOno5lVlVwCHtO7dLORevDYLCvKQQmSJS6ETJzB7N2boQkNmyn3H4Z
	jKDtnbcdyjIFFmsM3oQ1sBnO6JOg1nVZdRSNADCWKdW60VubCaKpjcwJyK7ILeMcH+BqZN8lWDo
	rCC0vIE1aSLG9Js7IWjYElombZ31p2TL73UpuWFZu6o4puqGjhnpq/Ri9BvyYe7aluUr3R4OTMX
	ztnDyKggVIDLTYB8WdFYiNkm5QynaNPn+BGMNn7gNFhy343tCvGjC063AW5gPYIGE+G4O4Pw2cf
	xyfLrq8//QFALowwdl5jLaQ0jc3eEkQlYXjvdAF6OdIpnBbUjWekaes6rUN4FFYrLr4SJSqut6R
	KXHWnE/mX4ohO/xdvNOazAF/iceRXmDXHN18LoulaYCdV8rG7/a29PvMW1SHK4B9BIt8n2ZJTej
	pJCqqxmDnNa5TWHA=
X-Received: by 2002:a05:6820:4dee:b0:72f:bb26:420e with SMTP id 006d021491bc7-73ac49a2022mr20992740eaf.23.1798712052576;
        Thu, 31 Dec 2026 02:14:12 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm27603264eaf.6.2026.12.31.02.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:14:12 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	boris@bur.io,
	hch@lst.de,
	josef@toxicpanda.com,
	illofspeed@gmail.com,
	mc@raidlab.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] btrfs: zoned: do not commit a tree block that was never written
Date: Thu, 31 Dec 2026 10:13:29 +0000
Message-ID: <20261231101330.3556192-3-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
References: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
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

btree_writepages() skips a tree block that is behind the write pointer of
its block group, because somebody else may be writing it already. But if the
block is still dirty, nobody has written it, and nobody ever can. The commit
succeeds nevertheless, and the super block points to a block that is not on
disk. This is how "btrfs: zoned: drop freed tree blocks when removing a
block group" could lose the filesystem without any error.

Return -EIO for such a block if it is a data integrity write. A transaction
commit then aborts before it writes the super block, and the filesystem can
still be mounted. An fsync commits the transaction instead of writing the
log.

Without the patch named above, a balance after some fsyncs now fails like
this. That happened in 18 of 24 runs, and all 24 filesystems could be mounted
afterwards, with all files:

  zoned: dirty tree block 2684370944 is behind the write pointer 2684502016 of block group 2684354560
  Transaction 31 aborted (-EIO)

This can not hit a block that somebody else writes: the write pointer moves
past a block only after its dirty flag was cleared, both with
fs_info->zoned_meta_io_lock held. Freed blocks do not matter, nothing points
to them.

flush_active_meta_bg() can skip such a block, too. The walk after it in
btree_writepages() finds it again: in the 18 runs both reported the same block.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
CC: stable@vger.kernel.org # 6.12+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2: Only comments changed.

 fs/btrfs/extent_io.c |  9 +++++----
 fs/btrfs/zoned.c     | 22 +++++++++++++++++++++-
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index be39ce9d03c1b..96c87b958124c 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2611,10 +2611,11 @@ static void flush_active_meta_bg(struct address_space *mapping,
 
 			/*
 			 * If the eb is behind the write pointer (-EBUSY, e.g.
-			 * already being written by someone else) skip it and
-			 * carry on. Only a hole at the write pointer (-EAGAIN)
-			 * stops the flush. The main walk in btree_writepages()
-			 * then deals with it.
+			 * already being written by someone else, or -EIO, it can
+			 * never be written) skip it and carry on. Only a hole at
+			 * the write pointer (-EAGAIN) stops the flush. The main
+			 * walk in btree_writepages() finds the eb again and
+			 * returns the error.
 			 */
 			if (write_meta_extent_buffer(ctx, wbc) == -EAGAIN) {
 				eb_batch_release(&batch);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index fbda8dd3f1404..ac2ddf3d1673c 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2276,6 +2276,7 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
  *   0:        @ctx->eb is at the write pointer. You can write it.
  *   -EAGAIN:  There is a hole. The caller should handle the case.
  *   -EBUSY:   There is a hole, but the caller can just bail out.
+ *   -EIO:     The write pointer is past @ctx->eb, it can never be written.
  */
 int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
 				   struct btrfs_eb_write_context *ctx)
@@ -2326,9 +2327,28 @@ int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
 	/*
 	 * Since we may release fs_info->zoned_meta_io_lock, someone can already
 	 * start writing this eb. In that case, we can just bail out.
+	 *
+	 * The dirty flag is cleared before the write pointer moves on, both
+	 * under fs_info->zoned_meta_io_lock. So nobody has written a block that
+	 * is still dirty here, and nobody ever can. Do not let the super block
+	 * point to it.
+	 *
+	 * If the block group was removed while the lock was released, the block
+	 * is in a new one and gets written with that.
 	 */
-	if (block_group->meta_write_pointer > eb->start)
+	if (block_group->meta_write_pointer > eb->start) {
+		if (unlikely(wbc->sync_mode == WB_SYNC_ALL &&
+			     test_bit(EXTENT_BUFFER_DIRTY, &eb->bflags) &&
+			     !test_bit(EXTENT_BUFFER_ZONED_ZEROOUT, &eb->bflags) &&
+			     !test_bit(BLOCK_GROUP_FLAG_REMOVED, &block_group->runtime_flags))) {
+			btrfs_err_rl(fs_info,
+	"zoned: dirty tree block %llu is behind the write pointer %llu of block group %llu",
+				     eb->start, block_group->meta_write_pointer,
+				     block_group->start);
+			return -EIO;
+		}
 		return -EBUSY;
+	}
 
 	/* If for_sync, this hole will be filled with transaction commit. */
 	if (wbc->sync_mode == WB_SYNC_ALL && !wbc->for_sync)
-- 
2.56.1

