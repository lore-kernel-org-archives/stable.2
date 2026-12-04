Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390475;
	b=GQ/t/rDbhgFnPBpXfZJb7ROD3a0FcomhnFhmXqlqH0LC2EkaGR6Hsb1ltKS9yf4JKiCh
	 MRWNLKf/D82oF6s96jMxz2GGXAzD3ePgDKp+8qTey0o8X9jR/GU+ukVJkiIdXr7JUQ0K/
	 AejJR/63GhcszaO9oaJpfKF8BUDXTX8/qpFw43CfuA9TxPTZG+OJxo8VckL5yN/o3MdO0
	 stAkIvLIPj3sVjRKUlLuRGbpIbXPETviKySsiYYgeGvQJHDu+6GFY9FIjkatigpKo/vb2
	 FeSlizlZ8AR9hkbqy5NU1VpXe8VrzAQPKYAja6Tsk4aY4idfFlK51jYRdbveu4p2Lqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/EqJiNlL5YJ2ArmFGZGOo3UR67/AZp7Ue5H45XGf5qo=;
	b=VBOmzWMHIVszJzoX9Aa9etQCEdQDV9m4p9RUq6PsSyPNeMHnfT9R33tsO0/D5EUaQdX2
	 Q6bag+TKXvY/kiY2pT5hUrZvoEjNgmPvX9cCq4dVu3sIo4AvD34MSURTuMIOUrxXZyke9
	 MSLbgkc8dPRDhuxtDj8HpzwypomtPJyHbm7FysN3kjP2Ik23af2YDjlPAd7tFSMycUg5b
	 S3EZBQ3z0w5mghaDICOm/2HOSbkuAZWZ4nBIQMrdjWIxELLHm/v3UE+eE6Xulfn2kPFw5
	 LDN8VgBoqgNnVqAjWZhAj5w4EIv/XpQUa+T8pRyAzehw/0JkNjKfJsSJnH2lv0VW+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICqmDCC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B84606A338
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICqmDCC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5EB1F00937;
	Fri,  4 Dec 2026 13:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390474;
	bh=/EqJiNlL5YJ2ArmFGZGOo3UR67/AZp7Ue5H45XGf5qo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ICqmDCC4ZLXAgAGDGlpq/CxW6ia6Ro5khwH9Qf6R1HhI8xdxUkinY6by9k9e7YLZ8
	 zovLCQFXAUbkF4r4PavG43TYldOCg5XmJweJGci6rgaujgXBuwuQJ4BKpOS0YsG8FM
	 IvyHIBNMgJMks3RcC0iJyI5hysBNTRROFjdXEUZO4KDlp+sLZxe1Bli02X8DaUNbMW
	 ZNod4TbxL8rB0zNKuo8LHBqvUDbXms5lj1sy770OPmqOMpjWG4wSKMr3NyXp9gPio7
	 +OpeXOhS0M63JoMEICIdHb4p5jC7kaqwdYZtokDkeTQ89f1nhZ7UPT7YcXI10S3DRt
	 YHeiWkifEFBeg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/5] tee: Add some helpers to reduce boilerplate for tee client drivers
Date: Fri,  4 Dec 2026 08:21:08 -0500
Message-ID: <20261204132104.3150260-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120350-nape-five-95c1@gregkh>
References: <2026120350-nape-five-95c1@gregkh>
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
index 133447f250657..1483931900b39 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1241,6 +1241,22 @@ const struct bus_type tee_bus_type = {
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
index a54c203000ed7..0ca142e827bc9 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -300,4 +300,13 @@ struct tee_client_driver {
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

