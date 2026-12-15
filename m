Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337956;
	b=lw6MUr/nJebPK+Q8QLKjlZOIYXUNYzQk+C6rhjp7k0+FXicoOxxcxgFXLrUTE+/NtcKO
	 zh9d4t7TuaYjCme/+Lp/Urr8TbZybl0oNLYAg/2yqppN6wM1kcfsEDaf45y6EBnZo/C/t
	 EPb3RhbH4ACyY/38H6oHebOtqy3qKAvhdH5UuKnEsvb+s4GzsuxcAjkkeIyE/Seci5j+E
	 G8ynzDNBEOIEtUnXxZLsjpFU/FtRvRTCIIcy1RCgwvBDp573NFCKSvZjG6zJuZbRbqaRH
	 pCVTOB8vgHbfjtlpt+DT1GDLH4uAZKjlqugHc38Mav1Bi7aM4rX1NLUD5vZ0qUeww9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IsHHHYUIE0pBPCIAYNKOnk+9c7xuXE5N3cOGDjYxWVc=;
	b=2kiowRzRYKvdCQJKRp2IHdvbARTAawXm9qxIYm3lpj0c4dijiG+NNVJ8LCh9aGqowNcJ
	 cHkVVJT7MknJ2OVcru80x4wv8VhH62qV9cvChWa8EVLAI571l4rCyTcXwV32Cs5LIbkdv
	 wXXUIgcs8UUTpEImDRoSOClkyvI8u2wKKxZxmBRP2qgJ/xxPFzFKVY0PflyDCgCgibTAp
	 vz8ATpQc1jqUcMmPzNJMxL0bPU/2SHhRJwmb77HozmyVuGi9zmkcc7P+TV8uoyQymJyXq
	 Tg59NXNyAIGUqUVEMew5KZeedoaMXjS/oT7ErpDMZNJ8ske1EZSJWxNBXare6lYwA1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AIP8j8jk;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B30606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AIP8j8jk
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so4286445e9.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797337954; x=1797942754; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IsHHHYUIE0pBPCIAYNKOnk+9c7xuXE5N3cOGDjYxWVc=;
        b=AIP8j8jky5axrPUfLfIY2NGfrJ5nErcGWWKN3scoc82xAvsRpLesXyBVmwI8Zy1gSK
         a9nlUUceImyxb2W7Pp2rTsEzSU0AVMB3YZLsL7N8JSCJiyqanjDgzF9TOmHIFXM74aIM
         8JUKuPtvumpMuUSqazrHk3wnPIoPYnLPdhI+b038kx82Rzvy560cxTcp2Z7QYCH++mOh
         3fo4VjJJTBZcy779/smAvdACmogkE2+UvOmuX8jIEwWVQYu+R1c87nXMV7MjC0BrJdaM
         EVJmHlOo2ir40AYS7OQuxfZbgambqhkCTl3mQCzwtEBD+wOEvW0e5XznM5oEZj/rfAmb
         yJkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337954; x=1797942754;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IsHHHYUIE0pBPCIAYNKOnk+9c7xuXE5N3cOGDjYxWVc=;
        b=tZ59zvIIGr8LHOpqxvPICsT8yg+x41hMTktYBwWXC6Plv6rWAoLkGmqD+AlkQTmxBl
         LRq5KwIKJdOou+/iRpDEl1RjugT8NvQG2giP4FULYCPZUeFSNwfsvz2+LP1TzhRUZ6Jt
         W6V5XDBU8II+Goue9Zma/nqScNF4JCVtgvECOoZY44WgvqNOcI4nRbqv3vhyCKX8UOmx
         o+Zy0uMYxYYuehY1wcMfOOU/cu/LKnmNsiNZpskUFX9JIlFotYuW2SFc7KIcZNhmwnUU
         DTvkdPCwM2TL1FSzKf6OhgtPN9HYgUeqRZE6U6M/oZBlEItkOjmIbcAtDIjIiNXMaedF
         OjwA==
X-Forwarded-Encrypted: i=1; AL+hErGCVBRnNGeaw7jaqDEij8jl2/2vi6Jcd/DuRgadCmWCsmjVS2KCIG8pigcuxrxxmqj5YgbYPCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu6ZlieHbJFZsDAP3G1KvFEhEQ8PrWxRDU1zCu3l2UfbTZpcWC
	0O3IWOc0C6CUtSjEpswujyCJyyTgmpiTk1mzw2EcUlzaAmMf1NvCE9BiP+w4bK0kJqc=
X-Gm-Gg: AZFdTZdaYHpFC2c1MHlTnAhS51GoUqJs88WPfZmtKQvv+C8LmrN4IGIq2Jbv1Xo1cDm
	i8vfpcCysmfTFS+Q9D+sNx/J9+9RcWk4f03xSGXeLM6O3L0kjw7Px/dUzfgw8AV0LPseIQ44UQ4
	Us8EhfWX3pqUgOHCd3gVie2sunf3l1wpC4swYMEQcm3Z6KdQKsR5r8Bwl+Ps9pRVcvapwWWDx5n
	/eJbkT/H0vH6KJ1mItU3G/x7DUWrJ93iIZvXhHqehZ4VqTE5dPrY4a5r8ZGMGy5iL21rag7MtrI
	+7/FlHualk9U+pewfw//WiuPCuSIB3crcjPEZtEtfMIQY/t6OV8oh4ck+vgXo7vGVhtBzrmkvU/
	AFxVi38NXmEHoG3Hh6ih0xmXAJ+MKOm2yyg6uO5WY0PUfqbWT+d8AKHAA9F4ryKq7AVAF4Mw8EW
	5GWCm2t56CTtY/a5q+0uoYuo38hM/0qiixwpiVAzZr8QWBpQj6mZOer/n4BLENFrExQrCLGycnK
	9YuSZP4kEtr2cBpoKwaJmBxiwGbPkSB3waoQtwESi916jlfebDou+4DE8SnkSNodPpMzoMIgz7t
	m1Z7YZGSFPplaSQQg4kLbvWXxKhjTrzfiZb3XX1JOZCgn0dnDYpc13za0LPpYA4nGALijdIF1yi
	fXd9Fq2eDWojrpOIkhV43njZaQBEbXjc=
X-Received: by 2002:a05:600c:4f49:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd8c0fd1a6mr35762045e9.2.1797337954213;
        Tue, 15 Dec 2026 04:32:34 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm3363615f8f.44.2026.12.15.04.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:33 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 16:32:26 +0400
Subject: [PATCH net v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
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
Message-Id: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NywrCMBAF0F8pWRuZSWqkrvwPcdGkExsfbUn6U
 KT/bqwIisXlHe6ce2eBvKPANsmdeepdcHUVQ7pImCnz6kDcFTEzAUKhgIz7Ey+GS254KLu2qIe
 KS21ySAGMXSGLf40n666TuWMVtWz/OoZOH8m0T+1ZK11oa3+blnucyn9GeuTICZRWEjNVSLu1Z
 9c05JfvhV58GAhzhojGGoUhK/NsrdJfQ34aOGfIaACllqSxoDV9G+M4PgDZkXhLUwEAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8121; i=alchark@flipper.net;
 h=from:subject:message-id; bh=01XVIHPVCEDTCaXww0Dxp/5mG9vMvQ4CGpH7dw8CEbM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrGsdL6p+VsJl+7OSiz90VtpFsmyblFaSv3W2j/jbI4
 3XXUtdJHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEw1gzzD/2De5GydSpEHxk8e/Tc88Wkvr+iG9s+KOv+141tu89cFRDMyrHDuEMi
 qiZSI8MvyuF5ZluSRIyHVV7lTQOv7vAhuh7XcAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Stop the DMA on shutdown, so that it no longer writes to memory once
kexec hands that memory to the next kernel. The Rockchip glue driver has
no .shutdown callback and nothing else on the platform bus stops the
controller: received frames otherwise keep landing in buffers the old
kernel had posted, until the next kernel probes the device and resets
it. Put the shutdown logic in the stmmac core, behind a platform
wrapper, so that the other glue drivers can adopt it as they get tested.

Don't rely on userspace taking the interface down first: "kexec -e" from
kexec-tools does, unless given --no-ifdown, but "systemctl kexec" issues
the reboot syscall itself since systemd v261, as do initramfs loaders.
On an RK3576 board with the link up and LAN traffic flowing, the next
kernel then fails to unpack its initramfs ("ZSTD-compressed data is
corrupt") or oopses later, with frames sent after the handover found in
its memory.

Stop only the queues, the DMA and the MAC, as suspend does, and leave
the PHY alone: closing the interface would detach the PHY and assert its
reset, cutting off Wake-on-LAN through the PHY on power-off.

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
it, 5 of 5 kexecs booted with no such frames.

As after stmmac_suspend(), the interface stays up with NAPI disabled, so
a dev_close() after shutdown would disable NAPI a second time and never
return. Nothing in the shutdown path closes it at that point.

The other platform glue drivers will follow through net-next, once this
reaches it.
---
Changes in v4:
- Stop only the queues, the DMA and the MAC in a new stmmac_shutdown(),
  leaving the PHY alone instead of closing the interface, which drops
  the Wake-on-LAN and adapter reset handling (Maxime)
- Link to v3: https://patch.msgid.link/20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net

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
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 26 ++++++++++++++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 12 ++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
 5 files changed, 41 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 051f338bb71f..dfe87c2461bc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1810,6 +1810,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index db5d144adbc9..740aedf29fe2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -424,6 +424,7 @@ void stmmac_xdp_release(struct net_device *dev);
 int stmmac_get_phy_intf_sel(phy_interface_t interface);
 int stmmac_resume(struct device *dev);
 int stmmac_suspend(struct device *dev);
+void stmmac_shutdown(struct device *dev);
 void stmmac_dvr_remove(struct device *dev);
 int stmmac_dvr_probe(struct device *device,
 		     struct plat_stmmacenet_data *plat_dat,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 033e1a1bd3b6..f02f1c400306 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -8533,6 +8533,32 @@ int stmmac_suspend(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(stmmac_suspend);
 
+/**
+ * stmmac_shutdown - stop the DMA on shutdown
+ * @dev: device pointer
+ * Description: Stops the DMA, so that it no longer writes to memory once
+ * kexec hands it to the next kernel. Leaves the PHY alone.
+ */
+void stmmac_shutdown(struct device *dev)
+{
+	struct net_device *ndev = dev_get_drvdata(dev);
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	rtnl_lock();
+	netif_device_detach(ndev);
+
+	if (netif_running(ndev)) {
+		mutex_lock(&priv->lock);
+		stmmac_disable_all_queues(priv);
+		stmmac_stop_all_dma(priv);
+		stmmac_mac_set(priv, priv->ioaddr, false);
+		mutex_unlock(&priv->lock);
+	}
+
+	rtnl_unlock();
+}
+EXPORT_SYMBOL_GPL(stmmac_shutdown);
+
 static void stmmac_reset_rx_queue(struct stmmac_priv *priv, u32 queue)
 {
 	struct stmmac_rx_queue *rx_q = &priv->dma_conf.rx_queue[queue];
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
index fc5c62b77588..b5cc3121de0c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
@@ -913,6 +913,18 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
 
+/**
+ * stmmac_pltfr_shutdown - stop the DMA on shutdown
+ * @pdev: pointer to the platform device
+ * Description: Stops the DMA, so that it no longer writes to memory once
+ * kexec hands it to the next kernel.
+ */
+void stmmac_pltfr_shutdown(struct platform_device *pdev)
+{
+	stmmac_shutdown(&pdev->dev);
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
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

