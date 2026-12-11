Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026283;
	b=ulQcBo4FGonzRQgU9m0O6L/scvogtmRjFenjVCqsXrRR+AK5DugOsWLRAy/3lCZqIFfY
	 jhT/MXfvA6XLtOlyD0EMT0xnfsagmzkXG/d4+huhCOL4dlpDIgQqco+ox1cKR85+2gnzd
	 A3E2/jCp2DA8rRVTCO9d1qSTsfscPQ2DDtkHwfe5fSXlnpQzeOZuRCd7QEu/wPujg6yUR
	 pVuwMy5Rs6WG7PplF+diRwS0wSOFtwXCydhybndpbV2/ZyWvUPnxIt5kjdvdlEpdCiWzn
	 fSskp0/DheYjRIeAxUOVpqeb2jSzwraAajxLYL/a3xtVXnrBiDTxvydVPdUY0aCr2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5istc6TnZt4w7YbZD7c01zLW/7cgPi+saNRkRITD2Rs=;
	b=wbH1WSnjyjOPSfnpL6glWjBTsULhhu4FBJmdR2hJ7TfI2OtiTZYanBOppHJa7nHY4Z2X
	 O/e7X4I44VwqYuV7IRW7ZzkQ2bufyQTUZh/ZU4KRJtONCVN5Ga/8MCPFqdEM2KdSB8WMs
	 hB3pKqT7FSf2mTPSYRUIxlgmKlqMCByrT42DGZgxJrotcfXAuOoeCSA1z3ab5K+1TShWI
	 PDK7MtJXe670mDlZpooXmjYBOwELdiBbgmu+4YHxO/PeLzBA9hUkVCL9GoGB5QYZH1wyM
	 X/rxLpyTj5rELVGUchpFleSEZXeZEndAOcVMtw9jKdXu0d6Ff69kInrGcQjYffe7tsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nq9BH/Hq";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4E9606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nq9BH/Hq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso12533065e9.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026281; x=1797631081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5istc6TnZt4w7YbZD7c01zLW/7cgPi+saNRkRITD2Rs=;
        b=Nq9BH/Hq3JH9XvxbsJKkgjXKClaeHjh6/sFfRVjifOcyqPBqkm6CEb+d7iBnkfE4VE
         UjQ/V87kVaM9tdITd278BAnww6Q7zBSIS+e+mvLetomAbzRWQd+kTOklgb2fMeeb9M4e
         YtlVQUMjcJ66W9hue6WxwwP8NEZk0urhvfOklS32H2kVdx8DOHdItLQxrvWGKvnuUurq
         gMqJFzjKSdR4DjJkIhWijPqiC+FQgHy5ykHPpnofEzj8+9605DK7k5o6nZewfQWKXb77
         QKi8LtOl1InVP/ZYBaJ9MZnxG+JtjawCXjpAWk2zaASs5FTt/2aCCkwh9H311v7p6VMl
         jStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026281; x=1797631081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5istc6TnZt4w7YbZD7c01zLW/7cgPi+saNRkRITD2Rs=;
        b=sBxTqzHRE4sYzSZCUaZmDsF0pSGuom6ftYpow4O9TiRygq5Ahi/Dvi7CfTvpGeYUK+
         t78YaSyisSUpkQBYh1MLaNHlK5gMhZePhRo6dkEb+m9Qj0uV2q/CyE2ALtPbfrbN14WF
         Swd7ePsHv9zduOnBwWI6YmGyDzxhEusULaeOw7lS5CQh851u31yWpRBfsGEONCJEfgkd
         ZEjcZt0yYp3Wp6yPYptWNvneO5Tah0CHm5CYw41u68njMVW2Ctry5m93j979uXDe3LPx
         O9KpeX/ErQD8BwmHJ8Eqx8I+05CS0s2NN3Tds0mhMl50mLzQum0/Y8nk3uSclyPJMirz
         Yjxw==
X-Forwarded-Encrypted: i=1; AL+hErHA/k+Qs7+ErSDg5W0wQHnTEZFO+fXPBSUDxkiJlqRaBQaOi5nmJBmvjbhiMbib4VQrIkdHmBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hdl8dELpYttu2YikEiFk49APOybbFLP936viCAALMM8jFuDC3
	dOeGrtTK3oeQZ04fNB4JKu0xWTswAWs1mSAhCXVQEe/g0HisuncMtFhP
X-Gm-Gg: AZFdTZez4WcV74zn/my2w3XD4cGBboB4jVu1P4RQnX7OAqv7oHiXQLWF1/DS32xQlR4
	2OLbe7u28+DWbUqfNRv7N8tBpXw1BqLRtA77eGV/aG+FkaRplZ6nPH0vZ39k8MzA8VUWduX6ZWg
	uxJzfSlbpYvFjK7hGJynycHeAd27XUSssTkbYxv2vuMlC9lNJ7t46Wm4qWuDpQgRPLDEBgva7rd
	wLt/BoO06bBy5X2YPKS03r8Ut7PoxBhdJr1c6YJyxUaDllaLaIi/DkDx9/v9s5C6hIt/8rUyRXQ
	KqTgdlGvzD1xk3s1k5//CmH8dY5rjt37jzAEMh8lewVD8Fr69zT6MI+UlnVu5pjjPpICdelQsmb
	SB0owX26VbBwV6ig4tmC3h7YqHlEYTLVi+mnf06PSdy6gNbDH3ehjTtNkSvjceUvIRinjH2Cw3N
	JmMWdohoHQGWDGmNbCwJ/HUDiZC2TUiqidVM6fZIRd2pEDb9W2WtsjVguet8Y4wBPfK0nxXizCT
	ZUHPIgxI9tycEgPlZT/WWpq5NGIYSGweUN7Nw/YEsFiBWCFVYuyIhCnYWRdqgfbprF84dlKxY0L
	Sr3PWL4BAj/tUYvb0KUfbI1rcdhM2pl9PCRVBZORQ2XcVYXCnKE7CAY=
X-Received: by 2002:a05:600c:c173:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc27b8fcb2mr85853335e9.20.1797026280927;
        Fri, 11 Dec 2026 13:58:00 -0800 (PST)
Received: from vitor-21h1cto1ww ([2001:8a0:c4c6:f00:19ef:241b:a094:3f5e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm57393505e9.10.2026.12.11.13.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:58:00 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Marek Vasut <marex@nabladev.com>,
	Adam Ford <aford173@gmail.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	stable@vger.kernel.org,
	Advait Dhamorikar <advaitd@mechasystems.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Peng Fan <peng.fan@nxp.com>,
	Alexander Stein <alexander.stein@ew.tq-group.com>
Subject: [PATCH v3] pmdomain: imx8m-blk-ctrl: fix suspend/resume order
Date: Fri, 11 Dec 2026 21:57:50 +0000
Message-ID: <20261211215751.510915-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vitor Soares <vitor.soares@toradex.com>

The GPC domains behind a blk-ctrl are driven with runtime PM on the
virtual devices from dev_pm_domain_attach_by_name(). Runtime PM is
disabled in the noirq phase, this is why the ->suspend callback exists:
it keeps the virtual devices runtime active, so the runtime PM calls in
imx8m_blk_ctrl_power_on() and imx8m_blk_ctrl_power_off() do not fail in
the noirq phase, while the genpd core powers the GPC domains off and on
through the virtual devices. This requires the virtual devices to resume
before the consumers of the blk-ctrl domains: genpd_resume_noirq() of a
consumer calls imx8m_blk_ctrl_power_on(), which accesses the blk-ctrl
registers expecting the bus domain to be on.

Nothing orders the virtual devices in dpm_list: they have no parent and
no device link to the blk-ctrl or its consumers. On i.MX8MM the VPU
codecs resume before the virtual devices and the CPU hangs in
genpd_resume_noirq() of 38310000.video-codec. The system never resumes
from suspend to mem; with a watchdog running, the board is eventually
reset. The same happens on i.MX8MP with the media blk-ctrl, where the
CPU hangs in genpd_resume_noirq() of the MIPI CSI-2 receiver, and with
the VPU blk-ctrl when the hantro-vpu module is loaded after the blk-ctrl
has probed.

Add a stateless device link from the blk-ctrl to each virtual device,
bus domain included, so they are suspended after and resumed before the
blk-ctrl and its consumers.

Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
Cc: stable@vger.kernel.org
Reported-by: Advait Dhamorikar <advaitd@mechasystems.com>
Closes: https://lore.kernel.org/all/CAAPs2HTo=4+AEw1+vcU6c9vt_O2BfF+gv3FFvx9G3KLLzCOsHw@mail.gmail.com/
Closes: https://lore.kernel.org/all/fccbb040330a706a4f7b34875db1d896a0bf81c8.camel@gmail.com/
Suggested-by: Lucas Stach <l.stach@pengutronix.de>
Co-developed-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com> # TQMa8MPxL/MBa8MPxL
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
Changes in v3:
- Rebase on ulfh/linux-pm next, on top of the boot-on series from Dario
- Patch 2/2 of v2 was applied for fixes; this is the remaining patch
- Collect Reviewed-by and Tested-by tags

Changes in v2:
- Link the bus domain virtual device too (Francesco)
- Add the per-domain links right after attaching, before pm_genpd_init(),
  so the error paths stay symmetric (Francesco)
- Rewrite the commit message: v1 described the ordering as a
  parent/child effect, but the virtual devices have no parent; their
  dpm_list position relative to the consumers depends on probe order
- Explain why the ->suspend callback is needed, as asked by Ulf on v1
- Add the i.MX8MP media blk-ctrl report from Advait
- Drop Lucas' Reviewed-by, the diff changed
- Update the ->suspend comment, the order now comes from the device
  links
- Rebase on ulfh/linux-pm fixes

v2: https://lore.kernel.org/all/20261126164058.2373605-5-ivitro@gmail.com/
v1: https://lore.kernel.org/all/20240418155151.355133-1-ivitro@gmail.com/
---
 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 31 ++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 680a76b49ac4..0b70797e758a 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -341,11 +341,21 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 					     "failed to attach power domain \"bus\"\n");
 	}
 
+	/*
+	 * Make the genpd virtual devices suppliers of the blk-ctrl so that
+	 * they are suspended after and resumed before the blk-ctrl and all
+	 * its consumers.
+	 */
+	if (!device_link_add(dev, bc->bus_power_dev, DL_FLAG_STATELESS)) {
+		ret = dev_err_probe(dev, -EINVAL, "failed to link to \"bus\"\n");
+		goto cleanup_bus;
+	}
+
 	bc->power_nb.notifier_call = bc_data->power_notifier_fn;
 	ret = dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to add power notifier\n");
-		goto cleanup_bus;
+		goto cleanup_bus_link;
 	}
 
 	if (bc_data->boot_state_readable) {
@@ -406,6 +416,15 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 			goto cleanup_pds;
 		}
 
+		if (!device_link_add(dev, domain->power_dev, DL_FLAG_STATELESS)) {
+			ret = -EINVAL;
+			dev_err_probe(dev, ret,
+				      "failed to link to \"%s\"\n",
+				      data->gpc_name);
+			dev_pm_domain_detach(domain->power_dev, true);
+			goto cleanup_pds;
+		}
+
 		domain->genpd.name = data->name;
 		domain->genpd.power_on = imx8m_blk_ctrl_power_on;
 		domain->genpd.power_off = imx8m_blk_ctrl_power_off;
@@ -417,6 +436,7 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 			dev_err_probe(dev, ret,
 				      "failed to init power domain \"%s\"\n",
 				      data->gpc_name);
+			device_link_remove(dev, domain->power_dev);
 			dev_pm_domain_detach(domain->power_dev, true);
 			goto cleanup_pds;
 		}
@@ -473,6 +493,7 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 	for (i--; i >= 0; i--) {
 		pm_genpd_remove(&bc->domains[i].genpd);
 		imx8m_blk_ctrl_put_boot_on(&bc->domains[i]);
+		device_link_remove(dev, bc->domains[i].power_dev);
 		dev_pm_domain_detach(bc->domains[i].power_dev, true);
 	}
 
@@ -481,6 +502,8 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 
 cleanup_notifier:
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+cleanup_bus_link:
+	device_link_remove(dev, bc->bus_power_dev);
 cleanup_bus:
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 
@@ -499,11 +522,13 @@ static void imx8m_blk_ctrl_remove(struct platform_device *pdev)
 
 		pm_genpd_remove(&domain->genpd);
 		imx8m_blk_ctrl_put_boot_on(domain);
+		device_link_remove(&pdev->dev, domain->power_dev);
 		dev_pm_domain_detach(domain->power_dev, true);
 	}
 
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
 
+	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 }
 
@@ -518,8 +543,8 @@ static int imx8m_blk_ctrl_suspend(struct device *dev)
 	 * can power down our domains and more importantly power them up again
 	 * after resume, without tripping over our usage of runtime PM to
 	 * control the upstream GPC domains. Things happen in the right order
-	 * in the system suspend/resume paths due to the device parent/child
-	 * hierarchy.
+	 * in the system suspend/resume paths due to the device links to the
+	 * genpd virtual devices added in probe.
 	 */
 	ret = pm_runtime_resume_and_get(bc->bus_power_dev);
 	if (ret < 0)

base-commit: 054c7e3b45d84e3f710471756775a3fe0740cd17
-- 
2.53.0

