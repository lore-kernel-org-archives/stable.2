Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466085;
	b=zn5dPqjIIeBbkTBgYp/bTnDMwkfb2MqzFb/uMSxGY/hG7ILUTZtKliuTCqqq1ExRXMj6
	 rexPH9ueNPMHjDoFp2oWdMaPp4dB1FmFEkrENmW0+cR621uEsdpciVFeiiUhNpTgmmsKn
	 nJ52YNqic7VpVNOfBt/UFtzD3Xb52GFeDk4tlNc05DfpHMvwfyIY6QXkzY3lXqriXMgX6
	 gdoVFjmmIIMZT0tPMX/kZpWz7ksPRRecvboB8qZZ9CyyFH4RY9Vyp8f4Tyvq7pNCpxw8P
	 7rD9l5CMJERuhiNCvYfWpMMX3bETiiunM9hlGpw1rhGgye2rvNTmUktwOluyhSeg0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BUFOGC1mhkHxWSu/2BgMN1uwzInoPDXp7oZLPhU4eN8=;
	b=R6ZPs2semIk1I8MDe+5kVsCucCl/c453tmVk/7359Onm2/m7A8Kau+muDI6N9v40GgZs
	 33ZVS+3l09T1QXuV0I2QKQGrg4yryNNzMidCEzURkGxLEe1Olytxs435CAfjmbbPwF3dx
	 LGFborMu+ub7IzE6dwZYLkDKG/u2QW9H5MO4EPm+hHV+jju5MM4Mxx7c1EGXQWMBiF4kF
	 VH2hbI2Su26osbc5NWl3RcFfvVupODI6vqRMR3t8B9+IiLR8v+XsLVtXcUSGeHUmieooP
	 g4HS1IhJPMs28oBhew2skg4Gs9LD2LxoE8/qlEh7+gBNIziAYUAVqUk56L70bW1hkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDXV4XCu;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E65606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDXV4XCu
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4d198f1a591so2504135b6e.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466084; x=1799070884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BUFOGC1mhkHxWSu/2BgMN1uwzInoPDXp7oZLPhU4eN8=;
        b=eDXV4XCuDyrk3lhPKzl/czXq6UBKjkpEMwKtzDsAm0CmlxWAMdo47k1NoVOHlvUQiS
         y/RI4VQO3awj3mDySGf2VXhgu/Q0rb/I/SumspUd1dzYnOvictbVOgn2QIUAJbbOf6W3
         y0wpQDuqcz8QgislD0L04uh6+GK2IrbcEC1b6QQsZxGTTt/PnoH6060HkSgvDH8d66S5
         xlS0KT0r0tGKAhS3Gt75tyWmjQ3YPx4ZcX6ppWG2NMprQsg3OTCF0NbiW523JjCLkQj+
         z+93EmlmjF6/cVr8xTm803UCjyJ+n0TP259VUkqnLc4tol8n6s9j32NxjaQDHsJuXpZd
         vfuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466084; x=1799070884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BUFOGC1mhkHxWSu/2BgMN1uwzInoPDXp7oZLPhU4eN8=;
        b=u4PfTQ+stIX/dBz3uiRladI0nR8azb0RBsx84ReswylDdOpPFQ2zZJDjaA67vDxGoU
         /kaG0cBFYloZI9VKGhNQUatmpmROesYdkUPF5dQlXmu+mL4TjfNf1M6D/vBpfZOK2NlD
         RK3ZnRHLb6aA1mExLRcw6Hw2CMTEMBj9cW/gm7fPXZQwGuUg5bV1SWxygif8UHk7Y41j
         045Q6rjPJunavCXVyZj9/hlmJXJ8K7wGX87kMfKQgwH+yvu7anbWGQ1SWCy+2kP8QCCx
         lh7gINBNE8MqKSXQENMnzZuzUJcQ1xe1csmwvf1Q4CKR2jMA80Qcg15H8CDPDalXzoRz
         oqWw==
X-Gm-Message-State: AB4q+uEpVr4qRxCvr5+nF+IedDhm33VyVlXOuY/qalnr0Sru+qCEKY+u
	cdMq3hR3T+dFSr8Qd+3zjmRTvDNIB6aiJGsqbmBl0vG0i5WqpNJyeYMZsvIxYainb2U=
X-Gm-Gg: AZFdTZco1Set7vW+sfE+692mFPO/w2sro+UfbT1j7ZSLkLc0vbC6EA4WKwfYgFWvpg3
	oa0mQTbg2xuhqmGcxJtYIU9rhDkYYZjjFm1DjP7b2FaW8WowLvqB9iM44QlDCVaygXjoNXkkXJm
	wdRMJ6Nx3BJctAMu2uTXMlxFMJEEuwoqHdkUZK1wZpANi31lXyk4HUkxi/obZa20jmf2nKW5F22
	8QQu7HrRQDsN95H9rvS53o4MdQfE9ottI/F40ESe0MkzRl4n1ISzWWfdlXRFLBiGjNy0BzhD5BE
	xLDO7MGn8ILs4Xi/AqDNiBu0LoUnfz8ApGcQ6vZaoJcAm8VSt/bqJs7PwhrG4V9POwwh3QiAqhg
	G3LjsgRFz2biTkjXOVXDfHcM85imWFLV64dlc2Mu0oOmY1ukcQKmE/H/HT6RNujlIxRM63YgT78
	ioIs0KWowGmOyU1GTNRcm9onjBBLAhJ5jpOwB01BwlXCKi6I/dWk1mWCf5NmtwrHOsrCnssnbby
	i1+2hjgBUHh5sgEoonMxAmejc1aMUFDGhY8sUF4pMfTOBqrEhxDChYbvHhXVoiC0Ayt4MNd/Zsi
	MPuxwXsJyAnyjvXVMuxdJTlFavv1U9xbRTdY9XQIH5AJtMA04KuleqbGQUwAuuK+WLJQAsI3k7I
	K1zz+y8oy/+5LKUwr2b7bKHJWJbNZhxt2kcUqKrJU4lHYXqACVxnzMDXWB9ZNndlGcKW1xFpjCd
	mtzgqAkxueO7d+ftLCOA5exnsqA4xl6n624usA+0aNAB4BUX8QlVmbSe45JeOP
X-Received: by 2002:a05:6808:1a25:b0:595:972d:50b with SMTP id 5614622812f47-595972d078dmr7860b6e.45.1798466084124;
        Mon, 28 Dec 2026 05:54:44 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:43 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 14/15] ublk: don't skip a completed flush data request in ublk_cancel_cmd()
Date: Mon, 28 Dec 2026 21:53:22 +0800
Message-ID: <20261228135323.3014430-15-tom.leiming@gmail.com>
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

[ Upstream commit a302f0c1a03d626d07a5058f6493350ad47f563e ]

ublk_cancel_cmd() doesn't cancel a command whose request is started,
because task work may be queued for it. A flush data request stays
started after ublk ends it, while it waits for its post-flush, and
ublk server can fetch its tag again meanwhile. The cancel callback
then skips that command each time io_uring retries.

So killing ublk server while emulated FUA writes are running hangs for
ever: the commands of these tags are never canceled, ublk char device
isn't released, the requests owned by the dead server aren't aborted,
and the post-flush isn't issued while flush data requests are in
flight:

  kublk add -t loop -q 2 -d 16 -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=fua --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=30 &
  sleep 1.5
  kill -9 <pid of ublk server>

No task work can be queued for a request which ublk has ended, and
such a request is MQ_RQ_COMPLETE since the previous patch. Skip the
command only if its request is in flight.

Fixes: f40139fde527 ("ublk: fix race between io_uring_cmd_complete_in_task and ublk_cancel_cmd")
Cc: stable@vger.kernel.org
Reported-by: Jens Axboe <axboe@kernel.dk>
Closes: https://lore.kernel.org/linux-block/50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/9172bc9fe8c44aecff68be1e6528be57c880ee58.1797605771.git.tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index bcfe09372369..c5f598b9ec0e 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1628,17 +1628,20 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, unsigned tag,
 		return;
 
 	/*
-	 * Don't try to cancel this command if the request is started for
+	 * Don't try to cancel this command if the request is in flight for
 	 * avoiding race between io_uring_cmd_done() and
 	 * io_uring_cmd_complete_in_task().
 	 *
-	 * Either the started request will be aborted via __ublk_abort_rq(),
-	 * then this uring_cmd is canceled next time, or it will be done in
+	 * Either the request will be aborted via __ublk_abort_rq(), then
+	 * this uring_cmd is canceled next time, or it will be done in
 	 * task work function ublk_dispatch_req() because io_uring guarantees
 	 * that ublk_dispatch_req() is always called
+	 *
+	 * A completed request isn't in the way: ublk has ended it, and it
+	 * may wait for a post-flush while this command is fetched again.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_request_started(req) && req->tag == tag)
+	if (req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT && req->tag == tag)
 		return;
 
 	spin_lock(&ubq->cancel_lock);
-- 
2.56.1

