Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477688;
	b=uoMGnrZ7946ZvEPHKsAykOGxUWvyOTcXJ9w4phhUQMUXx3BChF+KbKYl7rihGG55l2c9
	 +KBKX5rscPjdeLivDsd2agWYGllkwansW3aK37qxIUCOC5YClOV/8fycnjlC1Qx0n30dD
	 SlY5JZLzoNokvIcUj3oXUCda8c0f7XWDIOB9Z/1WG6MYVmZrAaJ5B4m/K6Tpve747fRDZ
	 LcpyCOKORG30PpF7Qxc5lyXtdX9L5YzV1Ac/ThYShv2lHLNqgUEAaQ1tMoBDPVOHegS5O
	 EK5nGVaoDu+/t8xQ4EZb7izvAQcJaCT8CdtXAJw/G7sRW0gkHHAXi8rpIgscnwxi/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=9HRhdn3i1/dLABC+1gtDZaL3PHjGbjH7dCS8cAGNFX8=;
	b=zBkk+fcyXnMzp0DbKnODoT42hG9VFyqb5fdlr/PTe+MyWtdYD1R0mu/asokSc49V8w2F
	 /D8wPyFH4OM4BA+opIzrDhnfwzE6jPnbceFSkOre4VCq2vPtbV3eCOieMUeD5VhIxf2Ob
	 O27v3f/qEAKIAciC0MJ2ZTIUH+znwuRncH8Qso6lHTwp5kQHxas3vInZddR70dGW47xEs
	 nbCgyy0pnk0+ca/okLg/zbnELg0hAzSfzT2bPlO5UWd+VBF4eLCgW6Wob+VIsAkabz+Nx
	 6C9JeuMwqy83sBtTCqUYjQikEyfVTX1CJSHiqRaE4SWPLobjchTupB2/+cBnfhdg+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNalIRTz;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29138606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29138606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNalIRTz
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-451a49abd8aso3064106fac.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477687; x=1799082487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9HRhdn3i1/dLABC+1gtDZaL3PHjGbjH7dCS8cAGNFX8=;
        b=bNalIRTzJkQEGbhpWbDUNt2suwBFRMUWz3DWw935txBkAqCOdAHSepicuEW3pb4E5/
         iIfobxkXx3/79zauKwEZBeHLc7B+xvXVIDjuy885vPvApE000U+eWQ2iBvA/vZ2P7kru
         s2LDeSD1CSwAjdh4gfzSPHFe4gNy7Hz/4+ACqFWt6/DZMIhWeh3Hv5Rk9fOQSLffpzsn
         p/NSp3DwxOmeAlqEKxFY8ie9Xbq22c10f4U7eRutU9MJ1B54TK2Q6oVD8ZC1L/2Ej0kP
         B23iD8N4CLkbt6adY7Tx+VJjZ0mBT+yyvXCAOWCnWVrVByO7d36H34qfqHtVG7WyZ+lI
         C63Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477687; x=1799082487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9HRhdn3i1/dLABC+1gtDZaL3PHjGbjH7dCS8cAGNFX8=;
        b=qAEzEkgmvU8C7dq/nofAjX7L3gfvGqRUI9MW6l51UM73jDDfQ08n3chSbGq7P8PDg2
         5Oov+Uy+eKG+D/FVhZwnMc3T7paV5xz+/GBV3XJV+UZ1mTErxIvtx+z0ffKX62Dgkudn
         BRMdEQK0pTKdHwJdXN7P0YD3+Thk+AuyoWN7UgoG0XgD1Tt1IAkBs4nyjeicV4GHwttQ
         Yvm3rQBLYF8vkXSP5a0eTByUh6VEREEkFYu+jnJgl1g8J2zX8w8chTApnXSIoscSxzCA
         WobF3Faq1WI8ckZh9CPo47FJPg2t3U7z9Voylb4oq+jVmiWew+gm/WjAwpdmnkT9EIQe
         dIiw==
X-Forwarded-Encrypted: i=1; AL+hErGsPh69pwEc4IjMMq5pNJe905jLFcNhkCUxFvSf20a4TqhEhmB/dXzRnae4UISx922S8c41GO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwnXLKiNzm1SToyEKNsEFIpULxQBTi2h74df/kGIBDhysOEQUx
	pUwa9oQOvkKt71fCMCUyq/j/9TUa91QC/7eOx25CqhtoRTlJOBw8iVhv
X-Gm-Gg: AZFdTZd+5A6HINSZFB2CEKNG7fNWvVQ2NuT717xucU3cq1ueqFIdS7PpF4yxnuu8iFQ
	NWc27niZjDAIVue56t1ADMYOELYTIQSC3MWPGs7HUu2u1CKzjYeB40rr8duYZFwO2qN+viL0MCu
	kb3n+BmF8aqVd1PwTv5HMeIcJHTNAkIupngXm5iPfIdvuaFu0ayalqpq5Hgt/UDgdvFGot8Ex9o
	3XRF365Fe2KToNz2S9nHgX8dTsV+vpXh3VfY7tWlbgDgtC52J90tTRvY4w5vP+OpMovdegm4DVr
	V6rH11Ae6pkkN6CkRlqIpV7fFam7KtptBKdjpdbhZK3OXZFLLit8Kuob0B8BfqGfdbegDK/sAEN
	ZvVu+VbSVMt8VltIvcPwnNBdIcl3AP4RmrtEw6r2fyDkaDz9p6SYl0QfiP9XwRVEUThPlljyKDS
	tnhZIDxJP5hvVI9DgIu3a1AdR/iyaVoYaOvYmjrJVila8bv8872p+BsRQAmeoEFHv99KagJwCc4
	2ypwJSyHnSOBKkBW0opUPY4SQu2uP2qQCtDLNwVP11pUnU5MGjjHGOePuIVFz4u8JqS0IwCM0q2
	5zrkKosqMlrk0xqKN0LIr2RvpeuAh2j/kw2JpA0ZN3sKyA2k6yC06VAAEw2soFgR+sbffBA3uAa
	FerCe7MLZifkCuQ==
X-Received: by 2002:a05:6808:4491:b0:594:529a:28d0 with SMTP id 5614622812f47-594529a2d67mr2402349b6e.9.1798477686883;
        Mon, 28 Dec 2026 09:08:06 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm19673737b6e.3.2026.12.28.09.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:08:06 -0800 (PST)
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
Subject: [PATCH 1/3] btrfs: zoned: drop freed tree blocks when removing a block group
Date: Mon, 28 Dec 2026 17:07:14 +0000
Message-ID: <20261228170716.3821026-2-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228170716.3821026-1-gdgaidarov+lkml@gmail.com>
References: <20261228170716.3821026-1-gdgaidarov+lkml@gmail.com>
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

On a zoned filesystem, a metadata balance after some fsyncs can destroy the
filesystem. The balance reports success, but the next mount fails:

  block group 2147483648 is removed before metadata write out
  bad tree block start, mirror 1 want 2148188160 have 0
  open_ctree failed: -EIO

Sometimes the mount works, but files are gone or can not be read.

A freed tree block stays dirty on a zoned filesystem, to be written as
zeros. Since commit 2aae747a4938 ("btrfs: remove now unneeded
btrfs_redirty_list_add") a transaction commit does not do that for the
blocks of a log tree. A relocation removes their block group, but they stay
in memory and are written into the next block group at the same logical
address. This moves its write pointer past the allocated space. The tree
blocks allocated there afterwards are skipped, because they are behind the
write pointer, and the super block points to blocks that are not on disk.

Many kernels need a sync(1) at the wrong moment for that. It happens reliably
since commit ecc05eda9a34 ("btrfs: zoned: flush active metadata block group
at btree_writepages() start"), because every commit now writes the old
blocks, too.

Drop the freed blocks before the zones of the relocated block group are
reset. It is read-only and empty, and the transaction is committed, so
nothing points to them. A block that is dirty but was not freed can not be
there. If there is one, keep the block group and let the relocation fail.

btree_writepages() waits for an active zone without
fs_info->zoned_meta_io_lock, and the block group can be relocated in that
time. Check afterwards that the block is still at the write pointer, so that
the zones of a new block group are not activated for it.

Filesystems lost by "balance -m" after 1 to 40 fsyncs, null_blk, 20 runs
each:

  kernel    | DUP | RAID1 | with this change
  ----------+-----+-------+-----------------
  for-next  | 15  | 12    | 0
  7.3.9     | 15  | 16    | 0
  6.18.71   | 12  | 14    | 0

Fixes: 2aae747a4938 ("btrfs: remove now unneeded btrfs_redirty_list_add")
CC: stable@vger.kernel.org # 6.12+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
"btrfs: zoned: fix race when pivoting the active metadata block group" from
Kyrylo Biryuk adds the same check as the second hunk in check_bg_is_active().
If it goes in first, drop that hunk here. The first hunk is needed in any case.
https://lore.kernel.org/linux-btrfs/20261221085439.mp-90865885@gmail.com/

 fs/btrfs/extent_io.c | 82 ++++++++++++++++++++++++++++++++++++++++++++
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/volumes.c   |  7 ++++
 fs/btrfs/zoned.c     |  6 ++++
 4 files changed, 96 insertions(+)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 37ef5aa3d78e4..e70c1f7931e72 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -4279,6 +4279,88 @@ void btrfs_zoned_release_dirty_metadata(struct btrfs_fs_info *fs_info)
 	btrfs_zoned_meta_io_unlock(fs_info);
 }
 
+/*
+ * Drop the freed tree blocks of a zoned block group that is going to be removed.
+ *
+ * A freed tree block stays dirty (EXTENT_BUFFER_ZONED_ZEROOUT) until it is written
+ * out as zeros. A transaction commit does not do that for the blocks of log trees.
+ * If they outlive the block group, they are written over the next one at the same
+ * logical address, and move its write pointer past blocks that were not written.
+ *
+ * The block group has to be read-only and empty, and every transaction that
+ * allocated tree blocks in it has to be committed. So a block that is dirty but was
+ * not freed can not exist. If there is one, return an error and leave all blocks
+ * alone, because the block group must not be removed then.
+ */
+int btrfs_zoned_drop_freed_metadata(struct btrfs_block_group *bg)
+{
+	struct btrfs_fs_info *fs_info = bg->fs_info;
+	u64 start, end;
+	int ret = 0;
+
+	if (!btrfs_is_zoned(fs_info) || (bg->flags & BTRFS_BLOCK_GROUP_DATA))
+		return 0;
+
+	/* This keeps btree_writepages() from starting to write one of them. */
+	btrfs_zoned_meta_io_lock(fs_info);
+
+	/* Tree blocks are written in order, so these are the unwritten ones. */
+	spin_lock(&bg->lock);
+	start = bg->meta_write_pointer;
+	end = bg->start + bg->alloc_offset;
+	spin_unlock(&bg->lock);
+
+	/*
+	 * Look at all of them before the first one is dropped, so that nothing
+	 * has changed if there is an error. The result stays valid: nobody else
+	 * writes them while the lock is held, and nobody allocates, changes or
+	 * frees a block in this block group any more.
+	 */
+	for (u64 cur = start; cur < end; cur += fs_info->nodesize) {
+		struct extent_buffer *eb = find_extent_buffer(fs_info, cur);
+
+		if (!eb)
+			continue;
+		if (unlikely(test_bit(EXTENT_BUFFER_DIRTY, &eb->bflags) &&
+			     !test_bit(EXTENT_BUFFER_ZONED_ZEROOUT, &eb->bflags)))
+			ret = -EUCLEAN;
+		free_extent_buffer(eb);
+		if (unlikely(ret)) {
+			btrfs_err(fs_info,
+		"zoned: tree block %llu in empty block group %llu is dirty but not freed",
+				  cur, bg->start);
+			goto unlock;
+		}
+		cond_resched();
+	}
+
+	for (u64 cur = start; cur < end; cur += fs_info->nodesize) {
+		struct extent_buffer *eb = find_extent_buffer(fs_info, cur);
+
+		if (!eb)
+			continue;
+		btrfs_tree_lock(eb);
+		if (test_and_clear_bit(EXTENT_BUFFER_ZONED_ZEROOUT, &eb->bflags))
+			clear_extent_buffer_dirty(eb);
+		btrfs_tree_unlock(eb);
+		free_extent_buffer(eb);
+		cond_resched();
+	}
+
+	/* Nothing is left to write. The write pointer never moves back. */
+	spin_lock(&bg->lock);
+	bg->meta_write_pointer = max(bg->meta_write_pointer, end);
+	spin_unlock(&bg->lock);
+unlock:
+	btrfs_zoned_meta_io_unlock(fs_info);
+	if (unlikely(ret))
+		return ret;
+
+	/* Wait for the writes that were started before. */
+	btrfs_btree_wait_writeback_range(fs_info, bg->start, btrfs_block_group_end(bg) - 1);
+	return 0;
+}
+
 void set_extent_buffer_dirty(struct extent_buffer *eb)
 {
 	bool was_dirty;
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb24b70..1b7fc6e8f1eda 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -416,6 +416,7 @@ void extent_clear_unlock_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 void btrfs_clear_buffer_dirty(struct btrfs_trans_handle *trans,
 			      struct extent_buffer *buf);
 void btrfs_zoned_release_dirty_metadata(struct btrfs_fs_info *fs_info);
+int btrfs_zoned_drop_freed_metadata(struct btrfs_block_group *bg);
 
 static inline void btrfs_clear_folio_dirty_tag(struct folio *folio)
 {
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f58002..182873a1fba1b 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3729,6 +3729,13 @@ static int btrfs_relocate_chunk_finish(struct btrfs_fs_info *fs_info,
 	u64 length;
 	int ret;
 
+	ret = btrfs_zoned_drop_freed_metadata(bg);
+	if (unlikely(ret)) {
+		btrfs_dec_block_group_ro(bg);
+		btrfs_put_block_group(bg);
+		return ret;
+	}
+
 	btrfs_discard_cancel_work(&fs_info->discard_ctl, bg);
 	length = bg->length;
 	btrfs_zone_finish_relocated(bg);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 3703450f92276..5e9c6d4d8243b 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2221,6 +2221,9 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 			ret_fin = btrfs_zone_finish_one_bg(fs_info);
 			btrfs_zoned_meta_io_lock(fs_info);
 
+			/* Without the lock, a relocation can drop the block. */
+			if (block_group->meta_write_pointer != ctx->eb->start)
+				return false;
 			if (ret_fin != 1 || !btrfs_zone_activate(block_group))
 				return false;
 		}
@@ -2250,6 +2253,9 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 				btrfs_put_block_group(tgt);
 				*active_bg = NULL;
 			}
+			/* As above, do not activate zones that are not ours any more. */
+			if (block_group->meta_write_pointer != ctx->eb->start)
+				return false;
 		}
 		if (!btrfs_zone_activate(block_group))
 			return false;
-- 
2.56.1

