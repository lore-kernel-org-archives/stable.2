Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785457;
	b=DyZpNfzofDiS95Q0jS3V88vdO91Bwv5SG6il+P/YhiaKNZyg9R9hsZ1n4r1QPNCyxPpk
	 pWYvSBR/nUoWmNs2tVcpO5XBcoCVjhSC8neBITZYqStqeM3KQS9ec5BhybaGWE21E8Pux
	 +IVxnHH7WpaXjZw+HI8g+2xVSw0NC+RSS7jDN34Vi9VrFcHDtXJnLSbLvBiZ93dSdkR4Y
	 7jW3AyTZ1FhDge6GyewKKMQDthDDj0B4zBGS3RIaGs3d6OJ3lCAKj4/KBEiwYzlyQKRbc
	 GG8ii4GO1MkztR423sWwkvMuSUnI0QDTXMs+wjx4tE5yzo2mKQGv5ACx/rgR9WlV2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785457;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3yOqJJQ3m+XjepTLF3/zE8xhFQgn+JkD+K8sFBGMe0w=;
	b=s82Mah8r5Ba3Bdqlpyv/Tj0KV3I6bVEGVugxp6WsTFIK8I64MN1FWpZoP80BCKcFEBCi
	 d88qlnvW5ezNXuZEXMBV5zbFzPN6oITEOsK0FhKUWylQB6GY1H166gE2acxUSkHqHwDnz
	 E7rNrdRX2bPgw6xfa7/HJJwhU6dBAtdvrZQb4RcFGeCjyODLVfRM1d4MmLHbL0XWyhzMy
	 K6SnwVNzvi99gXetnGnKdfeCutRjvmsqH2yIevmXMLQ3x3ukLJIuhzlKiiIDZS+BVHgUC
	 JgArXCpWHX5xyhGF9zULkmNGuOXHQboAPT9sQczBmChFyQPvixEplSDGTmo9MrBD3lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fENFLAbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3C6606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fENFLAbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8631F000DA;
	Sun, 20 Dec 2026 16:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785457;
	bh=3yOqJJQ3m+XjepTLF3/zE8xhFQgn+JkD+K8sFBGMe0w=;
	h=Subject:To:Cc:From:Date;
	b=fENFLAbdPMp2BKqX2t2H8C922LHqrpW0nHKgG+Cnks2bSxlLKka3HZwTwt05z/b5c
	 2KUz3LhPNs0prEU+ndz8u6YC1dg2QIuPR4k9ynm4erzeNXMkxn1smVrk6GYgu/cfGL
	 J2yiA4B6y30F3yawoU0UXQAAySnEmkn4Dq7DObD0=
Subject: FAILED: patch "[PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure" failed to apply to 6.1-stable tree
To: liu1298662399@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:46:41 +0100
Message-ID: <2026122040-tiptop-barn-3d81@gregkh>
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
git cherry-pick -x 7da45eb5258e22755aa877e35053a64a207a8a2c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122040-tiptop-barn-3d81@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7da45eb5258e22755aa877e35053a64a207a8a2c Mon Sep 17 00:00:00 2001
From: Jiawen Liu <liu1298662399@gmail.com>
Date: Sun, 29 Nov 2026 19:25:33 +0000
Subject: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure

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

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index e0027459ad58..5e70997eb135 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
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
@@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 			if (ret)
 				goto clk_err;
 
-			domain->base.power_on(&domain->base);
+			ret = domain->base.power_on(&domain->base);
+			if (ret)
+				goto put_clocks;
 		}
 	}
 
@@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 genpd_err:
 	for (i = 0; i < num_domains; i++)
 		pm_genpd_remove(&imx_gpc_domains[i].base);
+put_clocks:
 	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 clk_err:
 	return ret;

