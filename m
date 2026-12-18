Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607004;
	b=soKLsTNHSsGd4yU8Kl1NUyguZ7mIJrzF79F30EHeYkNyVlR5Ux2L7R9K5QExqlieQ3//
	 1C+ARcoQhzFMVjuSV9gfbhMQYT6iCL+LAtaVJw7K3xxu1kuEiuWF8B/OW7d+WEXJsVNKV
	 4pTFlQOhmmRrGGfKtHa8ARfc0ldsBLEHUNlrh2UQjA9wpstHNujAV7pc7KIbkyOxu1/Xg
	 MXd6VvfiI9scTEvzBjs5ZeoRwGk9zG+V31/bX3xSL7H4JHebk/le6Oi4gIk6SJFwZpqJk
	 lWT17Knx1VX1UEfL8mb/hgy7yUwkhd3SY19idjbyi9xdwfv5SC2mlqyDhwLAmE4lFaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s+w3AUyf68lE3bNF6SJq0O3ooav22m1LWgvKRGqylk4=;
	b=p+EPP1MZ2scJ26hyEmuhVA0CxtLPnC7sSqTHVp4XuK6+8U5ICeL+6bomMC/FqJE7Sa25
	 iap4I5YuFY0bHrgSx1uWAknzgOHP5Bm6Tt8+Mhn24MLi8vpLIZQ+4xyvpbQm7NqCZhCwT
	 TpzA8gyiiWLDNaUCw9Sk7+RUBy1cJoQqtpZaxS3ysgtsP4r7bso/Rle04Ss08IOz8cnRJ
	 0ycGTg3EGYu05T69Y1AYXKFxObkpib+d9iapTCdprPY/chAe89T2rHSKr702waKsNJFif
	 dVb2s3B6O7hrOvqzpItGP17ebJPHngSC5DdjRR4DyPS/a+VnPBmAXaBKZthV2oplHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNHmnGvf;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0894060A2612
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0894060A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNHmnGvf
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8479f46ecd8so859124a34.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606998; x=1798211798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+w3AUyf68lE3bNF6SJq0O3ooav22m1LWgvKRGqylk4=;
        b=MNHmnGvfIphaw2qKh4uSPs/ZL6GiHlptrha0llxWJ+uxXaHrdghE48VCGDjxOq3pql
         pHdT7v3bMsXcoGM/mMtgQ6UPiey3ZuzYZ7eoE23pXMj8k2rkPmPUGt0PQDQ4EaSgaOKv
         iab9vJklmMxPxIiqZ5Jx0Xa40K3m+enE4o4ZsUbvHYxYmhe8EykiQzFMFHVnztjqUCDR
         0fYH8ADf7l/ir0w4ALLXRXbqTkPiT8Vw3UUy6ZRirkbkNzY3bhuTbQh/SlqCQrVe8TWj
         fD1WBP041B9cZQe6OO/lqSb+7IcZTB//5i6LUDnCspm3Q4iZiVBR8seoAamZUNOUEUGV
         46KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606998; x=1798211798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+w3AUyf68lE3bNF6SJq0O3ooav22m1LWgvKRGqylk4=;
        b=N5F/Sfmhkdff6iXOvhpB5su+T4lPFa045cKrhGx4F1tQHQcWf4X8iVCPs4mKWMdok6
         BoRwEjQOAk38hEfWjjosKhHI6aa7JHuvaiw2eKL5ETEpJzp/lhfRtyfSX9SMlFB58Gkh
         c30Sh+IayoesUEVHxb357IORHpffx8giJX7biw60tZTzPl86HZdWPV8ok4vkY4XXkGSJ
         lK6WRP+eIZPE1CJBWFUhldw+FeIcrLB5yPi+vRe+mnV/oAvACnlNkSW8UQ4wFg1FU9ZM
         MnZWSvxVjTrVTcO8xrMs9knK9PdYZBF6hqRHTgAQq+otu5c9RvKV4jzySE5GgoiRA7dN
         /aeQ==
X-Forwarded-Encrypted: i=1; AL+hErGNZYAYPaIXo4f7ggEMHRDih2uJpawH/0vBNTdEL8WiCtRCBqhzayzz+tccAqXJ7b8BU2mFrhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0uh8tlrAZgPAnhZ45DeCPFx9z0mXMGXCWqgvbDAa/HifOPOfk
	nr76naqq68qr0MhoUuc0Fam0CYEFAPgMpX0ykKI/lOL7JTjMQ1bses91
X-Gm-Gg: AZFdTZfWuhQ5zXaC+El3MC1MpkGKpa6xNhDhfDol3AAgKJkhxNdjESuf4iBIjWWltDI
	qWnZQe0W7/wtGva8hqlzLUDbZYPgx5G4N2ewbsoY6/7IvANUVMhpW/rnXeQfZwyjx22/wwESnWT
	hHMnMyw5h3lHlert2+BzUqPen6aKTz9+GKO77p19kL5X4k3UkPCGoabKxz+88fj2R1XzYz+qD2x
	p3kOJLno02hednx0iY+LYgxIzyHZPyvKgHo+B54dJo3s2HYR7BIt/JERaN3qVPGzY7l68BTeIHj
	MpGuxNqbkT6t4HA86FDt7ObM1mmRTdBbprHlZf0D8SUTbmIII4GfTNqJ0kiCqjf0+cPCMQxO9Lx
	90ZCGVbWrtpEPo7/rPXtXnQ8606ahGm+VxX4sAHewnGUkLr3SoIqmYNZSSg/oiX3Wer4Fum2Y96
	lSUBbL8vNSY5r+Z5HU4UI/NmmdUZqtE0HvjLRUJqtTyOoCeppqEqZLAWujqocjO0w0tko9KabR5
	EXK7KRo7RFOotOYpXNDNFpyZVEp3Nxa94kIK4QgxEYzMQ9udU47Qx6hOTG+ZCmGIeuOtc4AXw6o
	VOibkXrORanqLaY6Tm6gQEEFmS0av4+mr7C5XDlCAn50Jld+SwcJKQy/znSschDdEzhlloICKBv
	ssogyJCD+WKqkz0sMcGjLA2GdC6AxuCXfqjFuGviGjxilwfgsKpEC8flN9KhIVn1BRbGTJKR2XI
	bSxrEw5Ot4KT6Ngawm++1H3kOG97D145bFehqHyfk=
X-Received: by 2002:a05:6830:2304:b0:864:4466:cd0b with SMTP id 46e09a7af769-86630497b47mr4522990a34.22.1797606997951;
        Fri, 18 Dec 2026 07:16:37 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:37 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 5/7] ublk: drain the requests owned by ublk server before quiesce cancels
Date: Fri, 18 Dec 2026 16:24:36 +0100
Message-ID: <e0db3e1227ec5d27e80f77666f8cd9ccc0678e00.1797605771.git.tom.leiming@gmail.com>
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

UBLK_U_CMD_QUIESCE_DEV cancels the io commands with one scan, and ublk
server can only close ublk char device after it got all of them back.
ublk_wait_for_idle_io() is supposed to wait before that scan, but it
never does: blk_mq_tagset_busy_iter() only walks started requests and
ublk_count_busy_req() only counts the ones which aren't started.

So the scan can run while ublk server still owns requests. The command
it sends for such a request later (COMMIT_AND_FETCH_REQ, NEED_GET_DATA)
is neither completed by a new request, because of ->canceling, nor
canceled, and ublk server hangs. If all tags are busy, no command is
canceled at all and the device stays live.

Fix it in ublk_ctrl_quiesce_dev() only:

- quiesce the queue and wait until no request is in flight, then set
  ->canceling before unquiescing. A request stays in flight as long as
  ublk server owns it or task work is queued for it, so every fetched
  command is held by the driver now. If the wait fails, nothing has
  been changed.

- cancel with 'drained' set: after the drain a request in flight is on
  its way from ublk_prep_req() to __ublk_abort_rq(), and skipping its
  command would leave it pending for ever.

- synchronize_rcu() before the cancel, so that a command stored just
  before its request went idle is visible to the scan.

The io path isn't touched.

This changes what QUIESCE_DEV needs from ublk server: one idle command
per queue before, and now all the requests it owns have to be completed
within the timeout, or -EBUSY is returned. One idle command never made
the cancel safe. A server stuck on a request can still be killed, and
recovery then aborts or reissues the request. New I/O waits during the
drain; it waited before too, since ->canceling was set before the wait.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Reported-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Closes: https://lore.kernel.org/linux-block/20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c      | 91 +++++++++++++----------------------
 include/uapi/linux/ublk_cmd.h | 10 ++--
 2 files changed, 40 insertions(+), 61 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index efb226707b7b..78efe90f41f3 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5431,37 +5431,23 @@ static int ublk_ctrl_set_size(struct ublk_device *ub, const struct ublksrv_ctrl_
 	return ret;
 }
 
-struct count_busy {
-	const struct ublk_queue *ubq;
-	u16 nr_busy;
-};
-
-static bool ublk_count_busy_req(struct request *rq, void *data)
+static bool ublk_has_inflight_rq(struct ublk_device *ub)
 {
-	struct count_busy *idle = data;
+	bool idle = true;
 
-	if (!blk_mq_request_started(rq) && rq->mq_hctx->driver_data == idle->ubq)
-		idle->nr_busy += 1;
-	return true;
+	blk_mq_tagset_busy_iter(&ub->tag_set, ublk_check_inflight_rq, &idle);
+	return !idle;
 }
 
-/* uring_cmd is guaranteed to be active if the associated request is idle */
-static bool ubq_has_idle_io(const struct ublk_queue *ubq)
-{
-	struct count_busy data = {
-		.ubq = ubq,
-	};
-
-	blk_mq_tagset_busy_iter(&ubq->dev->tag_set, ublk_count_busy_req, &data);
-	return data.nr_busy < ubq->q_depth;
-}
-
-/* Wait until each hw queue has at least one idle IO */
+/*
+ * Wait until no request is in flight; the caller keeps the queue quiesced.
+ * A request stays in flight while ublk server owns it or task work is
+ * queued for it, so afterwards every fetched command is held by the driver.
+ */
 static int ublk_wait_for_idle_io(struct ublk_device *ub,
 				 unsigned int timeout_ms)
 {
 	unsigned int elapsed = 0;
-	int ret;
 
 	/*
 	 * For UBLK_F_BATCH_IO ublk server can get notified with existing
@@ -5470,34 +5456,15 @@ static int ublk_wait_for_idle_io(struct ublk_device *ub,
 	if (ublk_dev_support_batch_io(ub))
 		return 0;
 
-	while (elapsed < timeout_ms && !signal_pending(current)) {
-		u16 i, queues_cancelable = 0;
-
-		for (i = 0; i < ub->dev_info.nr_hw_queues; i++) {
-			struct ublk_queue *ubq = ublk_get_queue(ub, i);
-
-			queues_cancelable += !!ubq_has_idle_io(ubq);
-		}
-
-		/*
-		 * Each queue needs at least one active command for
-		 * notifying ublk server
-		 */
-		if (queues_cancelable == ub->dev_info.nr_hw_queues)
-			break;
-
+	while (ublk_has_inflight_rq(ub)) {
+		if (signal_pending(current))
+			return -EINTR;
+		if (elapsed >= timeout_ms)
+			return -EBUSY;
 		msleep(UBLK_REQUEUE_DELAY_MS);
 		elapsed += UBLK_REQUEUE_DELAY_MS;
 	}
-
-	if (signal_pending(current))
-		ret = -EINTR;
-	else if (elapsed >= timeout_ms)
-		ret = -EBUSY;
-	else
-		ret = 0;
-
-	return ret;
+	return 0;
 }
 
 static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
@@ -5524,19 +5491,25 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	if (ub->dev_info.state != UBLK_S_DEV_LIVE)
 		goto put_disk;
 
-	/* Mark the device as canceling */
-	mutex_lock(&ub->cancel_mutex);
-	blk_mq_quiesce_queue(disk->queue);
-	ublk_set_canceling(ub, true);
-	blk_mq_unquiesce_queue(disk->queue);
-	mutex_unlock(&ub->cancel_mutex);
-
 	if (!timeout_ms)
 		timeout_ms = UINT_MAX;
+
+	/*
+	 * Commands are canceled once, so drain the requests owned by ublk
+	 * server first: a command sent for one of them later would never
+	 * be canceled. Stay quiesced until ->canceling is set, so none is
+	 * handed out in between; a failed drain changes nothing.
+	 */
+	blk_mq_quiesce_queue(disk->queue);
 	ret = ublk_wait_for_idle_io(ub, timeout_ms);
-	/* no release, so no new ublk server, until the cancel is done */
-	if (!ret)
+	if (!ret) {
+		mutex_lock(&ub->cancel_mutex);
+		ublk_set_canceling(ub, true);
+		mutex_unlock(&ub->cancel_mutex);
+		/* no release, so no new ublk server, until the cancel is done */
 		file = ublk_get_ch_file(ub);
+	}
+	blk_mq_unquiesce_queue(disk->queue);
 
 put_disk:
 	ublk_put_disk(disk);
@@ -5548,7 +5521,9 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	 * No ublk char device means no server, and nothing to cancel.
 	 */
 	if (file) {
-		ublk_cancel_dev(ub, false);
+		/* make a command stored before its request went idle visible */
+		synchronize_rcu();
+		ublk_cancel_dev(ub, true);
 		fput(file);
 	}
 	return ret;
diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.h
index 33b25dd13965..0cbcf9521180 100644
--- a/include/uapi/linux/ublk_cmd.h
+++ b/include/uapi/linux/ublk_cmd.h
@@ -354,9 +354,13 @@ struct ublk_shmem_buf_reg {
  *
  * This feature is only available when UBLK_F_USER_RECOVERY is enabled.
  *
- * Note, this command returns -EBUSY in case that all IO commands are being
- * handled by ublk server and not completed in specified time period which
- * is passed from the control command parameter.
+ * Note, this command waits until ublk server has completed all the IO
+ * requests it is handling, and no new request is delivered to ublk server
+ * during the wait. It returns -EBUSY if they aren't completed in specified
+ * time period (in milliseconds, zero means no limit) which is passed from
+ * the control command parameter, or -EINTR if the task issuing the command
+ * is killed during the wait; in both cases the device is left untouched and
+ * keeps working.
  */
 #define UBLK_F_QUIESCE		(1ULL << 12)
 
-- 
2.56.1

