Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809753;
	b=vZAdVXHOdx2zhlo0Jziyjr9TKrW656JU/7Vh5UqBSIAIx7HFbgcu8Gklt9LqV1n0r8oH
	 N9RnN+QKaM3HWiujxWAPFQRe9sH2MkNcmd4psEzzM029RvJgdHMSZ3I81/hPxiNQUwihF
	 AQKy9HyKqTvWJCZRRVUb63a/tgusUNuepfPgGQcfGj0k+Or13JQnFdJLP7MCqsLG5NiWZ
	 Gv8E7Hne0IBNRj0gPVlGdETTPvQzrTWDDyRmKc5wxZfYAecuRJ+FWlnpnsAs+CtjaHsWg
	 xy6XrY4MnzQWuDxFHx7R/B/bwFh8X+3ysO9F23UJZIsTZoURHlYat4y/3UjdcVdb1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UUIrO2E8+hA3ICAKKhjjaE/+x6WwDHgz6AAVlakJ0e4=;
	b=wlfnhU6nEdwddS3fJhoLmCFWQ/9Vf6eX1w1lZmHlko5vOXVeg9Ip1jHBMFZhSgc61rzE
	 hyxJeOS0F4y8RMfxCZLQIqY27AtDjWoFfUeNBUjfKdcd5BJbmaFrh3OD0SvdAqjz2I/Yh
	 xJ5LHVCLK4yUUUgGkrSIQ6TVzpnqyl90uHJv6259SjTitK2XHnA6UrZOM7dk35+fQcMu/
	 NfiDjnJOQB44AZ7HMQVuDmpRN48snCllEoVqc+oq7SeBJDRbc9tP0B1e1ZR0pM0vKUxPi
	 xWpoGqoiuBSSbNnMtEPg9BJpuPmJ9DI5ANmHnAxJzabeAp9tBz2xvMhqQEqUzyUh/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNk4ftJ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB866606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNk4ftJ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E360D1F000D9;
	Sun, 20 Dec 2026 23:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797809752;
	bh=UUIrO2E8+hA3ICAKKhjjaE/+x6WwDHgz6AAVlakJ0e4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XNk4ftJ+o9DjrOYdFAuNWUz50lXflREoEepZoTE6o4pnlmDxstFBFr7LbcF1TdpYg
	 pIVJ8mRBVMqi8rQyhxwaPh5kkgYeRI3VSzwOWQ/L6xemzK7RmeYKPGNzeHaFZJ0jqJ
	 XWbDRy2EZfDHOrhPtixJ69r/jUqwqk5UF4oSnkTHFiVPhvTS9LaljS+SS/sYdLP+QC
	 +jBP15yKEPfS2FJqwGbwV0e9g3NJHno+GY4naHy6PSm2huR5iIxa9iWb2zkp6MIDh6
	 RVM/VPbPc43Q+gHRQ0adbtZr+ypa8H61u95d4Iyji/fPj2xj2K+n4SlDjE5LnmJtFE
	 LAzvsiTSA7h5w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jiawen Liu <liu1298662399@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: imx: gpc: Abort power-on on reset clock failure
Date: Sun, 20 Dec 2026 18:35:50 -0500
Message-ID: <20261220233543.3607967-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122040-tiptop-barn-3d81@gregkh>
References: <2026122040-tiptop-barn-3d81@gregkh>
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

From: Jiawen Liu <liu1298662399@gmail.com>

[ Upstream commit 7da45eb5258e22755aa877e35053a64a207a8a2c ]

The i.MX6 GPC needs the domain's reset clocks running during power-up
so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
GPU clock can fail to prepare when it uses a PLL3-derived parent and
PLL3 times out waiting for lock on first prepare. The driver still
requests power-up, disables and unprepares the failed clock, and reports
success. The unmatched cleanup can trigger clock framework warnings.

Abort before issuing the GPC request if clk_prepare_enable() fails.
Unwind the previously enabled clocks in reverse order, call
regulator_disable() if the domain supply was enabled, and return the
original error. Have both DT initialization paths release their clock
handles and return the error before initializing or registering the
domain.

The tool traced the error paths,
ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
with generic PM domains enabled and with PM disabled. Runtime and
hardware reproduction were not performed.

Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/imx/gpc.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/soc/imx/gpc.c b/drivers/soc/imx/gpc.c
index 788fb71beb2c6..db2135770acad 100644
--- a/drivers/soc/imx/gpc.c
+++ b/drivers/soc/imx/gpc.c
@@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 	}
 
 	/* Enable reset clocks for all devices in the domain */
-	for (i = 0; i < pd->num_clks; i++)
-		clk_prepare_enable(pd->clk[i]);
+	for (i = 0; i < pd->num_clks; i++) {
+		ret = clk_prepare_enable(pd->clk[i]);
+		if (ret)
+			goto disable_clks;
+	}
 
 	/* Gate off domain when powered down */
 	regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
@@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 		clk_disable_unprepare(pd->clk[i]);
 
 	return 0;
+
+disable_clks:
+	while (i--)
+		clk_disable_unprepare(pd->clk[i]);
+	if (pd->supply)
+		regulator_disable(pd->supply);
+
+	return ret;
 }
 
 static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *domain)
@@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 	}
 
 	/* initially power on the domain */
-	if (domain->base.power_on)
-		domain->base.power_on(&domain->base);
+	if (domain->base.power_on) {
+		ret = domain->base.power_on(&domain->base);
+		if (ret)
+			goto put_clocks;
+	}
 
 	if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
 		pm_genpd_init(&domain->base, NULL, false);
@@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 
 genpd_err:
 	pm_genpd_remove(&domain->base);
+put_clocks:
 	imx_pgc_put_clocks(domain);
 
 	return ret;
@@ -378,7 +393,9 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 			if (ret)
 				goto clk_err;
 
-			domain->base.power_on(&domain->base);
+			ret = domain->base.power_on(&domain->base);
+			if (ret)
+				goto put_clocks;
 		}
 	}
 
@@ -397,6 +414,7 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 genpd_err:
 	for (i = 0; i < num_domains; i++)
 		pm_genpd_remove(&imx_gpc_domains[i].base);
+put_clocks:
 	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 clk_err:
 	return ret;
-- 
2.53.0

