Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798323161;
	b=K9XKYh7Nvtm4dtJtBiy0uQIT/bYa06LGQ4AEyzlHD/8TAVqN5hXfZuikvN247gw8otor
	 PGucnf35y2iEfvUd354+Sr2Dvo5GRH/hzFu59ZDSoak6KWNNVq6qbL8jOBjQq6dQ+WWX3
	 KZ09Aa0woOStAQCzPq9gkm09H+rrOxBRaC/eLFJhlRnu3nj5usjK+3e6ZXGMjimx16lAw
	 yP4Pd6hmSrjuiw4kmgAi/g5ryRDRHGW4cW6UhfaZWrF54l19y3+YvdHFyZhdO+RdUckYT
	 mHUGqW7atzco/8sB9cjYlytZ/fxvDNLrdmwIZxnYhXb95ovzBtpIWPPlXZTZ9RofQbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
	b=1uyNhgcaNyeYeDb+3uOd9tN0kgcJeRsanjtPx2WAGei6RyApKeBCZgwytCTysi3Ua3eV
	 MhFV+hSCnwmPkHqf7AjjQiVZVFtKu2Q+2VzQrz+jpKUoXLKJyNX++oDLKbhS00KPtoI03
	 NI6wqXy+g3FYxKfB4o0/djrVBosgbvYEeag1vz6aBTr6MpAFJNcefJPNTVFZikQbIf1Ja
	 ZbCAYYA43/P9soh1hkDOyf5A2nxAS9TYCqT0LcdBJEQj46TjVWUfdLTUnIhFNEtuAJeoK
	 5eaj/+ffqihxtDo7/NmVejhH/LrdioS524zMLBpwkrbD3SJJLl6iRdq1G94G7ExhGDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYHeUj5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3408606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 22:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3408606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYHeUj5p
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86649c36fa0so3978076a34.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 14:12:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798323160; cv=none;
        d=google.com; s=arc-20260327;
        b=T2Al/wWHIr0GqkjD5GM9u3xIbqQxUuOfJ5qdabjlmFaMWHavnwL4oR27JJjXtNLjh1
         Ij5rImxF84h4Wd0hKshD5WRoFwfneg7JTSYMbBtMjqEmJTQ9UpzSEsS6LckZxSW8L2v8
         OQhgfRT/lcvli2toMrWP/qZ4J+iST8i3R+Hh9e6wGicFb6uP3EjwVs2CXPFf5Wd5cUs7
         5x2vhQKE42zGMMO8hSV5JzWudYNtub8MOcD8OgqZd0WrlzIpoBrnEZV5X8U1yccairlL
         osyUoUkvWwzOqI03MSiMrYziZKYxRYYn8pCfJOZV5559NjqNsPb74ExvljoxWJbD4EXE
         1uOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        fh=Hy3CLh1mtN1fdDBvSsRMBCwRtg92OeMHRpYoT4Uw4H0=;
        b=GL6u77KlGCTkh0BhxuXLG+ePAiIyKDorweJkGiwx/vVs8SFdo+CL9WKHTM6whdKet8
         IED/ciPGWKn4dB/VW0T8EqjJynL4tFgbUWvlpw4cxL6uRVclxAa24t1UHif1pLHto7h8
         HefvMLz+9VkOEcSbiat7i1SRDodm5hsvLox/RN5rBQkeq+aLZQgkub7JaD8OUEzcMeBV
         76t+Az99kQaWVjcx43md5gJwpVi6gCJS7FdPsfCG0X/HM8s0NsAoWBuZIfkYan8wBzNI
         lBxdTgSk2MKtU/X8vE+NOi/Q218q/CdUCNQuwiI+MsrdrA/vniQFhvJZThBWjBMkt63Y
         A4Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323160; x=1798927960; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        b=lYHeUj5p01VeMYKzXgkFRE36BT9zH41fCjP7pgMJ5oKFzq4/dHPxJCok+ci6j8nYmM
         22gCP7p1c9AF5rMXFrS1vMJmL+1+KlkmvmwUoeCXoifCsH1umJrt6IwbsPctSR76W0yN
         FRXoYY2AT5Ieu+BABYTqcL6UmfwAUuxhgi6b+bSLcCukcY6H7H6avKdBJat2ZC0tAlpn
         Wf3a7SZsTyCxjemG6dtTbo4EYNc8rUtA/Sqw3ByAxbHEf2GD+JDo29eYwPj6qJQhkfhJ
         kEwDXooFi3sGxkGJ4kwuLOaZmtsVF7/2EFDTWew6rTY9wsgtUnqTTLpdejxzirE/lAts
         FC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323160; x=1798927960;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        b=SZT1SQ907cAfaPNiZEeEX2R7OVEUFrpd0xSGY9ggXZQIcyXmjscyO3exxt+iZ2Gd2m
         Yk2Kn5q+MR2aff009LBIrOnn23UUHjvm0Jm44csUyKE3AzpZkT6ANa4j0n6MTrQLVWQH
         MiAvIVHxmPQzxk3QgKMgJTC9eC9GnXdQkyKgmyoEml3hNUuazL9ADDLy6o7hR8SoVu+Y
         JAXOVg2oOp7NYH97iXVgLvaWfvLb0zyBS1HKXEO/po1zKHMwn4PyusKltc294YhH7iEW
         Lgjf7dKicMPGa9e2WaPtcsKCxTnDqariHm8KKuVcxjtKpruAo5KNQ8ElzLNoED4jtNYA
         0diQ==
X-Forwarded-Encrypted: i=1; AL+hErFQQoL/rEosUAKFTwzkWEEBUw3OEYvJy7ORregHcZT3gkVB7X9hbc2HjwBALJ/969XpIyCRH4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7ezHP1c74s0e6RSsmxillK/uHrKLWNHxcFPxONAV3gUv1yzf3
	6W/lKK1m91/6Gi3mGjD9ok1qzv5r0VC+Nc3QJQ27ZEYj7tjPTZOMaVo3Y/1tujLlUxZEXjl7t9P
	AyOUnwsZC1PNkYw8JJUTOH8b/+WB39zE=
X-Gm-Gg: AZFdTZcD7GHjlawjktOMc5ZOlviMsdym57iXcRaVCnuiVxlm6Gx/fy3bOw1orXYY5Sz
	w0kJ1KoIV59e5p8CHMdZpRSofTMKqRE9pq9JzPlXnknwr3jEqH5YGkqOihEnI4m4YiqMM3jo/4U
	hCW60xh9PRtqpKO/RzVaZMALTxh0E3jfysTKeP8TMxwNI/tkpGTP8kyYDzAcXwx2zXYvelBnB2G
	VdrR+imyjconq3yUplDxDPWREC+Yq4MJK3viVhn95fZfZaoYUMX5SiadcqsAv2bVw2wFoW5G/Kq
	zYfRh1BvUvj5UCmI7ZYIW4IJzBtIgqe7VDpUsTpcIrKAEoGrFRNPBBeaJiYLEX0mYg9mAFLrybf
	3pGKx15CdZEaSgmaGmKlgXHFSZf7cfbLnGJf1nWMPRhlnxvxjFQnqzDLrB1OwOTqI2U1V5XzJj1
	n2ntQkVlT6vyD5WOufF0D7aKDFgC4BwYUoUJsEJlEi6uA06IzaHSOC1EMBNeAuv2XlAz88WB7eU
	XQXuC+dipH6
X-Received: by 2002:a05:6830:680c:b0:85b:895:a015 with SMTP id
 46e09a7af769-8667b123eadmr12341889a34.4.1798323159692; Sat, 26 Dec 2026
 14:12:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: malcolm macdonald <malcmacd@gmail.com>
Date: Sun, 27 Dec 2026 09:12:03 +1100
X-Gm-Features: Aa3M54p2ylhATKrGWMt9cNr_bcGoL35SZEPIGAMRlQfTbRn_buTetp3dd8KfBtg
Message-ID: <CACmSc3idUVm1rm-EAoNO6PzWz0ugpX2F9MxeNiSHGBH9_ixnmA@mail.gmail.com>
Subject: Re: [PATCH] ext4: bound online discard scan and keep WAS_TRIMMED in FITRIM
To: maxing.lan@bytedance.com
Cc: tytso@mit.edu, jack@suse.cz, yi.zhang@huawei.com, 
	libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yebin10@huawei.com, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and x86-64
