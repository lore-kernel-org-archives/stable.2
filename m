Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372609;
	b=jhs1iGznDBrJ3+o62RwJ4c9/Yje7ABLHMOUVrq95vk6GazORV0iALn8VZHlrJb2/xN4i
	 3BJy+8nIFw0QUElLfF73pIUOP3NkqHfVMuqRKrq2ckHa7+6nnrPuYgwxvF25+Etp55HIQ
	 N5XUI6b3TUV47UIyoWTmmA8DfSPLPKRRmbqf4VXoaBixfLmq+BBouirGbCZx1Z4zHd7Fm
	 cUXEFjrVZpa9BqEmtFNg/hpLg31cxjFHus2DOSoesBvVFS7MfyLgEU13+K9NBxkDBo6rN
	 Lio3fr9s1ES39WS6kulusW7+FDeqY/mVFvtexJYXiQ5eJHMd+I+BoNHpXng1H19xH8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t59Fmku3ALcPvwTDqNwQ7sffUAQ0u0Wqf+cKAA+d/oM=;
	b=G/c/eonyY4KDEvdmigSF3JTf3cXes3xH504TwxHq/J/xxEkCCVBKRVVJBPd6mzuR3ep7
	 ruBrRqZGzsVQxhA1oo5cUOn1Kjc3H6PwCgKxlYzTgbU8j2yjWhISdcXLz4+slsEPaqLWT
	 +6hWwHm9Q3TMASz7MWcY8f5CbcqU1JCfUnYJ7LQr0LygsJkOXMuVTZ1M7aoAKi0z+1HQA
	 2+QyxDSmh38IRknsXU/rxe7Zz6QLIGTT8myLSoN52zDS3tmNK5ZGAWASqrSz+tFE1e/0a
	 ohGn4jkJV4N0m0cOwu2bigZLt6kE8ySguhJT1wg0Ig4GSCHf9OTTELZkLo7wYbM2fAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XX6SSpXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E530606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XX6SSpXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881CD1F01564;
	Tue, 15 Dec 2026 22:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372609;
	bh=t59Fmku3ALcPvwTDqNwQ7sffUAQ0u0Wqf+cKAA+d/oM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XX6SSpXphrZe44Rj9pAvUjjM3QVrdKqOz+CtbWeLsumFv6tnKdjSGM+imPKsSl/zi
	 cCwKWWUtY9IAFQdiPuiPFZdrodmSpI0FkeJYAtmQcsxHLmoaN9No25dmAgtbKZwrVb
	 +L9+yeEY3o7l0Uuc3yocetyJvS4KTxFkPBMAHTtw0wlXg+f7JD6EO1nQJC2psRYYOh
	 TVWMc1+B2YuFgy2KOQRA1B6gEsVXmKZWeUYN4kzSQSt3tzaqOcr2MzuOB1P79kxXvj
	 qZkib61Sz5oqTlmadjAArGzzLpWZMfopmAzatd6MvOFE5Tu6DXobgmTTAk82wQz2wz
	 ka0cswbh3L8oA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gpiolib: cdev: don't sleep in the SRCU read section in read()
Date: Tue, 15 Dec 2026 17:10:07 -0500
Message-ID: <20261215220920.3101314-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121501-naturist-voting-01b0@gregkh>
References: <2026121501-naturist-voting-01b0@gregkh>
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

From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

[ Upstream commit a3a1dbaf7460ad69d3c8d01d42832411531bc4d8 ]

linereq_read(), lineevent_read() and lineinfo_watch_read() stay in the
gdev->srcu read section while they sleep waiting for an event, so
gpiochip_remove() blocks in synchronize_srcu() until an event arrives
or the reader is signalled. The device lock is held meanwhile, which
also blocks device_shutdown():

  task:init state:D stack:0 pid:1 tgid:1 ppid:0
  Call Trace:
   __synchronize_srcu
   gpiochip_remove
   devres_release_all
   device_release_driver_internal
   platform_device_unregister
   gpio_sim_device_deactivate

Check the chip in a scoped SRCU section only; nothing after the check
dereferences it. End the wait once the chip is gone, and return -ENODEV
if there is no event to report.

Reproduced with gpio-sim: setting "live" to 0 hangs while a reader is
blocked in read() on a line request; with this change, the write
returns at once and read() fails with -ENODEV.

Fixes: bdbbae241a04 ("gpiolib: protect the GPIO device against being dropped while in use by user-space")
Cc: stable@vger.kernel.org
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Link: https://patch.msgid.link/20261124-gpiolib-chip-removal-v8-4-aambrozewicz@nvidia.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adapted the upstream SRCU guards to the existing call_read_locked() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib-cdev.c | 42 +++++++++++++++++++++----------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 7d0af1b073d1b..f2b597969e6c6 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -94,13 +94,13 @@ static ssize_t call_read_locked(struct file *file, char __user *buf,
 				size_t count, loff_t *f_ps,
 				struct gpio_device *gdev, read_fn func)
 {
-	ssize_t ret;
-
-	down_read(&gdev->sem);
-	ret = func(file, buf, count, f_ps);
-	up_read(&gdev->sem);
+	/* Holding SRCU while waiting for events would stall gpiochip_remove(). */
+	scoped_guard(srcu, &gdev->srcu) {
+		if (!READ_ONCE(gdev->chip))
+			return -ENODEV;
+	}
 
-	return ret;
+	return func(file, buf, count, f_ps);
 }
 
 /*
@@ -1704,9 +1704,6 @@ static ssize_t linereq_read_unlocked(struct file *file, char __user *buf,
 	ssize_t bytes_read = 0;
 	int ret;
 
-	if (!lr->gdev->chip)
-		return -ENODEV;
-
 	if (count < sizeof(le))
 		return -EINVAL;
 
@@ -1724,11 +1721,16 @@ static ssize_t linereq_read_unlocked(struct file *file, char __user *buf,
 			}
 
 			ret = wait_event_interruptible_locked(lr->wait,
-					!kfifo_is_empty(&lr->events));
+					!kfifo_is_empty(&lr->events) ||
+					!READ_ONCE(lr->gdev->chip));
 			if (ret) {
 				spin_unlock(&lr->wait.lock);
 				return ret;
 			}
+			if (kfifo_is_empty(&lr->events)) {
+				spin_unlock(&lr->wait.lock);
+				return -ENODEV;
+			}
 		}
 
 		ret = kfifo_out(&lr->events, &le, 1);
@@ -2062,9 +2064,6 @@ static ssize_t lineevent_read_unlocked(struct file *file, char __user *buf,
 	ssize_t ge_size;
 	int ret;
 
-	if (!le->gdev->chip)
-		return -ENODEV;
-
 	/*
 	 * When compatible system call is being used the struct gpioevent_data,
 	 * in case of at least ia32, has different size due to the alignment
@@ -2095,11 +2094,16 @@ static ssize_t lineevent_read_unlocked(struct file *file, char __user *buf,
 			}
 
 			ret = wait_event_interruptible_locked(le->wait,
-					!kfifo_is_empty(&le->events));
+					!kfifo_is_empty(&le->events) ||
+					!READ_ONCE(le->gdev->chip));
 			if (ret) {
 				spin_unlock(&le->wait.lock);
 				return ret;
 			}
+			if (kfifo_is_empty(&le->events)) {
+				spin_unlock(&le->wait.lock);
+				return -ENODEV;
+			}
 		}
 
 		ret = kfifo_out(&le->events, &ge, 1);
@@ -2809,9 +2813,6 @@ static ssize_t lineinfo_watch_read_unlocked(struct file *file, char __user *buf,
 	int ret;
 	size_t event_size;
 
-	if (!cdev->gdev->chip)
-		return -ENODEV;
-
 #ifndef CONFIG_GPIO_CDEV_V1
 	event_size = sizeof(struct gpio_v2_line_info_changed);
 	if (count < event_size)
@@ -2832,11 +2833,16 @@ static ssize_t lineinfo_watch_read_unlocked(struct file *file, char __user *buf,
 			}
 
 			ret = wait_event_interruptible_locked(cdev->wait,
-					!kfifo_is_empty(&cdev->events));
+					!kfifo_is_empty(&cdev->events) ||
+					!READ_ONCE(cdev->gdev->chip));
 			if (ret) {
 				spin_unlock(&cdev->wait.lock);
 				return ret;
 			}
+			if (kfifo_is_empty(&cdev->events)) {
+				spin_unlock(&cdev->wait.lock);
+				return -ENODEV;
+			}
 		}
 #ifdef CONFIG_GPIO_CDEV_V1
 		/* must be after kfifo check so watch_abi_version is set */
-- 
2.53.0

