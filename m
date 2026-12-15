Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355685;
	b=nCnD7O8N4CgtFEKG+oEM9BIS7dbz39/sDyGLSkX247jgPvl3BW0S16Y+dS6/J2cNFnJG
	 cWLwcmco9zPBpDFKd2d6OxMwLLTZfJ+T0wcv5Kdu0kqlrzKc9HLNX3pyMR+lp2WIAdr9L
	 N0/JNqxqYxbTaLUcEQnCRVU0zl3BPADuqyguen2Pwtc/dVcP06ptyx0Y5gBuijMi349dY
	 zpNx+WkpVQClTdDbupdNHv3jwjKYJVATP7dEeSnpiaTZjopH41a8blAH8hnYCkq4sXXvm
	 k/4jM+d96jTQxDl5R7VcMpTvO2dr1aT3OCz8fnnzlOzw2XX+IQL6vtbdYybMzygZytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355685;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Iz2FDshEmTfwobUlD5y0cI2RSOEOu0Ey8EbWjAdNP8k=;
	b=J5VlxC+kn/xbJp+cvIy9LafJFoc+xOTKE6nz1IFvFz20eE9W7GIeGybwFwcX3C5FmQ+U
	 cDOP9FUNvtBc8EeoL6cARIXzs5kvY+QIXpM2MhfXYLQMSS7xbT2Xf0RhocE/oPcXtCMTf
	 2k3BMhxDYp9qFFxICb7NJy5V61tm0RnPq0Uh4f2hz1LBMoCy8Ie/Xtxi/hJV6wxDI82by
	 qCKpBpAw5bsM+UduP6J98UVPj06CDIYrcns/BEcEv5D5W0ex6ObjZtes7leWeK+RvAEhe
	 TA30wnYl1Sz5dtZuPrLnGkSR+OcPG9RDTeQKbHzIurl0js97VL0K7D5j/PQgC2Y3PZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQIIU+oB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDCB606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQIIU+oB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7290A1F00936;
	Tue, 15 Dec 2026 17:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355685;
	bh=Iz2FDshEmTfwobUlD5y0cI2RSOEOu0Ey8EbWjAdNP8k=;
	h=Subject:To:Cc:From:Date;
	b=iQIIU+oBLg+2IFB/4dG5LGDWPhmh4AnMZIz1rE0pYkXBmDvY325j1baYlyo5lLdC0
	 DtBXVANTVMT+HwxOc81c+qKBf9g17Q1AOIluQWmy47nDOEo3VUrqlNzbcuh/Vcy7LT
	 VeaFi8NT7vABYKeFD/L6fplnYegrJO3sbphydo8k=
Subject: FAILED: patch "[PATCH] clk: samsung: exynos5-subcmu: Defer probe until power domains" failed to apply to 6.1-stable tree
To: m.szyprowski@samsung.com,krzk@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:22:46 +0100
Message-ID: <2026121546-turbofan-baffle-3615@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 5fbe2d229bd3738ed63c7c9177466ad6bc130f18
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121546-turbofan-baffle-3615@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5fbe2d229bd3738ed63c7c9177466ad6bc130f18 Mon Sep 17 00:00:00 2001
From: Marek Szyprowski <m.szyprowski@samsung.com>
Date: Fri, 30 Oct 2026 08:53:16 +0100
Subject: [PATCH] clk: samsung: exynos5-subcmu: Defer probe until power domains
 are available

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

diff --git a/drivers/clk/samsung/clk-exynos5-subcmu.c b/drivers/clk/samsung/clk-exynos5-subcmu.c
index 1d7eb98b72cf..faa59c65a033 100644
--- a/drivers/clk/samsung/clk-exynos5-subcmu.c
+++ b/drivers/clk/samsung/clk-exynos5-subcmu.c
@@ -6,6 +6,7 @@
 
 #include <linux/io.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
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

