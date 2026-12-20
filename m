Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762038;
	b=mTao27CmD+fbanp59WMVJsMk/F36naE0MO1rLhCNdsT3YjNeSgdedGK6GL68yu4u8yiT
	 Pih5LfZT81lNw/YDqvHG5aNIaqhTmXUmFkc9aFqAJY7TMGj0Gm90dtJ94x5WSz0pWWrYm
	 cnoHSGIEpLH9HimkfIB1NovpEX5kwY6Hy94e825h9oxDUkFerxueCb3Y6rdLl2cVxWamK
	 paKZmkUe5Xa+mU1iqWtkaXpTbsHd9/p+H2MfuQUpiuPaaCXe01PKjlD2kpicg3IKWuI8A
	 srn1n5boj//Nk0702tsXRmXO77pphWJTYTpYBFYdqrnyQfVMWVsU9AsqdX9JQKglpvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762038;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=xNY9+EOpnf/0QOM5fMyZg7ews7yunMoEqw9+yW/+FTM=;
	b=cS987ZeFnV8YE6jteJhTTuUrWoYfU5nSWd0dUgYIGFD+QpO2enXN0lQaNwfmJQfG+/Sy
	 3cEovyzrq5BOw8t6ws34A5bVWk7JzUntVdlQggHLozdyxywOV77JEUQeKbQsRMnIgGC2g
	 KWsl/Km5FW0o/V4LddGMFVaSW6sq9bwtLP5wr5Cpmbk1icV9d1oG4MUeb9SFjY/oruFHA
	 tH9eqnM6rmQBU3sJXwigCFsIHxffnoTJiVtZX57QiK/XHqNtxx4WBnuKD1NVKKbggJprb
	 DM+ct3j6KcikGZPLb9N2vjmC6TOViYdvXECbNQFaxTavCP8FhcGb3kRTx02x71ggWPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=HmqdOWHo;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7C9606A31A;
	Sun, 20 Dec 2026 10:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=HmqdOWHo
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190da142;
	Sun, 20 Dec 2026 18:20:25 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org,
	Xiaohan Li <xiaohan-li@foxmail.com>
Subject: [PATCH] media: radio-cadet: Use delayed_work for RDS FIFO polling
Date: Sun, 20 Dec 2026 19:20:19 +0900
Message-Id: <20261220102019.4079248-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa292f7882f03a1kunm1c7b806bab68b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZShkYVk5JTElOQ0tMGkhNHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=HmqdOWHoYaSM9UAhBvU98I/LDxIR7FsZVji+QlhHy7Bh+L3ko3hrTqOzDZo3MlmmjRaO7hrmFhEZ5yDASG5p8+5bcdX4MqH0XwkO9Bp0im9GRbBrYVe+anHDumPbJL7mdYey5fcI4usl2hUKRYBC6QtFbw2yDq/aJ9mYoIYa62g=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=xNY9+EOpnf/0QOM5fMyZg7ews7yunMoEqw9+yW/+FTM=;
	h=date:mime-version:subject:message-id:from;

cadet_handler() runs in softirq timer context and calls
mutex_trylock(&dev->lock) as well as cadet_has_rds_data(), which
unconditionally acquires the sleeping mutex dev->lock. Calling mutex
operations in softirq context is invalid and triggers a
sleeping-in-atomic bug. In addition, cadet_release() holds dev->lock
while calling timer_delete_sync(&dev->readtimer), which can deadlock
against cadet_handler() waiting on dev->lock in cadet_has_rds_data().

Since cadet_handler() performs slow 50 ms ISA port polling, convert
readtimer from struct timer_list to struct delayed_work so it runs in
process context. Check whether RDS data is available while already
holding dev->lock in cadet_handler() instead of calling
cadet_has_rds_data(), and clear dev->rdsstat before calling
cancel_delayed_work_sync() in cadet_release() so the handler neither
blocks on dev->lock nor re-queues itself during teardown.

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no ADS Cadet ISA hardware
was available). An LLM assisted with this patch.

Compile-tested only (x86_64 COMPILE_TEST W=1 builds of
drivers/media/radio/radio-cadet.o with GCC 15.2.0, zero
warnings).

Fixes: ce0ede2c0620 ("[media] radio-cadet: avoid interruptible_sleep_on race")
Cc: stable@vger.kernel.org
Co-developed-by: Xiaohan Li <xiaohan-li@foxmail.com>
Signed-off-by: Xiaohan Li <xiaohan-li@foxmail.com>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/media/radio/radio-cadet.c | 33 +++++++++++++++++++------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/media/radio/radio-cadet.c b/drivers/media/radio/radio-cadet.c
index 53c1d1061cf47..5e71cfb46e5cc 100644
--- a/drivers/media/radio/radio-cadet.c
+++ b/drivers/media/radio/radio-cadet.c
@@ -39,6 +39,7 @@
 #include <linux/param.h>
 #include <linux/pnp.h>
 #include <linux/sched.h>
+#include <linux/workqueue.h>
 #include <linux/io.h>		/* outb, outb_p			*/
 #include <media/v4l2-device.h>
 #include <media/v4l2-ioctl.h>
@@ -72,7 +73,7 @@ struct cadet {
 	int tunestat;
 	int sigstrength;
 	wait_queue_head_t read_queue;
-	struct timer_list readtimer;
+	struct delayed_work readwork;
 	u8 rdsin, rdsout, rdsstat;
 	unsigned char rdsbuf[RDS_BUFFER];
 	struct mutex lock;
@@ -282,12 +283,17 @@ static bool cadet_has_rds_data(struct cadet *dev)
 }
 
 
-static void cadet_handler(struct timer_list *t)
+static void cadet_handler(struct work_struct *work)
 {
-	struct cadet *dev = timer_container_of(dev, t, readtimer);
+	struct cadet *dev = container_of(work, struct cadet, readwork.work);
+	bool ready = false;
 
 	/* Service the RDS fifo */
 	if (mutex_trylock(&dev->lock)) {
+		if (!dev->rdsstat) {
+			mutex_unlock(&dev->lock);
+			return;
+		}
 		outb(0x3, dev->io);       /* Select RDS Decoder Control */
 		if ((inb(dev->io + 1) & 0x20) != 0)
 			pr_err("cadet: RDS fifo overflow\n");
@@ -298,29 +304,28 @@ static void cadet_handler(struct timer_list *t)
 			if (dev->rdsin + 1 != dev->rdsout)
 				dev->rdsin++;
 		}
+		ready = dev->rdsin != dev->rdsout;
 		mutex_unlock(&dev->lock);
 	}
 
 	/*
 	 * Service pending read
 	 */
-	if (cadet_has_rds_data(dev))
+	if (ready)
 		wake_up_interruptible(&dev->read_queue);
 
 	/*
 	 * Clean up and exit
 	 */
-	dev->readtimer.expires = jiffies + msecs_to_jiffies(50);
-	add_timer(&dev->readtimer);
+	if (READ_ONCE(dev->rdsstat))
+		schedule_delayed_work(&dev->readwork, msecs_to_jiffies(50));
 }
 
 static void cadet_start_rds(struct cadet *dev)
 {
-	dev->rdsstat = 1;
+	WRITE_ONCE(dev->rdsstat, 1);
 	outb(0x80, dev->io);        /* Select RDS fifo */
-	timer_setup(&dev->readtimer, cadet_handler, 0);
-	dev->readtimer.expires = jiffies + msecs_to_jiffies(50);
-	add_timer(&dev->readtimer);
+	schedule_delayed_work(&dev->readwork, msecs_to_jiffies(50));
 }
 
 static ssize_t cadet_read(struct file *file, char __user *data, size_t count, loff_t *ppos)
@@ -471,8 +476,8 @@ static int cadet_release(struct file *file)
 
 	mutex_lock(&dev->lock);
 	if (v4l2_fh_is_singular_file(file) && dev->rdsstat) {
-		timer_delete_sync(&dev->readtimer);
-		dev->rdsstat = 0;
+		WRITE_ONCE(dev->rdsstat, 0);
+		cancel_delayed_work_sync(&dev->readwork);
 	}
 	v4l2_fh_release(file);
 	mutex_unlock(&dev->lock);
@@ -486,7 +491,8 @@ static __poll_t cadet_poll(struct file *file, struct poll_table_struct *wait)
 	__poll_t res = v4l2_ctrl_poll(file, wait);
 
 	poll_wait(file, &dev->read_queue, wait);
-	if (dev->rdsstat == 0 && (req_events & (EPOLLIN | EPOLLRDNORM))) {
+	if (READ_ONCE(dev->rdsstat) == 0 &&
+	    (req_events & (EPOLLIN | EPOLLRDNORM))) {
 		mutex_lock(&dev->lock);
 		if (dev->rdsstat == 0)
 			cadet_start_rds(dev);
@@ -595,6 +601,7 @@ static int __init cadet_init(void)
 
 	strscpy(v4l2_dev->name, "cadet", sizeof(v4l2_dev->name));
 	mutex_init(&dev->lock);
+	INIT_DELAYED_WORK(&dev->readwork, cadet_handler);
 
 	/* If a probe was requested then probe ISAPnP first (safest) */
 	if (io < 0)
-- 
2.34.1

