Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892208;
	b=w2T+SJn4jqFLLJyw2nRkJ1q3D2oWXK6clSJ8+2+mB4Af8xpBFOU4Z46xH0MseSQE03aP
	 TnRX+u8QP7Ouwx9lPe3201ZsG6sHTzXWhQDIXBKAB0n00A14XOfxmGt7yp9vl9gVmWsrw
	 BZZq0oJ1PmD24NuNGmi5P2rw7K4pnWR2a4WmlNQI9sNGAeKqHNxcsl+xz2AJGi2idSX/v
	 pCH/18UfVKXcu5szE4wPMFbqmyx4uvsgAgm/E/Z/eV/Yu67CGSl4V2qv7X/l3nI3wnEfw
	 y50yMXBvClmAw8ZBO+5so3hGd3guDK/G/oyuATO3etqbxzMUkt9kS55Gak5/62x4SKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iRFiz5kFT8TFfjpzVZWu9TRuwX239hGHDhURD1gPhOE=;
	b=HjhOVEH4OSu58wSQd761CI8IVeSCQwDihgkrgtOjgQa7T4kCEVNbDxkzDVGZkFMZa5g/
	 nz5sfjUOYjtdkOHckf1qGxGN2idLcWElZ1fhyrIABos70lH1bwAUWDVDMT0UaBlzzmpLZ
	 n/7Uia/X685DGp0/MsrWscoZ4q6PosglqM+17tbcxWKVxr7xwKTKb0amhsV4ifS57CDo6
	 V8Ez5CdGX41ddLe6v4SPPRz8vh3Mw1SkPMkIeGIN+VWcNFqG+GrWOkKN5IrAQKLBdKJ5Z
	 p+VXz2vXU7UKP6Nh8vLM7+xPAEqwq4m6JP5c8qDrKS0g3TDvV0kWgWepUARsCLOigEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=vJ+whdD9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2A9606A32F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=vJ+whdD9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so8673355e9.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796892206; x=1797497006; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iRFiz5kFT8TFfjpzVZWu9TRuwX239hGHDhURD1gPhOE=;
        b=vJ+whdD9TUMTd2kQa9ddVuFkaU4GlnOo79Qxi7GlC34F18weok/oWy8b58oRKQJP0B
         9xIP+EziKCHVKPsvJBFKKKFk4DaVWuTfIj8DthmxOPbg5bWkQKaRblgDms2CwIQXqVf2
         P+R53BqgaHqM5Y6ojN0kNuzXufQQ6GuOTHxA/ji5OuL+6P9m2H7M9cBUrivI/dxh5P+Q
         KDd1IgubzhSQwYd8tnOrTnmVOAzDmNBw8QONzQ5xpQr4wHPJxwnMpIVh2EHndPTI9wOU
         5z9DYALivOAP3t/FP/VIfT54pdKXefxPrXU3yK3nAO7/W3JTMuiiGxmalp1v+yINBfQg
         U+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892206; x=1797497006;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iRFiz5kFT8TFfjpzVZWu9TRuwX239hGHDhURD1gPhOE=;
        b=GURELhQx+MJB+YfGMnS7to8KarQF3+1kqW54WZswF+mK+yKOuAof5qVlWPDwtwXQcS
         dpa5dEbH3rbgunuoh808eZ/ACxXOOUDsWWjwN20tzCP16pux0pk+bo+0tFZ4XRCm6EDb
         ioPUUROlhKyoJJIlAHof5aqwIS6M5uQaUY32JXhVtJ6wIFKdQcYYBRuOm5TrCfmmq7Nq
         MGI0wbKp/6hhQeBaKt/reBVVbiqL5XN/mMN3nRNgPfsCgaVcug2Cu4G/AvHaYtH6RSp5
         I3ffXTrOwAPjq7LKepSxPUBcfzYJn7pLSWFXb59Vsk2PZbBU6cVw8M9iFyM+2RdO/q6j
         +Mxg==
X-Forwarded-Encrypted: i=1; AL+hErEjqqNfQ1hp69obcr+gaBpt8Xvls2No0tEhFYSOLVpuYQGpiMHUvfr3izHM6MWOQApo4bvyYS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R8i3k5Eb0whYcTjftimIZWIA5rAWWoDay7JEpL1hbrhHhF5p0
	0rRTLNUJ5XhbBfaKVeP9DGLo+A2qQnyb+CbTIeUihzhcs9ecxYQCelTqlR+IIZqe20E=
X-Gm-Gg: AZFdTZf66EkuB5HBa77gDdvdWGTJlHXXYYS7EIWwzSs07qfbp+Hsnxjfd5WYWzL3Ugf
	PNExhsY4BvU5HS++hwiy40w99qW9wXqNAAW+e8J4WsWYx23FPaVAQqah+yO1+p8Qw5Zt8O0IPTQ
	3kNwj1RjYT1Epi9+pb2M+sftu5fc+YRfyE7QDa5FEtll+gN1C4S5sLK8C0SITqNAsxcpgN5/T1f
	F9c+FeIdSL36i2XSVt+GpR4iQFw1/6TVTAAPsR3vSutu4OZKChc/tE0eF0GjphRyUXGfax1sFcP
	bSZdG/RLP+OvuwDpYntl/fvirxLLdE4cgST8UNE0+49QgqPCjWIoC+s0xdhvR+mjIyL/gZK3Ar7
	kqzYcb1OPa5XmN+uCyIiGp0NoVIxf8oI8StI0i7KmukNo9KJHDh9E3iKrqo15iWX+0gRRN5X7PE
	1Xum/cvezUplXN6v8PwfRkg4LG+ExOVGGRvRwE2ifKJgscGDEXoViFeFx7e7e/UgtrHfucsPjw3
	Y1nmMLUkDE+/SP9/hWLb/PC0bXeBeGosJjKIXkVD2qPQQgWjY7XkjIjuUPlHj/N929BSu8QcoLR
	ShGnJ3auDDyuJC6YjqBzlB3/h8t/S2SrWip8RECnS+eRJr0qbp3oJ3hOtLus88WeGgPSNp39qJO
	LO7gOQy547IcujxNY/poHIrHIz72MD+w=
X-Received: by 2002:a05:600c:8b46:b0:4bb:fb24:c507 with SMTP id 5b1f17b1804b1-4bc0ed59e36mr100604315e9.30.1796892205609;
        Thu, 10 Dec 2026 00:43:25 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm49182175e9.0.2026.12.10.00.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:43:25 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 12:42:50 +0400
Subject: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform
 devices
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
Message-Id: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBCEX4Xs2TVt0SZ48j2MB2i3sv4U0hbQE
 N5dqHeP32RmvhkiBaYIp2KGQCNH7vwKaleAaWt/I2S7MiihtFSiwvBAO71qg7Edku0mj2VjanE
 QwrijhHXXB3L8zp8X8JTg+gvj0NzJpO1tq7UcUxc+2TzKXP4jGSVKJKEbXcpK29Kd3ZP7nsI+G
 5Zl+QIBqLlDywAAAA==
X-Change-ID: 20261209-rk-dwmac-shutdown-3bca0400cf51
To: Heiko Stuebner <heiko@sntech.de>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Drew Fustini <fustini@kernel.org>, 
 Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
 Jia Wang <wangjia@ultrarisc.com>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Giuseppe Cavallaro <peppe.cavallaro@st.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, stable@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=25666; i=alchark@flipper.net;
 h=from:subject:message-id; bh=G4FWCh74Tt2x3qppMqLe/Re+OlAKWHBOStI09yN0ofc=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLpcmueHLN0mvFgw18J97+iD/ff+r0nnsnrz+zbQu73
 2bVetz/VsdEFgYxLgZLMUWWud+W2E414pu1y8PjK8wcViaQIdIiDQxAwMLAl5uYV2qkY6Rnqm2o
 Z2ikY6xjxMDFKQBTXaPIyLCaUz34wWNWZk692FuBN1/7Mn4JvLBuTsFbM/NLa7+z7bBnZOiXXPS
 63Vd9wp3UJzN5LQ4wSK9fmzU/WH7dR72s6Z1PozgB
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Close a running interface on shutdown, so that the DMA stops before
kexec hands its memory to the next kernel. Do it in a helper shared by
the platform glue drivers, as none of them but dwmac-sun8i has a
.shutdown callback and nothing else on the platform bus stops the
controller: received frames otherwise keep landing in buffers the old
kernel had posted, until the next kernel probes the device and resets
it. Leave the PCI glue drivers alone, as the PCI core clears bus
mastering ahead of kexec.

Don't rely on userspace taking the interface down first, as kexec-tools
does by default but not with --no-ifdown, nor an initramfs loader that
issues the kexec syscalls itself: on an RK3576 board with the link up
and LAN traffic flowing, the next kernel then fails to unpack its
initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
frames sent after the handover found in its memory.

Leave an interface armed for Wake-on-LAN alone on power-off, as closing
it detaches the PHY and asserts its reset, while a running DMA is
harmless once the power is cut.

Hook the helper up in every platform glue driver, and call it from the
dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
leaves the DMA running.

Cc: stable@vger.kernel.org
Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet controllers.")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Testing: only Rockchip hardware was available, an RK3576 board. To make
the problem visible, kexec with --no-ifdown while another host sends
frames to an unused unicast address and the old kernel's interface is
in promiscuous mode, then scan the new kernel's RAM through /proc/kcore
for frames sent after the old kernel printed "Bye!". Without the fix,
the next kernel failed to unpack its initramfs, hung before mounting
the root filesystem or oopsed, and the scan found such frames in pages
the old receive ring had posted. With it, 3 of 3 kexecs booted with no
such frames. The other glue drivers are build-tested only (arm64
allmodconfig, W=1).

The Wake-on-LAN exception on power-off is there because dev_close()
ends in phy_detach(), which asserts the PHY reset: a board waking from
power-off through its PHY would lose that, while a running DMA does no
harm once the power is cut.
---
Changes in v2:
- Move the shutdown hook into a stmmac_pltfr_shutdown() helper and use
  it in every platform glue driver, calling it from the dwmac-sun8i
  shutdown callback too (Maxime)
- Leave an interface armed for Wake-on-LAN alone on power-off
- Point Fixes: at the original driver, which every platform glue
  inherits the problem from
- Link to v1: https://patch.msgid.link/20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net
---
 .../net/ethernet/stmicro/stmmac/dwmac-anarion.c    |  1 +
 .../ethernet/stmicro/stmmac/dwmac-dwc-qos-eth.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-eic7700.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-generic.c    |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-imx.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-ingenic.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-intel-plat.c |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-ipq806x.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-loongson1.c  |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-mediatek.c   |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-meson.c  |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-meson8b.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-nuvoton.c    |  1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  1 +
 .../ethernet/stmicro/stmmac/dwmac-renesas-gbeth.c  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c     |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-rzn1.c   |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-s32.c    |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c    |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sophgo.c |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-spacemit.c   |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-starfive.c   |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sti.c    |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-stm32.c  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sunxi.c  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-thead.c  |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-ultrarisc.c  |  1 +
 .../net/ethernet/stmicro/stmmac/dwmac-visconti.c   |  1 +
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 23 ++++++++++++++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
 34 files changed, 56 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-anarion.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-anarion.c
index 97f94aee6c00..180810c0fefe 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-anarion.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-anarion.c
@@ -124,6 +124,7 @@ MODULE_DEVICE_TABLE(of, anarion_dwmac_match);
 
 static struct platform_driver anarion_dwmac_driver = {
 	.probe  = anarion_dwmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "anarion-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-dwc-qos-eth.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-dwc-qos-eth.c
index 12d97c0c7726..8b0c70eaadeb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-dwc-qos-eth.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-dwc-qos-eth.c
@@ -359,6 +359,7 @@ MODULE_DEVICE_TABLE(of, dwc_eth_dwmac_match);
 static struct platform_driver dwc_eth_dwmac_driver = {
 	.probe  = dwc_eth_dwmac_probe,
 	.remove = dwc_eth_dwmac_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "dwc-eth-dwmac",
 		.pm             = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-eic7700.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-eic7700.c
index 287f717ab3ed..7363906960d2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-eic7700.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-eic7700.c
@@ -336,6 +336,7 @@ MODULE_DEVICE_TABLE(of, eic7700_dwmac_match);
 
 static struct platform_driver eic7700_dwmac_driver = {
 	.probe  = eic7700_dwmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "eic7700-eth-dwmac",
 		.pm             = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c
index b9218c07eb6b..d0be07786122 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c
@@ -68,6 +68,7 @@ MODULE_DEVICE_TABLE(of, dwmac_generic_match);
 
 static struct platform_driver dwmac_generic_driver = {
 	.probe  = dwmac_generic_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = STMMAC_RESOURCE_NAME,
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-imx.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-imx.c
index f4555f46e83f..2dc5c862e74a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-imx.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-imx.c
@@ -392,6 +392,7 @@ MODULE_DEVICE_TABLE(of, imx_dwmac_match);
 static struct platform_driver imx_dwmac_driver = {
 	.probe  = imx_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "imx-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-ingenic.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-ingenic.c
index 2d777959d6df..1a2f26932eba 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-ingenic.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-ingenic.c
@@ -271,6 +271,7 @@ MODULE_DEVICE_TABLE(of, ingenic_mac_of_matches);
 
 static struct platform_driver ingenic_mac_driver = {
 	.probe		= ingenic_mac_probe,
+	.shutdown	= stmmac_pltfr_shutdown,
 	.driver		= {
 		.name	= "ingenic-mac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel-plat.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel-plat.c
index 6755dddd601d..563e96f99f47 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel-plat.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel-plat.c
@@ -139,6 +139,7 @@ static void intel_eth_plat_remove(struct platform_device *pdev)
 static struct platform_driver intel_eth_plat_driver = {
 	.probe  = intel_eth_plat_probe,
 	.remove = intel_eth_plat_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name		= "intel-eth-plat",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-ipq806x.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-ipq806x.c
index ad380c092274..d952788cc342 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-ipq806x.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-ipq806x.c
@@ -497,6 +497,7 @@ MODULE_DEVICE_TABLE(of, ipq806x_gmac_dwmac_match);
 static struct platform_driver ipq806x_gmac_dwmac_driver = {
 	.probe = ipq806x_gmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name		= "ipq806x-gmac-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-loongson1.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-loongson1.c
index f7fef8436c87..9fd656cfa623 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-loongson1.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-loongson1.c
@@ -228,6 +228,7 @@ MODULE_DEVICE_TABLE(of, ls1x_dwmac_match);
 
 static struct platform_driver ls1x_dwmac_driver = {
 	.probe = ls1x_dwmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "loongson1-dwmac",
 		.of_match_table = ls1x_dwmac_match,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c
index c68d7de1f8ac..d1e670dd3bc1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c
@@ -77,6 +77,7 @@ MODULE_DEVICE_TABLE(of, lpc18xx_dwmac_match);
 static struct platform_driver lpc18xx_dwmac_driver = {
 	.probe  = lpc18xx_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "lpc18xx-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
index 859ec5873081..2119e29477f4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
@@ -766,6 +766,7 @@ MODULE_DEVICE_TABLE(of, mediatek_dwmac_match);
 static struct platform_driver mediatek_dwmac_driver = {
 	.probe  = mediatek_dwmac_probe,
 	.remove = mediatek_dwmac_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "dwmac-mediatek",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-meson.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-meson.c
index 455594d8c031..2d0bce797566 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-meson.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-meson.c
@@ -82,6 +82,7 @@ MODULE_DEVICE_TABLE(of, meson6_dwmac_match);
 static struct platform_driver meson6_dwmac_driver = {
 	.probe  = meson6_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "meson6-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-meson8b.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-meson8b.c
index d8c23b280b59..872b2889f90c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-meson8b.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-meson8b.c
@@ -566,6 +566,7 @@ MODULE_DEVICE_TABLE(of, meson8b_dwmac_match);
 static struct platform_driver meson8b_dwmac_driver = {
 	.probe  = meson8b_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "meson8b-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-nuvoton.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-nuvoton.c
index 065e8f07cec2..284c13af033a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-nuvoton.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-nuvoton.c
@@ -124,6 +124,7 @@ MODULE_DEVICE_TABLE(of, nvt_dwmac_match);
 static struct platform_driver nvt_dwmac_driver = {
 	.probe  = nvt_gmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "nuvoton-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..8b7d4de33dce 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -971,6 +971,7 @@ MODULE_DEVICE_TABLE(of, qcom_ethqos_match);
 
 static struct platform_driver qcom_ethqos_driver = {
 	.probe  = qcom_ethqos_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "qcom-ethqos",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-renesas-gbeth.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-renesas-gbeth.c
index 41842f6bfa19..d5bd1fb26249 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-renesas-gbeth.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-renesas-gbeth.c
@@ -226,6 +226,7 @@ MODULE_DEVICE_TABLE(of, renesas_gbeth_match);
 
 static struct platform_driver renesas_gbeth_driver = {
 	.probe  = renesas_gbeth_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name		= "renesas-gbeth",
 		.pm		= &stmmac_pltfr_pm_ops,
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
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rzn1.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rzn1.c
index 01df4776edb3..d37a906a2f58 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rzn1.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rzn1.c
@@ -84,6 +84,7 @@ MODULE_DEVICE_TABLE(of, rzn1_dwmac_match);
 static struct platform_driver rzn1_dwmac_driver = {
 	.probe  = rzn1_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "rzn1-dwmac",
 		.of_match_table = rzn1_dwmac_match,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-s32.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-s32.c
index 1f51df491370..f86a88ba4429 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-s32.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-s32.c
@@ -222,6 +222,7 @@ MODULE_DEVICE_TABLE(of, s32_dwmac_match);
 static struct platform_driver s32_dwmac_driver = {
 	.probe = s32_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "s32-dwmac",
 		.pm = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 76922cbc4526..bdbf180b626a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -717,6 +717,7 @@ MODULE_DEVICE_TABLE(of, socfpga_dwmac_match);
 
 static struct platform_driver socfpga_dwmac_driver = {
 	.probe  = socfpga_dwmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "socfpga-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sophgo.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sophgo.c
index f62c803665ad..de18796cb5d6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sophgo.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sophgo.c
@@ -75,6 +75,7 @@ MODULE_DEVICE_TABLE(of, sophgo_dwmac_match);
 static struct platform_driver sophgo_dwmac_driver = {
 	.probe  = sophgo_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "sophgo-dwmac",
 		.pm = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-spacemit.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-spacemit.c
index 1c16aecb2d83..a8694ae1c382 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-spacemit.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-spacemit.c
@@ -216,6 +216,7 @@ MODULE_DEVICE_TABLE(of, spacemit_dwmac_match);
 static struct platform_driver spacemit_dwmac_driver = {
 	.probe  = spacemit_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "spacemit-dwmac",
 		.pm = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-starfive.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-starfive.c
index b21a58bc1b15..1bbf5147c3c2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-starfive.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-starfive.c
@@ -167,6 +167,7 @@ MODULE_DEVICE_TABLE(of, starfive_dwmac_match);
 static struct platform_driver starfive_dwmac_driver = {
 	.probe  = starfive_dwmac_probe,
 	.remove = stmmac_pltfr_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "starfive-dwmac",
 		.pm = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sti.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sti.c
index 33c31e37e5ab..63147c65f9c0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sti.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sti.c
@@ -301,6 +301,7 @@ MODULE_DEVICE_TABLE(of, sti_dwmac_match);
 
 static struct platform_driver sti_dwmac_driver = {
 	.probe  = sti_dwmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "sti-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-stm32.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-stm32.c
index 4b8a177046cc..cd2c8a5f4ee7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-stm32.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-stm32.c
@@ -671,6 +671,7 @@ MODULE_DEVICE_TABLE(of, stm32_dwmac_match);
 static struct platform_driver stm32_dwmac_driver = {
 	.probe  = stm32_dwmac_probe,
 	.remove = stm32_dwmac_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "stm32-dwmac",
 		.pm		= &stmmac_simple_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
index 862df173d963..2a793fdad350 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
@@ -146,6 +146,7 @@ MODULE_DEVICE_TABLE(of, sun55i_gmac200_match);
 
 static struct platform_driver sun55i_gmac200_driver = {
 	.probe  = sun55i_gmac200_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "dwmac-sun55i",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index fdd0f53b4123..c4327783a7b8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -1278,6 +1278,7 @@ static void sun8i_dwmac_shutdown(struct platform_device *pdev)
 	struct stmmac_priv *priv = netdev_priv(ndev);
 	struct sunxi_priv_data *gmac = priv->plat->bsp_priv;
 
+	stmmac_pltfr_shutdown(pdev);
 	sun8i_dwmac_exit(&pdev->dev, gmac);
 }
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sunxi.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sunxi.c
index 79446601c998..8d0adf9159bb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sunxi.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sunxi.c
@@ -155,6 +155,7 @@ MODULE_DEVICE_TABLE(of, sun7i_dwmac_match);
 
 static struct platform_driver sun7i_dwmac_driver = {
 	.probe  = sun7i_gmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "sun7i-dwmac",
 		.pm		= &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
index f786b6ce4480..7bad86c62891 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
@@ -405,6 +405,7 @@ static SIMPLE_DEV_PM_OPS(tegra_mgbe_pm_ops, tegra_mgbe_suspend, tegra_mgbe_resum
 static struct platform_driver tegra_mgbe_driver = {
 	.probe = tegra_mgbe_probe,
 	.remove = tegra_mgbe_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "tegra-mgbe",
 		.pm		= &tegra_mgbe_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-thead.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-thead.c
index b9c9b666e53c..759651e6ec77 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-thead.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-thead.c
@@ -272,6 +272,7 @@ MODULE_DEVICE_TABLE(of, thead_dwmac_match);
 
 static struct platform_driver thead_dwmac_driver = {
 	.probe = thead_dwmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "thead-dwmac",
 		.pm = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-ultrarisc.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-ultrarisc.c
index 0b62a75b782a..2572a3c3a3b2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-ultrarisc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-ultrarisc.c
@@ -40,6 +40,7 @@ MODULE_DEVICE_TABLE(of, ultrarisc_dwmac_match);
 
 static struct platform_driver ultrarisc_dwmac_driver = {
 	.probe = ultrarisc_dwmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name = "ultrarisc-dwmac",
 		.pm = &stmmac_pltfr_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-visconti.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-visconti.c
index 1826e732c55b..d3464b77d030 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-visconti.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-visconti.c
@@ -261,6 +261,7 @@ MODULE_DEVICE_TABLE(of, visconti_eth_dwmac_match);
 static struct platform_driver visconti_eth_dwmac_driver = {
 	.probe  = visconti_eth_dwmac_probe,
 	.remove = visconti_eth_dwmac_remove,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "visconti-eth-dwmac",
 		.of_match_table = visconti_eth_dwmac_match,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
index fc5c62b77588..a7ccd67ae00e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
@@ -17,6 +17,7 @@
 #include <linux/of_net.h>
 #include <linux/of_mdio.h>
 #include <linux/phy.h>
+#include <linux/rtnetlink.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
@@ -913,6 +914,28 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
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
+
+	if (system_state == SYSTEM_POWER_OFF && device_may_wakeup(&pdev->dev))
+		return;
+
+	rtnl_lock();
+	netif_device_detach(ndev);
+	if (netif_running(ndev))
+		dev_close(ndev);
+	rtnl_unlock();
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

