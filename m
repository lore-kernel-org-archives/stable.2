Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609394;
	b=mNEGvZNxGq58vsRUi+gegx0LszXUEKmYFmI2Xb0PSrat4yZ1qsZhpYidsof4T9sPDuA+
	 WAdkG5wtYjrI7S381ZYN0Tmi2YyfL23jrIKu4q9pgHOnUHmDN/UUgOwm5TyDm2ZH6FBff
	 6SmHZ//V3RRMDCoZKiAmMS2MHISc0m27CbaqxWBGiVFR02GOczCTnBQWXt8+gz7zB1nsy
	 CxAw58bNwbXtTUz4aV5HFzCAJ8SONVZpzwzfVFt+hFqFy4lo4SwwYTczMsOiKWI4iZ3f3
	 EHHYeemXc+bwZi1d7JMtVNs7RmVMAajC4EbJHQLDHiYuHpQ6nRiYd2J2fZU1wm4K/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bHD2WInf/RktpxnOGBQMXgaQnV+b+pxTV2wfyKtwUmc=;
	b=eCXWNTWhRWp9b4OX5YIk9KV3ecY0GbxcVxDWMewKApGg/l84X/2Xf/LYY+nvRAOxkCZv
	 pM4hayBxCZ/VOuF9puLHDGN2A710lItgkm1PIRBjiFK/Yws8fo8R0P81W+vZIunfF0C7Y
	 E3L1Fwc7cKQyqxNL3RPXXksxrgWY7/yVXgUap7EXsS829QtcsJPwyiTJNwVWK92UFXtWQ
	 wM7jLvs1dafOybODrOnIF+SuKYYlArbBC0muuNljMdcHcod23n7TiKD4C6EAt8cH0lVGb
	 xPkUAYNvf/yDLiHgE41nntehOSWCyFpPuy0/MYpedK10EdO0l7ZEvafMWoOpeKXEC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1IH6i54;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D84B606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D84B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1IH6i54
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so7049495c88.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609393; x=1797214193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bHD2WInf/RktpxnOGBQMXgaQnV+b+pxTV2wfyKtwUmc=;
        b=u1IH6i54QRxSzEDhelmi3tWewC+SNTKI5+xhWYt5YnJHVkkROHNEz436nm51Hzz2Xw
         xT9YDVepc20atc3NhHW/bAr6IDnul6B1aZ1NVb7vj2MWi2lcDniERaAf2RPnE9ncv/Bn
         brp3ldvdKevv9jsnV5OBVxVxv7f3xIFbTnWbL9PafLBI3V8ASWwphniVAzWAgx2bybKZ
         kWlCAoM5A/MGFoYhjmJl6dHIYGWR9d8SrhS6I0DNEyJYp53oOe9c/h+fdfOoqWmPdHkK
         OQ34Cy6krGEaRXbT/WWTGpMzJNxAbQB6BLXVsVDjPJqNI7h2cp2BU708NCyklUrms6/c
         HUhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609393; x=1797214193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bHD2WInf/RktpxnOGBQMXgaQnV+b+pxTV2wfyKtwUmc=;
        b=t87obse7Tsh2TJD4UcHDZLVVzzueOPDdfKc2s80pPtLBRYxop2MroiNx+RtYddgxyS
         XfIYVDOU80A3fqqcoSzzM4z2YV/Yg0oNoBOfX5YypL4Cx/FOqXyHfcAR32JCW8+WRYvZ
         quBDJEpUipz8fIh9Zf3pU0Fa62KIV2VFwnK4Vqkpd/70C6U8JnRb5pHyo9TD9cT/EImm
         yZl1fEgleRNPmRjkZE/bLoXqYdkshCYuWhMtyRMQAD1VZvnzE/u8neKOpWVZW4FYXf+2
         9Y6Z6GXNoUG7u56XvoQmB+4793eszMW7ror+5ltJ++Qf+A8IGtWWmIDIjNj9g9x1b3OF
         br+Q==
X-Forwarded-Encrypted: i=1; AL+hErFvMdaHR0BbM77g26/EhhOyda1Ue+NUrIckFmDDeCIyJHBzHWAnp1fZWtxpcc+8C+hGVc+5ud0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UU3PYP56V29Stvl/50ZRswoV9WukSihUnljHC0gqGngAIxRqp
	qHmv+MFuvoSOtSa2skCHAynIg/ZRUJXbHhfN1mmI4C4mGXhGLXWhroZ01eWkFNhs0RdxLg==
X-Gm-Gg: AZFdTZcgYVVN9vFz40rda9EfBEyTMbbGmHhtllRKX/7j7wpJ4ZO6DNfQy+Ism8BkfQP
	KBpYWVz80W1LOO274HbljoYPO9Uc/5s4utkIT6BLLo7b0FfPh5oTdd+8a/Ik5A87EBZGzbJu4T8
	2zcYoNktCGeyFtK6HUnkI1Oc6eeysgerqJNx8ZHJTtEpUGBdi6OLLeV06IBrZW1RW+lAFjxG1oz
	HQnXlCOTvqKckn7V/tg8b1Rb3JP3WyczMonVLlsrZwX+MOmssJL6RbpSUCz7lzjrhMcl7fAUYe4
	8AM/aCYFb9qWEYrDEHBFw8SjncUT+8rVccBeDua3edmUSek/fe2JSONDwshXFN/W+U7jcLozyCV
	olVN0ko4x0nFob3JtjvyHymmtW/jZjfIBpuZoR8DzKoS2s7EW62sq3il6fMUf336ReaMYuL4mxw
	srCdemndB3OaFsbZ3FnYA5N75iYQynuOFYZr6xM88KN40HabzeOGQStAE4WxlPB3pHJJq0HPEgP
	bNpcpoJgearUU2LWUmto0iyzsQuTYMA4BV3u4PZxUIBxpP7RFDZy7Hjl0xKZ3g8QMWvyomR58iE
	N/XkLG19jlLSkBmclPGGvy844QiihWoTlcXm/wggA4jaWzXQFZl+nYxFRZqSHsDA5zOpn2DjLK/
	HQHZ7uw==
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5d70f9515mr8834703c88.20.1796609392520;
        Sun, 06 Dec 2026 18:09:52 -0800 (PST)
Received: from dell (133-32-177-1.west.xps.vectant.ne.jp. [133.32.177.1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm30855276c88.6.2026.12.06.18.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:09:52 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] staging: most: dim2: fix IRQ and release use-after-free
Date: Mon,  7 Dec 2026 10:09:45 +0800
Message-ID: <20261207020945.3094752-1-0xbeac@gmail.com>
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

dim2_probe() allocates struct dim2_hdm with kzalloc_obj() and frees it
either on probe error or in dim2_release(), yet it registers the AHB
and MLB interrupt handlers with devm_request_threaded_irq() and
devm_request_irq() against &pdev->dev alongside devm-managed I/O mappings
and clocks.

Because devres_release_all(&pdev->dev) runs only after dim2_probe() or
dim2_remove() returns, two lifetime inversions arise:

1. On late dim2_probe() errors or during normal dim2_remove(),
   dim_shutdown(), disable_platform(), and kfree(dev) execute before devres
   unregisters dim2_ahb_isr/dim2_task_irq and dim2_mlb_isr, causing an IRQ
   use-after-free if an interrupt arrives in that window:

     BUG: KASAN: slab-use-after-free in dim2_mlb_isr
     Read of size 4
     Call Trace:
      dim2_mlb_isr
      __handle_irq_event_percpu
      handle_irq_event

2. If a concurrent mostbus lookup (such as get_channel() calling
   bus_find_device_by_name() on a configfs or sysfs write) holds a
   transient reference on dev->dev across dim2_remove(), dim2_release()
   runs after devres_release_all() has unmapped dev->io_base and freed
   the platform clocks, and after driver core has cleared pdev's
   drvdata, causing unmapped MMIO writes and NULL dereferences in
   disable_platform().

Use non-devm request_threaded_irq()/request_irq() with matching probe
error unwind, factor hardware/IRQ/kthread/platform teardown into an
idempotent dim2_hw_cleanup() helper called synchronously in dim2_remove()
while holding a temporary reference on &dev->dev across
most_deregister_interface(), and retain dim2_hw_cleanup() in
dim2_release() for early cleanup if most_register_interface() itself
fails.

Fixes: d445aa402d60 ("staging: most: dim2: use device release method")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Found by code review; not tested on MediaLB hardware.
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with
CONFIG_KASAN=y using an OF overlay and simulated IRQ fired on dim2_remove()
return: pre-fix triggered slab-use-after-free in dim2_mlb_isr(); post-fix
passed 10 unbind/overlay cycles with 0 errors or warnings.
 drivers/staging/most/dim2/dim2.c | 43 ++++++++++++++++++++++++--------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/most/dim2/dim2.c b/drivers/staging/most/dim2/dim2.c
index 0e2512d16..a8824d1bb 100644
--- a/drivers/staging/most/dim2/dim2.c
+++ b/drivers/staging/most/dim2/dim2.c
@@ -97,6 +97,9 @@ struct dim2_hdm {
 	void (*on_netinfo)(struct most_interface *most_iface,
 			   unsigned char link_state, unsigned char *addrs);
 	void (*disable_platform)(struct platform_device *pdev);
+	int ahb_irq;
+	int mlb_irq;
+	bool hw_stopped;
 };
 
 struct dim2_platform_data {
@@ -724,11 +727,16 @@ static int get_dim2_clk_speed(const char *clock_speed, u8 *val)
 	return -EINVAL;
 }
 
-static void dim2_release(struct device *d)
+static void dim2_hw_cleanup(struct dim2_hdm *dev)
 {
-	struct dim2_hdm *dev = container_of(d, struct dim2_hdm, dev);
 	unsigned long flags;
 
+	if (dev->hw_stopped)
+		return;
+	dev->hw_stopped = true;
+
+	free_irq(dev->mlb_irq, dev);
+	free_irq(dev->ahb_irq, dev);
 	kthread_stop(dev->netinfo_task);
 
 	spin_lock_irqsave(&dim_lock, flags);
@@ -736,8 +744,14 @@ static void dim2_release(struct device *d)
 	spin_unlock_irqrestore(&dim_lock, flags);
 
 	if (dev->disable_platform)
-		dev->disable_platform(to_platform_device(d->parent));
+		dev->disable_platform(to_platform_device(dev->dev.parent));
+}
+
+static void dim2_release(struct device *d)
+{
+	struct dim2_hdm *dev = container_of(d, struct dim2_hdm, dev);
 
+	dim2_hw_cleanup(dev);
 	kfree(dev);
 }
 
@@ -815,9 +829,10 @@ static int dim2_probe(struct platform_device *pdev)
 		ret = irq;
 		goto err_shutdown_dim;
 	}
+	dev->ahb_irq = irq;
 
-	ret = devm_request_threaded_irq(&pdev->dev, irq, dim2_ahb_isr,
-					dim2_task_irq, 0, "dim2_ahb0_int", dev);
+	ret = request_threaded_irq(dev->ahb_irq, dim2_ahb_isr,
+				   dim2_task_irq, 0, "dim2_ahb0_int", dev);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to request ahb0_int irq %d\n", irq);
 		goto err_shutdown_dim;
@@ -826,14 +841,15 @@ static int dim2_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, MLB_INT_IDX);
 	if (irq < 0) {
 		ret = irq;
-		goto err_shutdown_dim;
+		goto err_free_ahb_irq;
 	}
+	dev->mlb_irq = irq;
 
-	ret = devm_request_irq(&pdev->dev, irq, dim2_mlb_isr, 0,
-			       "dim2_mlb_int", dev);
+	ret = request_irq(dev->mlb_irq, dim2_mlb_isr, 0,
+			  "dim2_mlb_int", dev);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to request mlb_int irq %d\n", irq);
-		goto err_shutdown_dim;
+		goto err_free_ahb_irq;
 	}
 
 	init_waitqueue_head(&dev->netinfo_waitq);
@@ -842,7 +858,7 @@ static int dim2_probe(struct platform_device *pdev)
 					"dim2_netinfo");
 	if (IS_ERR(dev->netinfo_task)) {
 		ret = PTR_ERR(dev->netinfo_task);
-		goto err_shutdown_dim;
+		goto err_free_mlb_irq;
 	}
 
 	for (i = 0; i < DMA_CHANNELS; i++) {
@@ -895,6 +911,10 @@ static int dim2_probe(struct platform_device *pdev)
 
 	return most_register_interface(&dev->most_iface);
 
+err_free_mlb_irq:
+	free_irq(dev->mlb_irq, dev);
+err_free_ahb_irq:
+	free_irq(dev->ahb_irq, dev);
 err_shutdown_dim:
 	dim_shutdown();
 err_disable_platform:
@@ -916,7 +936,10 @@ static void dim2_remove(struct platform_device *pdev)
 {
 	struct dim2_hdm *dev = platform_get_drvdata(pdev);
 
+	get_device(&dev->dev);
 	most_deregister_interface(&dev->most_iface);
+	dim2_hw_cleanup(dev);
+	put_device(&dev->dev);
 }
 
 /* platform specific functions [[ */
-- 
2.53.0

