Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254912;
	b=PbWzi8BW2J6599z4BQFBSeCi7vhw7QdMKNyonfBFYEds1F+6CUsCZ+YPfG1Ir6SFVzkW
	 g48TsVe6OncYp8VumphcE3wmupRKI2AWao2VZIMwT2xGg5Gi6QdTpqt4/IYhlZbsFGYL8
	 ROIYCrklj+/N3Q3amc87x48FWGt6v6TIQxijsSq8xM9+iF6uKq8ztfWdlt+nqPLA8qwYz
	 4gTjo5voiZfAS6vtJm/7HlXHFk1nKLarh7vyxy4txnX6rhvWw7NIgZCdPf0G5EVI5xDpX
	 YD8odYKfl5yPQoREXTieV4o1e9EegPyNq7ea087RLhql1jNrtxEqJSMOhP5jvOB0xsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N8Nbb/eApZaics43vNq10ZdU5Xw/Zhz4qU8VM3U7qio=;
	b=NkusQqMcMw5+vk8dhSMTulhHlAmb2druQm67lVlX7rUm8iQhSkNpFEwM30itOJGRebHY
	 YSWwEjJHzsi0092YznFgKGJDueQuzKbB/RgsjWjuXJ2YmxT7U0E0wSeJ/tblLextJUlaA
	 zdg8gf0szwai3d6UA9x3IWN5ehwKJdUFBkl6OslxXYiUPKtaXT6HepWW3vwIjQYW+LeRg
	 6F9udVxhi4X2rah7EP7ZuYKUOiNs5fB1UhrtFNsE7+hwFkgN9q4cUzmMzwxk4/tUlNFQ1
	 Hh/JS8yj/vwqdmZw+0IT4barrbgLoW+MYhHws/9lOnXsoJj4Wkkm9QAaRFeVHKHjQjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gF5fIhox;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D73A606A324
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D73A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gF5fIhox
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86672d0adb5so2472476a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254910; x=1798859710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8Nbb/eApZaics43vNq10ZdU5Xw/Zhz4qU8VM3U7qio=;
        b=gF5fIhoxjMMiLfTH2GseZtvfmxMbj1nj7P9rEZUIXWD/SzvQg8SXYhtXigcTt2ZQUW
         PMrBmMlMVOPGkdvHpCnRhMCCtdUl4wTC/Dsu2baSeV2hWb4Wq/+1geq2H97OA9h8g/xG
         du/aFWeCtOlV6pO0h8PJd7u/7R1nyAsfs4zeN8OlfXLraSsov31LlHY2tdY2aqByW4PM
         iTl/y+W0J9QZvNLOdPBoPSuVi27YsJRGs6R4JB4cNL+y06so65oxUBiRoQT0uqtdSKrv
         m07zRmYAWG0T0gX4mgeoXPkFUaSUeoSOnlkFukpCqqvIHfYdwH7jBPhWtGeuYCUFsz+6
         +r6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254910; x=1798859710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N8Nbb/eApZaics43vNq10ZdU5Xw/Zhz4qU8VM3U7qio=;
        b=yy+6f0h7hUeXKjOfnR4AieGcx/+HeAJKrobJD5DXArq03SbFhfz/X+ylEgGE8kQPWS
         Fpant40Ks09PrSpgEFhjckQKBjTg6LgFSkRn80T6unvanRzyo9oTsEKQ/0Ms9xs8c/pi
         i+mYVuoGSKCrfBMd2pkTePfiJpCiqUjjjXL9aVXkR2p9U80Mhv671kUWZ5gAT52IrAHk
         wSIpTbMkreLO9J/kSnNDJIgrKkGuirVuZKXfDk9OQTu19bjjjYLZqT8+x2fDYe0MKBcn
         33SqDaYMfXwB7E1DJwuNi3/Vdca53wQKru1MvXR43LkL4QAxfqIP24mum70VUn2xxKTH
         ZOEg==
X-Gm-Message-State: AB4q+uEu31qvSAP6kVRfraEVShz13my3W3StIGPie/8BG7usvxgyG26W
	zVeqqz674kq+DwWfoFCkkdhusNKZjFJ1wdg+rS85wlM+43/nwQHKy+pPmcU7v8omuHl6Aw9Sr42
	7vmxvVVg=
X-Gm-Gg: AZFdTZcTB9dxfC16DzFTvR2xGWHM4sTosyVaVlpBmzTQnQuHB7QrhVAxCakYEwqs8h4
	7dD8iQF3LbZfqCkKIAblrKRJikPhm5M/M4YFIWW2dO4ygU8GWupKQd85Wf2OTufDLDpIjJHvzmQ
	88w/JUtCVvmMXcL2BXQEaPJxdWmtC+AV7P9qVufHjgNG9RRffsdQr57O09ztUdmcbjSjXgJJqn5
	blsyzIhJVElmOh6qgU17TwCJ6siL1nrpr/2uR4nbUeSRbBSzNp8RHVQn8J2YVE6rcHu1qTNbzT4
	dSFaEt5MUhg1mUP7Z0q2LB2PAjP56+4Sc5u9mY/BdPHxbkYU8U3wdb45msdtTnBkTF4Z57FKPyG
	UhdzXqEor5lCYVrM8XKIpcYc/baNWftuU6OK4YTJmQ5EpX4u7npacymFJ9QJ74z00ToW5zWX8S9
	U79C93TeWoGDbzh+OaiIpfkFL9j9eHdzNIGmlqGhXqy2Wyk9o2WSY3uor2L9EzeYteyHEWJm11U
	QMUctKmKa05KrHLwMR2YKAWRC2QdvIYISNy5fU3P5ktZGJOOexTBXoZxUbtpZjNE85LdZxZnDCu
	YjTExbCqNRiLpv9NJ7yroovYTot0u8Csqyx460kB3DE9x+LuIhDA5AXHMRZ/526VU7Hkf437pFe
	vqRurYGIkma4jaEhbtGyrcpa+e/gf6pKTQXf5bPFy3xs4Ghp3fexz7W2S6prbfWbntDv10xowUs
	hg2cg=
X-Received: by 2002:a05:6830:25d1:b0:863:2172:f8ec with SMTP id 46e09a7af769-8668404da93mr12162586a34.14.1798254910014;
        Fri, 25 Dec 2026 19:15:10 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 18/21] io_uring/rw: don't reissue requests that were issued blocking
Date: Sat, 26 Dec 2026 03:14:30 +0000
Message-ID: <20261226031434.3144574-19-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ca7ab4a48cb3a1349426572659d77a74f3e35eac upstream.

io_rw_should_reissue() decides whether a read or write that completed
with -EAGAIN or -EOPNOTSUPP is retried from io-wq. It uses
io_wq_current_is_worker() to tell whether the request has already been
issued from blocking context. That only works when ->ki_complete() runs
in the io-wq worker that issued the request. When the completion runs
anywhere else, for example in the block layer completion path, in the
iomap s_dio_done_wq worker, or in a FUSE server thread answering an
async direct I/O request, the check is false and the request is
reissued even though the previous attempt was already a blocking one.
If the lower layer keeps returning the same error, the request is
reissued forever and its CQE is never posted.

Before v6.14 such completions were not reissued:
io_rw_should_reissue() returned false outside the submitting thread
group and outside task context, and a reissue flagged from an async
completion was not acted upon. The two commits in the Fixes tags made
these completions reissue from io-wq, which is what the nvme multipath
retry from a kworker needs.

The kiocb already records how the request was issued: __io_read() and
io_write() set IOCB_NOWAIT for a nonblocking attempt and clear it for a
blocking one. Use that instead of io_wq_current_is_worker(). A request
that was issued nonblocking can still be reissued once from io-wq, so
the nvme multipath case keeps working, and so does the LVM snapshot
case, where REQ_NOWAIT bios fail with -EOPNOTSUPP while the snapshot is
being created. That retry was restored by
commit 927069c4ac2c ("Revert "io_uring/rw: drop -EOPNOTSUPP check in __io_complete_rw_common()"").
IOPOLL requests keep their current behaviour.

This can be reproduced with NVMe fault injection. NVME_SC_INVALID_OPCODE
with DNR set is mapped to BLK_STS_NOTSUPP:

  cd /sys/kernel/debug/nvme0n1/fault_inject
  echo 0x02 > opcode; echo 0x01 > status; echo 1 > dont_retry
  echo 20 > times; echo 100 > probability
  fio --name=r --ioengine=io_uring --direct=1 --rw=read --bs=4k \
      --size=4k --filename=/dev/nvme0n1

Without this patch the single 4 KiB read uses up all 20 injected
failures, then completes successfully, and fio reports no error; the
loop is only bounded by the injection count. With this patch the read
fails with -EOPNOTSUPP after two attempts, one nonblocking and one
blocking. The same holds for an ext4 file on that device. A FUSE server
with FUSE_ASYNC_DIO and FOPEN_DIRECT_IO that answers READ with -EAGAIN
or -EOPNOTSUPP shows the same loop for IORING_OP_READ.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Fixes: b08e02045002 ("io_uring/rw: don't gate retry on completion context")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-2-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rw.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index 0426c27f3c4c..c5be78deb9a7 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -489,8 +489,9 @@ static bool io_rw_should_reissue(struct io_kiocb *req)
 
 	if (!S_ISBLK(mode) && !S_ISREG(mode))
 		return false;
-	if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &&
-	    !(req->flags & REQ_F_IOPOLL)))
+	if ((req->flags & REQ_F_NOWAIT) ||
+	    (!(req->flags & REQ_F_IOPOLL) &&
+	     !(rw->kiocb.ki_flags & IOCB_NOWAIT)))
 		return false;
 	/*
 	 * If ref is dying, we might be running poll reap from the exit work.
-- 
2.55.0

