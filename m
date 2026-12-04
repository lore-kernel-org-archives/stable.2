Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390799;
	b=ZHU42DSQCp7tzf5+Iq/lMEsGYdKQqAjsEYRqVyvyTloSj0dqCA6nJAyQbovAb8tZrVKd
	 SJJYpeBcvb6Ke2A7NTMCNqnOVI4nSr6uHneFeCodQwD8gRNrinh991MD6gClvs+CaiKyD
	 bSqA7d4ipFZVtDi7QY1F9DE6XiGbQUlUl87+QCt2GX6vd0TkG4RsUCtQHB4Djz5lnry/H
	 a6fHH0xQgZCRfYeWVtw4c7DQDiXJySWzVi3jG3ukoZULyDZEyx9q5lLYAiBeZZekYXehL
	 c9Hsow0vQrlJ67ArOrPPNC+W2TK1z/QME+q0/Efifu1NsedM5UUZa+Ir16JbcG5xL5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lMky8qgqfC+0FpQPTRylwJ3cRcW7A4SkRnjZRKjzG+8=;
	b=oeczbz/8YVHvt+PQBiUzOD9teyoIQ8MBpnFX9imG1NkCI7GudFdHMJIjKA2UWx0uuRMm
	 7mvuZkiy6xrrb812LpkTD++xBh40PN5nZd7HticV17CIsv8N2C9NDzbiSBwbpPuBgx89K
	 04umC9xt1MoBDK1l9WsjBy6KKHjseGRvJM03TWmCiWdX7ErzAedeGGmcW4ayn9mXBGUux
	 RhNsvFykn2eWQW3Sm7TulNYjMla0XX1zp7EdUP60J2izOMcfS3mRpPqmA9olWeiKsTe6B
	 7FToC8OtJqWz0qcuCgiZzoiEry1X4jiesAVH/IojzKS6RpjV9K96VqegVe/Ja5npgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSobft02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D32E606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSobft02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170591F00939;
	Fri,  4 Dec 2026 13:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390798;
	bh=lMky8qgqfC+0FpQPTRylwJ3cRcW7A4SkRnjZRKjzG+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hSobft02VxjeHtU/opcvWZ/ym/kl6L6QrkxWS9iOpE7z+gKUtysinUANSUHxJQhTl
	 ulzXnk2bXoKXkH1raXbh1SX51DUZDXN/o3NTose6P1gL2n4e1E9CW4XsDxXLzbo4RJ
	 gz5Vf0qAXHwnDu4+os95lQC0gu/dd4g67oK0ambaN50q5BQ7FbDRnU2KFAh80mqTsx
	 cC2iMUP4gzsE2LuF1RZoNDHMuoIV9+w+9nLWjPHuQQVCdxZxfLZiYLh/zBdrWroKaK
	 gkVnZocz5/SZzdEN2k2LE09acJ1yt/wfcMwUYwvyvS90BQzKD/IcXo3mnFi/kO9KWq
	 kj13NGaRaltIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/6] tee: Add probe, remove and shutdown bus callbacks to tee_client_driver
Date: Fri,  4 Dec 2026 08:26:30 -0500
Message-ID: <20261204132625.3155943-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204132625.3155943-1-sashal@kernel.org>
References: <2026120350-catnip-lumpish-9043@gregkh>
 <20261204132625.3155943-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

[ Upstream commit 71a33465726e4125f5ef33705ce5bc7ec1bf5b1f ]

Introduce a bus specific probe, remove and shutdown function. For now
this only allows to get rid of a cast of the generic device to a
tee_client device in the drivers and changes the remove prototype to
return void---a non-zero return value is ignored anyhow.

The objective is to get rid of users of struct device_driver callbacks
.probe(), .remove() and .shutdown() to eventually remove these. Until
all tee_client drivers are converted this results in a runtime warning
about the drivers needing an update because there is a bus probe
function and a driver probe function.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Stable-dep-of: b8d381d5ed79 ("KEYS: trusted: TEE: Synchronize session lifetime")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/tee_core.c  | 68 +++++++++++++++++++++++++++++++++++++++++
 include/linux/tee_drv.h |  3 ++
 2 files changed, 71 insertions(+)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index e4794ee57c254..00591ff9d96b0 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1216,19 +1216,87 @@ static int tee_client_device_uevent(const struct device *dev,
 	return add_uevent_var(env, "MODALIAS=tee:%pUb", dev_id);
 }
 
+static int tee_client_device_probe(struct device *dev)
+{
+	struct tee_client_device *tcdev = to_tee_client_device(dev);
+	struct tee_client_driver *drv = to_tee_client_driver(dev->driver);
+
+	if (drv->probe)
+		return drv->probe(tcdev);
+	else
+		return 0;
+}
+
+static void tee_client_device_remove(struct device *dev)
+{
+	struct tee_client_device *tcdev = to_tee_client_device(dev);
+	struct tee_client_driver *drv = to_tee_client_driver(dev->driver);
+
+	if (drv->remove)
+		drv->remove(tcdev);
+}
+
+static void tee_client_device_shutdown(struct device *dev)
+{
+	struct tee_client_device *tcdev = to_tee_client_device(dev);
+	struct tee_client_driver *drv = to_tee_client_driver(dev->driver);
+
+	if (dev->driver && drv->shutdown)
+		drv->shutdown(tcdev);
+}
+
 const struct bus_type tee_bus_type = {
 	.name		= "tee",
 	.match		= tee_client_device_match,
 	.uevent		= tee_client_device_uevent,
+	.probe		= tee_client_device_probe,
+	.remove		= tee_client_device_remove,
+	.shutdown	= tee_client_device_shutdown,
 };
 EXPORT_SYMBOL_GPL(tee_bus_type);
 
+static int tee_client_device_probe_legacy(struct tee_client_device *tcdev)
+{
+	struct device *dev = &tcdev->dev;
+	struct device_driver *driver = dev->driver;
+
+	return driver->probe(dev);
+}
+
+static void tee_client_device_remove_legacy(struct tee_client_device *tcdev)
+{
+	struct device *dev = &tcdev->dev;
+	struct device_driver *driver = dev->driver;
+
+	driver->remove(dev);
+}
+
+static void tee_client_device_shutdown_legacy(struct tee_client_device *tcdev)
+{
+	struct device *dev = &tcdev->dev;
+	struct device_driver *driver = dev->driver;
+
+	driver->shutdown(dev);
+}
+
 int __tee_client_driver_register(struct tee_client_driver *tee_driver,
 				 struct module *owner)
 {
 	tee_driver->driver.owner = owner;
 	tee_driver->driver.bus = &tee_bus_type;
 
+	/*
+	 * Drivers that have callbacks set for tee_driver->driver need updating
+	 * to use the callbacks in tee_driver instead. driver_register() warns
+	 * about that, so no need to warn here, too.
+	 */
+	if (!tee_driver->probe && tee_driver->driver.probe)
+		tee_driver->probe = tee_client_device_probe_legacy;
+	if (!tee_driver->remove && tee_driver->driver.remove)
+		tee_driver->remove = tee_client_device_remove_legacy;
+	if (!tee_driver->shutdown && tee_driver->driver.probe)
+		tee_driver->shutdown = tee_client_device_shutdown_legacy;
+
 	return driver_register(&tee_driver->driver);
 }
 EXPORT_SYMBOL_GPL(__tee_client_driver_register);
diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
index 8346f0e4b92d5..6da6422082053 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -486,6 +486,9 @@ struct tee_client_device {
  * @driver:		driver structure
  */
 struct tee_client_driver {
+	int (*probe)(struct tee_client_device *);
+	void (*remove)(struct tee_client_device *);
+	void (*shutdown)(struct tee_client_device *);
 	const struct tee_client_device_id *id_table;
 	struct device_driver driver;
 };
-- 
2.53.0

