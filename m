Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466062;
	b=eVxKCC72AaSVCl3T0vdgJYF9zb7CK/99xst0CqlAyKh/nj9NKwbaB5ZtSWRuzN7mGzIR
	 yVMVcfdRA6hhWMjeFvBoW3X/QOH7GideZRBBnu5Q3+nagghPYZx0WIu4nrGV1SJUWqoGt
	 2xcC+sif8LE3zoV3iiFnc5VbAFXNFEkFsaTR9OBr1hOtUqeSVUT7+NOLkxmMJzIpZcadz
	 zTKOnISiLpu48AC5ndr8Rnmagflff4lZhZtsZ93I22i/cSD66i7gLh9SMOOOM91P9yEaB
	 6HPgZUqZsl4t4I8mZg5D3mgHiHWQuMai9Fhbiuj9zMlopogHt+3yXRO+A/waiojjXpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wu5Qs88trVbDJ+0zmf1G0IqaZrkULRRCs95yCw5l8BU=;
	b=sD5AHRboVbR3RtmD8dFVTsKdFyw505iS9OPMdw7CuBfqLMWdydXeOx4U6J0CtX4EkuMn
	 8xlSaeHItbzDCT8tmSWFgeM+swLKM15p5fXY5OB5TZDTIyWgGNjZQcqgxnWw5HNtCW+Eq
	 FeUuZPbNRG9XJmYP6mtwXu7fyVZddRISnNSCM1pp3a0ctUFCc8FjRLn0oj/jjEWUn1ZLe
	 Es4FTP/LLR47y2RMyWl1cMhk7ezUrbTC85FBL0q8RE23i/3cw1tgSnuZ636aHJ7yg/voY
	 Hjr4lGSDLEl8nQBcSKRDR/AXno1epJFVYCRgpE7UhDjsu0aevp0ZSE1I/a0b1sE7GJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viHyfm08;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A67C606A689
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A67C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viHyfm08
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-586294eefacso2134690b6e.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466061; x=1799070861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wu5Qs88trVbDJ+0zmf1G0IqaZrkULRRCs95yCw5l8BU=;
        b=viHyfm08gUz6qDz7DCrgUyCZGb0EYKZB8+p2uExv16BsMvPSdGmgyiSZ0abcoKNzVJ
         W4ViutT8w0DKx2iray3bvvlm4XECNrpWFKnKzBzdF0JD6LVIPNEU1Lno1FHR5hbTWOl1
         RCBbtkBMRK9tTH+GiGqSoghXJCRe2KVUIpsQEe9viiOHeUGDoS5yKQBO9SH789O6jrCz
         b8GVtlk6nydGAajQHEqoVxIkH7o3QwvrKgSdHWA1l30zOVRJ0yIiE4K8Gs7lC1kjeTOY
         uh+YK4OD2wvGcsAQMtulvkt57AOIXTjJDuXefeuo9VgYl2IyC4yJFltMUD1TFs0Gsrx2
         o0aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466061; x=1799070861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wu5Qs88trVbDJ+0zmf1G0IqaZrkULRRCs95yCw5l8BU=;
        b=tNUEOh9u7hV2NfgIozzoM0zY4lPPjLXbRvIaixHPUv7zO6G0Ne8lCwA3yPRmrupr/2
         lYz7Hf5Q/wD7cY5xyzPsEyv9gluyuP2zi5RNVvUv6zgmGDeenvp8ippFV9VWAkQJXmX+
         HQkaCIZWYnGt9YufM62xsA1IIFjqS9x/VUv9AguS+xAlvlzWvF5oB+B0P4xGN/cIwyM/
         DAm0MjwOi2w/XTZfWml6pN1Wl95ej/kAO8ClbOHxddb80FVh6GpFryg4mU/JAakkHQcm
         zDWEtA/dbwfOQzr3TCjWrSXg36YEwhnncgheGX3He6zM+51vp8xOfYVz00LOb7or6+fp
         9y6A==
X-Gm-Message-State: AB4q+uFWK2lhiLXKPT8YY7j+T75WsZNWRacfc6wvjaTtBIhQeUyGLx2o
	ok2lpPBpK9j0cMd+U4vDj/ikYRenaiKbsjE8Q6h5sPWlRIL8+9hhupsZOnyd1dp8dtQ=
X-Gm-Gg: AZFdTZfKyEICePC8zTS5jrd2fTdclEXepFrEDg0hB1hD4fHbCSin3xDVtM80GWMcPYy
	u9omGSZggFNM+Sg+P5RmVXgjNA9cKz8zksWSwCUYw95H82XhRoWW0C89X1iJ/4M7UvvthOEw3Zv
	eZK7BgN+zYhpM3Q2Wol9iSjdwpCLR2ja0xHx4qBrfyhxOWMT2nVaRnFgErYO0SGeIXWhqpTxSe/
	dMsjRpEii+J4UCpVY+1JfqJWAR5sFuMh6PgCpsOBkdNTrf7TDl83Urz+EuGDxeaPbsdojwkfa2M
	fEGfaau8YZn48zrzNvRczR5/KZKL3KBGVXRNEwgu31zlkfpK0EU3vYB16KdLCPQjyldiwUeSJow
	49IJgZnvNBO59n2zBfQZ69ZZsZO4LFBZp2N68w1gM0dlSkM9sL9asvbm9DvnJMqoYraHt1YHAM8
	RmFjrydCHs5azjTMlGdjfII7TtZYRVwq9S8Sd/xCeewO6Nl2I3fnGvP44SMB0Gl8PJGipJSSxdb
	Il8EV0LJmosHyw21iWHoRdy653ahx59yykFtydUZ3Y7TJRAUg/dfFeBtR6Mhr61kIwUNZiG/FjV
	XBU1CDTuVKXy18FBGlwwF7ukOTXOLAknBjdz3M8+4GYqXisLH4cPRclp5gVt7/eH/Qn61yTqCBT
	gru2nkBWZcs7FxYdv4kYA7yY17FzWW/PiyVaPgO/JDWq3wQyRLyd5oSAUQzjvVRoT4n8XEVBVKR
	+yd7Rz26/V+v1jI6XIrZT76MGW+j3phZC3LIStZmc=
X-Received: by 2002:a05:6808:508b:b0:57e:911b:93eb with SMTP id 5614622812f47-5899d8b08f5mr15530755b6e.11.1798466061540;
        Mon, 28 Dec 2026 05:54:21 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:21 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 09/15] ublk: set canceling flag even when disk is not allocated
Date: Mon, 28 Dec 2026 21:53:17 +0800
Message-ID: <20261228135323.3014430-10-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

[ Upstream commit 1133b93fc7f63defaa2c07d5f49873c14bb74681 ]

ublk_start_cancel() previously bailed out early when ublk_get_disk()
returned NULL, treating it as "our disk has been dead".  That is correct
for the post-teardown case, but it also wrongly covers the pre-start
case: ublk_ctrl_start_dev() has not assigned ub->ub_disk yet, while
io_uring is already tearing down the daemon's uring_cmds via
ublk_uring_cmd_cancel_fn().

In that window, the cancel path skips ublk_set_canceling(), so
ubq->canceling stays false, even though ublk_cancel_cmd() goes on to
NULL out every io->cmd.  ublk_ctrl_start_dev() then proceeds to set
ub->ub_disk, call add_disk(), and schedule partition_scan_work.  When
ublk_partition_scan_work() runs bdev_disk_changed() and the resulting
read reaches ublk_queue_rq() -> ublk_queue_cmd(), the ubq->canceling
check passes and the code dereferences the NULL io->cmd:

  BUG: kernel NULL pointer dereference, address: 0000000000000018
  RIP: ublk_queue_cmd drivers/block/ublk_drv.c [inline]
  RIP: ublk_queue_rq+0x73/0x100
  Call Trace:
   blk_mq_dispatch_rq_list+0x1c5/0xca0
   ...
   bdev_disk_changed+0x3d4/0x5e0
   ublk_partition_scan_work+0x89/0xe0
   process_one_work+0x344/0x8a0

Fix it by always setting ub->canceling / ubq->canceling under
cancel_mutex.  When the disk is allocated, keep the existing
quiesce/unquiesce dance so the flag is observed across the
ublk_queue_rq() barrier.  When the disk is not yet allocated, there is
no request_queue and ublk_queue_rq() cannot be running concurrently, so
simply flipping the flag is sufficient: any subsequent I/O - including
the partition scan started by ublk_ctrl_start_dev() - will see
canceling set and be aborted via __ublk_queue_rq_common().

[ Ming: 6.12.y has no ublk_start_cancel(), cancel_mutex or
  ub->canceling: set the flag per queue in ublk_abort_requests(), under
  ub->lock. A cancel doesn't clear io->cmd in 6.12.y, so the bug there
  is a use of the completed command, not a NULL pointer dereference. ]

Fixes: 7fc4da6a304b ("ublk: scan partition in async way")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260527144042.2095194-1-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 244623fbad10..b4c558479948 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1568,9 +1568,11 @@ static bool ublk_abort_requests(struct ublk_device *ub, struct ublk_queue *ubq)
 	disk = ub->ub_disk;
 	if (disk)
 		get_device(disk_to_dev(disk));
+	else	/* no disk, so ublk_queue_rq() cannot be running */
+		ublk_mark_queue_canceling(ubq);
 	spin_unlock(&ub->lock);
 
-	/* Our disk has been dead */
+	/* Our disk has been dead, or isn't allocated yet */
 	if (!disk)
 		return false;
 
-- 
2.56.1

