Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992288;
	b=BEAkpb7iJgWpTYJkXvJ1fP7PcUN9XIUOLL3mr0OhBKWNKG+GM8SDzWj/SuZ/pRCh9QJS
	 uUbgOu/lsW5pRB/6wwy5+YHstVHP5Jg3SzuCU96ocxFY+p9p5BXL9QM5MfuiydKjxFu18
	 f74NwHyXRfPRL97J+XgdynopyHozHdmJqDjALI6vkDNpOUNOjx9PC3yajD7VIeFmrI8rV
	 JDu00KGPtKxS/0+ycoCOc8V6FKRpTlKpOUkErfa/VjsOI8Kurf+0zU8hes4bc7Yf7hMZN
	 IRQr/LXXo8RY7oQpZ3JX5SrrevCrVGv7v3cQm6PjxL86gyqbo9KMvTTQt9mwmKWJiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
	b=C8uCALZA22EOn/BF6cJnJeiiPtWJWKk8OkIvOM/sb6NRDFrPgoy/Q2kpIxC6/1VOOxJN
	 cK6FK1nlCgpTBMQ8V/1gJ/4akZAEviEjxso7jTv9x2ujNN7EoJJVAWnxNhDM2kPASRXla
	 Q8JHYYpe+PFxPtoVlRpg9kOu/10qtvCL9lMYNLvwH3HFuahuUMNzjiXHm+B9+ejqhFQqL
	 FECp88gp6VqRUJvA+8VlGXjEK8o3FbGui9ytvmsqZ/Nk7W/8/gw+LOvk/Uaq4yJTBvo8P
	 c+K+qcVrKQqe54/PIqy/H4g+TdYAXp4TsfoQQjsn4A1RunFVQq6Jx9FRpBJUiZd27oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=59dOlkSA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C47606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=59dOlkSA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so511272f8f.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796992286; x=1797597086; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
        b=59dOlkSAwysUJ/+1JR2AC9hX3akQWegRLDrp9J5qnhjOzV22Kbcgm73RSUjHMbE5/k
         eNsanpmbi+sk5I+kx7ngKRPfvgzzoXI20H4AvQOSGF6ikvvw6Bbtz+PjDCnlIYOXkmXE
         VU7RcBljSdXXoG27nyhA3B6w8z/yHWEWETTDs9+LBEiY8ibUiU0Ama30Ns0EmPZxZfa0
         +X+ACdAAMqVji0mvFP2/18hJ9+IDgTsPf2Py6a4yn8equ+GL9Md22z169bnx4QIlzri5
         RakVyLSrt+/YGWfMkTIcHjS4d6ZJ2XFcYi/NM2yrEqMejjp1IJo2ouTQ0oaXAksE78G7
         PLpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992286; x=1797597086;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
        b=kOPFMgfZ0amlHJQiRTmnVAuXk921M6UnjBMTzj8GqMmXKAqTRFS7o/rs0FxAkMZ7Lk
         pCchpdJLNM3clCzBP3VSYL6qpCKVwKqY5OPRr9tHFmA6vzLDe6BV/wBeMeYiETZwjqAm
         YBX2Xuk2sFgDt5X735AR2VfNwxdoY4nnsi7TzKOhv8vhCdXR/U4ebF3WL01twENMEWpA
         Yicr0wzvOrl+HOBVR5lO/c1407eepUJlBfjON+RF98vtZTCj1zS9jtu0uv24JaRqORAh
         A+TmNER2dECaaxk0WLbleM2pqLWIUyELnpbc62P+XCJJHnBldVYq8QrTKUpkUV12Gs3h
         gxsA==
X-Forwarded-Encrypted: i=1; AL+hErEAqzaDKYDkgbY8qzCx+o5nthU/ML8TRuWb/NmgW7ZnaTJCqthlU2WaGAgyBOyUaXka2PPIGPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8rM6N2zXrFSKmHBGZ3PjGMKgOhBQnZkjOpCQ0bLQv7ydcLmOi
	tl8+DgfuMKFFFRZtrN4XbqVIGrRQAZ49oWX2R6OJzt5ysr95WWCPRnyYR71s0H5P9Fs=
X-Gm-Gg: AZFdTZc2+4pm0tO/eabHjXBCjNYbnkanGCT7tgCgoW+hp11RxtTqBmAPLzaMFI++9Kt
	u6xHYEqTgjafyWeh3VQB5lRcPoJY8ol6G4ZoOb2SDOpJj5yLiTy6GyUd6F2qXGFxv6kqSCe4xWh
	AvlFupfoqTJiiWHBa4IKHRzhrvwn4jMz3VLG1qaCa3+GqiLMKgExMCG9SWNxKllFNimz90qfihV
	aW2OdOEtE+w4z3wabkzb2GR9UkYL8Z0H1uW+PXy4sd9SAcljX7tRA1FokEGs8t49KH81BdWgqfp
	MJui5ZyKEMLiRnjMFMjW+n0+AzE0uDdcSFZI471YHGqaGpXUJQkCEHd/yw6fk7OReIfO7/NyoYT
	ybXtNYY6CMsfzNvus99p0gs9nv0BJyS/AmD3jtU9m7wleKpROG+mujsjVA21xBApyxabPiWXxge
	MJBox62DFSTgd2QNsH7Kzm5MsUq1CtEogkKphY78+GmV0dKUlaUD6DtzR5OrOKUTk28ijvKJZah
	HcBOARIfNpVOWkE0x62TzuIz1rUyQN+Y5KYPTybSk8EHMa76V0tMQ6Xti3ZEpOW34xQfcjlNNuh
	iYTjgNKymG/deD0Xo1j4U6g34QPAF38gp2x4zF0L+OQlat15EJHyg182lLeAkMAhVGFZ7jrsY88
	FOjv662Z0QdAImrsR+1FiPAY+6vmBcQ==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e3409496e8mr4468173f8f.56.1796992286484;
        Fri, 11 Dec 2026 04:31:26 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm5099356f8f.59.2026.12.11.04.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:31:26 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 16:31:08 +0400
Subject: [PATCH net v3] net: stmmac: dwmac-rk: Stop the DMA on shutdown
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
Message-Id: <20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Nyw7CIBAF0F8xrMXwqDR15X8YFxQGiw/aAKWap
 v8urTHRxLi8kzvnjiiAtxDQbjUiD8kG27oc+HqFVCPdCbDVOSNGmKCMVNhfsB5uUuHQ9FG3g8O
 8VpIUhCizpSj/dR6MvS/mATmI6Pg6hr4+g4qzNtcaG2LrH8tyokv5z0iimGIgohacVkJzszdX2
 3XgN++FxD4MSn4ZLBslZQoMl1Upim9jmqYnKf4Y5g8BAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6689; i=alchark@flipper.net;
 h=from:subject:message-id; bh=dHGIwf+IlHnh5mzNUjUk+GKGcR7cbELlMobyxiC9qBs=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLvxWZdVSwojU79WPMP5U1C3k/ZvPMfPVrpcm3zr0tX
 zUN7rP/7ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqDYoZGSZv3fP4km+70EzuTL7/k/N4WbJy+iW8n0ReFu3rufDvYQMjw6rzybP
 3+cRFrfSdvNZOY6FNo0izpHhyZKxiWcD3xSxnWQE=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Close a running interface on shutdown, so that the DMA stops before
kexec hands its memory to the next kernel. The Rockchip glue driver has
no .shutdown callback and nothing else on the platform bus stops the
controller: received frames otherwise keep landing in buffers the old
kernel had posted, until the next kernel probes the device and resets
it. Put the shutdown logic in a helper in the platform code, so that the
other platform glue drivers can adopt it as they get tested.

Don't rely on userspace taking the interface down first: "kexec -e" from
kexec-tools does, unless given --no-ifdown, but "systemctl kexec" issues
the reboot syscall itself since systemd v261, as do initramfs loaders.
On an RK3576 board with the link up and LAN traffic flowing, the next
kernel then fails to unpack its initramfs ("ZSTD-compressed data is
corrupt") or oopses later, with frames sent after the handover found in
its memory.

Leave an interface armed for Wake-on-LAN, by the MAC or by the PHY,
alone on power-off, as closing it detaches the PHY and asserts its
reset, while a running DMA is harmless once the power is cut. Check for
it under RTNL, as ethtool can still change it while devices shut down.

Drop a pending adapter reset, as its dev_open() would runtime-resume the
device after shutdown.

Cc: stable@vger.kernel.org
Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Testing: on an RK3576 board. To make the problem visible, kexec with
--no-ifdown while another host sends frames to an unused unicast address
and the old kernel's interface is in promiscuous mode, then scan the new
kernel's RAM through /proc/kcore for frames sent after the old kernel
printed "Bye!". Without the fix, the next kernel failed to unpack its
initramfs, hung before mounting the root filesystem or oopsed, and the
scan found such frames in pages the old receive ring had posted. With
it, 3 of 3 kexecs booted with no such frames.

The Wake-on-LAN exception on power-off is there because dev_close()
ends in phy_detach(), which asserts the PHY reset: a board waking from
power-off through its PHY would lose that, while a running DMA does no
harm once the power is cut.

The other platform glue drivers will follow through net-next, once this
reaches it.
---
Changes in v3:
- Use the helper in dwmac-rk only, leaving the other glue drivers to a
  follow-up through net-next (Maxime)
- Point Fixes: back at the dwmac-rk driver
- Leave an interface alone on power-off when its PHY handles
  Wake-on-LAN too, and check for that under RTNL (Sashiko)
- Drop a pending adapter reset on shutdown (Sashiko)
- Mention "systemctl kexec" in the commit message, as systemd issues the
  reboot syscall itself since v261
- Link to v2: https://patch.msgid.link/20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net

Changes in v2:
- Move the shutdown hook into a stmmac_pltfr_shutdown() helper and use
  it in every platform glue driver, calling it from the dwmac-sun8i
  shutdown callback too (Maxime)
- Leave an interface armed for Wake-on-LAN alone on power-off
- Point Fixes: at the original driver, which every platform glue
  inherits the problem from
- Link to v1: https://patch.msgid.link/20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c     |  1 +
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 30 ++++++++++++++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 01fec12aa16a..1bb4833964b1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1813,6 +1813,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
index fc5c62b77588..8a997331898a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
@@ -17,6 +17,7 @@
 #include <linux/of_net.h>
 #include <linux/of_mdio.h>
 #include <linux/phy.h>
+#include <linux/rtnetlink.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
@@ -913,6 +914,35 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
 
+/**
+ * stmmac_pltfr_shutdown
+ * @pdev: pointer to the platform device
+ * Description: Closes a running interface, so that the DMA stops before
+ * kexec hands its buffers to the next kernel. Leaves an interface armed for
+ * Wake-on-LAN alone on power-off.
+ */
+void stmmac_pltfr_shutdown(struct platform_device *pdev)
+{
+	struct net_device *ndev = platform_get_drvdata(pdev);
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	rtnl_lock();
+	if (system_state == SYSTEM_POWER_OFF &&
+	    (ndev->ethtool->wol_enabled || device_may_wakeup(&pdev->dev))) {
+		rtnl_unlock();
+		return;
+	}
+
+	netif_device_detach(ndev);
+	if (netif_running(ndev))
+		dev_close(ndev);
+	clear_bit(STMMAC_RESET_REQUESTED, &priv->state);
+	rtnl_unlock();
+
+	cancel_work_sync(&priv->service_task);
+}
+EXPORT_SYMBOL_GPL(stmmac_pltfr_shutdown);
+
 static int stmmac_bus_clks_config(struct stmmac_priv *priv, bool enabled)
 {
 	struct plat_stmmacenet_data *plat_dat = priv->plat;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
index 6e6561e29d6e..6da0f0d403d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
@@ -27,6 +27,7 @@ int devm_stmmac_pltfr_probe(struct platform_device *pdev,
 			    struct plat_stmmacenet_data *plat,
 			    struct stmmac_resources *res);
 void stmmac_pltfr_remove(struct platform_device *pdev);
+void stmmac_pltfr_shutdown(struct platform_device *pdev);
 extern const struct dev_pm_ops stmmac_pltfr_pm_ops;
 
 static inline void *get_stmmac_bsp_priv(struct device *dev)

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

