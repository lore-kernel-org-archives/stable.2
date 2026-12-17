Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518369;
	b=g6Fq23BV8WInmc9F24FSpDxP0Ck9clJtOKYVhzvnHiQ/33hWTSQTnWGJXcgT2HD+hGUO
	 YM3Tdo3Hxfo+dgoA2Z/gH3ziaZr/3Z4Sq+nZrVftTSv2avMzCDesOakzaip2sDWPvw5/+
	 9z1Eu3u6+XH4AFWAaGYJYjvShkLjgSK38xDtEW76YFZlSb7fp+kb0lM/tg2MM0DhoQ8WF
	 8QhZ+I1pmADZCcq4L/ZR3p+LXb5r/g7ftsxCggY/SGQtoZWGHHU+c+n5sQB3cmgy8QtnD
	 2cOggvml1SuXlPU8MSYQtHhhSpQdxaJZrJWugggcwT41RxESGmAJoRKbjJmRRf/uQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dFd/NVjo49fYYPO0dQkQ4jMZdK05Wh7BpMYfJn3n414=;
	b=O5ntYdzDTjgvhhq6EDySnJvFlbGR0wmZ12Au/bXLAcYDRwLQ60jnAeb1cORFhQAGW/++
	 T/2G86rXLDOgqKolEssMnf4nzogZt4I1WeUbM2FrKEBVtwduOHdnQJR38DVvMHBvWQiaR
	 Ser1ZqxSr4rRNJ+A2coO9xjXj0fPRy5xPqHPgVoYsMHOBKUUOLSDmE+UUBuPVABAssp+u
	 c78NrlojGQbdtvkM3k5VZ/WsoWBC4VR7v/RWCdCZCmPoK3l/0Iok3HHzEi+KP8SlbmUEE
	 +nxdCUE1FoHqv1M0jrfiPLAEbHU2A1u92s3akD9x0vmUjwsLltfBZXHRw1/Vrsxa7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1fuCATT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3158606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1fuCATT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8F51F00936;
	Thu, 17 Dec 2026 14:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518369;
	bh=dFd/NVjo49fYYPO0dQkQ4jMZdK05Wh7BpMYfJn3n414=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X1fuCATTeaGog7GTfLniqRoVd9AGGo9Db1tlYBhIGzbBCdns4sNpQho2DDhuhnp0S
	 MEohmEqt/dS/ZivdQElvAW6cIalWyPErCZP6Eo95wYCFGo1ycgZ4Y78/jd6BTPHRft
	 F0qHAXIACPwNM6QwhEr0f+apX/IA4Cilx0mhhxl07cXLaxHSspdvCx0AmbXBaJtlX3
	 yyzprA7XpTCat3IwKnRKdkRkhJBXKSFy59uipORCsXG86DA0IK+VB3UIebsI5HDaA2
	 c3S1oqxwLzkLk3wFyyOg+pN3W0Q3FcTYCw0ZcUxmkq+y8VJbkamkxZKAkjnYB6lAPi
	 kQEbOWrNDH0gA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jisheng Zhang <jszhang@kernel.org>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 3/4] mmc: mmci: use modern PM macros
Date: Thu, 17 Dec 2026 09:39:25 -0500
Message-ID: <20261217143804.2926754-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217143804.2926754-1-sashal@kernel.org>
References: <2026121624-browbeat-reemerge-9036@gregkh>
 <20261217143804.2926754-1-sashal@kernel.org>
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

From: Jisheng Zhang <jszhang@kernel.org>

[ Upstream commit 773a98f84dbb837b1f9a96be01826c769dc176b4 ]

Use the modern PM macros for the suspend and resume functions to be
automatically dropped by the compiler when CONFIG_PM or
CONFIG_PM_SLEEP are disabled, without having to use #ifdef guards.

This has the advantage of always compiling these functions in,
independently of any Kconfig option. Thanks to that, bugs and other
regressions are subsequently easier to catch.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://lore.kernel.org/r/20250815013413.28641-12-jszhang@kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@linaro.org>
Stable-dep-of: f552cd223c3f ("mmc: mmci: stm32: reset and restore SDMMC state on system resume")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/mmci.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 6ff3138fa7465..99c0651da9478 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -2307,7 +2307,6 @@ static void mmci_remove(struct amba_device *dev)
 	}
 }
 
-#ifdef CONFIG_PM
 static void mmci_save(struct mmci_host *host)
 {
 	unsigned long flags;
@@ -2372,12 +2371,10 @@ static int mmci_runtime_resume(struct device *dev)
 
 	return 0;
 }
-#endif
 
 static const struct dev_pm_ops mmci_dev_pm_ops = {
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
-	SET_RUNTIME_PM_OPS(mmci_runtime_suspend, mmci_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+	RUNTIME_PM_OPS(mmci_runtime_suspend, mmci_runtime_resume, NULL)
 };
 
 static const struct amba_id mmci_ids[] = {
@@ -2461,7 +2458,7 @@ MODULE_DEVICE_TABLE(amba, mmci_ids);
 static struct amba_driver mmci_driver = {
 	.drv		= {
 		.name	= DRIVER_NAME,
-		.pm	= &mmci_dev_pm_ops,
+		.pm	= pm_ptr(&mmci_dev_pm_ops),
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 	},
 	.probe		= mmci_probe,
-- 
2.53.0

