Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390172;
	b=Rf0kphr8hoIHmF9pALG81gKr49Un03rIpQ96EnpfXeN5S82+KQdI0WxPRXDRdG68vuM0
	 ovA/Gy4TASI5LzOVCBzXBbX9oHKeQ9+S8aQebatH5gHy8EicEYQq8HOeYqXzxjwaCyAyk
	 wViFQ8ps1kpQy1XydITOnHPiaDZdCTZHlFfA+HAGRDBOAtuwSphp8POb6J18Xggj9YQWn
	 IprE9QpNrDr8zGp11g/yx9G5DEGkmkiCOQJoJg2CUYr9/2skof6bYNku2Xx4LxZYMKuPE
	 ucz0WWHE2y36qSt47mLeFO/SOlg2V5AKMaWmHr+sdc86y0qOqRq8ksZV2HeLaMUWd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3dwoxTWkSOQvNHAp/07lOYcYjMeZDVxY5Pc/+hQi2t4=;
	b=FAWGFGZXJGomV8IHsaL8RayFkGiVyvLYKPCI6owz+0lK36jYqOpVdNOCgJqHTdH1cXfh
	 1CY3F8BMkvrVVnO0LrYM4uyLsvz9gbLPQ6W+U4mXbwEwss2t3Dva64ME1icezeCACOJqj
	 XOc362ubyxrw0FgylFgAazMtYQW+HXya/zd/Q+53G3Xis8vLQ0UP56FoG7ca8II1NyvVY
	 bF8qZXKHfwY5y3JqLeEEtzDXFZP4oBZR33vC3+V0SryWCiinuTmxTPON8nPbWNB8pXKiu
	 MErKlF0erPrOod2NJHwRmBbOEnellIi4MeBhkwTNeM5Rd5WiN+k22AzzqSHfGfo3p+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWbHDj6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6E3606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWbHDj6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7CB51F000C2;
	Fri,  4 Dec 2026 13:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390172;
	bh=3dwoxTWkSOQvNHAp/07lOYcYjMeZDVxY5Pc/+hQi2t4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dWbHDj6wWXQjJG8H6MX4wp6OSACzj/TBx/sdhL7SqWBPR5dgxuHqdZy9SQ7u++FFW
	 OUePifboEjzulybe1R+pxgmxqJI5x1UmhdiskanK6cA6BEqOlOlKYlDyO5TzGN1CRy
	 OK9qY9ehS6FB/q5l3JoNS4k2FuPVG2fDtdKnXhNk2q/Ir9sfy0VVqhCseUG2evd6vA
	 uSbZw3s1FPw8gc+l0oQNZmhPFZm+/Su5y1mj4ceGncevOG3kC813LYmj8iQDGniTFQ
	 I+04+3ys5qmYWRBkWgUv26PfUIMXhxDLcDrqZIvFoLqHVM4q7bv7aiqF+m++1ifTmm
	 Kmt8zImj9fd0A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/5] tee: Add some helpers to reduce boilerplate for tee client drivers
Date: Fri,  4 Dec 2026 08:16:06 -0500
Message-ID: <20261204131603.3126555-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120349-ivy-angling-cb79@gregkh>
References: <2026120349-ivy-angling-cb79@gregkh>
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
index d65d47cc154e3..51379f7fc5d54 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1405,6 +1405,22 @@ const struct bus_type tee_bus_type = {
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
index 88a6f9697c890..850c03b2cdeac 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -322,4 +322,13 @@ struct tee_client_driver {
 #define to_tee_client_driver(d) \
 		container_of_const(d, struct tee_client_driver, driver)
 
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

