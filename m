Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811401;
	b=m8AtmYS9bKaYOXb/uotYlg67hJkxAOHRajaqEZEccVAyJd8jX6ow9ykCGLgsF9PtFC0W
	 z9CJWvuo++V0EWS31hcxC4uH+QZgVeXlBXs9X9bu/l7iz6mpeV+Y2FcXXaxGG+DLLbQDQ
	 zeigoFYvw9rqwv5d3OmxLP2SZQIWXdkGYDtn1cq/tRfhjmKCXe7x9vFoF3KMNtzbjkD2B
	 CvQWkOA9t8QI4d6ItmW+1mMELmF4Fg5SCGmrCbjE0VapNS5D2nfi+AGzWgixgmacjMClm
	 0Mb8t4CnckaThTzenM/QvOuidphH0dwJT31+nzipqxlkAYK0rh8VHsv9BkVrkSDKawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RHurhkTFE9N2T6mTBBbZGsf/J6RjWPKTdh+19uORrG0=;
	b=ncw+CP9yg3/0izkQLE5Pu/KqIWUIDBJgRmqAkYkyUSsK2m7PJlvSyqy3s6oX7e1yWwE+
	 NDvevY6lmFrLmYvp/kUWxSyEdxzySi6bhgfzVqTXs3z3C3g5N1O+GRUNVJjVWOcq0xXjp
	 CM6vw7wNsplJuUKh+9Rlo66wl2Dh74qHGZDqwKZCd0zLkZGmkA3RnaHa2TXugMOTmolqy
	 os+Mwt60xOe7STp2t+m4CbcasM0Po3w6N+hgp74AQju1wU+FpE7rviftAqsanQg4iIglN
	 4VeSUZDnbCidNlRF5U3I388fkttF1ycpTFRYVEmyy5tDOGbmBvx9PAJxSlMpAbcomXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BJ2FA/ob";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB05606A32F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJ2FA/ob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28691F000D9;
	Mon, 21 Dec 2026 00:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811400;
	bh=RHurhkTFE9N2T6mTBBbZGsf/J6RjWPKTdh+19uORrG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BJ2FA/obQuc0VjS+lhS9w+0jQ7Hiw3F2eUkXUClUpoyrytHX+i6Rsgw/p/ksqOIa2
	 VblTGc2K6oCVER2j6pAgU6BOSQ5RreJl79gwGOncGsLwyCFR2bqKsWHhRGihl3V3Yr
	 KsgxvQHlG3Mhb6mYtgqBAnDLTJPaMzdNd25a4UFdESyrY6PKm5CC6i2EzbJFWzdgZu
	 ajK6GFY0kObh69Qb2mSkzV/tb14eD/03ECig+NBSPSQ3YgzWutVYoQrjlGCUs5Aoh5
	 f7+RSabXONQDokksINtv7dpIMyQTJq6f8BGb6s0xJsBBCG0ls30I/rJa1yyyQC38kT
	 JqZKzQr5C0iHg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] pmdomain: ti-sci: Set PD on/off state according to the HW state
Date: Sun, 20 Dec 2026 19:03:17 -0500
Message-ID: <20261221000245.4125922-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122003-stinging-radiation-1bed@gregkh>
References: <2026122003-stinging-radiation-1bed@gregkh>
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

From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

[ Upstream commit 0b5fe1c4ab3c2960b8b978122eba810f37f87aee ]

At the moment the driver sets the power state of all the PDs it creates
to off, regardless of the actual HW state. This has two drawbacks:

1) The kernel cannot disable unused PDs automatically for power saving,
   as it thinks they are off already

2) A more specific case (but perhaps applicable to other scenarios
   also): bootloader enabled splash-screen cannot be kept on the screen.

The issue in 2) is that the driver framework automatically enables the
device's PD before calling probe() and disables it after the probe().
This means that when the display subsystem (DSS) driver probes, but e.g.
fails due to deferred probing, the DSS PD gets turned off and the driver
cannot do anything to affect that.

Solving the 2) requires more changes to actually keep the PD on during
the boot, but a prerequisite for it is to have the correct power state
for the PD.

The downside with this patch is that it takes time to call the 'is_on'
op, and we need to call it for each PD. In my tests with AM62 SK, using
defconfig, I see an increase from ~3.5ms to ~7ms. However, the added
feature is valuable, so in my opinion it's worth it.

The performance could probably be improved with a new firmware API which
returns the power states of all the PDs.

There's also a related HW issue at play here: if the DSS IP is enabled
and active, and its PD is turned off without first disabling the DSS
display outputs, the DSS IP will hang and causes the kernel to halt if
and when the DSS driver accesses the DSS registers the next time.

With the current upstream kernel, with this patch applied, this means
that if the bootloader enables the display, and the DSS driver is
compiled as a module, the kernel will at some point disable unused PDs,
including the DSS PD. When the DSS module is later loaded, it will hang
the kernel.

The same issue is already there, even without this patch, as the DSS
driver may hit deferred probing, which causes the PD to be turned off,
and leading to kernel halt when the DSS driver is probed again. This
issue has been made quite rare with some arrangements in the DSS
driver's probe, but it's still there.

With recent change from Ulf (e.g. commit 13a4b7fb6260 ("pmdomain: core:
Leave powered-on genpds on until late_initcall_sync")), the sync state
mechanism comes to rescue. It will keep the power domains enabled, until
the drivers have probed, or the sync-state is triggered via some other
mechanism (e.g. manually by the boot scripts).

Reviewed-by: Kevin Hilman <khilman@baylibre.com>
Tested-by: Kevin Hilman <khilman@baylibre.com>
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Signed-off-by: Ulf Hansson <ulf.hansson@linaro.org>
Stable-dep-of: c98b3663acd3 ("pmdomain: ti: Unregister TI SCI power domains on removal")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/ti/ti_sci_pm_domains.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 4449d36042c22..32593e78d54b6 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -126,6 +126,23 @@ static bool ti_sci_pm_idx_exists(struct ti_sci_genpd_provider *pd_provider, u32
 	return false;
 }
 
+static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_provider *pd_provider,
+			       int pd_idx)
+{
+	bool is_on;
+	int ret;
+
+	if (!pd_provider->ti_sci->ops.dev_ops.is_on)
+		return false;
+
+	ret = pd_provider->ti_sci->ops.dev_ops.is_on(pd_provider->ti_sci,
+						     pd_idx, NULL, &is_on);
+	if (ret)
+		return false;
+
+	return is_on;
+}
+
 static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -161,6 +178,8 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				break;
 
 			if (args.args_count >= 1 && args.np == dev->of_node) {
+				bool is_on;
+
 				of_node_put(args.np);
 				if (args.args[0] > max_id) {
 					max_id = args.args[0];
@@ -186,7 +205,10 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				pd->idx = args.args[0];
 				pd->parent = pd_provider;
 
-				pm_genpd_init(&pd->pd, NULL, true);
+				is_on = ti_sci_pm_pd_is_on(pd_provider,
+							   pd->idx);
+
+				pm_genpd_init(&pd->pd, NULL, !is_on);
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
-- 
2.53.0

