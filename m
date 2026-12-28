Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466076;
	b=mIXoFr/IOOTci1xIglsYJAD7c0Ibeh8xai3a1T/Rw8OXftHRnZRs5792/AnugzBXGOt5
	 p+rWMt7grzhIljghgS9MwPP+69BjcrV0ckadpTLDHmOgv/RVOjJeCePzUF9DKJUGrEQwN
	 bR5KLQsc39L/1KVldyhRneoO/W4lsVzc/A8Jbecol3zSlhx+yi42ff+94xcFfc1hXOkG2
	 yma9FIWgu0wycV3C4XZ+EHnMKBEt6iugatzKM+GJivE9VxrQZDRLGDwVEeOSB/LDjjFx/
	 ZtBGJYI2Ay42RiWvHqD7i1wnjOHbePaXaVZFbZC4f40SBRo2FlpRWKk7AKTbTfWgEwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WE2zosB3j1gINUpU8BZ5GRpOdrjBJXUbwnHtwluLMyQ=;
	b=pBIs0URUvUQwRSQk+1Ii7hGbOWtLwyiM+t3d8fwhXs2xgcoJb5AZexMBpHTJKC1hOEed
	 2CUv26IVKl3MDNLJrUcqc5Zd/y3RlW7AF3q4jdV2Y/a/Nlz8RDJaAQ0xVf4HWcKw+qRzi
	 NJBmh3QWfpbbyROLKv1kFr8OI0mAXNck/GTn3kLdgs1KQ9ggyYaxQXZ98BQu3LosMQ6o3
	 0bUKBEdN2i1lxO3pmNs4/wjN0AiaoBbBAoGC0wZtlBR8qLBGX9lZcDA+soDhZHFFFQv6s
	 Us2c5sZhxXkElYVdoJTrzWbvqi/Y2HhGK4mbMO0OaOV+BXN/NGrBfMCB13aHUCBUaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g11ICHPS;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC16606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g11ICHPS
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-5876ee16bb9so2782555b6e.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466075; x=1799070875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WE2zosB3j1gINUpU8BZ5GRpOdrjBJXUbwnHtwluLMyQ=;
        b=g11ICHPSUTYiOkXYUsMQFA8JQGJ+Tf1NzMsiJP71EtGMEXrELR3hr9czMf6PdrfKkB
         3vqPAimfRDovPWkDgCy6w/gHsi8KFHcEvqEAJICJrrhhWoTNrqKgDLAHY4W1XOgmt8tj
         XxhVC0r1GZrQ2E2i4ewdWR4pvm3h8SKF9id9o5+TtVtjPTi6o38E/QIQiZ+TG37az79r
         KDRSytmTutN0mub/WRfWBENESDddTSVQpfJMjp56/lKjjobu44oJ58T8Tz58b6Q2Zy1w
         EPYAbSa+7+8Q8yClxLcsx5k1U9XNqCWEBZ3M6v31kj4DthUP8UDksYAPbgf4VS0yvtOt
         JI2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466075; x=1799070875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WE2zosB3j1gINUpU8BZ5GRpOdrjBJXUbwnHtwluLMyQ=;
        b=0yWQb5qi9P/Kz54GWaOrDGFsZDJ+aXQXXgWvfBfejzSnzuM5C/qP4k/BsW5KLn4UQe
         5/g0w6MzKCNLhDMzudIBGmUAKRsKU3E8djCDpApc+4nrPeo15mTtHSxHj6wVrNk3hS4j
         Y7Xfmqk9tdkUaLSDIGVUm6sKgjyC1aHBc71na/vkJP7K6UP7MUSRfb71+vMpICIRR9Of
         tAyToybzkz14uBFbUY7fFtk7IGKJaO5pT+++hO9hyjbCjw3BjoPCCr8ulx1BFJESVwz0
         nTspabLOGoT1yLwyQUcd+MR5Axn/ZaNDdlDNXTcAUmluM/cOggqT2xMTuchm0E7xWbWk
         9omw==
X-Gm-Message-State: AB4q+uEMRRsgd1iTqlaMxDRl1PDh8V3rSGqHtBlcxBz/Zxi5TBMeCfhm
	Y0a6Fm+d6jWhzdG3lLFzYcJ2EZmRtUW1pAXvWamDf0fKcmC1CvIuqXURwRdAoiRbK84=
X-Gm-Gg: AZFdTZcGA5fN6K5N4/wx9r0KfN/kS++g1YKZI9xI58y11OhLeh0KJWh2/Vz7pCCrgma
	dioHe+IeyLvipwVLBiETmwROZ16CAWh/9m3MwCWi4+TplkzD5okM8loh4JQaWQlQx6Udu2SvBu0
	zG0EdoU+C/qnRiwtulkSYensx3Fx/y2s+mkdgZECvuoOinvc8lIu41HNCgRHn3PjHvkLn091JZc
	cIFY4HEjcQJ9ZVmGGfASx3awSIRVPq17XIjjpsrcpd+l+0G8kTeAV9AeLnpIMwFZLEOugf8Hso2
	r9hAwsvTr1emrIGIJQT8WkDDINj+2aN/r6ScEsDICRazgtCl3gJFwO67IXCEshtZePI7CluTzs9
	ZE4QyeDCcfpS3bE2L6bW/s9EjeVK5Cg4j4GRT66Kv9xSMEEOTTSkVcaIlFGibHDAiOsFtar1nPN
	IJN2eiS3enreMUS2xyiE1UABrLhNUvv3DAjqJOdPHkVGccZRmKnexWqk/3EaX3Q5/3Su1OigLN/
	Yq0XLrg5iNH+o4NrQqH6JgMlh9AInYasf1XBajfhpvSvDuVDKletRqKhLqr5n47r9hI/uZZdhwy
	F5JiunqgdvmKHRhwfBtV0sRovYWQmaVBDDMr+qRB1QhpcB9i2uianasg7R9SqRARpAZ1MKCz6e6
	g2yhXJnn37eNzcTgm0VjSYjiaR7XiDmCdEu/AC+puQ6Khw7Tt3Mo3bTkkGtebn5uFUy1kGl1mFl
	ZisQUn8kw/mkXlq9HG4S7fL8cXnhXK6UQS/vrJ7sJyK+rLEW2bNudllmFq3QsO
X-Received: by 2002:a05:6808:c236:b0:4d7:17d5:6c9b with SMTP id 5614622812f47-589a0596a5bmr16307644b6e.9.1798466075452;
        Mon, 28 Dec 2026 05:54:35 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:35 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.12.y 12/15] ublk: let STOP_DEV cancel the server's commands before its release
Date: Mon, 28 Dec 2026 21:53:20 +0800
Message-ID: <20261228135323.3014430-13-tom.leiming@gmail.com>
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

[ Upstream commit c8b349f9daf6d88ff21033028167d00e819dafb6 ]

STOP_DEV cancels the fetched commands after dropping ub->mutex, so
START_DEV and FETCH can run in between:

  STOP_DEV                          START_DEV / FETCH
  lock ub->mutex
    ublk_stop_dev_unlocked()        (not started: does nothing)
  unlock ub->mutex
                                    START_DEV goes live, schedules scan
                                    FETCH publishes a new command
  cancel_work_sync(scan)            cancels the new disk's scan
  ublk_cancel_dev()                 takes the new command: NULL io->cmd
                                    on a queue which isn't canceling

A START_DEV after STOP_DEV also goes live over the canceled commands.

Hold a reference on the server's /dev/ublkcN while canceling:

  STOP_DEV
  lock ub->mutex
    ublk_stop_dev_unlocked()
    cancel_work_sync(scan)
    server attached: take a reference on its file, set STOPPING
  unlock ub->mutex
  ublk_cancel_dev()
  drop the reference

 - STOPPING makes FETCH and PREP get UBLK_IO_RES_ABORT and START_DEV
   -EBUSY; a START_DEV or END_USER_RECOVERY waiting for the device
   to get ready wakes up too; the reset in the server's release
   clears it
 - the release can't run before the reference is dropped, so no new
   server can attach, and the cancel only meets this server's commands
 - the cancel still runs after the unlock: io_uring_cmd_done() may take
   uring_lock, under which FETCH takes ub->mutex

ublk_ch_open() saves the file in ->ch_file and ublk_ch_release() clears
it, under cancel_mutex. The release runs after the last reference is
gone, so take ours with file_ref_get(). Drop it with __fput_sync(): if
it is the last one, fput() would defer the release to this task, which
DEL_DEV then makes wait for the device to be freed.

A server which opened the device but hasn't fetched is stopped too.
Document what a server sees after STOP_DEV in ublk.rst.

[ Ming: 6.12.y has no cancel_mutex, protect ch_file by ub->lock, and
  file->f_count is an atomic_long_t. 6.12.y does not reset a queue when
  /dev/ublkcN is closed: the release only clears STOPPING, and ub->mm so
  that a new server can map the command buffer. STOP_DEV marks the
  queues which have fetched commands as canceling: START_DEV can't
  succeed any more, and the device has to be deleted. The release clears
  STOPPING without ub->mutex. Upstream does it under the mutex since
  commit 84824afdb5a4 ("ublk: reset the FETCH round under ub->mutex"),
  so check in START_DEV also that the device is ready, which only
  changes under ub->mutex. A cancel doesn't clear io->cmd in 6.12.y, it
  is left pointing to the completed command. Documentation adjusted.
  There is no F_BATCH and no PREP command. ]

Fixes: 85248d670b71 ("ublk: move ublk_cancel_dev() out of ub->mutex")
Cc: stable@vger.kernel.org
Reported-by: Josef Bacik <josef@toxicpanda.com>
Closes: https://lore.kernel.org/linux-block/20260928-b4-ublk-cancel-stop-v1-0-4a4360232a46@toxicpanda.com/
Tested-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261011063555.1142277-8-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 Documentation/block/ublk.rst |  8 ++++
 drivers/block/ublk_drv.c     | 86 +++++++++++++++++++++++++++++++++---
 2 files changed, 87 insertions(+), 7 deletions(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index ba4b3dc11cc1..90d8ac75bf28 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -129,6 +129,14 @@ managing and controlling ublk devices with help of several control commands:
   ublk server will release resources (such as destroying per-queue pthread &
   io_uring).
 
+  If a server has ``/dev/ublkc*`` open, its fetched I/O commands complete with
+  ``UBLK_IO_RES_ABORT``. Until it closes ``/dev/ublkc*``,
+  ``UBLK_IO_FETCH_REQ`` commands for tags which were not fetched before
+  complete with ``UBLK_IO_RES_ABORT`` too, and ``UBLK_CMD_START_DEV`` fails
+  with ``-EBUSY``, even if the server hadn't fetched anything. After that, a
+  new server can start the device only if nothing was fetched before,
+  otherwise the device has to be deleted.
+
 - ``UBLK_CMD_DEL_DEV``
 
   Remove ``/dev/ublkc*``. When this command returns, the allocated ublk device
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 38ea258cb7aa..e92c559bf059 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -174,6 +174,8 @@ struct ublk_device {
 #define UB_STATE_OPEN		0
 #define UB_STATE_USED		1
 #define UB_STATE_DELETED	2
+/* STOP_DEV canceled the server's commands, until its release */
+#define UB_STATE_STOPPING	3
 	unsigned long		state;
 	int			ub_number;
 
@@ -186,6 +188,8 @@ struct ublk_device {
 
 	unsigned int		nr_queues_ready;
 	unsigned int		nr_privileged_daemon;
+	/* the open /dev/ublkcN, protected by ->lock */
+	struct file		*ch_file;
 
 	struct work_struct	quiesce_work;
 	struct work_struct	stop_work;
@@ -1394,6 +1398,9 @@ static int ublk_ch_open(struct inode *inode, struct file *filp)
 	if (test_and_set_bit(UB_STATE_OPEN, &ub->state))
 		return -EBUSY;
 	filp->private_data = ub;
+	spin_lock(&ub->lock);
+	ub->ch_file = filp;
+	spin_unlock(&ub->lock);
 	return 0;
 }
 
@@ -1401,6 +1408,12 @@ static int ublk_ch_release(struct inode *inode, struct file *filp)
 {
 	struct ublk_device *ub = filp->private_data;
 
+	spin_lock(&ub->lock);
+	ub->ch_file = NULL;
+	/* let a new server map the command buffer */
+	ub->mm = NULL;
+	spin_unlock(&ub->lock);
+	clear_bit(UB_STATE_STOPPING, &ub->state);
 	clear_bit(UB_STATE_OPEN, &ub->state);
 	return 0;
 }
@@ -1782,10 +1795,33 @@ static struct gendisk *ublk_detach_disk(struct ublk_device *ub)
 	return disk;
 }
 
+static struct file *ublk_get_ch_file(struct ublk_device *ub)
+{
+	struct file *file;
+
+	spin_lock(&ub->lock);
+	file = ub->ch_file;
+	if (file && !atomic_long_inc_not_zero(&file->f_count))
+		file = NULL;
+	spin_unlock(&ub->lock);
+	return file;
+}
+
 static void ublk_stop_dev(struct ublk_device *ub)
 {
 	struct gendisk *disk;
+	struct file *file;
+	int i;
 
+	/*
+	 * FETCH and START_DEV take ub->mutex. If a server has /dev/ublkcN
+	 * open, set STOPPING, which turns it away, and hold a reference on
+	 * the file: the server's release, which clears STOPPING and lets a
+	 * new server attach, can't run before we drop it.
+	 * So the cancel can run after the unlock and only meets this server's
+	 * commands; it has to: io_uring_cmd_done() may take uring_lock, under
+	 * which FETCH takes ub->mutex.
+	 */
 	mutex_lock(&ub->mutex);
 	if (ub->dev_info.state == UBLK_S_DEV_DEAD)
 		goto unlock;
@@ -1798,9 +1834,30 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	disk = ublk_detach_disk(ub);
 	put_disk(disk);
  unlock:
-	mutex_unlock(&ub->mutex);
 	cancel_work_sync(&ub->partition_scan_work);
+	file = ublk_get_ch_file(ub);
+	if (file) {
+		set_bit(UB_STATE_STOPPING, &ub->state);
+		/* for wake_up_var() below, see wake_up_bit() */
+		smp_mb__after_atomic();
+		/* the release doesn't reset a fetched queue: no START_DEV */
+		for (i = 0; i < ub->dev_info.nr_hw_queues; i++) {
+			struct ublk_queue *ubq = ublk_get_queue(ub, i);
+
+			if (ubq->nr_io_ready)
+				ublk_mark_queue_canceling(ubq);
+		}
+	}
+	mutex_unlock(&ub->mutex);
+
+	/* no server: nothing to cancel */
+	if (!file)
+		return;
+
+	/* wake a START_DEV waiting for the device to get ready */
+	wake_up_var(&ub->nr_queues_ready);
 	ublk_cancel_dev(ub);
+	__fput_sync(file);
 }
 
 /* device can only be started after all IOs are ready */
@@ -1902,6 +1959,11 @@ static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
 	 * FETCH, so it is fine even for IO_URING_F_NONBLOCK.
 	 */
 	mutex_lock(&ub->mutex);
+	if (test_bit(UB_STATE_STOPPING, &ub->state)) {
+		ret = UBLK_IO_RES_ABORT;
+		goto out;
+	}
+
 	/* UBLK_IO_FETCH_REQ is only allowed before queue is setup */
 	if (ublk_queue_ready(ubq)) {
 		ret = -EBUSY;
@@ -2454,21 +2516,26 @@ static bool ublk_dev_canceling(struct ublk_device *ub)
 	return false;
 }
 
+static bool ublk_dev_ready_or_stopping(const struct ublk_device *ub)
+{
+	return ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state);
+}
+
 /*
- * Wait until all queues have fetched their I/O commands, and return with
- * ub->mutex held and readiness guaranteed. Ready may regress between
- * wakeup and mutex_lock() (START_USER_RECOVERY), so re-check it under the
- * mutex and wait again.
+ * Wait until all queues have fetched their I/O commands, or STOP_DEV set
+ * UB_STATE_STOPPING, and return with ub->mutex held. Ready may regress
+ * between wakeup and mutex_lock() (START_USER_RECOVERY), so re-check it
+ * under the mutex and wait again.
  */
 static int ublk_wait_dev_ready_and_lock(struct ublk_device *ub)
 {
 	while (true) {
 		if (wait_var_event_interruptible(&ub->nr_queues_ready,
-						 ublk_dev_ready(ub)))
+						 ublk_dev_ready_or_stopping(ub)))
 			return -EINTR;
 
 		mutex_lock(&ub->mutex);
-		if (ublk_dev_ready(ub))
+		if (ublk_dev_ready_or_stopping(ub))
 			return 0;
 		mutex_unlock(&ub->mutex);
 	}
@@ -2539,6 +2606,11 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 		ret = -EEXIST;
 		goto out_unlock;
 	}
+	/* the release may clear STOPPING at any time, so check ready too */
+	if (!ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 
 	disk = blk_mq_alloc_disk(&ub->tag_set, &lim, NULL);
 	if (IS_ERR(disk)) {
-- 
2.56.1

