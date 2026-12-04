Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390797;
	b=PzAq6xAiAkL1IHSGfHoUTjpCrZRWXVOROlXnfq4klx8W+kH/gxkEPyKD2unj/0pizJ5C
	 WQGr4zjFbKqdVAzKCWafnYdChNPbh+FhXeUBaLlcz5iY3DU4uakMXfQvwM44rY0qZSd4K
	 gxvn4gJWRQC38BirM/rJL41JWSZJ0cpzXBt/9l7kR6k6fwjAe6lE7V2PXeLHsathfEx7T
	 md6P4df1kI3Gh44eBVwmfYpZNql2ZJHyJgbqPLvWxsTVYiJoIyggHakl56kkl1XuRNWyj
	 B13atNI0BY+gXy1NxP34lexMZMnMbXR8hhwDjAwrvRcphdskg/eZk4DrMQhHXCvdzhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v59DnPQGlYzH4OgblJlieasYS1gvbnr7WJ8l1/fh1d8=;
	b=J+NjhGVT/RyMNeyoApEQHzDG9bUCm4ty5uoAXl9+ttLJjHG5QltdxoYePX6Q22gmnzGe
	 5HLTLLOAPXDIdkAOWicTuFBRxfpW7spA52+UsFsIGXi0Kt/ZRYRecQCaXEzMBAo9vs71I
	 zqXr0qvxhWLboXIZ3y7vu7uks76VenvTZ1/FHNMRLcF5qMZ3wxS6693yL+1BKbBCmZ8xG
	 a7Wa3UmqPik0BoCjYRIPoroT8sufDAF1lLN+6kZxmluv4BEWzuJmUBjsiX/VAisAh3Q/q
	 UqABcRjz7mB6DXGE+2wmPSakBBjM6v/QODpR8IBan2dKG6npBeYuOEmpcCTdtqh+V5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFigacZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89C7606A336
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFigacZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38ED1F0092C;
	Fri,  4 Dec 2026 13:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390797;
	bh=v59DnPQGlYzH4OgblJlieasYS1gvbnr7WJ8l1/fh1d8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CFigacZMClZBWc+RL+zzU5cZTcru3pbveSLRMQ3ZEPJk+asVtz2Ag9M2AD302oa7f
	 kjbtg69WZ0vUCWyGzhNAPyLzhrzpICRr+dpw509kXyutF8fAKa7Ba4AA4OcmOmRaPx
	 x42EQd6rW46qbtBs/bZPtI6C2iUkCTYJe+hn9x0A957Jn/IpekWHX9nN226XS1Mqwm
	 2bjcCZoioc2wLZbR4zq7PMj6nwfYr1RkqAFye+XQh90gKhPiFYXPjMwhxzfvVQsEvJ
	 Gu3VWTpCliOfk7edthguRKf9+ad3ZfROq/FcMesMOxioomR/R7vxRYEDEwUgOHx8ES
	 yWAmb+fQ3IQCQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/6] tee: Add some helpers to reduce boilerplate for tee client drivers
Date: Fri,  4 Dec 2026 08:26:29 -0500
Message-ID: <20261204132625.3155943-2-sashal@kernel.org>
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

[ Upstream commit a707eda330b932bcf698be9460e54e2f389e24b7 ]

Similar to platform drivers (and others) create dedicated register and
unregister functions and a macro to simplify modules that only need to
handle driver registration in their init and exit handlers.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Stable-dep-of: b8d381d5ed79 ("KEYS: trusted: TEE: Synchronize session lifetime")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/tee_core.c  | 16 ++++++++++++++++
 include/linux/tee_drv.h |  9 +++++++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index ae4dadbb73201..e4794ee57c254 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1223,6 +1223,22 @@ const struct bus_type tee_bus_type = {
 };
 EXPORT_SYMBOL_GPL(tee_bus_type);
 
+int __tee_client_driver_register(struct tee_client_driver *tee_driver,
+				 struct module *owner)
+{
+	tee_driver->driver.owner = owner;
+	tee_driver->driver.bus = &tee_bus_type;
+
+	return driver_register(&tee_driver->driver);
+}
+EXPORT_SYMBOL_GPL(__tee_client_driver_register);
+
+void tee_client_driver_unregister(struct tee_client_driver *tee_driver)
+{
+	driver_unregister(&tee_driver->driver);
+}
+EXPORT_SYMBOL_GPL(tee_client_driver_unregister);
+
 static int __init tee_init(void)
 {
 	int rc;
diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
index 29d2f5291bfad..8346f0e4b92d5 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -507,4 +507,13 @@ struct tee_context *teedev_open(struct tee_device *teedev);
  */
 void teedev_close_context(struct tee_context *ctx);
 
+#define tee_client_driver_register(drv) \
+        __tee_client_driver_register(drv, THIS_MODULE)
+int __tee_client_driver_register(struct tee_client_driver *, struct module *);
+void tee_client_driver_unregister(struct tee_client_driver *);
+
+#define module_tee_client_driver(__tee_client_driver) \
+	module_driver(__tee_client_driver, tee_client_driver_register, \
+		      tee_client_driver_unregister)
+
 #endif /*__TEE_DRV_H*/
-- 
2.53.0

