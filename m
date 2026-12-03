Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326331;
	b=OGqOkDWWUKnCqtiI4PY0ohN1ctzsKnxr4brzwKyNp0QeWlVEnyW3lU7/2+loGYj4sadr
	 u00LYIpxmSOC9I/+CQOhRkaswkcGp+AS/+P7wjSZBG1t1U+HWeePFiZlj4xNz5+MoJ53v
	 PlHsnqduTlYlS3l1N8x3I+x1A8wvAbI9nInCkrRbwNkbDv9Xbm4yBfkfAQrZjDDW21iN8
	 nT4+J8jNY8aiC6CtLq556YsEZm7rzUURJyhWoQnnvo+ZJ283fQICz9+96mkkKi3puXBb1
	 E4NuvKqkg/jkYLKXVIqGKs3BHgdUXrNRqeso7QGk2PyGALPZruR3uOSxwdWckVnKT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9f+y7aMTyZ6OFzyB9HxD6e83R2XEUFsUTO1dD+oUbdQ=;
	b=gdzUH6bLXTIlu4CHdlF6c+cM0rWYbWZydxCHhrfSVXLCt73czniLr7ARLFQ27o7hcJWR
	 3bCdbOnsfI+QjlxpFZZeKuvEgzRTZtgy/In76nL79gbP2R1T0b1QuLdIQU8NA2NZAr7K8
	 oB0zwlSn4tQwKiQQnu9H6r+B2DbygODkM+MqWMIaPDhSTz/VErxTrHcJD3eQRlEgPOV8j
	 7xgMGkS0q0SWSNbuxNWvO+LFr/803Ye927a4gkN8NDA1sr5C3CPU80cfq9xPn867rogbW
	 +f/cYDHzWrS0JOBMd3OH5a2NnmxtBWgedca37wRV7ooIVmf7MQtKZKTzvlUDlJsp1fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izIGZWrD;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B67A606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B67A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izIGZWrD
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce103a1cf0eso143228a12.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326329; x=1796931129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9f+y7aMTyZ6OFzyB9HxD6e83R2XEUFsUTO1dD+oUbdQ=;
        b=izIGZWrD6uI9vDT9bCoxrOYyRk+RdhON9/bd4ydEQekuDe1UM3rdFSmsrJs9ylFEif
         /3yI1yJwhrNYiSEI3gJnbk/DFx+Te4+1fgmVmalsxPyAmVAaxAIF7+ee+uvlU/v65WVB
         WYdpC6YITgiW13NQvKuOzRhsWHC2mUg0U4GNg7W4uLc/zjZ+bmrRYbLF/PkkhR6zMdxh
         ON66yEoEgWPPXzQgtstlcXxM9hSVJP8oXB1e9ZsrNBcd9I2SitR/iql2qJnJHX0WYIY5
         z2ov4zqHrgnPIFp375/Q+h9oaueGobnAvajdiXjcaqEtGT5/pWbl27sfssHBj+d1B+Mi
         6foQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326329; x=1796931129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f+y7aMTyZ6OFzyB9HxD6e83R2XEUFsUTO1dD+oUbdQ=;
        b=ZScqLGc+C0lI1gHXJ1KfdzC0MXPQvUwwKw24Q7ISn/q6eJMKKMZ7u7hWoOzO7Cim3Z
         Cxp3p12uvGl75yVXRS1KkCZnLzUJRkpn2WjFZB6YACFpZkXH+FVyIdWkPtLvWfY5cX1u
         yMik7DKWuqBcwY38pTT1YAyj785diBtsUR4yIFMO3sq/osz6d9lOP+Q5M5ae8Zb22rZ0
         HFvVQdnjLsLP3uHdzHULkqsVg4AUcy2/bvWUEBgA0Vu92xwul9zXKWaWukS7lbXon95w
         FYQWMH+0/f3OMSF3c6EBtsIWltp1IISgqooGWIW6DlsBiFxLrrE1Y+O5ZxDcUR2G92Ic
         nLYg==
X-Forwarded-Encrypted: i=1; AL+hErFtfLhtW9FUKuc5MUoaHksN6Vlb8INwy6sdhb43apMDnIuwLOb2CLzAmzw4KocrCJNecFHxaNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AohLHLSoGmEeAscbbowKeLUQo8c8aSPxHFSLeRwBN39RGEFfI
	i0ZuL+yDx8joCwHNZKXzt9py/0mC2ANjEqnKiwua91PxrYTATz6QrmIQ
X-Gm-Gg: AZFdTZcbkVLxye10ua+kIEGQ8ZssVwlg53T0tt6B5CMCTe8H+ORNyLg9XDv5M8tLMVl
	SMngzyUOXVpNZxsdR4VK9hd03HL9AAG5pciQPxaIUlKtW24zSBpto1/+pYXoJiw47aQWXdjZ+Qf
	HLdRRRVV3z3IgNVRjyGqB/5lOOc7fy4+Z21EQ20+J/Zp+1X9miluNSeLTSh1Da1xX4pwInDDmyC
	5KIe9nqkCWDFJq1tRzRnQa6ftcudw51Kgqqtcc+DV+ptRtki/7HmtwB9wlg/W45EosW0SRO2fHz
	DurVZApe+Pt792FDCdXmpYhIogXhUUJ/aZUk5MzJv6GswtibNMSBoGQz6HQ2yLnVc/0Eh6jmA9j
	NR4F+sMmpCdKs64o9bVl6UEphwsoY8Me8wORb6yIAIAvYkIxRZYc8zMW/mLW4dQE6y7jUW90fMn
	CKxVFfshF4uHyg92NK7kQ+vNbBCh+ygOxMn7hK5TApwbGX4T79xe+VMr46JSys8ckxtCqK5cI3c
	NaI6aVpuVw7IjH+5oUX7dWRpQEvJihPmcdauJzI6VLetSkSr03rvRB7BqpLBjG02KYPaNCsGp1i
	dTiQyGpIzHqeB7QesQdW0YTcszU9aLFGKQ6fHzsC1c6P
X-Received: by 2002:a17:90b:388c:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b41c557600mr45733827a91.0.1796326329499;
        Thu, 03 Dec 2026 11:32:09 -0800 (PST)
Received: from dell (ai097146.d.east.v6connect.net. [138.64.97.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc55a47sm182189a91.13.2026.12.03.11.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:32:09 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Fri,  4 Dec 2026 03:32:02 +0800
Message-ID: <20261203193202.550807-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Removing a loop trigger via configfs frees struct iio_loop_info in
iio_loop_release() while the trigger is still referenced by an IIO
device, and leaves any running loop kthread behind. Later disabling or
re-enabling the buffer calls iio_loop_trigger_set_state(), dereferencing
the freed iio_loop_info via iio_trigger_get_drvdata():

  BUG: KASAN: slab-use-after-free in iio_loop_trigger_set_state
  Call Trace:
   iio_loop_trigger_set_state
   iio_trigger_detach_poll_func
   iio_disable_buffers
   __iio_update_buffers
   enable_store

Serialize iio_loop_trigger_set_state() and iio_trig_loop_remove() with
a mutex. In iio_trig_loop_remove(), stop any running kthread and clear
the trigger's drvdata to NULL before calling iio_trigger_free(). In
iio_loop_trigger_set_state(), return 0 on disable or -ENODEV on enable
when drvdata is NULL, and avoid storing an ERR_PTR() in loop_trig->task
if kthread_run() fails.

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the initial patch; the final code and this
changelog were reviewed and edited by me.

Fixes: bc2e1126eccb ("iio:trigger: Experimental kthread tight loop trigger (thread only)")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Rewrite the commit message to be concise (also document the existing
  ERR_PTR() handling in iio_loop_trigger_set_state(); no code changes).
- Trim the KASAN backtrace per Documentation/process/submitting-patches.rst
  (drop hex offsets, addresses, PIDs, and redundant alloc/free traces).

v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Base: mainline 666539eecdf4 ("Merge tag 'assoc-array-fixes-v2'") with
commit 8fb20cdf9c86 ("iio: trigger: free hrtimer and loop triggers on
configfs release") applied.

Related hrtimer trigger UAF report:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

 drivers/iio/trigger/iio-trig-loop.c | 43 +++++++++++++++++++++++++----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
index e6bea96cc56..661901ac95e 100644
--- a/drivers/iio/trigger/iio-trig-loop.c
+++ b/drivers/iio/trigger/iio-trig-loop.c
@@ -18,8 +18,10 @@
  * element kfifo buffer.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/irq_work.h>
@@ -35,6 +37,12 @@ struct iio_loop_info {
 	struct task_struct *task;
 };
 
+/*
+ * Serializes set_trigger_state() and remove(): iio_loop_info may be freed on
+ * configfs release while a consumer still holds a reference to iio_trigger.
+ */
+static DEFINE_MUTEX(iio_loop_lock);
+
 static void iio_loop_release(struct config_item *item)
 {
 	struct iio_sw_trigger *swt = to_iio_sw_trigger(item);
@@ -66,18 +74,29 @@ static int iio_loop_thread(void *data)
 
 static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
 {
-	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
+	struct iio_loop_info *loop_trig;
+	struct task_struct *task;
+
+	guard(mutex)(&iio_loop_lock);
+
+	loop_trig = iio_trigger_get_drvdata(trig);
+	if (!loop_trig)
+		return state ? -ENODEV : 0;
 
 	if (state) {
-		loop_trig->task = kthread_run(iio_loop_thread,
-					      trig, trig->name);
-		if (IS_ERR(loop_trig->task)) {
+		if (loop_trig->task)
+			return -EBUSY;
+
+		task = kthread_run(iio_loop_thread, trig, trig->name);
+		if (IS_ERR(task)) {
 			dev_err(&trig->dev,
 				"failed to create trigger loop thread\n");
-			return PTR_ERR(loop_trig->task);
+			return PTR_ERR(task);
 		}
-	} else {
+		loop_trig->task = task;
+	} else if (loop_trig->task) {
 		kthread_stop(loop_trig->task);
+		loop_trig->task = NULL;
 	}
 
 	return 0;
@@ -123,7 +142,19 @@ static struct iio_sw_trigger *iio_trig_loop_probe(const char *name)
 
 static int iio_trig_loop_remove(struct iio_sw_trigger *swt)
 {
+	struct iio_loop_info *trig_info;
+
 	iio_trigger_unregister(swt->trigger);
+
+	scoped_guard(mutex, &iio_loop_lock) {
+		trig_info = iio_trigger_get_drvdata(swt->trigger);
+		if (trig_info && trig_info->task) {
+			kthread_stop(trig_info->task);
+			trig_info->task = NULL;
+		}
+		iio_trigger_set_drvdata(swt->trigger, NULL);
+	}
+
 	iio_trigger_free(swt->trigger);
 
 	return 0;
-- 
2.53.0

