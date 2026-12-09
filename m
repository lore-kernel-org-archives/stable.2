Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820230;
	b=WzQy62z/tViLS3acJmYnEEKn2YuINfvWeLZczs1RXw/krVuNOgzKn84pGvseDGQUwDSV
	 RroOLvra8BXs6sJx8hsghFr4ntgkye7sm862nbX4nZoihZ65zDKHceR/xOQDSwi+NkyJ9
	 PyJZNdn7yKitK7d/5MveyWLD8v4++9XvZUFT4Qe0lb48EjmqJpuiBBFUZyBEVUrxh5JPE
	 qFqMKUoyL21JBdOnPOqc1kwCM1p47QY5yZSxbaMY34s7BpzprvehcOliUUbKlhlfLayl/
	 wh46Xq8pzv8jr6vSTulBnezVsOWTX+PWeDXkCLQRJrnDkScynhuCWlw8eY6MSu4rVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
	b=g8GDzSnyKY0hSdqc7CONuo1sYlX/V1nfPAUbU48CAzfFWBuuM5r0uVnInu7ZPmaqvfM2
	 W+FWtdxd3hyBTE4y9w3mfhHIIZZrtFY0ID+ed7nR0fhpyUs76Cd0fDKnq71+DnEtAfC+n
	 7argtDy4Y/AM3oxrWubR1AmLN2rCcD2gfzom3aZy5PyR0hO7fa6f/JLm6iNXk96G+IIC5
	 l7AkJaTq1qetkjRVnF+tNHZ2jFKdTS6MfXi2PcmnbhJ4ccTl5M6UVdnUMXof76c3UVynE
	 2VNM9n6QdESoI8HmN2clp4StFSZsbiqTSkZjI/ejw7X0c4jt6F9dCM63EkuBJFqeq8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV5sgv6r;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A54A606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A54A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV5sgv6r
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso1657498eec.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820228; x=1797425028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
        b=UV5sgv6rTlzfneMNbQkN8AZrrSLmlj9AEcqlFF7ljJLQiANOVKYw1EJhwvPwFWYXEs
         2Mz1Wiryp/uXjw/3E4HFQ3lX+5LM4u9LGP8FV5qsBL/OqUJ1nWeOO6UbNIzMM2VIi0y2
         d4YjuiSHGMIXsIQk/+NfPfi197Ks1Hty02mEz80XQrnIf18yNM0evEdWr2+lpuoniZCl
         3GM+yYHKKOoxUUQ3xISsx59+dX1DfRoqHpPX1VPckWaHug/NFNk9a/skR5jBMQZDqvnj
         YxCV+1OCsJvCjdypjPSrqeWU4VOZyufopC7zKIA3XBPKxKnZw7YE1eJLlbPCpilpJ/cV
         4sGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820228; x=1797425028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
        b=gYLuJ1OJB9sF26yvR+GINA4rVih/da8FiWg7Ib6t6Nm26IdffOAfJ53SoGd4rDsoSj
         W4nYYIQoemTVHfrhx0DPtyP9KcsuVIoArf70DjJl1awsKvEOgwi5qYPLdftRiShqOv8g
         u0hfXjJWfFbtjWkFNlzwtgscw/QnkgbNjhz9iQPrUFK6A04LDCmXCHV5TPRw9c/TxzcQ
         TzAw6TVuMP3hx80TwuiZb+sFI/b8fx85i9N8cc2zKfI6PVfq1AYshn8dSJBWmfswBaI3
         6vfrGoNOzQwnIE0UfhKB55hTiEoMA0gv1YJ2IcSRvsxuo0oz5JUGJCytJl+FdM8n0i91
         mdug==
X-Forwarded-Encrypted: i=1; AL+hErFLSdjlOxY+lS4yLy1MgUPVpTbw+PhQWrUO8gg1FLuSVHU/IE+m3WJOhDnIByyRKspG9RXTQ5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvVRxOsNoyALY2eji5zFH6GgHXb8FvnKikxAFUMbqxD/3Z9Fpx
	0oZOQ/eRKJPIbjFB+7ay8r54+BZQsjBAkBztiN0sZEXbKQ4QbQliTOQ=
X-Gm-Gg: AZFdTZf9FgYYgTleam2+8es2LLSypn+TbI59hlKdjI/j0yOS3pV8/8oiTrh39FZLtpX
	d7knRuffdciYPhRiRqvx5e5HzDeNykJvUBxayNzEsXbar9Ly4xC0bl8Hy0vI51uPEyG8+quPbUs
	Y/h8YlTEfhKeGlVjrCq3oSROpRKQ1B9uQZ0c3Xh3WrVZn91dPUgN8Qm4IG/iyK32IHoZCooVnhI
	inEZkkIzQzl2IFzxV7PL0KviUinwi0MJeSla6iCQq1NVpw+dq+jPahS0rhmXTkvUyf/YCYdWi7c
	rpIT/9sVt981DXNyFaLbvOMt+ZTWdByTt/Kw2jrnxQ5iOzfXgObUbZ12mk6BdA25TRrc9hJKr8B
	Ocuth2FX4OfO/6GcG+pj1uNdiLXy2OpVIGmQBVkw9QY9vTV/OY2z/SngVRjQRm+mjMICO45U2F/
	99a5V+6lzZrmrvn9oH7gpoP0ifcZJIefgVuKT4lh4jdUknoPC9IGeJFOkBvG6y2iqpPly47XjOF
	7Pptr39TmazYxfVxrdX8Axnk8kqPk+0j6LSUs21hGOTn4MwRb6U3x3npO4ybOIUv19tp6S5wekj
	34UV5bo0oj/8prW6qNwkS0RNCoNSMEC+cZBpLFMJ/c/ou3wo+B+rg4xAo+QjwF/u9z0C
X-Received: by 2002:a05:7300:8cac:b0:386:aff0:6109 with SMTP id 5a478bee46e88-389bc42a672mr3575487eec.2.1796820228180;
        Wed, 09 Dec 2026 04:43:48 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:349b:8648:5d3a:33e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm8596959eec.11.2026.12.09.04.43.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:43:47 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: radio-timb: fix I2C adapter reference leak in probe
Date: Wed,  9 Dec 2026 20:43:42 +0800
Message-ID: <rc-900-20261201-vc-355-3b35855dca92@gmail.com>
X-Mailer: git-send-email 2.50.1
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

timbradio_probe() passes i2c_get_adapter() inline to both
v4l2_i2c_new_subdev_board() calls, and i2c_put_adapter() is called
neither on its error paths nor in timbradio_remove(). Each probe that
gets this far, successful or not, leaves two references on the adapter
device and two on its owner module; this happens on every boot with
Timberdale hardware. The I2C bus driver module can then no longer be
unloaded, and if the adapter is removed, e.g. by unbinding timberdale,
i2c_del_adapter() would wait forever for the device to be released.

Get the adapter once, fail the probe with -ENODEV if it is missing
instead of passing NULL on, and put it once both subdevices have been
created. The I2C clients keep their own reference on the adapter
device until v4l2_device_unregister() unregisters them.

Fixes: 5bd8d2abe1ed ("[media] radio-timb: actually load the requested subdevs")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_DEV=m, CONFIG_MFD_TIMBERDALE=m, CONFIG_RADIO_TIMBERDALE=m (object only, no new warnings).
Not runtime-tested.
Trigger: every timb-radio probe on Timberdale hardware at boot; repeating it (unbind/bind) and removing the adapter (e.g. unbinding timberdale) need root.
Found by our LLM-integrated static analysis tool under development.

 drivers/media/radio/radio-timb.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/radio/radio-timb.c b/drivers/media/radio/radio-timb.c
index 534bb40bbe41..a90e6d41e4fb 100644
--- a/drivers/media/radio/radio-timb.c
+++ b/drivers/media/radio/radio-timb.c
@@ -88,6 +88,7 @@ static int timbradio_probe(struct platform_device *pdev)
 {
 	struct timb_radio_platform_data *pdata = pdev->dev.platform_data;
 	struct timbradio *tr;
+	struct i2c_adapter *adap;
 	int err;
 
 	if (!pdata) {
@@ -121,10 +122,17 @@ static int timbradio_probe(struct platform_device *pdev)
 
 	tr->video_dev.v4l2_dev = &tr->v4l2_dev;
 
-	tr->sd_tuner = v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-		i2c_get_adapter(pdata->i2c_adapter), pdata->tuner, NULL);
-	tr->sd_dsp = v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-		i2c_get_adapter(pdata->i2c_adapter), pdata->dsp, NULL);
+	adap = i2c_get_adapter(pdata->i2c_adapter);
+	if (!adap) {
+		err = -ENODEV;
+		goto err_video_req;
+	}
+
+	tr->sd_tuner = v4l2_i2c_new_subdev_board(&tr->v4l2_dev, adap,
+						 pdata->tuner, NULL);
+	tr->sd_dsp = v4l2_i2c_new_subdev_board(&tr->v4l2_dev, adap,
+					       pdata->dsp, NULL);
+	i2c_put_adapter(adap);
 	if (tr->sd_tuner == NULL || tr->sd_dsp == NULL) {
 		err = -ENODEV;
 		goto err_video_req;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
