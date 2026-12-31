Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712059;
	b=h2kvEe7n9RSHh2qmQF3dN3mRk/bSS6CLj3rMapJhgdUXaQgmxm1EAlJ3ewiekE8g1Dw4
	 kNTAtYmXK72NF5PhAOVNUAk6MOT71PLz1EDzmz1ikZ9wxII63RU4edpvCyZUPTMJ9RI8x
	 KpcriHYOroUAI0X+LISzed6HbZBOShn3kbCzM0xZpVM6sZuZX5IgPMGTt3mG2TTfcKrAk
	 y6+FNOO73zaQb2tQ8CljWDRkmu+hldTxaMNS0jJThZ0ljX01lwab/yCBhPPRSUtE5wuZd
	 4z289Pl565hhuyquvSfrf0W531CQPGNK4leTKyXeS4NNjKAXOZUrj/Js/aWmsKDh5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+wn4krdcPWJcLHoVhmvnXoGT3eTVhaWEY4w+0FZ1bhw=;
	b=aSRhWm7mfenroOSM7PiPR2UnDF15vIpz0iMa/tOQ/PrONITrS8KMWfJylnm9tu+Ofxbk
	 A2HB0DYt8R29PLhHxCXxRnp2zpipiiQsHDk+tA7GqpsLGKLBUBenqS98AG94dxKw7bfRn
	 5ImEoq3BMQG/uVwxUUdZBE52h+SYoTyTJQrz68hyymlJfvHHH3wo8iOarJv/LLlilBqX2
	 Ign5nJTp2ULAU2S1HgZhZ3f6oRS2SMYIRgAxA3rwNhFzABCOu93nMOUgyS+9ba1SZo4/e
	 JxogikRbelibGmWGK2dNEGxiQbhds08j9aRngF/26G95H1NcfyVordu7q+6DHooOeeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BSxmTp/q";
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C8D606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C8D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSxmTp/q
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-7576cea030fso1698826eaf.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712058; x=1799316858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wn4krdcPWJcLHoVhmvnXoGT3eTVhaWEY4w+0FZ1bhw=;
        b=BSxmTp/qwiWgeLUzq3RdeyDwpc5f7zBesEAwJffiHWYhnFWulGmMkwp0I4vR5OsWGY
         aW2waHn4IfaQHQOHj9ePRG1TxD/Trm6cSDYNV2e9DzTaN05LDOUc6oF8jmwIOX750/yX
         e4RDGMQ6Pv6cV4MtEVJKMmL93tMucA8ds+RbC/21kG1yV3T/6OT3F9dB8VbomWnx+jgI
         muPbmHYzJkMAUOVDHHiLV4MGkqWei7Gtdn9KdhKtkzHBPg9wPz0eFI8Qxa4m2Wpghc/Y
         Vgd9yxV5El4k5Lz3RwkDLf1yCBw42gPyr+ddxq5OIaM8NsuXjMTTENt1dxADyg5Ilo8a
         Q56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712058; x=1799316858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wn4krdcPWJcLHoVhmvnXoGT3eTVhaWEY4w+0FZ1bhw=;
        b=E2PFaei58g2agZfXIyP4qNmYmae+Yt/21fYkX9hpCPDQlQLmAs5JckhW6ccRuQ7iH/
         byjgb5bapKFk8fY2FkxV1ZY5cWqp4TXGWgRVYoPCohqJdSw2maYIYHTzlRkY62NmrJQ7
         c7VFj8RGjuoejjf9Y98qFq0zg2qArI254HIsYNG8LSCoD580T93+dDdwGBEBMKWxwbiS
         MzobJUbdszq0ju8sxxP7PuxRJ0Wpd8ApVRJglKynRIYIeRPoWvXEdBk4tJlh4OGu0WPS
         scywvW2T1sJzI+F6GDzzDlzjXJ9QOIImMsOi2ywVdYv1oGF7QDjzv/R4lx0Wz7kC2tBC
         vBJw==
X-Forwarded-Encrypted: i=1; AL+hErFdwiRCGLaxc4kA2O4HRVTGWROpdu7ZdW/C+CPWXjnLFgO4xqsf+qkQfvr6KqHgH4TG3KwBNbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDdN/RmZg1saIDc5Ce+WQ1fP6eAo6gkqNQfaxjvz49B93iqTbS
	ufrhordeKU+H/ugH3XN+4DJjDbx90ZCLf/7u/ODXWT0qFDBYnv+y2D9F
X-Gm-Gg: AZFdTZecKCVevOKhRZ3Xr2sqS6bTDiMv8dlCJO7OtNt+XU5vjnW5SX31/JGfAbWN3Mu
	9YL7OswpzEW/uu9iOb0XyN2zCjhQNdIR9YS1ou5d0UB5LNwWnb7tNLRVYsAeYwqTYNm0JiNARGu
	EL6siJbwSN6UVYjKZ1kn1V3jFRL9GZ+3RHUU1FTZagT8cjNkETpRkgPvTE91CNV3PjScG7rieQE
	UgCPMbQdq5qUECZAajgZCU3Lov5pI24ExLHzrav8mN+miglPamBrtOPdO1LJL6Ms+87ykRfN6qn
	vpVbICjqhiMft8IZNQs6SZZp65D1+iVwkJ6fV+0/iHAUYt+cB4B8tGSO/fXg97qZO/Zbgq8vIje
	fWUSQHkHr+rlcb9Hd2mWXL+jLbcftJh8u8QyEtWxSlxpinOunUdlGFJD547YuAEB7I6p4Q7JgLZ
	NYNw74N0X+C+pdTVdUE9ViV5DEmoYH5XQ4DWK4klUtWhfqyRsNhztKTfkTxfiGMTntU6TfTpVtN
	zFvpJXi/m8VQdbIZo4VICkiKvx6kLIQhZtIe1bm8wOclKBFxECKV00pWkal9YsL8laIsMQod9Oq
	nuuhSkVakRIowOzx5AfiKSltLLSQe1vkG9GEXh2APCpNSN1Np2IggV75mRvmdITOWmijArbfXA3
	aVMN9hvOaoHMgs9EZ1HIPCprAiFhhLQYlZ1Y=
X-Received: by 2002:a05:6820:4cc5:b0:702:dd8d:316e with SMTP id 006d021491bc7-73ac3e11fcbmr23617508eaf.25.1798712057794;
        Thu, 31 Dec 2026 02:14:17 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm27603264eaf.6.2026.12.31.02.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:14:17 -0800 (PST)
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
Subject: [PATCH v2 3/3] btrfs: zoned: do not reset a block group with unwritten tree blocks
Date: Thu, 31 Dec 2026 10:13:30 +0000
Message-ID: <20261231101330.3556192-4-gdgaidarov+lkml@gmail.com>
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

On a zoned filesystem that is nearly full, files can be lost although their
fsync succeeded. After a power cut the mount fails:

  bad tree block start, mirror 1 want 645955584 have 0
  failed to read log tree with error: -EIO
  open_ctree failed: -EIO

btrfs_reset_unused_block_groups() resets the zones of an unused metadata
block group and allocates from its beginning again. Freed blocks of a log
tree can still be dirty and not written at that point. When they are written
later, they move the write pointer past the allocated space. The next blocks
of the log are then behind it and are skipped, but the super block points to
them.

Drop the freed blocks before the reset, like for a relocated block group. Hold
fs_info->zoned_meta_io_lock from the choice of the block group to the end of
the reset, so that nobody starts to write one of its blocks and no relocation
removes it meanwhile. Dropping them also waits for the writes that are still
in flight, which must not reach the zones after the reset.

Skipping the block group instead, like btrfs_delete_unused_bgs() does since
commit 306180142046 ("btrfs: zoned: do not remove unwritten non-data block
group"), is not enough here. Nothing writes the freed blocks when the space is
needed, so the block group could not be used again and the filesystem would be
full earlier.

Fsyncs of small files are enough to reset such a block group. To lose the
log, the writer of the old blocks also has to stop in the middle of them. A
test change made it pause there, then a power cut was simulated. The log was
lost in 5 of 16 runs, and in 0 of 16 with this series. With only the two
previous patches the fsync commits the transaction instead: the same state was
reached in 2 of 16 runs, and no log was lost. Unpatched 7.3.9, 7.2.15 and
6.18.71 lost it in 6 of 8, 7 of 20 and 15 of 24 runs.

The disk is not full earlier than before. Small files with an fsync each,
until the first error, 768M disk with 4M zones, 20 runs each: median 5392
files before and 5308 after.

Fixes: 453a73c3069a ("btrfs: zoned: reclaim unused zone by zone resetting")
CC: stable@vger.kernel.org # 6.14+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2: Drop the freed blocks instead of skipping the block group (Sashiko). With
v1 the disk was full after a median of 2931 files, without the series after 5274
(other runs than in the message).

"[PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal and
unmount" from Miroslav Cimerman changes the condition that chooses the block
group. Both are needed, git am -3 merges them.
https://lore.kernel.org/linux-btrfs/20261221032424.399036-3-mc@raidlab.org/

 fs/btrfs/zoned.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index ac2ddf3d1673c..a0a063fa95dce 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3301,12 +3301,21 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 {
 	struct btrfs_fs_info *fs_info = space_info->fs_info;
 	const sector_t zone_size_sectors = fs_info->zone_size >> SECTOR_SHIFT;
+	const bool is_data = (space_info->flags & BTRFS_BLOCK_GROUP_DATA);
 	LIST_HEAD(retry_list);
 	int ret = 0;
 
 	if (!btrfs_is_zoned(fs_info))
 		return 0;
 
+	/*
+	 * Keep writers of tree blocks away until the zones are reset. Take the
+	 * lock before a block group is chosen: a relocation could remove it while
+	 * we wait.
+	 */
+	if (!is_data)
+		btrfs_zoned_meta_io_lock(fs_info);
+
 	while (num_bytes > 0) {
 		struct btrfs_chunk_map *map;
 		struct btrfs_block_group *bg = NULL;
@@ -3356,6 +3365,14 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 		 * this block group read-only.
 		 */
 
+		/*
+		 * Freed blocks of a log tree may not be written yet. They must not
+		 * end up in the zones after the reset.
+		 */
+		ret = btrfs_zoned_drop_freed_metadata(bg);
+		if (unlikely(ret))
+			goto requeue;
+
 		down_read(&fs_info->dev_replace.rwsem);
 		map = bg->physical_map;
 		for (int i = 0; i < map->num_stripes; i++) {
@@ -3430,6 +3447,8 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 		list_splice_tail(&retry_list, &fs_info->unused_bgs);
 		spin_unlock(&fs_info->unused_bgs_lock);
 	}
+	if (!is_data)
+		btrfs_zoned_meta_io_unlock(fs_info);
 
 	return ret;
 }
-- 
2.56.1

