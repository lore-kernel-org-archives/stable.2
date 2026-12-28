Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466018;
	b=K4K5/hIeNluaR8h/+LmMyQGdx9usbTui3ZUiSgSBee+q8Ngp8v1YShyXBf0+2mrOKgqj
	 FtCt5bjc7nLn+Safa83DUQUFBmn4x1k13c4GtOQEoV3p+W6npd5grmZdE0RqXF74IjuW1
	 s3FxpQ39Z7iowVeobg/HwNv9odh2SFJjtFcV6jP2u2FMmXd8qsAFugzBxnEKwBcH3iR8r
	 669OMuvrnm0nCnKB/Pk3pQNV0Mja/iQsdxoUSOkqEdqn4t4XcPECinOCJ+FA7oOSlAk5G
	 qrdi8RyRQv92CRhWitYJvZyg6drFoxyrEtgZm1JgKOCZ5/M7JL7hyoqMKSbKsKOSSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KMrtLv9kY7pNxt9UIPplOdnl816phDWYrguQBerbVPA=;
	b=cXmJyyodqYn/TaOWUYciPFU+83Gs//k8dJB3eWLwUdcKs/Un8EjfNzDhxYV9KfeOTuge
	 O6/VXhO73OcSq1MapbuKJ6SfcNnh3jicmIz5rSOsPOM8u478GsuWAMV2GRffeXImRderF
	 Vql76/ps6LZPRl94mxSEBIXX9RR9qNVKwpXdGYBfkQipHym4BltkAJtxcCXDsWtouXhZI
	 15a0Ve+tnpamZuxax4XM3KEcXAHTH77geduBHGh+DHn/6KOYvGAm+hpkGFRmTAWf/mLge
	 mkoNYPZChOcyXUPLPRRRSPAVgUPmgAMzNyDFnjYz40z7t67+UOPmOXm+J6FTTRmGygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hrTSA/Ab";
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417F9606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 417F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrTSA/Ab
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-5248f2df372so1624804fac.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466017; x=1799070817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMrtLv9kY7pNxt9UIPplOdnl816phDWYrguQBerbVPA=;
        b=hrTSA/AbpsQINy2s8H6ffwcSrSNLiltfKlaF2sSqN2WYo3BONraXhIJc7rTpLJkVKx
         n0fCXf8+YqUDNGkgUpZwbURvOYTw329UEYOJtEfKf1Cc6K8ynKX9N6muIsgHa8oXJ+cd
         dlXFRW3paKFLZWbtTAzjAM6FHBHiYqNg/xMStllb6J8Wat6kS5NlqLUBIc+u83g3eG1t
         4KxKphwMyHZQHx7nz1Z0xNr1Gfm3pjrBf7i9VB57dpbSZLM1f9TVqK1qEA0EP9fTR3xb
         A9v5vAxHaVpWvci/BeFkdDzKcMC+SqYJtfT8dOZYLZF5gZI0s0sEPd4LiJ5OsUVwMWHn
         Hyqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466017; x=1799070817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMrtLv9kY7pNxt9UIPplOdnl816phDWYrguQBerbVPA=;
        b=ZO2qYQWWw7CBMizNWQFGZbEs4V0A3mghMKtvgeonzKkEGaZAy/2WGvmif7s5mOHn2v
         omqXPHdUor02GMJLKGPw1dAmRQf/+mIBoKfpPuI9Rl2+B1QTBdAcooZ3HKrKXwoViylA
         KKWVUZTJh9Ha5DvT0FpIBdu7DYJgVlQJhtFaa60vDs43xiAnIgPSUUQTXtOsCshmOz8p
         n5w5ak99hzTn+pnpibrrnx+Au/+E3ZB6/o1MoSjKIzrrJ+5ah30TBGs6rVwBdY+d9nFG
         CMkaGK94QDvhZLIjNhYCf4RyXXATsbLo/HvpmjP4g48rN6IxpfAhmBJdAxro73vIjLOv
         cF/Q==
X-Gm-Message-State: AB4q+uEcCY4VbFa2M6Q9CuaZXOrx9WJ08Mtx2sHQeTcDwNVrMPUsMRNs
	6rcmS6X+2UQChcHdXN+gIDx8U6H0R09DgNNeGvr9F9pcgdFtGo/piCy6OnC3027EDfA=
X-Gm-Gg: AZFdTZemrsPpZDF/bNJQaL9ABLLimL+IGqHsxOVVUODob0gH/XF6eooO7jBMv9SCxbh
	5GaqDPYteqdlMT25JhOnbVD5EEYqdBK20Lj3hUG2WYVesshO3kufMpPXY52LrS04ZZCbq8ux61G
	unqJCj3gDCngvJ2rr+PrspfVGoMxjWG6jjEyeoO4tW8IiYUBOJFLnBtGWjbXhT9L3/Euv3oIPwR
	3bq1NsgbZTB/jiRrbm3TXj44kT6gJ9MHPvgF2caTTfI5/cx/6KYRl26Asnu06FkQa5bKIB728XG
	ADN3tVfW5TKD4ybhHp0MHBqAdUeuGag2gv641AocZ4i3r/2Tr/GJX3HBPmSqZydtJBermd1aEeV
	q6hfo/Qv6u+jh0dtKMy/lVjmnTY24eCzQDaReNKXrhJ86tzfADeg76t6xmYmjm+l92Rtl1guwGG
	rEWB16BF0D5rALAg52ORCr21BkXW2vTOCnLc+dQJX10t6zcqMWE5pYSFznAxQNJpK8YFEr8FNZ4
	MxFOLPdAwEI2PVzfqozJwO/KypsT808fRZg8CmNwOeIiJtYEsveQ+J5kY+BqgtN3geB061St0tD
	TdU45qJGcIYXXwU01ThbpaA1CybZuytkH4ZcHCs2eTAGXFIeJqYqIImz4rhd9IDn924h60zj2fH
	InZDQR58kIOSw24Vg/zcIEX9wmiws209474NLjpBSA5+zN4oEj207xj1iyW9gNlbY6NNL6VlGKs
	9g/q4n8/y5U6jhJ6xX8cn7D77UmowKRWjxA1l07D4=
X-Received: by 2002:a05:6808:1b0a:b0:57e:e1fd:f9e0 with SMTP id 5614622812f47-5899e4ba965mr17994354b6e.41.1798466017054;
        Mon, 28 Dec 2026 05:53:37 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:36 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 00/15] ublk: backport fixes for 6.12.y
Date: Mon, 28 Dec 2026 21:53:08 +0800
Message-ID: <20261228135323.3014430-1-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hello,

This series backports 15 ublk fixes from mainline to 6.12.y. It is based
on 6.12.123.

 - Patch 1-3: parameter validation, a bogus WARN_ON_ONCE(), and io
   commands issued from fallback task work
 - Patch 4-5: scan partitions asynchronously, so that START_DEV doesn't
   hang with ub->mutex held if the server dies during the scan
 - Patch 6-7: serialize FETCH_REQ commands
 - Patch 8: fix a potential use-after-free in the request lookup for user
   copy
 - Patch 9-10: don't start a device, and don't end a recovery, over
   io commands which were canceled because the server is gone
 - Patch 11-12: let STOP_DEV cancel the server's commands safely against
   START_DEV and FETCH. Patch 11 is needed by patch 12.
 - Patch 13-14: fix hangs in STOP_DEV and on server exit with emulated FUA
   writes
 - Patch 15: a recoverable device which is stopped and started again by a
   new server failed all I/O

Patch 1 and 14 are clean picks. The others are adapted, since 6.12.y
doesn't have the reworked server exit handling, ub->canceling and
cancel_mutex, batch I/O or per-io daemons. The changes are described in the
bracket note of each patch.

START_DEV and END_USER_RECOVERY return -EBUSY now if an io command of the
server was canceled already. In 6.12.y, such a device has to be deleted
when START_DEV is refused. Documentation/block/ublk.rst is updated.

Tests
=====

All tests ran in an x86_64 VM, on a kernel with KASAN, lockdep and UBSAN.
Every patch builds without warnings.

1) ublk selftests

6.12.y has no usable ublk selftests, so the ones of mainline
(a79543c10b20) were run, on 6.12.123 with and without this series. 54 of
the 60 tests were used. Left out are test_batch_01-04 and test_generic_12,
which only test features that 6.12.y doesn't have, and test_generic_18,
which depends on UBLK_F_NO_AUTO_PART_SCAN. The --per_io_tasks and batch
cases were removed from test_recover_01, test_stress_06 and
test_stress_07.

                          6.12.123    with this series
   pass                         24                  25
   pass, kernel warning          1                   1
   skip                         20                  20
   fail                          9                   8

 - No regression. The only difference is test_recover_06 (STOP_DEV and
   server exit with emulated FUA writes): it hangs in STOP_DEV on 6.12.123
   and passes with this series.
 - The 8 failures are the same on both. 7 tests need features that 6.12.y
   doesn't have (integrity, shmem zero copy, io_desc_size).
   test_generic_06 needs the reworked server exit handling.
 - The warning is in test_generic_17 on both: a server which dies in the
   middle of its FETCH commands.

2) Reproducers

These fail without the related patches, and pass with this series:

 - SET_PARAMS with too big shifts is accepted (patch 1)
 - concurrent FETCH_REQs for the same tag are all accepted (patch 6)
 - the server dies before or during START_DEV, or before
   END_USER_RECOVERY: use-after-free reported by KASAN, or a live device
   without server (patch 9, 10)
 - STOP_DEV before or in parallel with START_DEV and FETCH, from
   ublk_cancel_ready of the mainline selftests: use-after-free, NULL
   pointer dereference, or hang (patch 11, 12)
 - a recoverable device is stopped, then started by a new server: all
   reads fail with -EIO (patch 15)

These didn't reproduce the original bug, and show no regression: user
copy in parallel with I/O scheduler switches (patch 8), and STOP_DEV in
parallel with the partition scan (patch 4, 5). Patch 2 and 3 have no test
of their own.

Newer stable branches
=====================

7.3.y needs patch 10, 13 and 14 too. 6.18.y needs patch 1-3, 9, 10 and
13-15.

Thanks,
Ming

Caleb Sander Mateos (2):
  ublk: remove WARN_ON_ONCE() in ublk_unmap_io()
  ublk: remove struct ublk_rq_data

Jens Axboe (1):
  ublk: don't issue uring_cmd from fallback task work

Josef Bacik (1):
  ublk: refuse to go live after an io command was canceled

Ming Lei (9):
  ublk: validate physical_bs_shift, io_min_shift and io_opt_shift
  ublk: scan partition in async way
  ublk: fix use-after-free in ublk_partition_scan_work
  ublk: add helper ublk_check_fetch_buf()
  ublk: set canceling flag even when disk is not allocated
  ublk: wait on ublk_dev_ready() instead of ub->completion
  ublk: let STOP_DEV cancel the server's commands before its release
  ublk: don't wait for a completed flush data request in STOP_DEV
  ublk: don't skip a completed flush data request in ublk_cancel_cmd()

Uday Shankar (1):
  ublk: properly serialize all FETCH_REQs

Yang Xiuwei (1):
  ublk: clear force_abort in ublk_queue_reset_io_flags()

 Documentation/block/ublk.rst |  17 +-
 drivers/block/ublk_drv.c     | 443 ++++++++++++++++++++++++++---------
 2 files changed, 352 insertions(+), 108 deletions(-)


base-commit: 013075f5de70b3c9e3d12bd3fd15e18faad91552
-- 
2.56.1

