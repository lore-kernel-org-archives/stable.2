Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622989;
	b=ioa8l34F2d/Uh2cG0pXQA2QEzUcwR7JoODl7rdNWfnEZiXVv07+RJd9UZdMfiEOFy3n9
	 QAoAE4k3sbZxqi3J1NvMmtRkXrvbXj/tHWcMOfjPAjnCZhL6F1dVFn2m9M9mtj8vXJWE7
	 BuDUhTxjvimyqs52iGAoITZSWVeg24oDbZKbalhXJB1g3qDl9tRKjBK3fOq3OeyUTtGSa
	 q+nsgRFs1KUDMROgw6Iea6EBYZvG4e8kv1pMLRhmKIeG4L3bfrilhYz3Hd28CfUknvup5
	 AfKNeCLHVHEMNSvEBRDETa6DWd9GeohQrWwzbodQEky+0SWvl5f3nZIZ3jVt3/PSu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XQJa5Wyeb8Vy3LSgkCYVu/B8oHPMTDV52UTYon2Qr9Q=;
	b=XhUhy7cFdN+IEO1obJg8s8G8KId4hindQUC6t1bRgrPJST/OBxm09V8WPowfMtZV+Q6C
	 /dGlIejyBfOl1zD25ey78Esp7IUZWySzg2z5y9Emebvq/yZEYB1S4vP59CoayrIVqe6ZK
	 Y9BHyWbSvtsFb553Takp8qSFNBj6L+c2VsSQX7t+UvoT5jVR2BMzFqxW83hkbPgO3I0AG
	 x1IjOaWT9tq7/ZU1rGYiSIjDpQ7GzW7r+C8rS0KsPXNzabk4YOP2WwwpwYIYHIN0HY+yD
	 EuZueBz2qAmG7MUiTiil97euRZ9prl2jOBztwS6KYcRzsUgtqYCg5kytG2Iw1VYEJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLZNi9Zr;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820CC606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820CC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLZNi9Zr
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3933530a12.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622988; x=1799227788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQJa5Wyeb8Vy3LSgkCYVu/B8oHPMTDV52UTYon2Qr9Q=;
        b=YLZNi9Zr5H1N84jZ2nb5Nldgp1ey/d1oBJWBQvW63fcwyfvGpNJ6y9sgwhwEdy8pPh
         D9ICCWuUTgKYcjYfAAkCK/ncK84gxrEii03I54rBfc0kK24ooyvmSgR+qq5erfkGELaT
         rZImrBCYse0Zg/w2bgCeisBmvvBCxDWDL8hicwqgTP+DZMR6/ZD7HAormVtPgqQJQy+0
         aNfptJPoY67Fio1LJ1eLGxqUjjGQjnYdYOQVdR8Whi0ddQoScSusFddKepUf/7clLhUj
         Ixz0CLrrxMJqA26cLC5NmJNZpLqHeYbEZxv1o0mHR754MnyhiDOHLkJOvz52vw1D7uE6
         gktg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622988; x=1799227788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQJa5Wyeb8Vy3LSgkCYVu/B8oHPMTDV52UTYon2Qr9Q=;
        b=Wvt6aAAvujXvxEED/qKNzJmoTylgsPo3YTNaDXkJY6pFAJEciOeDaAb7xbtDVQElfZ
         V2MTN9U5hPu2738PImGpNLHkdDkXpUZ3TFEB5Fr13vc6HHircT8HVybAdXkw9I9mbmcq
         AETP+Q3+Xs5FMjIph9QpdTcv4i0cLGiuFrvZZAHPIU4w+X98IpAGQOTJxyNnCRZUxJhv
         aYlVNBHQOCl8N9zGsEiidsUIPpk1KiGFYva8IT2RJP2EL6BkhAsJf62EEJkh7EF5a5xF
         TjQxvzsG8JKVe9+qdl8oa92GQV/ERAiy/5r6ajSg4OHpZwHYd/2Sko4i44trY7zorYkC
         CBkQ==
X-Forwarded-Encrypted: i=1; AL+hErE0/WrICQLiZvdzkiCaqivyRT8BgTeijL03GU4YqTk48bC+M+TP71oaFzAx5hZ61nFUusSpbWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOFBaOXRD75Mx7oZNL9YuUaSUz64V5uTijADu/VZafsqdl3UQl
	VZkJR2ozT0RjpWX0KHsAJLdAx7zwQIjmCDed6HLVp+E631HUV5tNLymUnh7j3k9yUkk=
X-Gm-Gg: AZFdTZcw8tHkDVmRLATw9eVrtTPZCdK4VsDPGiiYMXhb6Z21IiXTjf7J9GXk8z9b/c3
	JGStXZU3XkAmQXB9BTD7PH2kDBWtakerQ5685+0A57BzxENJVEJ/SRHjj4Qw6in7/RfB4aYlbIa
	tWgSAUvIQ92OpTmsPtpTQ4e+8aNs9cb7sFm5k64chKppU8H4Frvbl6ar43nrK16gjfF+0dHCuj/
	aGwjSEx6s/KQbXyuots+0bBLt38sq5gOtQ0abk73Lyw8sG2/bVFCeaMmC3k8q0t3JdYMf0Ku42U
	v5nJYI0imGNsUQ9LiLd2Ya9boJt/3B58/wzWpkKPAxvBByuZnOMaETJW4cBUe8kCLnUxyJSz986
	bM8y1XS0jnHZ8L4IEJ++stGS00Je9zgGmZANFAlQug7GLJI6w5tLmzNMMBi4YllLPVP1Xm9XpIb
	1EcttUT2C52cFGWNiLN5OEYHkARhvFsasFzQxwDm8VjtYWXuGsOUTWMArbkfX6EZQpPjMYEexAP
	rKbfAq2wy30aZ4fOWXtWWWlnJxQDZHXo0TvB0RK9YTsVYDaOflhJgEJ4E5YD8Hq53Vyod/fwIyf
	H6j7HaF11L1BGlpXnWMlcYJCU/BatjuQlTg=
X-Received: by 2002:a05:6a20:e212:b0:3fa:c74c:7564 with SMTP id adf61e73a8af0-430dd41b1famr21658785637.44.1798622987752;
        Wed, 30 Dec 2026 01:29:47 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm23429809a12.30.2026.12.30.01.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:47 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: sti: delta: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 17:29:42 +0800
Message-ID: <20261230092942.1506724-1-0xbeac@gmail.com>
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev) and without holding delta->lock. A
concurrent open() can enter delta_open() and pass the freed m2m_dev to
v4l2_m2m_ctx_init(), causing a use-after-free when subsequent m2m
operations (such as v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before tearing down delta->m2m_dev, detach
and clear delta->m2m_dev under delta->lock, and check
video_is_registered() and delta->m2m_dev under delta->lock in
delta_open() so in-flight open() calls past v4l2_open() cannot bind to a
released m2m_dev.

In addition, delta_remove() destroyed delta->work_queue only after
delta_unregister_device() had released delta->m2m_dev. delta_device_run()
queues ctx->run_work on delta->work_queue, and delta_run_work() finishes
with v4l2_m2m_job_finish(delta->m2m_dev, ...), reading delta->m2m_dev
without delta->lock. A job that is still queued or running when the
device is removed could therefore see the NULL delta->m2m_dev or use the
freed m2m_dev. Pause m2m scheduling with v4l2_m2m_suspend() and destroy
delta->work_queue after unregistering the video device and before
releasing m2m_dev, so no new run_work can be queued and any in-flight
delta_run_work() completes while m2m_dev is still valid.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
delta_dev) still require converting driver state to a reference-counted
V4L2 release callback, which is left for a separate patch.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Suspend m2m scheduling via v4l2_m2m_suspend() and destroy
  delta->work_queue in delta_unregister_device() after
  video_unregister_device() and before delta->m2m_dev is cleared and
  released, instead of destroying the workqueue in delta_remove() after
  delta_unregister_device(), so no new run_work can be queued and an
  in-flight delta_run_work() cannot pass a NULL or freed m2m_dev to
  v4l2_m2m_job_finish(). Reported by Sashiko.
- v2: https://lore.kernel.org/r/20261230064446.1396012-1-0xbeac@gmail.com

Changes in v2:
- Detach and clear delta->m2m_dev under delta->lock in
  delta_unregister_device(), and check video_is_registered() and
  delta->m2m_dev under delta->lock in delta_open() to close the race
  with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044934.2618673-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 on x86_64 with COMPILE_TEST (0 warnings) and
  re-verified under KASAN in QEMU (10/10 iterations, 0 KASAN errors).
  Not tested on physical STi hardware.

 .../media/platform/st/sti/delta/delta-v4l2.c  | 29 ++++++++++++++++---
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6..23cb683 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1628,6 +1628,10 @@ static int delta_open(struct file *file)
 	int ret = 0;
 
 	mutex_lock(&delta->lock);
+	if (!video_is_registered(video_devdata(file)) || !delta->m2m_dev) {
+		ret = -ENODEV;
+		goto err;
+	}
 
 	ctx = kzalloc_obj(*ctx);
 	if (!ctx) {
@@ -1796,13 +1800,32 @@ err:
 
 static void delta_unregister_device(struct delta_dev *delta)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!delta)
 		return;
 
+	video_unregister_device(delta->vdev);
+
+	/*
+	 * Pause m2m scheduling and wait for any running job to finish before
+	 * destroying the workqueue and releasing m2m_dev, so no new run_work
+	 * can be queued and no in-flight delta_run_work() can pass a NULL or
+	 * freed m2m_dev to v4l2_m2m_job_finish().
+	 */
 	if (delta->m2m_dev)
-		v4l2_m2m_release(delta->m2m_dev);
+		v4l2_m2m_suspend(delta->m2m_dev);
 
-	video_unregister_device(delta->vdev);
+	destroy_workqueue(delta->work_queue);
+	delta->work_queue = NULL;
+
+	mutex_lock(&delta->lock);
+	m2m_dev = delta->m2m_dev;
+	delta->m2m_dev = NULL;
+	mutex_unlock(&delta->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int delta_probe(struct platform_device *pdev)
@@ -1907,8 +1930,6 @@ static void delta_remove(struct platform_device *pdev)
 
 	delta_unregister_device(delta);
 
-	destroy_workqueue(delta->work_queue);
-
 	pm_runtime_put_autosuspend(delta->dev);
 	pm_runtime_disable(delta->dev);
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

