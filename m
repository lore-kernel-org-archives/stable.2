Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462789;
	b=ERMPOHUtyBRdlWr3s9BcXxPG54Vz4iGJNtup/X2Kr8/SukjD0nSmXgFmgrSO4w0bUaug
	 1AEwy/cpqFdV356kz85ZNWX1awbIccvg9IvxtdSnI1vJyOz0H3FhLtLIV7h9zCgiO42gB
	 2hquHby6BeZ0cdHNIdBu+yJjeFUeOlq6e7Eq3qwBiTywrkU6zU/ErYIk89bw6494W2uoY
	 /7y5KCKSB1fP8eR6J3SfCCSrbeLZ9oxUOZtS4XB+EoAg5YMPt03SX6Bjqjc7JAA2B+AHd
	 eJvGTnF+qjV2xDF45wSehpLSwMWiNTg+vO27phCY7Dloi2FAUQ8Q1W3bPm5PFxZpgyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z/Tpx5bug3bYkTKuSFu1vWzV4BqRMz3+QwS3c6sAsmw=;
	b=Rb+QLyGuM0F0GtzlEAvBmFOXWn0bsxMRdVLprwxidcvvWGxzFKtNkcaqcVk7/h/GucA7
	 y28wKFYUpHOZF9UgxBZEBa89rJKw++wFeZjK97F5iDWZee9F8m/knKzpqZ5JHcRoisqUI
	 Y7rsJucKyrR5tXDcbyNjkwN4hec3a85QoydsdyBqgooIrkptcdTS1C7N0icX42LjcBwgY
	 5TDOkI/b+GsqcC/B35E5NfE4iEV6vbSANg3D+0MwGH0Ymy32XZrGXfHq7IUGQNhMHEpYj
	 zx52Ma6yHBlA0ihzEBiFA4uIkkOwO6x7kKGSZNnqotjoYKpYbm7kYduhsD8LfxD8/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy3N7kcs;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E163E606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 09:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E163E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy3N7kcs
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff6fc403cso1395061fa.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462787; x=1797067587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/Tpx5bug3bYkTKuSFu1vWzV4BqRMz3+QwS3c6sAsmw=;
        b=Oy3N7kcs1V0IRTFtgdMUIdLj2O0fm1p1Bp+c1YDA1JaOYdatlpdwSciAhEoOdgAPSw
         KIrDdf+3/SFtK05DkXrz9M3wyySl1s0pCBegXxjbE+XlTJ0zz86+kiRoJiz1bfdX2atL
         CIBSbOFYmoj+8RCEjLC94oZrU/3c9WUneub2ukXxvwvYAd8Wmmi0zOIP/e9zAc02YX1q
         TE2rzhOXU3BQ+3ZEQo4r7nr6MUz9vj+7LBUUyzELm3o0l5F1jIQ2OlPbMg0LVM75/oEd
         ZtCAXKksnJGc92rN51SzeWZT2h47vFaM1nNqumjtSVYMHjNDIYvBNa6FQkAQJp4StCLC
         i4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462787; x=1797067587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/Tpx5bug3bYkTKuSFu1vWzV4BqRMz3+QwS3c6sAsmw=;
        b=1MWm/EdhICkcFXdxvjs6ISSkzqBFPzHjMpXd5MVUZbS0y4dhUVlr5896R5KCkhFZTH
         AqQTgftFchPO7ZAAXBkrMHY4FGVQJDI/fwLdG6NXFMrA0kBmGzidXjDIlG5LuMk3Hv46
         9vbr18f8sONJ62YgfxSXWMemUO9l5qumB26I+g4wyj49U5v873jZtbMNULyVWqfg2emd
         Q+R8S68sMAKPIS8VvLk/KRhWYQE8DesR86AfalTMYXhcNyAmFwsKCcj2QXKn9B0LmNDQ
         F1bC1ijFWvKWD7VUhqyNIBbgBEgLGRXLQ6rOhZ7ebn1AKIb5P402K0c5BxehP6sUPS4o
         NAmQ==
X-Forwarded-Encrypted: i=1; AL+hErG1mraPCnj8o27aeidjDTzR2TD5GabXSPEcnUhlq/M43Fg8HNWhKaLE2vo95ThXvtBsKuor0D4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqJLsc+D1ZuOmwkruCYPsEvtvZlZqz+SGtNy+Z4lwie5Pin733
	ydASkO/7aH8WFJWoMiNlGn1Ui4VdakdF8rCjzeUOskHfEkXZg/rayNnxXoeyTUKFNLU=
X-Gm-Gg: AZFdTZfTPjxzmjYpfeVHSTlodmBL85jjhp9mjK1mb437adDzFq7hQCXymW8w6yGaA2q
	FAeZii2JvbTGRdANiilgzrfD7nI0KrUCSTLxq3B5TMu2S/Cws0yf4NHlHNSv5QaPmJ1eqa2GyMi
	64qUgPr8gFDVzB6/QSh4uhQwkBX6rXv2Jvg+Q25ZUVuvtZQWpz8PJV51R7XGQTA0JknLg+KVmey
	dqIzM/zkUu3gJ1iXELguuIjO/cjE8yW8imRi4fNBtuLRxaQkJDY28oeDud+wz7igU5WvVlUJeGX
	F8GzlFo5ScFxjuPd6kKOCcswM/6h6rUdg12qFn7xD+k7aJ/v9Sa2gvxAmRvUmZLQ5kAqOG/VPq1
	cv/X3qcq+U+mPSg8lSe71IE5hxKDhxr1FnBxEJO9nb+L7LlnKsbCs+pzhrKsb4RKVd0A9A4ETEl
	SbzO7KRv3hHK6SaMWqy5q3gRhe6TJhHT1X3e3la29/CMSMCXvKSVO8RL1zmNj6DzUbFi2SfAMGy
	7IiDsdVrhRaaTnYP4PCVm2abh5gJiZBtwPrHV4gKE/dOejoeDJYycVP5zO+DWQXSTKiC+3IYipm
	hGtmIIbdjwpMYJn4L2Rg4BJW6stvpyOR2Y3A3sgb70FJ7hFocTJgDw9/Wupv6ayWVl7YsgQ2qpS
	KGEev1Zm8OvEgEP9N3e2kYeRqN7R3juq1YV352kJ1y3soVKZye7VXmcMpYi7sIREHMKVjhxHoBy
	GamER3CVAxgLqYK+FfyZLFGkrJvYPH8Rkc3/k6KD1cBaHODiTVh2QikUZNjLqHHeyETf4=
X-Received: by 2002:a05:6512:61a4:b0:5bf:a48b:7827 with SMTP id 2adb3069b0e04-5c38ba42bd6mr719458e87.2.1796462786895;
        Sat, 05 Dec 2026 01:26:26 -0800 (PST)
Received: from DESKTOP-OSM01RO (82-181-175-194.bb.dnainternet.fi. [82.181.175.194])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a720a1sm1290303e87.34.2026.12.05.01.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:26:25 -0800 (PST)
From: Ijtihed Kilani <ijtihedk@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Chris Mason <mason@kernel.org>,
	Ijtihed Kilani <ijtihedk@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: skip block groups lacking requested copies without a caching wait
Date: Sat,  5 Dec 2026 11:26:21 +0200
Message-ID: <20261205092621.5000-1-ijtihedk@gmail.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

When find_free_extent() finds a block group without all the profile
bits it asks for, and it asks for extra copies that the block group
doesn't provide, it jumps to the loop label instead of skipping the
block group like it does for every other mismatch. The code at that
label waits for the block group to cache and jumps back to
have_block_group if ffe_ctl->cached is false and
ffe_ctl->retry_uncached is not set. That wait was added by
commit cd361199ff23 ("btrfs: wait on uncached block groups on every allocation loop").

ffe_ctl->cached is only updated at have_block_group, so at that point
it still describes the previous block group, and with the clustered
allocator retry_uncached was cleared when that block group was
released. If the previous block group wasn't cached yet, we wait for
the mismatched one and then allocate from it, for example a DUP or
RAID1 extent from a SINGLE block group, or, on a filesystem with the
MIXED_GROUPS flag but no mixed block groups, possibly from a block
group of another type, which
commit 2a28468e525f ("btrfs: extent-tree: Make sure we only allocate extents from block groups with the same type")
meant to prevent.

Since the MIXED_GROUPS commit, every block group with mismatched flags
is skipped anyway, so the jump to the loop label gains nothing. Skip the
block group directly.

Fixes: cd361199ff23 ("btrfs: wait on uncached block groups on every allocation loop")
CC: stable@vger.kernel.org # 6.6+
Signed-off-by: Ijtihed Kilani <ijtihedk@gmail.com>
---
I found this by reading the code, with the help of an AI coding
assistant (Claude), while looking into a syzbot -ENOSPC report. I
reviewed the analysis and the change myself. I have no reproducer: I
tried to get an allocation into a block group with another profile
through this path, with a debug message on such allocations, but my
setups never reached it, so the fix rests on code inspection.

Tested on misc-next 4927a8fb7326 with KASAN and lockdep in QEMU: no new
warnings with W=1; a balance convert to RAID0 of a 1G filesystem while
a process creates and fsyncs files, and a mixed file workload, both run
clean with btrfs check clean afterwards.

 fs/btrfs/extent-tree.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index d59289ce3294..55fb69ad48f7 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -4687,19 +4687,6 @@ static noinline int find_free_extent(struct btrfs_root *root,
 		 * for the proper type.
 		 */
 		if (!block_group_bits(block_group, ffe_ctl->flags)) {
-			u64 extra = BTRFS_BLOCK_GROUP_DUP |
-				BTRFS_BLOCK_GROUP_RAID1_MASK |
-				BTRFS_BLOCK_GROUP_RAID56_MASK |
-				BTRFS_BLOCK_GROUP_RAID10;
-
-			/*
-			 * if they asked for extra copies and this block group
-			 * doesn't provide them, bail.  This does allow us to
-			 * fill raid0 from raid1.
-			 */
-			if ((ffe_ctl->flags & extra) && !(block_group->flags & extra))
-				goto loop;
-
 			/*
 			 * This block group has different flags than we want.
 			 * It's possible that we have MIXED_GROUP flag but no
-- 
2.47.3

