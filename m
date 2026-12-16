Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457339;
	b=czZDR8xBTRxlEjhWvpGohvWACstLPA52ntYf0y/OCmzkcWSVUr8NBaXWPyn4deGX0F60
	 m4qJ59uXxQLZW03GC2lVN9WbiebwEdHG8vyNhTDJreWR3FPci3bhUIKAXdgIKLPpa41ni
	 xISYAwKU8Cbrt2trDnGpyUbMPSrdbGKajIYooNQ4vKLX0PmC7mNnaFVQpACvEzHcqbqqj
	 zWykBGZ08kBMizBAat0w0DaLGIi6Dqsi1roWiGrXmZCVpHdyF1+v9LEn2pQcQlZGHi1aT
	 rFJSCgcSYyh/0yWXupVYXn8W0Ylny4xOwoxRK3wYm8V537Kw04cEE6GxrOQnjEEZxmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i18R2kF9A6a+3WbW4OEy3uLoyZtslqS4SMwTEfcpxk8=;
	b=KMyYIJ9JY7M+Yt84CG7nsxqeHhFaGQkqOqmFjqfhMbg/tTqjrkHF+prgjSI5N2aE5zK7
	 ApckG11HPn+PWk9Mu2xVZWb56I+wFlW7V1wfcCGI/7Gp0dLCiwleDFXNsCecOv25Cel/C
	 MzzGKE0VHIDYL6RmcjgzkmcUPUqeFrqK2qZmBWQCbpyCVrqZDQ6YeQ8I9sh0JMpQlufKa
	 MUVPDL6n4by7SZRCJj5Hgj1XntAEYxLtFkPtJBNCveSYZHACU9TEunsP3GMncx+1wI0BM
	 liOrFYeDhCZKIY0nNvfUzwtx6UHoojBAKT3CVZE4Hm/inm3o6fDc+5urMPfnihuJuKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADcqD7Nx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D2B606A682
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADcqD7Nx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A1A1F00936;
	Wed, 16 Dec 2026 21:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457338;
	bh=i18R2kF9A6a+3WbW4OEy3uLoyZtslqS4SMwTEfcpxk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ADcqD7NxgdzG3b4hjQ7RE0WGmLjnQELZDCErvgKKiHz2Xrgpfs+xwubSAPfgDSzBv
	 hYjojptNDu55/eiY7FAXEqb6ElwYe1z2ZNBUm4ncLkHFAbgkDF1cp8DZ6YlDEXsPln
	 lkQpEKI/wizAg927fnYtvmaVORsdmvTHQYLeYGDs5VDke3RShZivd9HhDlHTtekw7I
	 hZNxHNTrWzyjue8eJfdyxs1bxSXkaDg4zvcteRYe9Rs97iFDl9dw1CUE1bY3LPlWc5
	 CD+h1H+X9MdyV+n80+vH+GP4P+KFS1BjgHoKLCvxbHqCgyscwPJ8jUemNoDJEWffLb
	 dvuetBCnS1b3w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] clk: samsung: exynos5-subcmu: Defer probe until power domains are available
Date: Wed, 16 Dec 2026 16:42:17 -0500
Message-ID: <20261216214131.2053275-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121546-turbofan-baffle-3615@gregkh>
References: <2026121546-turbofan-baffle-3615@gregkh>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit 5fbe2d229bd3738ed63c7c9177466ad6bc130f18 ]

Sub-CMU devices are added to their power domains with
of_genpd_add_device() during exynos5_clk_probe(). Its return value is
ignored, so if the power domain provider is not registered yet, the
sub-CMU device is silently left outside of its power domain.

Since commit c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular
platform driver"), power domain providers are registered only when their
platform devices are probed, which happens after exynos5_clk_probe() has
already been called.

When a sub-CMU device is outside of its power domain, its runtime PM
callbacks race with the power domain state changes, which might result in
losing the proper hardware state. In practice, some clock muxes are left
switched to the oscillator instead of the respective PLLs.

Fix this by deferring exynos5_clk_probe() until the platform devices for
all available power domains are instantiated. Since the probe function
calls __init code, return -ENODEV if a deferred probe runs after the init
sections have been freed.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Cc: stable@vger.kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/20261030075325.517182-4-m.szyprowski@samsung.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
[ sashal: Added of.h instead of of_platform.h because the latter was already included. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/clk/samsung/clk-exynos5-subcmu.c | 25 +++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos5-subcmu.c b/drivers/clk/samsung/clk-exynos5-subcmu.c
index b48cccaeb84ec..a79040c6fdd4d 100644
--- a/drivers/clk/samsung/clk-exynos5-subcmu.c
+++ b/drivers/clk/samsung/clk-exynos5-subcmu.c
@@ -5,6 +5,7 @@
 // Common Clock Framework support for Exynos5 power-domain dependent clocks
 
 #include <linux/io.h>
+#include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -153,13 +154,31 @@ static int __init exynos5_clk_register_subcmu(struct device *parent,
 	return ret;
 }
 
-static int __init exynos5_clk_probe(struct platform_device *pdev)
+static int __ref exynos5_clk_probe(struct platform_device *pdev)
 {
+	static const char pd_node_name[] = "samsung,exynos4210-pd";
 	struct device_node *np;
 	const char *name;
 	int i;
 
-	for_each_compatible_node(np, NULL, "samsung,exynos4210-pd") {
+	/* Deferred probe might run after the init sections have been freed */
+	if (system_state >= SYSTEM_RUNNING)
+		return -ENODEV;
+
+	/* Defer until all needed power domains are registered */
+	for_each_compatible_node(np, NULL, pd_node_name) {
+		if (of_device_is_available(np)) {
+			struct platform_device *pd = of_find_device_by_node(np);
+
+			if (!pd) {
+				of_node_put(np);
+				return -EPROBE_DEFER;
+			}
+			put_device(&pd->dev);
+		}
+	}
+
+	for_each_compatible_node(np, NULL, pd_node_name) {
 		if (of_property_read_string(np, "label", &name) < 0)
 			continue;
 		for (i = 0; i < nr_cmus; i++)
@@ -177,7 +196,7 @@ static const struct of_device_id exynos5_clk_of_match[] = {
 	{ },
 };
 
-static struct platform_driver exynos5_clk_driver __refdata = {
+static struct platform_driver exynos5_clk_driver = {
 	.driver	= {
 		.name = "exynos5-clock",
 		.of_match_table = exynos5_clk_of_match,
-- 
2.53.0

