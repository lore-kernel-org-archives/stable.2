Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477699;
	b=Y85TqgrSaJw3sEszYXH1jhuoLnmzNyFFPoDJHiZ0xrHp+gXomlNv4jtmwssBENsEOIgG
	 rT0zHl7EpstUuMbLhN5LFeA9vMSqnjSQHgbeBZcGWzRL9NuXzQJBfR8rqERh3d8uXxcW5
	 4ev/iwFkBuJ1MNSPqi2RkmYrCU/INk/JpnRQ4pwII8s/dv1Sl9CzxWpHQF/wc20VPbRA+
	 HLEwxGIitWrLSQTkSIeYd9rPw6+r7aoxjch6XMTgb1Mf3/H8ICVCTtogU8npRGx03iC8o
	 sYTRzGvTxzXXXib/BnDtBsXMLSC/8cV1/J0BJucVnTik+/je1Cm7d9imRquYEGO9j5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=b98XsyHebu8PQYx3zhbKfmQmnGQMGCX7Q8pzAO/o5bg=;
	b=cnCry7o2hP6knT8dJ482/cpOT8ZVSyvKW2dQhOr02vLB1l1zMVuQbk+h97/ehFeKvXgy
	 mDHukBi1sGD1REsYeQyJDqZcS+/ROwJ1LFq5/zs4sJiDAaSVgAc3acpB9QGip6ZzeUqN0
	 ctDL8537D/qfR4wLhgkaLS9QJQPAzhmoyV0YyctVEgD3+9I1hutcpyuWO6RUisLYC0MBQ
	 ixmvHuCDphUMn8h2OH6kL9sTIJSal/8y4ALc+c6/WoK0p929uwwi2R/cbFWXwV3+eDzh2
	 95okvn6gnpoXDc7wEcTEDUWyrLeNztvI/VoM1B2yGsxF48ahaGzlaTckhuxGZVPuqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jQ/VtUu/";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B5B606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B5B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQ/VtUu/
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-526bb00d4easo1542715fac.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477697; x=1799082497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b98XsyHebu8PQYx3zhbKfmQmnGQMGCX7Q8pzAO/o5bg=;
        b=jQ/VtUu/k2ujoFNKzaxPBy9NW94XTBuU2T0awRyV1mU2FJizh/u9H+5MRLwDt7aN6l
         Xwk8VtdK6Vw4AttyWrbzl3ilDdeVZGO9SENTy954gc4cIlmu0AA5AFn580UOWD/G5+L6
         PwH0h6KZ96BeAR3hS4os66MVHM2P87jbNEna+kUC5+Q6V58fejtuPnQ3906PZc3KUjEI
         A9orYnu13dUj0OS7eqUlUna0xdNN63WOiYMQkCbdkPkG234/3ZkjI62XophbjGO78Nd/
         pKFOvEnhp+XI80/Ro99mv64LUWz+vTQtF5zCN5fYRvpoR+bX8CsAqs8ZFcmdVa2BIljs
         9rcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477697; x=1799082497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b98XsyHebu8PQYx3zhbKfmQmnGQMGCX7Q8pzAO/o5bg=;
        b=zZv12hsnp23WjR+Zrm+LO2l5bxdGq7CLIuUjDVqhTfGvciklwjJuQbf34KXHvn1r0k
         mBiiiU1Or23AeqermsLtMTAVS6571sBrrOGWxxH7DxnKnMWOE5neOukxTll1RFd0mFG4
         dJfTMGnIJInJCR4ql2o0h8W+qdj4Fd0k0007MkvJXh25uyRTc8hLLlbEBabwOe3M5MrD
         z6CqwIQl26H12jHwl6uzLcTgrokFURESOMQYondLlUDqGAncQ/bRCETvUeScewspAW3X
         3zDyV+ujUSxQkUYnDoiXIQx8YK0Hdho8ErlDJNUF0InqpwWmhhtsRflW6pl/J9HcCgAN
         jc/w==
X-Forwarded-Encrypted: i=1; AL+hErH5rh8sKTHd+ss/+ml+NahQcIvZd6ssBW60/c0t9wjnMrz34367Q0u1KS+8oCYZzg74pewSGE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uESkSCAVGLWRE06SKRVVjSrKmtj/5dNl5mkE9Nnj3KkFiVjpE8a
	ml4b54eMkJP7ZDioiy1EguJkVXexyBNWuMa3OnIATaE9aqCgP0+ZNXy/
X-Gm-Gg: AZFdTZefJo8yHTu2NfE8NGXKs+ZgZaai6LNRF33Myv84Lz8ZVjJcusDP7tUFhQa5Qt/
	j1yPU5Ecn5hlrodpBHiELA4nPe9dAXKgrW5Xutb6UTEpYx0bnYHWWhK6PsIvPeLjDHi5JxI0XDN
	4ppiUd1iF+wWygDDXIt6/CNIQfDzymCdd6Y91qLNqpdZsrytaBigvy0LQM2XPnmRTzkawwu33en
	Q6XEF4NRm7EcA9/d931JPSLPmsPkBqc8JHqvmBPlhkRSxSeNjYTWSM8qE8M2SGokOAXtfJub3hX
	/QzkKB1RupyiHSZ0CIrkCZKKKJL1+ZBTYuT67tkmMNEeehcLVSp5dwWvwFD6HuDRq24xTYkv3kg
	bV80E2cnaXmJKOpSuGwlkbcnt+/X+r5dN39G4frqE2pnCja2dL3svcVLBc0LTnnd6jd0oqt+2JL
	R8uBDpt1n51QNMlT7RAUEhTR5INa2uFd6eM/gA5kGJUYxm5PdVf9zZQVmmgUzCOK3FuoogLtll+
	TWd6K+A/DjiS0RbCjR7Tq3tmC4ZBpELGDESlYKCShohrvX+mLj/zTKKxvZovYJJu9qOdQSVL4GA
	7az0NNFHfyhNgDeN9GzPvXLuaA7GRalVyyl0pLG5JquFcNS16jR0ZP3i2w7Cq9jsJSn7UffQkvm
	vwctJmpaupEEJEw==
X-Received: by 2002:a05:6808:2203:b0:573:b76a:32c8 with SMTP id 5614622812f47-5899d0ab20fmr19113112b6e.42.1798477697523;
        Mon, 28 Dec 2026 09:08:17 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm19673737b6e.3.2026.12.28.09.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:08:16 -0800 (PST)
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
Subject: [PATCH 3/3] btrfs: zoned: do not reset a block group with unwritten tree blocks
Date: Mon, 28 Dec 2026 17:07:16 +0000
Message-ID: <20261228170716.3821026-4-gdgaidarov+lkml@gmail.com>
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

Skip such a block group, like btrfs_delete_unused_bgs() does since commit
306180142046 ("btrfs: zoned: do not remove unwritten non-data block group").
Move has_unwritten_metadata() to zoned.h for that. The block group can be
used again after the writeback of the btree inode has written the blocks.

Fsyncs of small files are enough to reset such a block group. To lose the
log, the writer of the old blocks also has to stop in the middle of them. A
test change made it pause there, then a power cut was simulated. Runs in
which the log was lost:

  kernel    | before | with this change
  ----------+--------+-----------------
  for-next  | 4/16   | 0/8
  7.3.9     | 6/8    | 0/8
  7.2.15    | 7/20   | 0/14
  6.18.71   | 15/24  | 0/10

"Before" is without the two previous patches. With them the fsync commits
the transaction instead: the same state was reached in 6 of 16 runs on
for-next, and no log was lost.

Fixes: 453a73c3069a ("btrfs: zoned: reclaim unused zone by zone resetting")
CC: stable@vger.kernel.org # 6.14+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
"[PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal and
unmount" from Miroslav Cimerman changes the condition right above the new
check. Both are needed, git am -3 merges them.
https://lore.kernel.org/linux-btrfs/20261221032424.399036-3-mc@raidlab.org/

 fs/btrfs/block-group.c | 13 -------------
 fs/btrfs/zoned.c       |  8 ++++++++
 fs/btrfs/zoned.h       | 13 +++++++++++++
 3 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f08..d06c7a2fe9d94 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -62,19 +62,6 @@ int btrfs_should_fragment_free_space(const struct btrfs_block_group *block_group
 }
 #endif
 
-static inline bool has_unwritten_metadata(struct btrfs_block_group *block_group)
-{
-	/* The meta_write_pointer is available only on the zoned setup. */
-	if (!btrfs_is_zoned(block_group->fs_info))
-		return false;
-
-	if (block_group->flags & BTRFS_BLOCK_GROUP_DATA)
-		return false;
-
-	return block_group->start + block_group->alloc_offset >
-		block_group->meta_write_pointer;
-}
-
 /*
  * Return target flags in extended format or 0 if restripe for this chunk_type
  * is not in progress
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 9deb37640df6e..1e22760cfb862 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3332,6 +3332,14 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 				spin_unlock(&bg->lock);
 				continue;
 			}
+			/*
+			 * Freed blocks of a log tree may not be written yet. They
+			 * must not end up in the zones after the reset.
+			 */
+			if (has_unwritten_metadata(bg)) {
+				spin_unlock(&bg->lock);
+				continue;
+			}
 			spin_unlock(&bg->lock);
 			found = true;
 			break;
diff --git a/fs/btrfs/zoned.h b/fs/btrfs/zoned.h
index 5d2236a96da02..d114a8238788a 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -438,4 +438,17 @@ static inline bool btrfs_zoned_bg_is_full(const struct btrfs_block_group *bg)
 	return (bg->alloc_offset == bg->zone_capacity);
 }
 
+static inline bool has_unwritten_metadata(struct btrfs_block_group *block_group)
+{
+	/* The meta_write_pointer is available only on the zoned setup. */
+	if (!btrfs_is_zoned(block_group->fs_info))
+		return false;
+
+	if (block_group->flags & BTRFS_BLOCK_GROUP_DATA)
+		return false;
+
+	return block_group->start + block_group->alloc_offset >
+		block_group->meta_write_pointer;
+}
+
 #endif
-- 
2.56.1

