Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811954;
	b=f8pOwfvaQCuzgyzhqW7ZlhKEmRjTNkYZfI/C7sCzRFWnXqFKxfT++d5fXa9CcWrDPCcD
	 LKPGUzKO/ofGaOzx4xHhTfu1QYezlgAE09xuKsom4WX8wD+56k6MuBbeVjD+1QdelARs5
	 uJH9laxBMXZc6dpbF2Mphys3as+mzaxteoZLzTdL7xzrhZGgiY4KdMwLzUX+3EyylYZFF
	 c/KlbLgHeSIQOxY1ZCp0g14WGkDBGkdpoIOkMyWaBbmxjI7DBNgOttpKs7ulz3bwhz4HH
	 RvkRWJlkfS5DBrqL+RVcSBqoob26JpUcQzwrxbkvsby+tkwM9gi1PXYRal9o5FwoAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QbPOvHVXs2RX+BngovKqONhBxithqB7jPwg6xKfKyfs=;
	b=f29KklN1unhi2BXaOQLhTmtR8L2b0fnvPeVGxzQ0/3CqOlSvoFx0bLZbj9vhIVmE1OdT
	 pk7gmMCjS16QZdx0CwFQOE9d8m7Jm1JsqXPljRgEdlArpHQZMC43WzBqxk6U58OuFLR+e
	 B12I/UiieszcvxOAnRAXiH9Wqd4SAzraa2IAL/P1fDNXKDnq1xCEM/OtBCcTg8qgZlcek
	 WL9yjH5+6zlbrLtj3/Hb7L4zY3u+1GUAsxm6KZ8gFxpvaCgjScFr0liciuSzoIAt8M8li
	 1i78WrY710M9gGq+4uLUFr9l3shDyl7MkqmcR3t0SSQ/KUH80YOmzKd3g9V5GJFaGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GB2tggQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237FE606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GB2tggQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D051F000D9;
	Mon, 21 Dec 2026 00:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811954;
	bh=QbPOvHVXs2RX+BngovKqONhBxithqB7jPwg6xKfKyfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GB2tggQvNPcMREQWaPrKVdb0/RE/Gpel4GMk03KU0ShRGV114zHdU15e25rshtdkU
	 rCDLi1j8d7Ky+DbY+CYvTxgrKJszMdZM66j4pYfD2r3egjmFxEj8Y+48T/xDSW35BT
	 Zvmuiyb2P2sIVlCszyMETbSYkLE9ryBmxKlQyQfeeR+kky4HyL1ZEds2kiIXEJGpZn
	 CeNDyffzyNU21DS4QrOlG7pXiOaIuYQN51npagYhZ+fMYZAU/yQeAe+miZHktkN4kh
	 s4pSRwfVXfniAopMH8ETKBI+MBKPFvKPxDV8S0X6cVcZpFguw0ByctKE7zQNCmV3Pg
	 NpSeE9UCYht2Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] pmdomain: ti-sci: Set PD on/off state according to the HW state
Date: Sun, 20 Dec 2026 19:12:31 -0500
Message-ID: <20261221001204.87636-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122003-attach-scrubbed-dae2@gregkh>
References: <2026122003-attach-scrubbed-dae2@gregkh>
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
 drivers/soc/ti/ti_sci_pm_domains.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/ti/ti_sci_pm_domains.c b/drivers/soc/ti/ti_sci_pm_domains.c
index b21b152ed5d0f..313c642be0f1e 100644
--- a/drivers/soc/ti/ti_sci_pm_domains.c
+++ b/drivers/soc/ti/ti_sci_pm_domains.c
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
@@ -165,6 +182,8 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				break;
 
 			if (args.args_count >= 1 && args.np == dev->of_node) {
+				bool is_on;
+
 				of_node_put(args.np);
 				if (args.args[0] > max_id) {
 					max_id = args.args[0];
@@ -190,7 +209,10 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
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

