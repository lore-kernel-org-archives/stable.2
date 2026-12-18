Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606990;
	b=ahjQiBStJCar8hmf2wAwq3L2stjyIvJTl9uRiwRMfH1UarbgpokxbaUAMva7wRpBJmBA
	 qA0h8ZvQpSVJzndR/AiZrIAwyz6ts5/29WSXmegKzD4uOs/ChOldjYNg1zJB7nUXo9l7K
	 hJLpTD2XFL48p4SsjoCII5wLUZp4+is4f1j9IdGtgSSSPbJnrf0sUBv1p54/gAw2xWJLn
	 79I3fYJZWumu4RuiahLnNld+FWoGR+gsmgjsJwE89+eg1QPVgOqehlPJ+oJnz73ppsS10
	 oDqey2v+lVh5rmo2B4XRJZLp4Kfo8sPYqP4aknFxAdi361l1fbcIgOnEssTDWsfy55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
	b=qHWHhWB5nZ48LelNi7Ow8IhR9DL4WAjVWOQZBbL2LOJau26SEh09q3mGRC9/lTrDf/Gx
	 2IgcG6xu6b35e8KaIZAJuLehee6SkKvSsMWwQwIi4ThgqJ2ZeeALL14qXy7mMwytfLSTF
	 uqQh/lQzqjlUAwvrGsWEB2J3aOL9TFr5Aq9IyN1XcxBLcLHtfVo5O8bcrBdNmjeXKCTYl
	 tVfN8UrPwWPUraDtf7lYKrEjN+is7VsaDmH4unh042MfGpmzyv3PYtaRII0n8SHSoLj5W
	 g2QYMkz/ObOZ7miB32GC7at/UZNfqJzQuqb/lRmvijGJzDAw7bzn0YdXjX9hXXnxBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nf2rBQP8;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBA0606A6A2
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBA0606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nf2rBQP8
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866154e7ca4so936847a34.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606986; x=1798211786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=nf2rBQP8EOnThPeQUDlKdMMszveGGzamKD83BlbawoS0Gr8SRj9WRxFrKyeek+IXSa
         BAdYfFX5LZ0ifXCWTxerNjsohRfYON5L3U5VkC8Vomc37HFaevJ1+AzzaRe6YDMMgrNV
         MLSD5DFG3vL273c6o1Z5zhKUtpN3eRumLivkxO8a4+tJVHdB91xaytuWIaAw3SUXhHOR
         5YYA325T4Z1EF2+Mizt/rmPff5Ml2NRh4pDe5Xu6ymRyEXgwwKL/ikL2AiEGXkF3WUlE
         4VrPPJaYyNEIH2B8y/DW2MZAsOoqNmpcePHamKCLTXUNsRF6MxBKvbQO1YWippZNyRwm
         VQHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606986; x=1798211786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=HVYlsDx4xmZSN2LeX5Lf7BlyH6meFmZCTvcA8P/TqywZ6RFZQOKSUo+gdSTFlL5Sek
         TLHDPjKXS+LxAkI/1mPz32DoAK1BMcS57AdWfiT8z/duY24udmK6Np08apgLnOrdV9+s
         pOAOBex+T6dK6XCc4LVwyzTecnXH7CAt+IUVAEJRb/D19XHpf6R0ep6IUct4yibHfXm+
         AuWRkTZ7dhbYET+wJPIWGGiZMspTpMYIF2pLxfsdYmIPupb+oAi3n9CbjJLRPrvskU9f
         NrYq/iWzIcct1RACCJFAdsZAWBXZwz3D9NldIQjQQwmvUl8JSuvqCRCavVFx9fM8yyqI
         D4gQ==
X-Forwarded-Encrypted: i=1; AL+hErHXTdzve/Yum1XFET62waHM28Z8iLVIEcnRtyVpEuAzqhUQz1Hxnr9K7Ku7bdwf+fWnaDTWHl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9laBL2az+WBCEJLEiriM3kQ+17aXBqaz1pFThitSR/RQkiqvi
	NjNxYhG47dRx7PxkVo8XS6bQqTEzRRiNx8nHC5g71Q1R3QBnLNvPExem
X-Gm-Gg: AZFdTZdz6mFvE0vgfiM822+qFfug1RqpqJanhNQAuZcDsZvx99Nu34s7QItAUQtFDdw
	Vj3Xkm5Je8IHX9r5rT8PtdEzHgUdo3zHBrUdnrRzTJ6hNKd++sxNlSeGLFBXcpVl2cF8m44uZw9
	uYh4yoP0M9pRw+G1Mu094RypSKssd4lgzvKNwhcF1BETRkjP8H8UR9ndxh1cxfhFA/qKRrAbRpO
	AWrah5gEvemNj8SS5I2ZDEZQIqRs/n3o2QadiNc0hVpffgjIjAYWTtHsTpyL8qLU7llSGoFmb4J
	Us2X3d0ehL7EuLNKlkd7n/liG7ZFgQmwCYyLDrbweUVeZ72khur5OWFwuYxDvGDwR0uMJa9nUAT
	hpFyaqT1kl9aPyef4rMdKQracGrY1go4T0uBPHpcvnoCUehuE9BLcRZUE10mopmKQ4Taa/aELL5
	uDMwszTJ1XcQ6l8VM6f+F7uDlbDy/cNs6+zqhLLEi6ppqGSPvscRd2czhaiGT94FmksTO/7aRtZ
	E8F3FgrRgWwmXOjMZnAtVh5fM9+TiSUFbR5OiBb0k6bp9Xcvm/w9xHUIeRcvR/C3Obziq77RCFx
	46VU5Ca6FPxRkfdLGg2pirPUCO4THBlbKb6eMLsE6y8JerpOrKmx118PXsM7v/s3YgtLhS6Cr/K
	2G763lLAuoxaAjD+HHpG+MKqCmods1CG9L9xl0Nm2T66JGAAvn/PGo4Kn/bgNMt4wzPTRi1Y/9Y
	qjXZbVhjwat0MF+XKq4TR9BgobK3Ox3djUUitTgxQ=
X-Received: by 2002:a05:6830:2308:b0:862:9ae0:8911 with SMTP id 46e09a7af769-866303dd90dmr4407698a34.6.1797606986095;
        Fri, 18 Dec 2026 07:16:26 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:25 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/7] ublk: don't wait for a completed flush data request in STOP_DEV
Date: Fri, 18 Dec 2026 16:24:33 +0100
Message-ID: <7c2c48e8129e8b2287a6df88830c87f14862137d.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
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

On a recoverable device, STOP_DEV quiesces the queue and waits, with
ub->mutex held, until no request is started.

On a device with volatile cache but no FUA, a FUA write is done as the
data, then a post-flush. Without I/O scheduler, the write keeps its tag
after ublk ends the data, and stays MQ_RQ_IN_FLIGHT, since ublk doesn't
end it through blk_mq_complete_request(). The post-flush can't be
dispatched while the queue is quiesced, so STOP_DEV hangs for ever:

  kublk add -t loop -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=w --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=60 &
  kublk stop -n 0

Mark a request complete before ending it, as blk_mq_complete_request()
does, and wait only for the requests in flight. A batched request has
no ->end_io, so it is never a flush data request. This also keeps the
timeout handler, which kills the server of an unprivileged device, off
such a write.

Fixes: bbae8d1f526b ("ublk_drv: consider recovery feature in aborting mechanism")
Cc: stable@vger.kernel.org
Suggested-by: Josef Bacik <josef@bacik.io>
Reported-by: Josef Bacik <josef@bacik.io>
Closes: https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index f974b23d05a6..d3459f11c695 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1567,8 +1567,14 @@ static inline struct ublk_uring_cmd_pdu *ublk_get_uring_cmd_pdu(
 	return io_uring_cmd_to_pdu(ioucmd, struct ublk_uring_cmd_pdu);
 }
 
+/*
+ * Mark the request complete before ending it, as blk_mq_complete_request()
+ * does: a flush data request isn't freed here but waits for its post-flush,
+ * and mustn't look in flight meanwhile.
+ */
 static void ublk_end_request(struct request *req, blk_status_t error)
 {
+	blk_mq_set_request_complete(req);
 	local_bh_disable();
 	blk_mq_end_request(req, error);
 	local_bh_enable();
@@ -1665,6 +1671,8 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	else if (likely(!blk_should_fake_timeout(req->q))) {
 		if (blk_mq_add_to_batch(req, iob, false, blk_mq_end_request_batch))
 			return;
+		/* see ublk_end_request() */
+		blk_mq_set_request_complete(req);
 		__blk_mq_end_request(req, BLK_STS_OK);
 	}
 
@@ -3026,7 +3034,8 @@ static bool ublk_check_inflight_rq(struct request *rq, void *data)
 {
 	bool *idle = data;
 
-	if (blk_mq_request_started(rq)) {
+	/* see ublk_end_request(): a completed request may wait for a flush */
+	if (blk_mq_rq_state(rq) == MQ_RQ_IN_FLIGHT) {
 		*idle = false;
 		return false;
 	}
-- 
2.56.1

