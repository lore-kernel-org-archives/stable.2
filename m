Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814445;
	b=Jra7Xyltdq8DRoa07G5+MPR81uhXWmfBuiAErSVWVvMe2X3h9eSknbQJpm3QCkjxhGw4
	 /MySCrsipPj5ESJmTgvGJyMnoSGjy8iOVbC9DPiyyVz0uyCBXhHj4uy+dCWO2hgk/ZZRO
	 erLG7ufmYoCrO3RFGgw43nPlpVPTL/zqL6LRY74pKRtbjTkjycHQMGBjR0go6NneAQik4
	 HaEF9VJdjO6cIcM3VPFfw5UfGIXjEelbx92jG+wjzF3xYPsHuJYgKFRUrEV5RM0z5pidz
	 SQttr2kS9QexT9k/Ks0z/ezqIEySGxWgA2MpSqskTBSkVvLoatFuEcG2+kzw0riqCkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
	b=mqDZjJh+4ZSrcFL6sf1OwCVlu4CgJNI1jPHzFONIdcTgtu9mfV1WPQHgMY5K8OplhVaZ
	 rHd1BO3qmtJGaZr2NwhPgW8tNk+qaP6adP+gms9eZNDoMF35EhcSz9CNeymBcV0nFz6xB
	 k/6gIoKNUfdlKc9Gbb+wvWQw8hQ8GXVoci1eaUAcADqLtEuS1suqVbMzEqJK4Z/pwlU57
	 nVqcLbnSPRPkxbAcd1y+WdSrkwyjLjXItSgzAEGygFKwGDV651caO42RCgpwwjuSBy01Z
	 KH6lNIuSHCBxFI57x40Q/jxM6OtDPRUqyAgLOA0KnRJvqZMSdVnCPt6I1Pqvf8Ybk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cgpN+FzB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADF2606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cgpN+FzB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so6438855e9.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796814443; x=1797419243; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
        b=cgpN+FzBS3C+Zb86+S6qkDT/x5n1NPAnS5yh0WTTGHyaPVlnxJLWBFYVAA+ARk6qww
         gilpbc0Y6Bp6vBA+P4q2Ya0qfqFEoYrlBUxYTFRQ/qyi88pDNCDFwnUAfdGvS8h4r7IN
         I2dwhhNFyHbZ3Xpop9SYVSS2JPN8koapl39NVaycZh1sS4x5TwB+044bBZwcymi1f2g6
         rSwxF9OBLBRViCdpOVGhkmF3h1dKxwanEJp0iDLJCcY9UYStR5sWIVeh4QT7nXLMG3Na
         RTu8YjKzyvoCJraqTuyVzhf4wQIrz6kg7G76oqqQ55vHdRZLW/vslKvNe9Qbo3BDGiMM
         kIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814443; x=1797419243;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
        b=OsxyHCg4VFqF/XwaK6pf2qTZrbRS4AQaBenuCj4qNZTo6GezzlSNeJGVXAh9Bcoz1I
         CZOxy/O8JL8oN0tXlKFF+puWhdGviDs3jb9rBsxk3DlksYd1ZwGy53cTwFDg4FwK1j3Y
         2CtvULGizvrPuJUjb4nMTazb161IoUWxJW1AP/Ky8AbsOHKP3YqxYDmF3RRTNA2MImzS
         GTIBi07Vs5TROIcfDK2EJkPsoDsvCm/1g6RB/VLkOpTsrOB3gbUOZ7PnaFBXNcpqnBPk
         /9ubmCxTqDvMKq+wNyVg4tccSmW5HLfSz/ukHKg/gQRR2y7WqnBLYxFG7oWDrQyY3aPA
         Y4jw==
X-Forwarded-Encrypted: i=1; AL+hErG9bCi0he79R1kp5hLZ/LQNgywbwyER0ye2TDjbcvmSAkcfoqzVapucmCG7GuyqXvIuq6C6lrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JA3WtfUrBP+3dYJJxAPTEhL9V7db8sWVpJRjblI6xDbHb4BLG
	kEoS+Oagy6bxNblLsH+pvNgn1gbd4GGSINksnO3KkSIrkBl/RZcXaz790eTNieZ6pb4=
X-Gm-Gg: AZFdTZf+LCYDlM6PwdENTWHP41CHyGgrQvtJDcuAPlpRzbKlZCrInWqnR2eQVPL7fTn
	g1ba45hZb6fqN52mm5oqO5ikJ0FM/4lj1YtN9Azrhw439ELorTEa9bTAKMxX2rMCj0H7yzMhgtr
	yJb/z9l/bELSKoa0jjSmpIA2/23/snzmbIbYMXk4IXGzxuU6MzhzAz0gcdJ6k0aEVI7nT0wEXx5
	043VGcU3nZyJj0d+WH2gJtBWTGlgKgpJoYdGo6ZOE2VPEL5mDgydjDBnxRKjg33lFA8oJrlRr7F
	bLaAC8KbsXSsWep4A+tYpgRP/h/5pA+KOLLWCxtu49SLb/GR7jWU/GoBd8LS5BCR1/82ISKtmhU
	d69iBo8cY0oq9uvAPe9nf/Juy6J1woMugB6aipJsY8ltjFMKqTv1MA07piNMNAWaIaeHxttLbZa
	rioJnirQgqOSmRFux+/CNAhGUf/5hmPUj2XScTPtofTTHq0TA1MIDFmm0KC6/bqBch9LodovEGp
	B6jwrx9g821n9Eo1gs5l4b9D0rejYYYoUrTt11fWTCgykOcfHHzALQcJt+D0zfreGi4CNJvJRJM
	BTbrlGO/nkAx+P9MsbhTGFTrLVJ+NX60g160rvaOLFzdNwiUG2ZacWIDhtvOTPQmncgxyQbDOCj
	Ioi+DOosR
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr47121135e9.22.1796814443077;
        Wed, 09 Dec 2026 03:07:23 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm41355325e9.0.2026.12.09.03.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:07:22 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 09 Dec 2026 15:07:10 +0400
Subject: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAwAf2Xk2UBap6C/Ij50aeai2EnTucHYv
 1v18Q7uVjDJKgbnZoUsbzUdUwW3a4CHkG6CGiuDJ390nk6YHxjnZ2C0YSpxnBPuOw7UEnF/cFC
 7V5Zel9/zAkkKXP/Spu4uXL432LYPaKVTtHoAAAA=
X-Change-ID: 20261209-rk-dwmac-shutdown-3bca0400cf51
To: Heiko Stuebner <heiko@sntech.de>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2788; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZgxTrm8zyNro6BKk9TjF4rhMrEAQjeMHTn0s4HAgISQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLmqVyvD7z895dr02rFO6oO1/cLPVRuzPfOlbsQUTl0
 aiv+/dt6JjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqFxgy/HeZatnEYTtnYv/67utVLvr+WV7XN9Uv5qzX+qruuHjX+zUMf7jDq2b
 6FLUvm8k43XWZtD+7WeGBaIXw2NyqjR84T5zbxQEA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Close a running interface on shutdown, so that the GMAC stops its
receive DMA before kexec hands its memory to the next kernel. Do it in
the glue driver, as it lacks a .shutdown callback and nothing else on
the platform bus stops the controller: received frames otherwise keep
landing in buffers the old kernel had posted, until the next kernel
probes the GMAC and resets it.

Don't rely on userspace taking the interface down first, as kexec-tools
does by default but not with --no-ifdown, nor an initramfs loader that
issues the kexec syscalls itself: on an RK3576 board with the link up
and LAN traffic flowing, the next kernel then fails to unpack its
initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
frames sent after the handover found in its memory.

Cc: stable@vger.kernel.org
Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 01fec12aa16a..8cdcad7887e3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -14,9 +14,11 @@
 #include <linux/phy.h>
 #include <linux/of_net.h>
 #include <linux/module.h>
+#include <linux/netdevice.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/rtnetlink.h>
 #include <linux/delay.h>
 #include <linux/mfd/syscon.h>
 #include <linux/regmap.h>
@@ -1789,6 +1791,18 @@ static int rk_gmac_probe(struct platform_device *pdev)
 	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
 }
 
+static void rk_gmac_shutdown(struct platform_device *pdev)
+{
+	struct net_device *ndev = platform_get_drvdata(pdev);
+
+	/* Stop the DMA before kexec hands its buffers to the next kernel */
+	rtnl_lock();
+	netif_device_detach(ndev);
+	if (netif_running(ndev))
+		dev_close(ndev);
+	rtnl_unlock();
+}
+
 static const struct of_device_id rk_gmac_dwmac_match[] = {
 	{ .compatible = "rockchip,px30-gmac",	.data = &px30_ops   },
 	{ .compatible = "rockchip,rk3128-gmac", .data = &rk3128_ops },
@@ -1813,6 +1827,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = rk_gmac_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

