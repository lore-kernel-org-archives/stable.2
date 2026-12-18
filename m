Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568537;
	b=b8bIE0y4YqoD5jtErLmq/DW6lWw9UcDg+xek3rzaYzZpozAdUWD8Yrt0af2eVnzD1/wW
	 YK8fXe88Y6hiZJHc9mVXlN9EEe36EnyaRVLF49umpglqKZYjDltWUJ5hb5A1TV9kZAUou
	 PHseH1nqcyJlOs2/FxtdwYm01Qo7+TWrQ13AAPUtHlYHDVyJ9ITpsVkweH5WrZIXXo/gK
	 4lXxJUVbyycH7vpICOm1TM0kib9V4OMfuc+32g/iZkV6pNBTPlIAgYgaTYw2ffmaxAENC
	 9UZ3pZS9pNpMMetFVQOznWy9x7/CIIarmAh5GMOWT/Ib4of/mcLyGoJ/H7sKk5bWGMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
	b=WIetUdu3ImwEHUmbvmHRZ59yikmm5F0Rp64MRAwVyqCVXzlldSOLE7/32Pj20J+oCDDQ
	 bha7aumoq7aqcwGUpSx1NWxRg6B19tC0hJNCs3qEH2nRZXjbsnj3WjCdLqT9evdGizPFO
	 jMCJUsizU+BjepjU8vEZ2rab4O+vXCMZxLKgAeSS/vlIZv1tLDnN7kFdem2SyByHmtVBH
	 0C4k4u0hCBD3O/KWaW4tAT2mANxS0IhfvPFeFXjY2IP3FG6wGQi2Haie7Xtzl2mdKw8RC
	 Kbi5Tg3/t86sh/wm0+kGF5WIgTBu7qhBwjDecKdlAz8Df1ouPGZWc1kSDSbtUFF8SxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiqtohwK;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C24606A32C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C24606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiqtohwK
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ad5f20016so1067003eaf.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568535; x=1798173335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=DiqtohwKwI3HrelBBTsuDaCOn7otSVZWPf2DlGkwXdCBQIb6y9T37XwSNAN1+MxHCd
         Snypwel8IZOfANCf27apHeBBJpJk4+Ez4BN5cpACbUSATn2EfAsmzYf6Bwq2aR6l7XBQ
         xszNvhkmLQh4MsNT1cQPIvK1G0QXt/qr1lBy4XVVfSbBsGbrvfus2D8X0tFItt5Xvtcs
         +JNT0wiv0oirhRAeIQin+zi9FPJ+olRf9eSxvT9wwMiqhLDlUaC/b2ssY2zU1NRvhOP+
         /TvlwNsEng8fCuOqasQVKxjrsf5Z1/EUX3BA3m/ZWGAMhp87Xs6spLr7gYbFHS/NL+dS
         tesQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568535; x=1798173335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=Bz1zTNYX3vNVC1mF1trxxUU1Udct1wKDyzWHwx2ligi8BNAm4YiubwVsu4WTGqo8RV
         rKyi0G8jYWeY52GPMPD96N6mCg6YCRRLC4Za7RsafTSEVPWWU7fLXZ7ObQ+YYHNJiUoG
         wZqlrXN8zVlbu0oBnvi1V/E+ZII8kt39SGnpVQwnskvFXizspyRvelDoEvLtRmQ61YYR
         Mjx4CdIgyJsfXSvoacDi7KRaCYWsiYZD9hJ73NUD4gnNBZhJ4MPu/X6NZ/m7iC+vMziN
         213JEd7AwKEkKXznNe58NlhEPFA5alDNrzSMqQ1v5Eqx+1NRGXOYmmTeo7syZvMx6/Oy
         7kVg==
X-Forwarded-Encrypted: i=1; AL+hErFh0XAzyvaihB4qNJZ6V+KGIXk/JE0/9kWfwVjmtPg1A86WulD/Guk0GaWQq4ngH22CuxDZnLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtYn7uZ+LQ0igroAMD943XgZqdAwffleklWQQ1FqiqEbaLD5bh
	5WlzKGtes6jkB2qUMq0idN6PDzwVAwULsqR56uARIubitLfC6LLvsWlXxK/yfa99E/MQdA==
X-Gm-Gg: AZFdTZd6hXkp9DLKUH929dJcQa2zs8+cQBoeVdOzcGlL0AtgWcRtGjj1CE4mzxLyKvx
	9+YxI3Eb+i/nVE59PJZtpJtUvMvtJXcfiiFnwTk9b6D/BvKPXX7qGyOsK+sbPMAd/ZK7bUzt1id
	qBR+jiTQaaPi0jFvj2FUUghI3L7XRkTwHLmpb1VkcDhtQ0DRukkAWlFujs/BDZ6rYSwlXS1sj3F
	dfY3h1Nt3hbPk6g+PbjrBVpypTAPVILGLUYjEiE8QH8HJaxDjvuNOK3ISmpNE4BuN85lU2Ypd8t
	mXuAXVQFcBeIosaHMwfMzrClQoSnoUxUvxtkxfmHiCmKTaD5zheWu8vH82U75HOmgeI8U238+u+
	Gf8MiqSOEarvcYcSmeGApDSlFQw0RRHd7umF+hT/HBF6Lfe12s8kgqPgDmLcvZhp2kB5u+aADFU
	dbkxsmxgM2cBHwmb976Ht/caoG7Tr1lH6TRsw5x7R5gVFvU7M1SYbSApMza1DC0eHnB7Y9sx8HD
	IFc9TP8tyC7LSkyH2cY6v2g15KuPBGgJc0khJjV8zCXrcuZjpSB8k2Fxpohtly/661THPwd3UJX
	KrjhMHkNO6xUbeWOKMKzUb5SbH6h+3tlUnVzrYZnn7ElTPFPxNzoZJks2yOwKZQsPT2wvd4LGIy
	nr86f2hPPjt+evWyFVbFac0giOfPuGPtVLs8+PXZakOHteyaFWcy2/oTbqPqD2hiP4eO8coPe2N
	iM6mzXnzQkTpc+zqNVsIMmvQ9OYH6fRgBTkh6ALbE=
X-Received: by 2002:a05:6820:200c:b0:71a:e645:ddc3 with SMTP id 006d021491bc7-725d7e58aa7mr3173082eaf.34.1797568535617;
        Thu, 17 Dec 2026 20:35:35 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:35 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH 2/6] ublk: don't wait for a completed flush data request in STOP_DEV
Date: Fri, 18 Dec 2026 05:35:07 +0100
Message-ID: <7c2c48e8129e8b2287a6df88830c87f14862137d.1797567835.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797567835.git.tom.leiming@gmail.com>
References: <cover.1797567835.git.tom.leiming@gmail.com>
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

