Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485894;
	b=LjG1M3ZnV6Nr1FnAnty5K6ro7vqMk1dvhP8aqM1h2FFkCvZtrL/l98JO5yzMvGH9d4dt
	 EedVLnjv9tjZfULBHfiwJfo+EDrjrLieCDyCCb/OGuz0AqBB1Tk7BlhgXpecMDMCtcyqM
	 eXPQm4uGcjq3T88HalxIty40VFWmUj/bq3BA1YXWY/101CEbxqWqCAsh5ZkHxCRHMdT64
	 vKRbBcoDc2pVtwqkK+l3oJS3+GNlU18Utugu6zZquSzCA773Fyz2nQUNvUf7vYhcrvbxC
	 aiJmBblK4BzC6dxRlNXKEX/CbMQXImkPs1+RxZTQo6lr5F7p3Y5da8EWDRg+xzUrSFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
	b=1gLSTKW0rL5mR3sZrEmcB4RRMkHpYoWRI5DoWIJhn9nBNYEq3XtN72daxNZ9X+zUgJ8E
	 a8O4WgQnc8wX4z98757o5k6VjtRs+e126MdbT32jGwQk2IJI1nKQ4of0dfLmBt6etIBHX
	 FrG06Ci+7nnxT1Mq23nTX+MyoweWnbDaMrD25lACbWEFx61JkpEAvWH2L69HJsMI5HGDG
	 F1tUJysnS1ZmnkT8s0iotDY1vQb2KrZJzdEkoQ3aq6WAz5SA3EQ6vaTgS9Sa4AcO16mRh
	 f5aWXrUg6MploEHA71Qg1VaI7tujOeog6tOAes8hHKKuJNOXEEaYatQhSIVaDvbRhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF2i1I6V;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A40606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A40606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF2i1I6V
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6b1afdf5196so2079729eaf.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485893; x=1799090693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
        b=eF2i1I6VX/mtktlp4DiwSnerRjAiT+qI7YvtK1skelRtPZ3qI/DP+DFn6MQP2FTgKR
         KiVihoe8LH1AvFWeJWqsX5f7Gsdd55uP0HUFmSAcXns7cn/CT2u5U8T8FagPOFpwYSjw
         qcyWEugTS9bYZsPFkzudiPBfVVTpqdwJZGlYk1q+EaJGqaN5DeGkDPQuy/j2ASCFCbAS
         zxKV9nwjr4w+CKpuiQKBrQwrgvz9C+kAS3f4AVoS15KtxW+DIn+twLDTfDhdzRYe0EIj
         TBf9w7L08txrllmfG2MN/W2z+1fj306hwRXvxxevdxiKNyI+Qrdt5nTKgXdg86cetNdo
         AWKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485893; x=1799090693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
        b=GW2mMsiJEulhUwyXTDO81lsID0s4OmiuSzBw8Zb/tRh9HznoYEMtJohYDA+IGJbVlp
         bY5BITMioHkR38EHtInho3M+LQJMYKpmJ4T+ghh5VZqM8mrclkwhS2Mvb/ZPd+hwtmPA
         CoyzIOh3G4qWyLLUZ31A2dth/v0qihyaiNVlw2gwuklGG2W8GulPG/GX3VRuOp9A4M7H
         ikdeZGy/yVHgvwLdtYp/ScQNTk2SOZU527Mol3QJ09OylqPwJy/hLoKUcXVVaSaZqdG1
         NXpt+X+YjFIXfFmej51lwdk2/7xL+cJs5456FsQwfxogm0hl3bPiWWd2hN/a926UQ9IQ
         bPbA==
X-Forwarded-Encrypted: i=1; AL+hErFb6mddGUQXmtUjk3cVbSMg62Ml+ixTcUtwlQZc1ZSNKkotteZ1IetSqY5rYFJW2SfpB/k0FQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/rxdKcpgl1EaTBx9X5DyIqEnL1W2Z7z9QcSof851iqng3Ndor
	gDL9RK3NcPhrTdTdiULQ0WgWKhrNTezyMyMdlb8qAajFZPnkuH0XPXaM
X-Gm-Gg: AZFdTZfSb+8P1AxnWc4+4luCnv9VkXV9hX+x2VwLUDZQfjG2+5ah96uCLkMA9y54cc7
	F15KPoRtpEKNjBeFsfx01AARAbSMZYRh8mNzvoQGpu9AdNSS5/9d/f7ci7IjWfDymK+iFrgdSl8
	19u7phCUN38HtduzY9bVAOGM0f72ePnfEiD1dom6iIfcvFLJgpuEXQQvY6bRdLuJNpFq0hs1Inv
	7HTbO7xC7/mSZftyxEJg87XfieRUUIiMYhaIailAxYu2UhuYC033GFoXKAvk8jCBG/iU7wM1SOR
	CTSpGFHROOyeKuvy3/yIz4kgCG2Igt2BTlTNRYPjmuntF9L9DLcEaZ4Gm7X28JUR0fOdk2il4+D
	PQwMVYbS/a67aSKwXTWWPxs/yh9W9sTDmyJtbdt96w9+AsOGyB8IOdTJ//Wde5F+tACPeY3iQog
	dJ6gb/F+/NgEAjLiUO85lR0jQTEQuFalKzik+L9BHQOZDZUJIM5fFEJ9X9sjkAuj8pilQpyhnat
	CNHCEFSv+knA7abk3dd0+UdBzutDzPurVoT99vSydoEAZuBcivx6DtJfKi6YkTEBYKsxd6/sa39
	rsFBq+nN+h6KR94gNrVmVxFrlIEhT28CATvkxeASQWfHlfX8u6SrOi7z2AWDjfCKwMsIEItFE3p
	mwWH2jUgEYS9hOqTzC4r8zYSJN3AM9Nkz/cA=
X-Received: by 2002:a05:6820:200e:b0:729:a8a:f38 with SMTP id 006d021491bc7-73ac515391bmr15208867eaf.32.1798485893331;
        Mon, 28 Dec 2026 11:24:53 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:52 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: boris@bur.io
Cc: linux-btrfs@vger.kernel.org,
	regressions@lists.linux.dev,
	dsterba@suse.com,
	mason@kernel.org,
	fdmanana@suse.com,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] btrfs: zoned: remove used-up SYSTEM block groups again
Date: Mon, 28 Dec 2026 19:24:06 +0000
Message-ID: <20261228192407.618242-2-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
References: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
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

Since commit cd5e2d2f2ea2 ("btrfs: allocate additional SYSTEM space
earlier") a zoned filesystem collects SYSTEM block groups until the
sys_chunk_array of the super block is full (21 chunks with the single
profile, 15 with DUP or RAID1). The next one is used without being in
the array, and after a clean unmount the mount fails:

  BTRFS critical (device nullb1): unable to find chunk map for logical 21475065856 length 16384
  BTRFS error (device nullb1): failed to read chunk root

That commit keeps an unused SYSTEM block group in
btrfs_delete_unused_bgs() if the space info would have less than
system_space_target() without it. The target includes
bytes_zone_unusable. A zoned block group that was written to its end
and has no used bytes left is all zone_unusable, so its length is on
both sides of the comparison: it is kept unless the other SYSTEM block
groups have more than its length plus bytes_used free. A kept block
group leaves the unused list, and in normal operation nothing puts it
back (a scrub and the next mount do, with the same result). Every block
group that is allocated or removed writes a bit of the chunk tree, so
the SYSTEM block groups are used up one after the other and stay.

Never keep a block group that is all zone_unusable, it gives no head
room. Commit a8b70c7f8600b ("btrfs: zoned: don't skip block groups with
100% zone unusable") did the same for the other condition in this
function. For a block group with space left, take its own
zone_unusable bytes out of the target, they go away together with it.
Regular devices have no zone_unusable bytes and see no change.

Test on a zoned null_blk device (768 MiB, 4 MiB zones, single
profile): one 100 MiB file, then "btrfs balance start -d" 130 times.
SYSTEM block groups after 10, 20, 30 ... 130 balances:

  kernel             SYSTEM block groups   in sys_chunk_array   mount
  before the commit  1 1 1 ... 1 1         1                    ok
  with it, for-next  3 5 7 ... 26 29       21                   fails
  with this patch    1 1 1 ... 1 1         1                    ok

A filesystem that has collected SYSTEM block groups, but none beyond the
array, gets rid of them at the first mount with this patch.

Fixes: cd5e2d2f2ea2 ("btrfs: allocate additional SYSTEM space earlier")
CC: stable@vger.kernel.org # 7.4+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
 fs/btrfs/block-group.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f08..173bacaa001e4 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1649,8 +1649,9 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 		    (block_group->ro && !(block_group->flags & BTRFS_BLOCK_GROUP_REMAPPED)) ||
 		    list_is_singular(&block_group->list) ||
 		    ((block_group->flags & BTRFS_BLOCK_GROUP_SYSTEM) &&
+		     block_group->zone_unusable < block_group->length &&
 		     space_info->total_bytes - block_group->length <
-		     system_space_target(space_info)) ||
+		     system_space_target(space_info) - block_group->zone_unusable) ||
 		    test_bit(BLOCK_GROUP_FLAG_FULLY_REMAPPED, &block_group->runtime_flags)) {
 			/*
 			 * We want to bail if we made new allocations or have
@@ -1667,7 +1668,10 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 			 *
 			 * Also bail out if this is a system block group that
 			 * system_space_target() relies on to ensure head room for
-			 * mass deletion.
+			 * mass deletion. One that is all zone_unusable gives no
+			 * head room. For the others, their own zone_unusable
+			 * bytes go away with them, so they are not counted in
+			 * the target.
 			 */
 			trace_btrfs_skip_unused_block_group(block_group);
 			spin_unlock(&block_group->lock);
-- 
2.56.1

