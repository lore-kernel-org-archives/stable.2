Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319572;
	b=mq2eydFSv39X3Wp0oH8l3r2qdgGNN/JgpLTQtRdfBtiogY83/cR5LAdoet6wVGm/H8Ee
	 9u67VNlfRNu2JyppHZmui73EHVMxYjENoh50Dq4BR3CQNaWjZr6dxjmjklnAj2U3sSPxH
	 miRsf6q0XGuyGWHKxhMgUaRKB7hoGBpg8ook3sZU/ogjZ4QKSOwTbH3eKf8vgluDb/se3
	 rogoQltnu5+1Pkh5S3FSg5pNYG8nNCHiz7Xa+QN3ivPXMEf8S5QZk3FwTFZFVeonqLvBk
	 6gwQqFOTU8PQBxRGCmWRUfSJ9VWd3mO56hzZPonwHuiSIMR+7C0FX4U/jhlSys/38/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
	b=nOh+A5LQ8mhwTGho4wFpKFuu7hLuCT4CZPZrQXJ/6AVXDwTr6/03dPA4fzCMKYu5Obof
	 9QT/F3fUG+i6eK7QNdNL2ce+ldelqn+R7iBOhxTo0FD/4L/yw8qDPeabjSZ1viEJXqJjs
	 DtdZbjRbklfnQsM0grqHth//y13uwzu6ov17DHq/nySpvLMTVCcX/POQG4ts3mdUCtGy3
	 JPc6GnFEpIMCKgEUWtW/21G9VksLst6gjLLMY3KF97S6STq477xFboHgoNDUwCi95Si5E
	 Q+g2rEUevkNESiy6zxH19oClevoXI5YORPdhMHxUEkFtPlHmsf9GRtVxSGxGsa932dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIYedcBa;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEDC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIYedcBa
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47a869962so2332875ad.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319571; x=1797924371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
        b=sIYedcBa64AYzGJbjs6C3qkbB+HG8F9S77g6/Bj7sEAEdbo9xH57rDY3obRYqA6RJO
         1wJLjqZDJGHV+uDRQg6LMZ2dOxOcBeB68tOhtIY1x8R+/HwuN5758kq2/zardCU6EARA
         LhH5FK7Nv091o2ghTtdvQVT73yBza8UTfMEq39DaATxPBoRKMYr+4oaFRxyjsyEF+TrZ
         H9sZZy9a5k+lh3i5FjmtDfUrb0Q8Z1bONGrqxOv37mtZZJaFIJdJQpj5zMV3TmW356P/
         pVc4rc/x3HMQXMS3xOHCvgYBPHPLSGolSO8jDkrWn62gpbtAVQWwpM5LrFN/TNYP9uet
         TO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319571; x=1797924371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
        b=xGTTzazPjPENQETFX5WSQO50Zs92wrGH3wFdAsyoLuW4O5gnivXfXY2PidkBbJ4T59
         XnYzutamUgrtLRpwBfGAUHIwlqQUywy97suMVcAw97Yit4D0eWqDlBcGtknT92JTz5Yy
         lHWNaTIj6/KPISYqfKsv9LBzxd68nQYm3xpdugmEcbGcFMsFCWVW2c2bJJDscWrl028e
         tnUXuTDND4GWTDwL2X2jEdmRfMx7PhN4dyqrfsZpeuyR/48Cmp0J4JDEkTaBlOGw7vM4
         HjSDnEAP6wNioBWD4/EJ1V+3QYffzrcSy+SIWcBAZY7E0Sa2+zEnXCJdDyiIvlj1KCxe
         wxdQ==
X-Forwarded-Encrypted: i=1; AL+hErFVB5mBGrKD8kj4UdCh/LXjghxSweNNKHn3ayW8qOAMv6lgSkt+mXykcA8thK7YAPf+h4oYQhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRkxPSikXUZZcHjBWWAkRe16piRqN+0oAeyJTKyg+QCQSsRyPU
	Px60PCTkLZ153bnWjYkur8pbsYpATEwSl1xy+dwKCRelkIfk7tmJzx9d
X-Gm-Gg: AZFdTZfgk+FJm0VQrCDpGGsqgAPwSFPd9f3ZJAJXNP0WkkDCWJPwsfk26ejLqLKimNq
	iO4jOefJqQ4jUV9yUHGJoRqnZWUacAuHn+m7S9/9bSoKJxSG7IWPDJSabTRBsPuKbeOzoIidJ+L
	wcJ8VChSNJx/SVdzBd9T4SbbOAWl5twsrqglxBToQIhYsyc68Of7M8oc6ZGr9COU7QHZVDtSDHg
	3grpa2Hv3lDdNdtAv3t298B4LVhu9X3S8b1xKZ/3v7twr0L8dTlWRAMx6PBYnZEiRSuybr4BBHE
	zyu/wmSefI1LJRdqOBKsVOWEUULqezvuOCOWpCHiqYDGk0YHFSlZ3ChPncP7LyMOhlxiKgr34Hg
	j9ZOS7CLpOBkf3NuWY9K7JH7vodLKYeYZ2NTtd5Z3/HIAIahoF5DmjDcy24daxuf2wp5qWFPXdk
	maS/ELKXgsvZQNjakyRh2HSSI98wtPtJnvjGgGSGbzYHUS4XM7eEntU4aQFYSeNcYIL8cRnz779
	RBFcdwgRPyNManEpB4UxS/OYxALOMNJuQdWy3G5KmTRa1cyORctKkbJEbGlJZTIzMgVY+eL1/gv
	5jM1o0YiwV/goJbJnyh8MEx3/bWXiT/lZ+In/P0jpEZjkICLaq9zefy/ML716GlbEhE=
X-Received: by 2002:a17:903:2a85:b0:2e9:460e:ca57 with SMTP id d9443c01a7336-2f4a929a2e4mr70921635ad.15.1797319570804;
        Mon, 14 Dec 2026 23:26:10 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfd1d0sm9392995ad.76.2026.12.14.23.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:26:10 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v9 0/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 15 Dec 2026 15:26:03 +0800
Message-ID: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A write fault through a shared mapping can move the initialized size of
a file over clusters that were never zeroed, so they read back old disk
contents.  Patch 1 fixes that: the fault zeroes the gap first, as a
write does.

Patch 2 covers what patch 1 leaves open because a fault does not hold
i_rwsem: an O_DIRECT read that races with the zeroing, and a failed
write-back of the zeroes.  It writes the zeroes back in the fault, which
costs time for stores that skip ahead in a file.

Patch 1 does not depend on patch 2.

Changes since v8, which was one patch:
- Split into the zeroing and the write-back.
- Do not move the initialized size into a cluster that is not
  allocated yet; the fault allocates and zeroes it after the runlist
  shows it (Sashiko).
- Compare the fault with the end of the file using <, and take
  sb_start_pagefault() in mmap() and skip it on a read-only volume
  (Sashiko).

Patch 2 conflicts with patch 17 of Ernest's delayed allocation v10 in
the iomap_zero_range() call of __ntfs_extend_initialized_size(): keep
its length and pass &did_zero.

v8: https://lore.kernel.org/all/20261214080449.2666374-1-zhanxusheng1024@gmail.com/
v7: https://lore.kernel.org/all/20261212090157.2034968-1-zhanxusheng1024@gmail.com/
v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next b327e561ac1e with the free space filled
with a pattern first, 64K clusters, bytes of old disk contents read
back after a remount:

                                       base    1      1+2
  the example                          61440   0      0
  store at 300K, 4K file grown         61440   0      0
  resident file grown, store at 512K   61440   0      0
  store into a hole at 68K             0       0      0
  Baolin's failed direct reads,        2 of 4  2 of 4 0 of 4
  runs with old contents
  63 stores 1M apart into 64M          16 ms   321 ms 383 ms

With 4K clusters every case reads 0.  The truncate race leaves 65536,
200 gapped writes do no write I/O, and mmap, fsx, insert and collapse
range, aio, partial O_DIRECT and the short write cases match the base.
No lockdep or KASAN reports.


Zhan Xusheng (2):
  ntfs: zero up to a page that a shared mapping makes writable
  ntfs: write back the zeroes before a fault initializes them

 fs/ntfs/file.c  | 65 +++++++++++++++++++++++++++++++--
 fs/ntfs/inode.c | 97 +++++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.h |  5 ++-
 3 files changed, 154 insertions(+), 13 deletions(-)


base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.43.0

