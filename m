Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797365;
	b=pG9eDRFZ2qkKjKm5Ex9RM8Rb1imLzykstAQ1thesNttAgh9lQTUoN0x6SAfDPTlsmZFP
	 KMXgr95wb8Ew4cBnPpFCEC6BdYBPTzGgjT8ymf7+yZN54CkZve7uzxWcno2epBFsRpzly
	 Je4H/LGUcd7xgQKgQ0bBJBH8vE3LB+FmIs/Za2qqa/SEMIrKpeWfjGWh31Z0JksTfa1/A
	 z0X9ougF0fMM70O288OUqQXHF+2L7TgX0pjD3/YXwQjNqYGevCLyBsdoIxKmPWLuQSPIO
	 hKuixE76UMw/65gIeVocWHVHGducd2YwvQ+APDAsQreovL92MNkrHhgtZOms+OQTs/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UuzjJ+iVV/gvPsD27vuHNlDeGjvF6jNWjgAMD1i2BhI=;
	b=RYPREVxI6dRuLJVOAnon/knN6aUqHZmF8Nj7mf4Ncpup3Le841PV8VHEakXoWqUJjxlM
	 zGl13jIUZzc09nqfqZ37aaA1g+NrxHC030/datTGUge66GghTEm5M4gb/4yPMWV8o8iIa
	 jY8Hcm50J0kOOKAoIF/rQKJWp/RECs93qvMKOr3HDXtZud8zrh5QJefSwfO4iEUX4S02+
	 B9ap5R7F17frV9L5hNxDoDbX1BHLhgKWaqkFXe/rdlwMEtDvMsElLdjQKDxn3KQupggai
	 F0asx0Lz/5bG3ae+Ox7NPNKxLUSsibI7EckmDNE+YCcRfKPJ2Rv9JD10RWBfKMpbiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmLUFGqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496CA606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmLUFGqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D0341F000D9;
	Sun, 20 Dec 2026 20:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797365;
	bh=UuzjJ+iVV/gvPsD27vuHNlDeGjvF6jNWjgAMD1i2BhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jmLUFGqtqQ8/5nSo3litiULC66DfYF0zsPEc+nTLaKj+zW83pTpRM8UYkFTjtSE53
	 l6Gns4FTD23vOhtoeV6n9ayukcNDHISAWL8j2rGj9vUkYnTC8wwzGdk0wtI3v65QjH
	 86YO1MWVC1/NTLwpQvoZEyNNX1C2se5l8vpbGkqEbM81NjN8+5ha762DmnOGpVSNN0
	 NpiizyR2EfDAoMFrYW3BRdcjsAWmxbBl02ZxdoXj0yxHq1E1+GTlzovc4jeNIHxaOB
	 F5mjV1JYbWHIliJK2s8YOmVYo2bFBkePIyChp4pFz6g2kJOCqPmh3HS/Gjc2/7yn3S
	 u0MgQredthpzA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alice Guo <alice.guo@nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] watchdog: imx2_wdt: Allow deferred probe
Date: Sun, 20 Dec 2026 15:09:23 -0500
Message-ID: <20261220200917.884290-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122019-ahoy-calamari-6336@gregkh>
References: <2026122019-ahoy-calamari-6336@gregkh>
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

From: Alice Guo <alice.guo@nxp.com>

[ Upstream commit 7707bec0811b883e0147b2aba628c69b492e3a59 ]

The driver is registered with module_platform_driver_probe(), which
tries to probe the device only once at registration time and discards
the probe function afterwards. If a resource such as the watchdog
clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
the device is never probed again.

This is seen on i.MX8MQ when the CCM clock driver is probed after the
watchdog driver, leaving the system without a watchdog.

Switch to module_platform_driver() and drop the __init annotation from
the probe function so that deferred probing works.

module_platform_driver_probe() also set suppress_bind_attrs, which
prevented unbinding the device through sysfs. The hardware watchdog
cannot be stopped once started, and unbinding it while running would
leave it unserviced and leak the watchdog core references. Keep
suppress_bind_attrs set to preserve the current behaviour.

Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
Cc: stable@vger.kernel.org
Signed-off-by: Alice Guo <alice.guo@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261215125024.2253228-4-stefan.ghetu@nxp.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/imx2_wdt.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 1223d0c38f1d2..4e9dacbd2c059 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -264,7 +264,7 @@ static void imx2_wdt_action(void *data)
 	clk_disable_unprepare(data);
 }
 
-static int __init imx2_wdt_probe(struct platform_device *pdev)
+static int imx2_wdt_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct imx2_wdt_device *wdev;
@@ -476,15 +476,17 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm     = &imx2_wdt_pm_ops,
 		.of_match_table = imx2_wdt_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");
-- 
2.53.0

