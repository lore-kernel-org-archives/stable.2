Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537997;
	b=Be0s3r006Gzg0SugdqnvP1+J3bEBFLOAbEuYixPT1KQr+iPsAinhnyknTpVJ1n2Wj4S2
	 dT5cblPpHFCX55mecm0pGBlM2NwXdOfTbzLn/NlO1znMtbY3DHuEMXFNJae4pskbOjax2
	 IVNhACXuwGfZnJP4TMHUiSHYu/dsscfj4XSNJ2O/tCf6D7zfJVgeMV0wECjGJe87dwfAc
	 vnDRnuM5saM9+nawySv6jHGtMmn3TUFBQdj87rLkV+fXWr9hZtQc6z/a1GHWorHgK7tGh
	 8BwLrOrJOTcMC3PYI2HFQJEjgAWdi+IqpfOcQomT03sjeWnmVRXVBLLT6hMGo5nFBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j+SlSPFFmDUngOB+cQeY4AUNUOXNrdu3MzTMXGlpaWo=;
	b=ak6zkujQs6CycpCC6nPqib19mCDIzLc5AGy4/6yp5Dzk4vyfwLA3B3Gf37OJ1ZgemzgQ
	 FtE+Own//HVYRjdMg3AQnHPwJvD6RMNc743prEar2pBIJ2RLD5oiwgRnwL5V0NdhFNqNh
	 m6zkM0Xiot/x0gFljAnKs26AbsMQF8SiOC+nxOVDsfTOHyDlsx5QixrBDi6l3mf+okoiV
	 D1d2HULG4aqSTwkkxQ8X6eInFw5bsjN3ral9PN0T1NcKEMJ+hcazb4xgJxy9eaIBwJ3F9
	 sX8OD1hIDzLDyQ5ep3UPxfyA1dvkGeVx/SaQ1kVYW+LieW8EfnNI2aKJ7w1CfUE2xKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QE/coydH";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A25606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A25606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE/coydH
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2471385a91.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537997; x=1799142797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j+SlSPFFmDUngOB+cQeY4AUNUOXNrdu3MzTMXGlpaWo=;
        b=QE/coydHA7szjrSfUMECufmG850tFV2FutK+9T8NZCm0BCv8XZcT/zqKOC4ya3P/RT
         AYha6WvqkNOtOlyo8j3C996dtw+qQ5E88aYzfclezfDk9imOUjAKv7UW6fImMI2Xwc4e
         Rko2ZXDoEar6mbYt3K0nTHL9c7xFywwxca+om/MmdVSRTHrrcIiZ81CnJzMN+BnAnKQq
         N+4WjX69B5QN8YW1c2d0Km5C4jPlRlMQ7j0o7zlFYIbVh8vwll+0eDVphJel0E0HnUDQ
         32B3PXP7G6Z7o8hikvgwWNgAWiMd0oFuKgPc6xQ6TvO4NoYBY1fNySz7IiCNZnzfbxQ4
         IFlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537997; x=1799142797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+SlSPFFmDUngOB+cQeY4AUNUOXNrdu3MzTMXGlpaWo=;
        b=QqPuweL+cFT1Ox+HpHZMV2lf392NkHDSTKN/6/CZF9nwtIV/SasUzugUSNSxpe788+
         9BhoLjSm8G7xsvhm8grW84FXbOqOUA/Uy7/10hyTVYaIhAX/r0yYtAZQXU/NB57+c/Zs
         RTOxKMvC/mrieI9TdQwzAJfNj8fcPy1bhC9w9D/5yELLCoZxs8LwE06WNZYPpT+8IYeZ
         pKef6XgF3eeg2yjN/T2g+I0bIrVUIxedjjXxhKwXu1Tu9XlosR3OF4Ryzje4Mv8+YyFn
         Qjef558NwCaK3dP11Tc3xrbgyICcVradJUJYF7axR363cBE5515i4nww7Pu5/eabhyQz
         g5Hw==
X-Forwarded-Encrypted: i=1; AL+hErGyNkvFhvowelktxfb+80eevO4adRbQ+h9Dp7vmGwy+OcDR2dG2QEByuDVSkb+92OoTagxLvcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt5hhlQqO2Xqu4HIYDE8EjiqPK4siHTXq4qiw0y4L3ha8tSo46
	ey0WiHzRWC7plb2lLY9CB46ieicDeJqVtcAzj9cMG/a2FdUnXL012/Tv
X-Gm-Gg: AZFdTZdbKN1vkPdQ+yqCxRnlRV4N2iRvfytFz2u8SKpeTYXXzrazXRl4QrZQO2TzoTl
	MqUupKWEOgT85Fv0XQwgnFrBPckW6dMBYiGRxn4u+/9w8qpklqtz4n6asfXLM8EpuM01kfG9NZT
	GOnewEkVnZifhHrsB6AnODjYkgITXh6AJ/GE+b3jbSADIZl9Vi1YtdnsB1LP8GEyGeBdb3dEzGl
	9vsdTNNrEJDgzkcS02lc2HWFgSIt4SlH08CiEbuDSI4GAoAxp083qdOTDrjP9ba5TOsneDY33q5
	CtcPKxcTp0p7pQmjgfNojYGb8ObIzabyyLoMNC+3LOeXubwgKhJ1NmBK9feILdfes5AnkRfqdcx
	k4OHqxWee5mRSPHO6XlFmIpT/ZyhUH6Ji1pJng1jGdPTXp4/h1YDxtOIoaV4cKyBRYk8M/5noFS
	FY8OJA/xCU97aH4aELikecRc+TVdEUhWQcxkSkvkIFLYM4wOPR2c6t7BFrmyJvYxP0mfO7EfmUv
	8Tc6Jq9VPyfPHb6wtYOsgalCu1OzzA5w9zLP5LQjWAZDYaSQNg9A4gGrGbmSmML0E/9bOZjUqHJ
	vRwPBgBDPFI6ocaKsefv/gtA+KJniV7Qo36oAyAb6pts/rN1nJNedDuB216MlJbb
X-Received: by 2002:a17:90b:1847:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bbbbbca703mr17018697a91.61.1798537996682;
        Tue, 29 Dec 2026 01:53:16 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm46581223a91.14.2026.12.29.01.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:16 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: trigger: loop: fix use-after-free on configfs removal
Date: Tue, 29 Dec 2026 17:53:10 +0800
Message-ID: <20261229095310.2922822-1-0xbeac@gmail.com>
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

Fixes: bc2e1126eccb ("iio:trigger: Experimental kthread tight loop trigger (thread only)")
Cc: stable@vger.kernel.org # prereq: 8fb20cdf9c86: iio: trigger: free hrtimer and loop triggers on configfs release
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Fold the NULL checks on loop_trig into the existing if (state) / else
  branches while keeping iio_trigger_get_drvdata(trig) inside
  guard(mutex)(&iio_loop_lock) to avoid a TOCTOU UAF against concurrent
  iio_trig_loop_remove() and iio_loop_release().
- Move the AI-assistance note below the '---' line.
- Annotate Cc: stable with prerequisite commit 8fb20cdf9c86 and rebase
  onto mainline (which now includes 8fb20cdf9c86).

Changes in v2:
- Rewrite the commit message to be concise and document the ERR_PTR()
  handling in iio_loop_trigger_set_state().
- Trim the KASAN backtrace per Documentation/process/submitting-patches.rst.

v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Related hrtimer trigger UAF report:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the initial patch; the final code and this
changelog were reviewed and edited by me.

Notes:
  Compile-tested with `make W=1 drivers/iio/trigger/iio-trig-loop.o`
  (0 warnings). Verified 10/10 iterations of the configfs mkdir/bind/
  enable/rmdir/disable/re-enable sequence in an x86_64 KASAN QEMU guest
  with 0 KASAN/BUG/WARNING diagnostics.

 drivers/iio/trigger/iio-trig-loop.c | 42 ++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
index e6bea96cc565..29f57da59e73 100644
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
@@ -66,18 +74,28 @@ static int iio_loop_thread(void *data)
 
 static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
 {
-	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
+	struct iio_loop_info *loop_trig;
+	struct task_struct *task;
+
+	guard(mutex)(&iio_loop_lock);
 
+	loop_trig = iio_trigger_get_drvdata(trig);
 	if (state) {
-		loop_trig->task = kthread_run(iio_loop_thread,
-					      trig, trig->name);
-		if (IS_ERR(loop_trig->task)) {
+		if (!loop_trig)
+			return -ENODEV;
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
+	} else if (loop_trig && loop_trig->task) {
 		kthread_stop(loop_trig->task);
+		loop_trig->task = NULL;
 	}
 
 	return 0;
@@ -123,7 +141,19 @@ err_free_trig_info:
 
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

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0
