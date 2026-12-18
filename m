Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568548;
	b=wQKLWkfsbbRyb3ZglXyNskSoTzdOXnEp2HR5UjeA60H9AdBzD0AraUHGYx1uWCZVdKpO
	 LOVyNEF0sNXeMN+IJ1ZIVLRdQ/CsSD419ksS+gUQO0VpTteizcrcZCiX5SCnRG3uokgNp
	 CfeeYnJLywnUowOaTrcEj7NW85hKexFQjmalEeZAIUTMiTS9uc/K/Xcr2Ox4vtcJfGRyT
	 NlG3JYKrmH8dVUPL0UIGHFgAYde99t0Q1siG410hbFUWinhO4H2JQVJjrRiHdf7y4XVvP
	 va+SBoDB0V+U4+y2Hc2v4dR+X+4+gg/+DKa/2JvNuVdiyEW1htncoLVkH+zH42v122A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OTrllD7pqJcOf3vyrvzmbsAWpxvSFsycgZFc192UDPY=;
	b=Cug9tEu63e/hqmtgBr8kmNtmTGwnrJ/K4xr1GttOI/3T3G3OCala9zdGI1O78giVC/3T
	 NoqXV69y3vPyi4+lJ97gjW5mPgf928G0/F+KBxOUOatabBBS6InBCbnIWChxZjz0uMglC
	 1MoIfe8DDeu05aw8vCQKuiWCxyTC6gSzdhKfTs8S7tCyI+AA1Q3cl6WnOkuEOF4NfF9sA
	 PAq3+bprmhxmtoXh05XZUkeouMSJwiBYWFO3q3m4k8SFOnq3oPmxG8BE7LMog4xw8nkgV
	 G/SgXRH/VVU1qDKKtSZPoLdBlVe/4bJUYhwx1/Err+9Amq7fHAY2yXt8a8llCs/BlYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0lHrA14;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEB2606A33C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEB2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0lHrA14
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4adf4431ca0so400756fac.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568547; x=1798173347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTrllD7pqJcOf3vyrvzmbsAWpxvSFsycgZFc192UDPY=;
        b=J0lHrA14ppsd8izX3i7Jcv9IfdE4U6wjDtkYLM0sVbki7nt3bBdouYQWmdmpeBJT8l
         n/MMR4Icvpj6Lqq5OSs3CeHEMbJGaE+Mnf/p1FoSriHYSyl595Rvf/FhXr4E4syyHVXf
         G0lByBAHTETrlyBIWPsyGOmYZldyxeBA2hJs2hHpye5RrAhtI1GiLRIQrxBoBbFR/fe8
         ZYYjnfWg/uycngNY2MkHZmzYQPm69DVVDMjF92CqDmg7n5nDqKJSbtaKTSoltr39uYpU
         zx5C5Dys4ghVYQa8gMZA73E/A3JoZbVQ6dI8z8eEOFH8X0AJd1kDUhfap/GGCx5TLdMn
         iinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568547; x=1798173347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OTrllD7pqJcOf3vyrvzmbsAWpxvSFsycgZFc192UDPY=;
        b=Q5YYQbTxD285ry8jc/CQuPsf4r6r9rzF+jK1g0N8iSBqHaIZA2bAVButacVXHsg66H
         LHhRsanpYWSWovNUclwwv6cBUkoy1tT0y5Ke4l16vGLkAcVqSurbPVMV2hNdnUKWQwfl
         dwgrB7BVORXRrpnMWoSbv9zhZQiivU9cqRT1skwwIG+vbxXerGxojalpHB5BBJf7V7R0
         wi/A6GUDYz4Luo11+rEirCWDoNXyWuI2itYbfHKIT4CDNX9AfqABOGKJ1BokAU6pU5dV
         OaocCDwmwNPXo+3Z/V/AM9zQnfOtRvMQz7OyN2LERuxlHWlVTtcY1hknl/UMeOk9vCAD
         ZCuA==
X-Forwarded-Encrypted: i=1; AL+hErHHttdfZ+eGHHDt4xPzBHftQ8jffR00Ab79HG3ErloFwyK40Wod4J5IcVt0+oDZklxz+O7of28=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWv6p7ePhf73JGwS5VjvsxA1yZHo8Ix+1CVpwhE+5k8dPckI4j
	1pA/okuH4fewEA3rxEN2NUhJozGRz+H0Sp8YyEN1vA63KBkgyh6R+z/A
X-Gm-Gg: AZFdTZeTJNd/M1Pnjy2VG40pgoH5i8UJynhcNHuD337+RzBs2vUcPGZDWrYWzLc1IIx
	J64m+bF8dSJdU0XlxOsyV9LaxtKDQZ5R/iWQnKQ/Zj8Z/5JztWHuGJ2KrIouaXZqOrXHds30XM6
	qEqKgovRDbkxVFziUfyo4IBxDFwK5d8q+FHwxImvxybtObM5Ad8dbUoCPud85pGhfVi9MuIhE11
	rG5ZXKx2XrK3iYvn6ce8dxCS2RYR6CEIzjq/a9OP6cpwmDi29N664EkIivCkNuMNB/PkoGYj810
	mgqjKT7626ng5KBY5JFbjRo1AajK1EWSXEgMSadNrUtQ3uAMLNmIkfmWtOl0QeSBiok9CYyoirz
	O8Uf5sUYOf1m5Z9ZKTxKKvbXtsr3B2AmSqkaxgDCyJ3DenymM7jPhjwJaiLzZ0dSbmDv1gHdZ5B
	hcUDIl0IL23f0EvekXcdyHDjY/5avkluls8L+Ho/bD69h2V0vZXd1I9urbyhBKwDUVNG+TQG6tx
	3qvWJMIPP09TPvWH/crs6EV0kwxLkKc01lLglMhMzBp6RFkbYiQM41TcDs6sgsXtX3e5Au6VIvo
	yU2wKO+T2prMpTAW93GUdvuQnjzV5LZmgRefl2UI5skDnqh3cF17I6i+aXxYPxDHPbPe9PVpMMf
	b91I5zFq5rjKUmwUDTibWTztDZ0aslptbOZf35jrAWWV8b5AdiTeM91rSlvUV/JxHCseV/J2SWm
	yao8ITxH7+LiFqm6lEgcPMlCIYMGJqjhhkRY/AIaA=
X-Received: by 2002:a05:6870:700a:b0:505:be57:7dca with SMTP id 586e51a60fabf-50c8bcc876fmr3149311fac.34.1797568547486;
        Thu, 17 Dec 2026 20:35:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:47 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH 4/6] ublk: drain the requests owned by ublk server before quiesce cancels
Date: Fri, 18 Dec 2026 05:35:09 +0100
Message-ID: <a2f7e2f93a47c072cd33b0875ade7eb0167254ac.1797567835.git.tom.leiming@gmail.com>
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

- cancel with 'drained' set: after the drain a started request is on
  its way from ublk_prep_req() to __ublk_abort_rq(), or waits for its
  post-flush, and skipping its command would leave it pending for ever.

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
index 8788cc6db6ce..3e70a28b31e7 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5428,37 +5428,23 @@ static int ublk_ctrl_set_size(struct ublk_device *ub, const struct ublksrv_ctrl_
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
@@ -5467,34 +5453,15 @@ static int ublk_wait_for_idle_io(struct ublk_device *ub,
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
@@ -5521,19 +5488,25 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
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
@@ -5545,7 +5518,9 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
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

