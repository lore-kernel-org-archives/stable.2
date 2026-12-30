Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613083;
	b=ZyvhI0+DKeWAod1TIcZfLBFp4ACUM+I36exW565g2q061B/OJ/VL6qiq6tvsYvWdj6e3
	 pMQV02/SpXohE0e/1xKVvI9KlbUrqNo00imhIM8v4eNuZzJkJcYryrEaFnspiFSRrfnLD
	 zBnFpsXJPWp5lrHDGu7udeOoununiKezGQAFN/n4CxzAvJh7sdXOKk0zCoqNzqcbHvQ6N
	 Ph9U24VpAV2c+EZv7ic6S/qcr+WUfynGszc07/xgWYc0NZffmneWR9yZi/ynq+fMpr/C4
	 xy+qIBayd1c9AzejMuQR1oR+9Dhhri58VDJSweHwbU/xORTwLv/HeNB9gCEUmk3oVBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xOf3dIf/F/IiApOR8TC+TkmP0EkQD025fUUiHS463Zk=;
	b=nR1wkcDvE9OYUe66qQPknQE8uibzYVZsD/GLK+vPszCQcnFQIlD//ajAapx0LD0NEBne
	 b45VHcyWl6t44m26MguHj8hPj0BU4ZVCU63txFHrH8qOKSWrsdpS44GPUowrAGmgvEtrE
	 4My0D8YAo/+C+Iem2GyDsfbVkOlSH4MdOxGtggoW9wnoDWaI5fKREIFYb2xPhIcQRA5UP
	 J7VXI1FXzE2HrmQTjI9HzvwWFvgZ1lF4hGcond7axQLH7Qj+EuwSYUNJ4/uxbzy+3jxBG
	 e+qjmaPkq4nq994Q+37XDuvDmKsz9V+UxoB6coDWn5Svr9asp7HopmSCcVF86htGBgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGzAqnt2;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B49606A689
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B49606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGzAqnt2
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2896533a91.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613082; x=1799217882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOf3dIf/F/IiApOR8TC+TkmP0EkQD025fUUiHS463Zk=;
        b=wGzAqnt2QK/B5DRNU0GjWrQYcQHtl9Im1TRLkUdkm1xflfJLAaDUwwlx8wAF5GRgok
         7mVXj8G49Ndf6Sa96bMl/DF+CYjjFyZHn38joz+041XshKiCJkzsLcY8QQIChtCSb/8b
         rlsO5EiefXB14rVqZcNIkDxsNf5zNuzqSabrRoYe2otbRk7dQZtf40mf/ZR6C2802gEC
         fQJxcUN7xebWyZ4ekrGLBnaRJ+hS4VJf5Kri5HejaByBpdRop+/NGJW9uiOYbzxWqwBm
         1n0VvFDWS5uxX6EB1NuUhLTaZIOdchbMC+MRyR24YJTregqWFoIjO6J8yyxd7tpkZmSt
         xWfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613082; x=1799217882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOf3dIf/F/IiApOR8TC+TkmP0EkQD025fUUiHS463Zk=;
        b=HFcamgb11dy78LMN84tBHuZOpWLk/fffhtqUF1yXWRVEJ9810t42HKUb2JH1zj9AqT
         JToTvfiN2IYo05t5v3BHAFAFuRUCWsZ2ites7njKRKso6He9m0WhMZfXtcQmFiN6GfEq
         2i48YqvZJHiHfPUuJBw8CqM3vZaLRxJ0t/eP/eEJ90CFwOh9vBwXtgWDhzc8l11g9XN0
         AzO6CWOmpup7oJ4KmA+rLYqGZgw9VWsKBeLgAJVwSyhTUo80aBWvfj/Me0A3A7sAkEw0
         bSQ7V84usdhNSjzjjN7PkxWP9l2kpmb6vi4l7YIPdxlpzKKY9uQ3jtfm1stVsuRrw0vY
         wCnQ==
X-Forwarded-Encrypted: i=1; AL+hErG+ecHbR3BoWHnhlQEuz8TpqQBoJzlDMQQQHioaNPzsVSoIEPh6ymvz97BVCg1FGoYAQf/GMYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL8Ig3zbur0VvBMEHLprvA7CQ6Uaf3wSJe73lQayUrR64WQ8ov
	7VUIh428elXuY58IEeFl1RE7KyMTkcvDW7ML3FxYQIdlPu4msvetwIZ5
X-Gm-Gg: AZFdTZcnQcz9mjW43zt1tpwOjA+9rCRYONVvlVzPpKD8cc8wp+NDxWXK0Teab+xsvoH
	+XgNoCpiHHmMpgeubSJqA7iz4CwCucvqraSvTC6ONRJ8eLBCEf69JigmzTufCCt0JnFr7O1s0se
	egsSeJ8eE6zJcY/2xe7GzlkwNhbjrgN5wXWGPxelbT8Zea70HzuPZ6kWNNVgtbXgyyEDpWkdWKn
	P98DYGjX0fIrZPgFAb24wnJVP97RFhCfbvWqlgM7t2tEsrEovXVLSI9jQ1guqU01ZB1Guw5FW9l
	oePW30oyHjeodlW5859Gy+3pnr0hnVQXy/Z+Zcxu2qRYZoqWtTpP4IrZKi/ZKwUE2NfPxpKx2Mq
	MqLDa71Ug7+o69DIo6Osr2jju8FawTML462nnndAiazWQQ/3+nF3dbWP/z9gBTYVjJ55SktMp5j
	gWfpd5q3jqCFrhF3mZAQdoNe+kMskvJfYtEb47zDwVQeIV/bpW+zhR0vjsvuClV6svcW6qmooiH
	XeqKL51VudE7PgD6u5khEA4Z6eG6Ln5l/et0etOVGYp/s0MoHgEPHtRNZTyc0SEYHW76DhKiht8
	YKEnIo0qCj2dOvXPJ7bFm3C0wrTFoF6LX/NK
X-Received: by 2002:a17:90b:1c11:b0:3bc:188f:d86f with SMTP id 98e67ed59e1d1-3bc188fdbfcmr14447111a91.9.1798613082192;
        Tue, 29 Dec 2026 22:44:42 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm26931860a91.0.2026.12.29.22.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:41 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: sti: hva: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 14:44:37 +0800
Message-ID: <20261230064437.1395899-1-0xbeac@gmail.com>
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

hva_unregister_device() calls v4l2_m2m_release(hva->m2m_dev) before
video_unregister_device(hva->vdev), and hva_open() initializes its m2m
context without serializing against teardown. A concurrent open() can
enter hva_open() and pass the freed m2m_dev to v4l2_m2m_ctx_init(),
causing a use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  hva_release

Unregister the video device before tearing down hva->m2m_dev, detach and
clear hva->m2m_dev under hva->lock, and hold hva->lock across
v4l2_m2m_ctx_init() in hva_open() while checking video_is_registered()
and hva->m2m_dev so in-flight open() calls past v4l2_open() cannot bind
to a released m2m_dev.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
hva_dev) still require converting driver state to a reference-counted
V4L2 release callback.

Fixes: 57b2c0628b60 ("[media] st-hva: multi-format video encoder V4L2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Detach and clear hva->m2m_dev under hva->lock in
  hva_unregister_device(), and check video_is_registered() and
  hva->m2m_dev under hva->lock across v4l2_m2m_ctx_init() in hva_open()
  to close the race with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044919.2618443-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/hva/hva-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN
  QEMU guest using an out-of-tree test module with mocked MMIO, and
  verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical STi hardware.

 drivers/media/platform/st/sti/hva/hva-v4l2.c | 22 ++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-v4l2.c b/drivers/media/platform/st/sti/hva/hva-v4l2.c
index 47d84b0..38e5f4e 100644
--- a/drivers/media/platform/st/sti/hva/hva-v4l2.c
+++ b/drivers/media/platform/st/sti/hva/hva-v4l2.c
@@ -1186,9 +1186,17 @@ static int hva_open(struct file *file)
 
 	mutex_init(&ctx->lock);
 
+	mutex_lock(&hva->lock);
+	if (!video_is_registered(video_devdata(file)) || !hva->m2m_dev) {
+		mutex_unlock(&hva->lock);
+		ret = -ENODEV;
+		goto err_ctrls;
+	}
+
 	ctx->fh.m2m_ctx = v4l2_m2m_ctx_init(hva->m2m_dev, ctx,
 					    &hva_queue_init);
 	if (IS_ERR(ctx->fh.m2m_ctx)) {
+		mutex_unlock(&hva->lock);
 		ret = PTR_ERR(ctx->fh.m2m_ctx);
 		dev_err(dev, "%s failed to initialize m2m context (%d)\n",
 			HVA_PREFIX, ret);
@@ -1197,7 +1205,6 @@ static int hva_open(struct file *file)
 	}
 
 	/* set the instance name */
-	mutex_lock(&hva->lock);
 	hva->instance_id++;
 	snprintf(ctx->name, sizeof(ctx->name), "[%3d:----]",
 		 hva->instance_id);
@@ -1333,13 +1340,20 @@ err:
 
 static void hva_unregister_device(struct hva_dev *hva)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!hva)
 		return;
 
-	if (hva->m2m_dev)
-		v4l2_m2m_release(hva->m2m_dev);
-
 	video_unregister_device(hva->vdev);
+
+	mutex_lock(&hva->lock);
+	m2m_dev = hva->m2m_dev;
+	hva->m2m_dev = NULL;
+	mutex_unlock(&hva->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int hva_probe(struct platform_device *pdev)
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

