Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870379;
	b=ozx+jQIToLcIUjnZiVPl5kzKXS0gn1uYoKcZx2ruxtqL8kSXrflHyMN8zbR5974Y211E
	 265nlcNXe1QbPvLfDdPDOk1hzX+ewOvScOZr3/XGk5WuRn1iS5nVv99zUsKO3JP58ZRuy
	 2LccMEZl4kv8C/KYhEG6J0a1uY+N9TtRHOLaJ59qJjKviKtaIrRIZXXEsSTVfUWKEqnEd
	 bKPIAfMzU7ZzKrUQHT6HhJrI6nc6WlcJtUJgexTLkulWPrFyeOsF1Z3VwJBjk8bHNCEAx
	 I1+rK4yMwLZn6VntyARM72Ey76DhkqmGGJcqJX7TCJQKMJCny4AsKefdeVwChDAWCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZJKjQJG8nXWegD/I51H9FcgF7boZCg3lMC3OknCyES0=;
	b=m8HfL0DM2z6yFx5MJhT7zwGaKh3073rCNiXOk/mdJrYgHWQbvRBlu+Xiejdh5lRgaCYH
	 X2AtRhOjGMyrEsPxRIeHR899j0b3eZmcpkAIo25As5Pgi6A3KfyvA1CQ04V/0knObIkh2
	 u9xY4MVooAzFBvg0lkMhjOixT0jaoiBaM9F3xN35FbL6nSzQklGoKA5RD6Soi5ylEg1kL
	 0dvEsJZgd9wzRtLxXo1dEir/2IWIb49J8IWLeiOONQneyqW/9MkNyETqe1qggH4TpH1gq
	 qY96YJnLE3JSAyJx9xQJIjv5RZMf/bV5OJgNwUSl4pSOg1ggA51VGVmsPTkDzmIHruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDAZRwN3;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7989F606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7989F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDAZRwN3
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb68461a86so934440a91.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870379; x=1799475179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZJKjQJG8nXWegD/I51H9FcgF7boZCg3lMC3OknCyES0=;
        b=WDAZRwN3nI8JHrGYRFuJR0iBSo+7POsAgHnUB4JC2P4UgOrA9ySwW/F7z6GgQESwE4
         53lX0cUWsITN4gZuWG9EBxeyGGyXDcCGY1zua5YG+DcYSlpXsnyrlncAOYzohfG56PTI
         laBi2mBNkjAMqwJ58IkpFdVet8qj1f0IYp5faVzb0AOcUKgcT3JKDJ4+qBU78i6PmeCv
         ktVPYqCcfAipmU1K8Z/bXTEFUWYjSLy97f+cwTWABRTJitajr6RV9j+xLg4nUEZXdNg2
         pgLofSTGYWSLoZ51LvtT+8uZYZ5kLCeBOC8OX6SUFm9hiWHLELZWolQGh9eSd0uFXDZp
         fVqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870379; x=1799475179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZJKjQJG8nXWegD/I51H9FcgF7boZCg3lMC3OknCyES0=;
        b=adDc+dFX2hbHyxVD3nJJuDvQCoUVdyPx6haFt6azW4qVSXlYRoHMoqEghLoEbpKyHi
         AIOq7n+IpRVMOnFJV2qD9CbiZe+CJEJUyd9RXVDOpWE6AHAxGa2mzXvYlmoXV9U8XjZ+
         Bvho2APOi7Da7re7c1ea1URuSY5aUrxTLUIGZfsBx4lwsl4S8ubbU0nu3cB7/kD83TDF
         LGPSi1QbDtLi8p01whovFIZAdzVpNf3JMP6sYEQEdTpgcpqGe3JbV3VBO7OZFTuq6/Pd
         UCRoaSnrVkNKt75T9NXDGDxuO4k4uZ3jcLUI67G3AUCd+vPu8cPT5gNJ6lGGZROzimDd
         wVsA==
X-Forwarded-Encrypted: i=1; AL+hErFRR/RuyK1eoifxDC4EdjAj7pY03AeCaAjZl/bvAa/cymkfoGwuqiy0gDfPkXIICBMYMrqJyDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRRW6fs9cvtYTn29AgnWPKG5TKpO1DesJN7bE1teHsOIWkRl63
	NQXM/2rMUxecrPjbDiTL2NwtLbzRfcH+kpPZ9M0ehXDPPTYREkbgobSr
X-Gm-Gg: AZFdTZeRrhfRfqKv6WxJrWww98j7YGB+brNPJWaBBUqfTbowe+bZCszIdDx6vx17ChQ
	orIiyqqsIkgHRjagsTMiQuS/5hwmr7HA6o7cGBIWiVI55iLkoZ8UzOZjIfBqf6GAC4O4VhoPR7l
	YR1tlGQvdVGuAbIxd4E6nZB06vy7kRrOGN6vFt4kb68yTn7s3yx/HMendVtfjiFjOzkZyM67wID
	7otYbdyVPHTtfu9RWTFmASfxuKgVV7ABV1vR1LxrAHiRPH+YZlfU+ZNeE6pwO+mMRwkShCzjwS+
	febQUmQare8YzA9z4n1J9x4jQQD12x+6T/VmLruwbJaV1+LWN+BX4Cck8weDgKX1MkB4wHmZKW8
	8DQHDeG87CJdSyPgOoikECeZb2U4JtT145ZkSoQTsVKcdiMjsGJye2uh4w9dKkpTP3lve1+l+nd
	nJikWvvgSHxLnU94bXEcyrtd78C9UlhAY8iE3vkljqKGJROmziHKd/vONUj1gYIRhgxq9SYJzj9
	yTJezZfEYEZo+pxCqLB1qTM8p13TxWjIBH34fXUP6W6TUcPMNaeboYtLybw+s9TL34BoIMIc7Lb
	uZ1BGspa01EddNQ3x8M/rRmxd6OtednDDwRgsT3ZRoPOZ/G6BsxphLg6icO/v9BDlgZVKq/BTGB
	Tzu/hEHCkDVPvKvUlKR89IXl+5aMm
X-Received: by 2002:a17:903:230f:b0:2f7:2cbc:7532 with SMTP id d9443c01a7336-2f7722e55ebmr410652545ad.2.1798870378714;
        Fri, 01 Jan 2027 22:12:58 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:12:58 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 3/9] ubifs: recovery: an orphan may be gone already
Date: Sat,  2 Jan 2027 14:11:58 +0800
Message-ID: <20270102061205.4041-4-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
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

kill_orphans() deletes the inodes which were deleted while they were
open. It only removes them from the TNC, and nothing in the journal says
so. Then the recovery runs a commit. If such an inode was the last valid
node in its LEB, ubifs_gc_start_commit() un-maps the LEB. If the power
is cut before this commit is finished, the next mount starts with the
old index again, and kill_orphans() looks up the same inode. But now
there is nothing in its LEB. So the mount fails, and so does every later
one:

  UBIFS error (ubi0:0 pid 1): ubifs_read_node: bad node type (255 but expected 0)
  UBIFS error (ubi0:0 pid 1): ubifs_read_node: bad node at LEB 13:27072, LEB mapping status 0

This is so since kill_orphans() checks the link count of the inodes.
Before, it did not read them. Commit 4ab25ac8b2b5 ("ubifs: Fix
ubifs_tnc_lookup() usage in do_kill_orphans()") fixed the case that the
inode is not in the index any more. Here it is still in the index, but
not on the flash.

There can be dangling branches here, as in the replay, and for the same
reason. So set @c->replaying in kill_orphans() too, and let
ubifs_tnc_locate() return -ENOENT if there is no node behind a branch.
If there is no inode node any more, delete the inode once more.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: ee1438ce5dc4 ("ubifs: Check link count of inodes when killing orphans.")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/orphan.c | 10 +++++++++-
 fs/ubifs/tnc.c    |  7 +++++++
 fs/ubifs/ubifs.h  |  2 +-
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/orphan.c b/fs/ubifs/orphan.c
index 85e467646e..04e6fa266f 100644
--- a/fs/ubifs/orphan.c
+++ b/fs/ubifs/orphan.c
@@ -601,8 +601,10 @@ static int do_kill_orphans(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
 			/*
 			 * Check whether an inode can really get deleted.
 			 * linkat() with O_TMPFILE allows rebirth of an inode.
+			 * If there is no inode node, a previous recovery has
+			 * deleted this orphan, but did not finish its commit.
 			 */
-			if (err == 0 && ino->nlink == 0) {
+			if (err == -ENOENT || ino->nlink == 0) {
 				dbg_rcvry("deleting orphaned inode %lu",
 					  (unsigned long)inum);
 
@@ -664,7 +666,12 @@ static int kill_orphans(struct ubifs_info *c)
 	 * complete successfully). In that case, no orphans will have been lost
 	 * due to the way that orphans are written, and any orphans added will
 	 * be valid orphans anyway and so can be deleted.
+	 *
+	 * A previous recovery may have deleted the same orphans and un-mapped
+	 * their LEBs, and then failed to finish its commit. So there may be
+	 * dangling branches here, as in the replay.
 	 */
+	c->replaying = 1;
 	for (lnum = c->orph_first; lnum <= c->orph_last; lnum++) {
 		struct ubifs_scan_leb *sleb;
 
@@ -691,6 +698,7 @@ static int kill_orphans(struct ubifs_info *c)
 		}
 		ubifs_scan_destroy(sleb);
 	}
+	c->replaying = 0;
 	return err;
 }
 
diff --git a/fs/ubifs/tnc.c b/fs/ubifs/tnc.c
index c9d8935f66..2a9830cdb1 100644
--- a/fs/ubifs/tnc.c
+++ b/fs/ubifs/tnc.c
@@ -1504,6 +1504,13 @@ int ubifs_tnc_locate(struct ubifs_info *c, const union ubifs_key *key,
 		err = tnc_read_hashed_node(c, zt, node);
 		goto out;
 	}
+	if (c->replaying) {
+		/* The branch may be dangling, and then there is no node */
+		err = fallible_read_node(c, key, zt, node);
+		if (err >= 0)
+			err = err ? 0 : -ENOENT;
+		goto out;
+	}
 	if (safely) {
 		err = ubifs_tnc_read_node(c, zt, node);
 		goto out;
diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
index b85b45a056..a6e1cabe0c 100644
--- a/fs/ubifs/ubifs.h
+++ b/fs/ubifs/ubifs.h
@@ -1246,7 +1246,7 @@ struct ubifs_debug_info;
  *
  * @empty: %1 if the UBI device is empty
  * @need_recovery: %1 if the file-system needs recovery
- * @replaying: %1 during journal replay
+ * @replaying: %1 during journal replay and orphan recovery
  * @mounting: %1 while mounting
  * @probing: %1 while attempting to mount if SB_SILENT mount flag is set
  * @remounting_rw: %1 while re-mounting from R/O mode to R/W mode
-- 
2.53.0

