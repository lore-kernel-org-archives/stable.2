Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789199;
	b=ErSvQ9txb2/fa6mpcfkyW3SiPoNTU0rNSQ3oemXvn/MFixVoOt0queB0EGaT8+H6kig9
	 glOqKFscs7LcoBmgXRjCPxYPIGzA/P3EeCZVC+rxgt7aDQ+pOblaJyX/SgGpg0NjZWjru
	 83UNkP9BmkQSVlK/K3eS4BEWhSfqZ6WDqEKHcfB/IJ9cmWh1JUlQnwCyc5EVFOuSah5Xw
	 E8tJC5s/yfnH8pw/JM2hTwEuMWqX7fF5+jqXlCnRSgS+v9FqtcR3hkAcJIIG2OyoY2k1u
	 mFn/SH8EnXysndHU5NRq801pQ91q9Y+POeDp0NtF0rm544y/cvRLUOujeJwwSmydRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=avgtmYI7GRlE36Yd9B8i3eIqhAky4bwbqx4GelosJfU=;
	b=dW8ZJ6+8h3ZaogbjA5ADiW6FnZiDL2NGE3mFX+CDXR5ebMPB7sU2wvfZNGKPM6dhczTZ
	 Q4YafvL3UyqASr5jfchIKS4uQL706bZ5oVk7IM7EwXETQxwrT70o9xo55K7gCe8kwypTu
	 bFgKA/v8/kJ+Op3K9VpQxaBw9pMeuJ8L3CL25ZsQKFNhE2XOxMV/P1eBht6JBMOoTJFuX
	 EbusE8Z0Nxp2dhXrt+P82wqWnjPhie2L3LAxYImKZjX7TAcvfmIz2YMEeuJxngM9tAGhp
	 IW79pvkU9kpZ9msTSNrE6MkZmDMLgR5T0zAANTtKSnhmRnZ64AkxvfA6jkvT5EPDT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl6luhyT;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BF5606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 07:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BF5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl6luhyT
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16115012eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 23:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789198; x=1799393998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avgtmYI7GRlE36Yd9B8i3eIqhAky4bwbqx4GelosJfU=;
        b=Xl6luhyTR7Rg5N68DXdU/zwh0dE3nVkRbfoPxh3S9Harmifx6RmyxSVj5I+nX0UXtt
         swJTSe6pImz/Vh4VylwOvoRVUXQ2vOvz7Xz5XupD0+GL8LF+on2O0dxO8HWt4tLN8A1B
         jyMygxE42JHwnYrRPMyKnOcRAX+ktJOWpDHhn2JYo0j2NK2ihPD7cn6po5qBZzbV63Y3
         jyiJkFzhGcUGH1dhWY3xLnxj5Cbhham5wE3VKcsAVMchDAX8o2mMjr+y726NbyIp8SBL
         1k5tw8y5tTmIrR6DIK6mMQ8QPscmYdfvBCimPbpMAtKZSXpuhyB12BY3pe8ycChIFT2g
         dwGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789198; x=1799393998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=avgtmYI7GRlE36Yd9B8i3eIqhAky4bwbqx4GelosJfU=;
        b=ygZyy4pLhDhouJue9pQXKGaelXbbMlZfpqvB7Xo9P9GyJEM2rKtBI80G9WgcuO0pTS
         nPlnswKyFVDtMnHNY2pCgZtc3NMfzeqGkhYYBQt+agWOLtFxN9PVvg5mR7ExvdZ0S73e
         +2i3HGDz8iRXmIO7QeIFLtcZu0CpB6AFMPFHjepPWgQQS2HpsCQkkKeV3uSoiEp66xNM
         PWohZPkCFrIHUNjV20y61bhJwspNnwhLSVhfusRtVwyMlaT1vR7j/o+GmlhKQLciSnWi
         yKN0bqBvIaC17BwnP9wKmXD94IoTxjtbcAX/OLa6NV6qep/uo73Mv+i4GwXIS/Qjh+n5
         LxCw==
X-Forwarded-Encrypted: i=1; AL+hErF12ro+GQAYC2T+8ZJxCkO5ZUrXqOa+xTOUTuPKfGojyHAAT+C085R26OOUdH1n6StR1qk3suI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVDkfQFOgbilk5hZKrLiNP82t8sz7cfK8qbUvRtanL7Ilco/+c
	qWtVXROkfA52PvPtEWAId/wckyjix8VpJHEkPLX+eyhIxWK+ptCdVWDg
X-Gm-Gg: AZFdTZcsoeb+WvvwLzDdKsil20KNpdSwwZev15rJ1OSCmh0ZtCqILh1tuc3nnzdHry8
	j1WeddxmKDCVIOJkaVS7jDYu/CGsR54WtoSCm3BUlrdxNdvPOSAi1q3E3Lmnql+fzbW53xBL4Ny
	ip7THClPq4z/zWXOPkYdDJna69W+X6HSWT9XfV+qqkrv121tJzmtrSI17DgspM59AkkOygG3zYI
	rSkFIWwpxaAGPOuWS8leLLommrzr3OYp0xTUr3eASSfkS33/HOeoQnLsAhuUbDWXgP1dtlv6918
	FGuiPfzxO+fNSkCAjDOjyD3KSAoKQJUX4ujk38rANwkmznZACYeWLZg8xscGK8CWjf2twjt3dc8
	zDPTnksBrJ6ChPiQ/p/l9spEt5uuPgWijxdFjarzrUQIkIoQbcEoFYWa7LEmhiKq0bO8+w09NV5
	RCweyCXRaUGGoUl5/iQ2Wv9jb86XcVBG8t1J8dUzcDXgYm6v0IjkN5o/LwaJqggUGjRd5KQP59N
	+CZobz2qFwbTb2Smnzeq/uk44cRgS6TpaPgi11E+60WOvekStVDD2MtYRmXCargHtzgOREgeG+e
	04TKbbYcStImGbM8mvpxLM2ie0V0xpEOJx0=
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr43199361eec.27.1798789198214;
        Thu, 31 Dec 2026 23:39:58 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm59967420eec.18.2026.12.31.23.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:39:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 2/2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Fri,  1 Jan 2027 15:39:43 +0800
Message-ID: <20270101073943.3638705-3-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101073943.3638705-1-0xbeac@gmail.com>
References: <20270101073943.3638705-1-0xbeac@gmail.com>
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
Changes in v5:
- No code changes (kept -ENODEV per discussion on v4).

Changes in v4:
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state(), now that patch 1/2 serializes pollfunc
  attach and detach under trig->pool_lock.
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info.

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

v4: https://lore.kernel.org/r/20261230062749.1388607-1-0xbeac@gmail.com
v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Related hrtimer trigger UAF report:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the initial patch; the final code and this
changelog were reviewed and edited by me.

Notes:
  Compile-tested with GCC (`make W=1`) and Clang (`CC=clang W=1`) on
  `drivers/iio/industrialio-trigger.o` and
  `drivers/iio/trigger/iio-trig-loop.o` (0 warnings). Verified 10/10
  iterations of the configfs mkdir/bind/enable/rmdir/disable/re-enable
  sequence plus concurrent two-consumer shared-trigger attach/detach
  stress loops in an x86_64 KASAN + PROVE_LOCKING QEMU guest with 0
  KASAN/lockdep/BUG/WARNING diagnostics.

 drivers/iio/trigger/iio-trig-loop.c | 40 ++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
index e6bea96cc565..fabd6ded8f58 100644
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
@@ -66,18 +74,26 @@ static int iio_loop_thread(void *data)
 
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
@@ -124,6 +140,18 @@ err_free_trig_info:
 static int iio_trig_loop_remove(struct iio_sw_trigger *swt)
 {
 	iio_trigger_unregister(swt->trigger);
+
+	scoped_guard(mutex, &iio_loop_lock) {
+		struct iio_loop_info *trig_info =
+			iio_trigger_get_drvdata(swt->trigger);
+
+		if (trig_info->task) {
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
