Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517214;
	b=opszPJj8ZPhdBOBe72OsnbCicHZWGZqEE7fUJ342VHDwgx78eJ9uUl5W6TB8eeeMeXGf
	 ciD5MrcuOdCfmIGA2WFt1lvaUw31h1+2yENX7m7NA+OTJgf9M1tOUFSzEX+WNCcHHsN3H
	 M42aKyFhvYeqI8DyBSJRg1uxCzlXZg1KVkuTkJD863j8PhNlhQnGv6rToywYvPm5IcyEk
	 LbnNduGKzvnsHLqDse/pHu0K17lp/MHIIgPLj6Oj9ksqBE2gyAHk+Hzbphl2ApXfbhVcJ
	 DHTsK4g9xsTJR7N6IMJUAtL39bcV5b7bQwQgvA3r1LraNX+X+CwYfnRMyLLSsKYIo2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2Da8++ua3D+ypk7rGOUwcamhY94GlJAJqbW0pYTFpjs=;
	b=NZhFI2NcG0iP1AhkcNdgHAZZQc2RcSAx1j8WLdFh8hJwlvJxq1KoBRvSgLosAuVW3Y+R
	 ecsniHSa/Ba5EXVCq6NOw97BqjGccFmYdGC9V06tfRmYkFSy/iU07Kl5xpNWY96l1W7QZ
	 KxAmW9Zov/03W4Je/FuL9yXpdKR70Y2FaCSNlLp73L+8MrN5FuwRneTKDkyu/CMwn51SS
	 GKIPLtU1sCNiEs51faxvfoCsS8Dhhnjwe+KCp+Z05yQExYBBXfGDqZ4Ac+Uczy8G2suY+
	 lWZMwKPjcXth8MIzgB5NzZMcZX2TKBTQhwSzdBqVk2p8/2rKuUMsDeDYt/aGwnL2PKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUnTDoLA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E721606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUnTDoLA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7411F01565;
	Thu, 17 Dec 2026 14:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517214;
	bh=2Da8++ua3D+ypk7rGOUwcamhY94GlJAJqbW0pYTFpjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RUnTDoLAoev86a7qAM1hp70zIKWazUAM4Kv+6JL292dtGXOcBHSPp8YXdX0RShuu5
	 45HwYSNFS7c/optPnJ2k38h48uhyRO4795ujax4bJ6BsoA2WbBrAViewNmTf/8q+C9
	 t6UrNny9YV06w6+N0Zj7byb60o5cl8OTVon5snn5dZh8obqts3/5/y5qQ7MZw+pl7m
	 /ctSlSXSQ3BpXoD2W06Eu5U01Lk4B9kKHaHTIK/20ogDNSpZQm8fiHzBCbwddC5gDO
	 LGBJUvs+oMG9LlAnkYBtuWj1tA1B39wMaPK7Z2sHti4ypfMOUxh619xVUspgAk1nTQ
	 X6CtvBtM04HFw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jisheng Zhang <jszhang@kernel.org>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] mmc: mmci: use modern PM macros
Date: Thu, 17 Dec 2026 09:20:11 -0500
Message-ID: <20261217141901.2916424-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121622-overstate-lunacy-8c90@gregkh>
References: <2026121622-overstate-lunacy-8c90@gregkh>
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
index c6e81ca09283c..e1c2ed3b4654c 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -2532,7 +2532,6 @@ static void mmci_remove(struct amba_device *dev)
 	}
 }
 
-#ifdef CONFIG_PM
 static void mmci_save(struct mmci_host *host)
 {
 	unsigned long flags;
@@ -2597,12 +2596,10 @@ static int mmci_runtime_resume(struct device *dev)
 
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
@@ -2691,7 +2688,7 @@ MODULE_DEVICE_TABLE(amba, mmci_ids);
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

