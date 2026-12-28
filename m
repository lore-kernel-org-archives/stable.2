Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477693;
	b=AAduzjymXDOqilcBeednYsoWWUy/YlSmmbvVgGoBXkTOPjn67mBXF2BZBGgq91fhyvFT
	 fxJtm4I1JLeJ3fzuFTJNLwsGTma9kPcKHTWRy0HCHL8x324UMapjeejY/zZXF+DiWjYe8
	 frjmL7l8p6X9/ZvhhNcIRFNCJ8lRI6nDkcG3rl6R8ie+pUBGOusjTpmXoC/nEgK0MTBcU
	 w20lRrXoHEyk38FxoDC3plPcrYt3ZdANqZkakiGLWMmp5H9wG0cAY9bYd7QE/Tw4+f0S1
	 R5qnHEPKnsZZOAfSaufYB4XWiyfYhgsCZCZkx3NNzt9acQST/VqU4wPH15dxf/tX1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ebhU46eQZoF7l/heNYvM89sdN6QbB8o0fwECGq2dm4A=;
	b=Rdqn51ux3H+FDV+Z803SH7vQza7D+wcW3j1nsxj4JDD09NWkzywhKtTfP9m8LzLbMBk3
	 b7CBcdPfciQs0iyfp3DJRK1Cvk5qqmPiQQKQ+32kxWNkQQbsyGrvUftDoqx+qbV2c8NUS
	 3AfTpN6JgVXxqB4Gql1fjEzP/btVEl3bRz5fcQ40VZtPjy6LY99h1O/4B4dyoWy8ReGrK
	 8F0ujgwIMpxfZ6npQkzIlkppYsPj5mBNkfVHG2oi93ZG8Tu1SoCnIr2UoSUvbNyEOQnm6
	 Jp9ggixkkF5fOmYQjRXJofhvHfRJFfp8fwOgAOgRjoYXfSk0z3Z7vjkMpPnDL/QmitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEcC3Apg;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F83606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F83606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEcC3Apg
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-52573bfc96aso2330033fac.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477692; x=1799082492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebhU46eQZoF7l/heNYvM89sdN6QbB8o0fwECGq2dm4A=;
        b=jEcC3ApgesvhNO7Ax+hZYAZIp7uxohV5MKMS8Z5cuMsE4X6S4XfRrMzamtSN+rnvvO
         txANDsQvGY2Zew9woUCkkACVm7IYN/2y49Xz72wDkt9MSIkbShKq0JBv9WTfl7LLP20l
         srjs5EkN8yjaPb1Th3lROGp4E5Gw2K/Xi2opj+0kSuENzh8Z13sa/Qf9BsIRQllw8Jjo
         Giv0Oy5E+x5yJue4pp9uSUaPiQX7+LOAckErecu6UWdmVx9VaSCrVgBvi1BZMny0Ya3l
         8gAHszUIrz5EOaGfY39nl4tL3ZmNK2gCGg1NdMjM7ssRFzfHgHmxDe8/fRlbvO+zcZIY
         4dYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477692; x=1799082492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ebhU46eQZoF7l/heNYvM89sdN6QbB8o0fwECGq2dm4A=;
        b=aMb2zewbuq8rddm+tSzZxNmkO84OS2UpJ4Y2TwZaC9Xu0ljmYfF8UXFNuO6TZ1kNmB
         NCtUogzB6uzU1p4RNdpfeAU25vUicugjvXyoI4Gl/5S+kWNUSw2H+iF0I1Q+fYUSyX4a
         4rHQP+bpvlmnWjUB8cWehSgmPb2fAKgiuohOO0jBIGAQ2cxwg52KllqoplR5wHthtaCc
         K04vCHqaCVZom7T6OJLLPdM+qEFaWBx/bB+gFc9J0IBUm+R/5M61RS4fQutwehGGaUhx
         X+rUVdKuTW1LjyvrsHxvwmIj6J9FPNpTwrr2dwCkXUaDCaHFg8bfxBIalm0XvSA6zrA+
         gWTQ==
X-Forwarded-Encrypted: i=1; AL+hErFmnBDvlk+EsYPjwzq0kX7XAJyWhJq+suuN5rruPhgVsbvxeD/jjevPq9/UlpkRcFbNzm/IHXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkJGSWSFIgdn6MynwP+Qta5ulXchBUsPNbEDuCe73OzgvaNWv4
	+aCFlzhG+eJyuWHMfl2I6H2bBP0t4xA0Z1ZrdGylEFaBlYGHCbvLTnWm
X-Gm-Gg: AZFdTZe1QbmufUg2MK46bxkxSViyqUvLRiQqjECGwuSrI5KECFs3bN8ihmOSVnO3Zfy
	rc50f2D/M9Rk9AbDBUJnMn9XiknuoWkCU/XFyX69phowXy5vtzGGdGEcElGScRtTiCPXYiCrdB5
	2EPywqFhqM2d3qd7doFd71TIIvM3MKUYSfUSng14cixse3FkZ2ABXU2txdH0UL+c8tJc3+C4WtQ
	MQuux2C3LujIfxQ1cWkJ4kg9PLGcFj8FF1iBskcDciaYFp8ApO9c+woPCa0olIWf6nauxEryYVY
	fDBC+aG8+oF2rvj3xeUtmgfsuACInkEZSXw3b4qmtGHDzhg6oCIqqOnuQu2YlI4JHmniaida42r
	NdWT68Hwa1SOCS5e9yX7oceklmMMf82pNfiHw6nqD48lgfm+I4VpSyI6N8N+V1O6vO4bZTkD1Vp
	SpF3MuHClKksjHa+4knzbnygU+2finKz9DHINlppBtq0sz7sgceqtFYhALmG3HSFYI9HWao+St6
	St1dDrVChYqscN3i3TsjJBbmBY3tnzbMnBb8x8rbJqsFUpvhQ7++h9Edn5BkC3fAQQZac2ujswO
	TjXw3j9/4Qwcos/3Uq4uUCC3e1fnj7cGmVdNVf9QSV9TbP9de3X9uH9to2VxvQU0S5K2sReAU8j
	tM+QJWDBrvUN4RA==
X-Received: by 2002:a05:6808:10ca:b0:4a4:989:bb1f with SMTP id 5614622812f47-5892cc7a839mr13178560b6e.9.1798477692468;
        Mon, 28 Dec 2026 09:08:12 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm19673737b6e.3.2026.12.28.09.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:08:12 -0800 (PST)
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
Subject: [PATCH 2/3] btrfs: zoned: do not commit a tree block that was never written
Date: Mon, 28 Dec 2026 17:07:15 +0000
Message-ID: <20261228170716.3821026-3-gdgaidarov+lkml@gmail.com>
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
this, and the filesystem could be mounted afterwards in 20 of 20 runs, with
all files:

  zoned: dirty tree block 2684370944 is behind the write pointer 2684502016 of block group 2684354560
  Transaction 31 aborted (-EIO)

This can not hit a block that somebody else writes: the write pointer moves
past a block only after its dirty flag was cleared, both with
fs_info->zoned_meta_io_lock held. Freed blocks do not matter, nothing points
to them.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
CC: stable@vger.kernel.org # 6.12+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
 fs/btrfs/zoned.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 5e9c6d4d8243b..9deb37640df6e 100644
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
@@ -2320,9 +2321,28 @@ int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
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

