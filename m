Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268594;
	b=uKG7ob5fjZ0L36Wynw45yZbuFJdzJLHLQhyMRRVnKjP8bY5sOfJaMW0NyN7eONGq2qtA
	 5S2f09gkYZWrLsyfziF1K0qKGjX4tTBAmVyQjT2p4FV4tVfMXbSkph49fhHa1Jr+lEf+5
	 Odm42JPKEH/y5EVssYCrRXg5cArYFgWQs3YT9DModdzDQjGuhfqNd2wyy/0F+NjvMufqY
	 frzW1PXnE2o7IDteFCWfUAeYyBfvlwGi50K/EtM9qmKOr74mQLgCUO9prnNK5lxKBb8nZ
	 Btnh82wYybYIno/p1a7q0w1pw7sX0tCZfGePGfpTWrfvof3U5AOFgpGvHeHHp1NUoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268594;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CLdg7x3B/2C6i6pM159gZWVWvAx11KOoJGgy8HjT1P8=;
	b=eZGAtC6QNYm9i8HVdtxiv1/HjeOqUgxfMIAVNcGlPnzNqtTQmJ013fr1tRyM/dJQz2z2
	 Ih9++J4apv8/ZThqvCM8tSrHl+YRBP01X8nSSukZZpXA/Tbi+pqLegQ/sg2/xetiEp2U2
	 8Kj9X1VrPvslfS+72EJEN9XORl2ZC0s7LoPB905SrSEZFWozwkkxLtjB7gcpcRlb1AiUx
	 5d9J4cWmVTE1I9iiPlDIBWh7+PzH+EmBk/vv2tUTVg/SKohZWQsvYl+vePCTTkWIr5tBK
	 FI/QO5tQ6f/ZjJY2Pdy9AIDL79nT3aqj2cA6sg2oWDvywjRsUygm6oQEn0xWEsYKlAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bGT1y0mQ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5BD606A322;
	Thu,  3 Dec 2026 03:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bGT1y0mQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=CLdg7x3B/2C6i6pM159gZWVWvAx11KOoJGgy8HjT1P8=;
	b=bGT1y0mQqF/5NAJHXHjRIvCJagKUZdAmhZKcT8JieZ0wp/D6+75DKQGA00WPrw
	4cGwG4hTbWeFoU9ZGhuM8DqhQnpU4xOT7KvKLoAFdk2Pu/l9bQuSwvhgM3yHaqpH
	hfpF9pew2FVxEwvj7H+AAk7gcAQlISf5zFu5IXMWmm8FQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3XzIJ4hBr21e5Mw--.61753S2;
	Thu, 03 Dec 2026 11:29:14 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	heiko@sntech.de,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Riesch <michael.riesch@collabora.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:29:11 +0800
Message-ID: <20261203032911.55819-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wD3XzIJ4hBr21e5Mw--.61753S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFWxCw4fAF1xtw48Jw17trb_yoW8Xry8pF
	Z0ka4UGr1fGF48Aw47CFyruFWFqwsxJrW7Jr4UJ3Wa9rnrZryxC3ZY9Fyjqr90yr4kAF42
	yF9xKa4xAayUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUU8n5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QqZYmsQ4gpBuAAA32

The DCPHY driver calls devm_regmap_init_mmio() but its Kconfig entry
does not select the MMIO regmap backend. Select REGMAP_MMIO so that the
backend is available whenever the driver is enabled.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")
Cc: stable@vger.kernel.org
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Add the stable Cc and Michael's Reviewed-by.
Previous version: https://lore.kernel.org/r/20261130131402.81012-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/phy/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 39759bb2fa1d10ca275fa9e449199f0a43d3e82f..0b9be5a2b81529ab218f9a229976c5cddf240202 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -88,6 +88,7 @@ config PHY_ROCKCHIP_SAMSUNG_DCPHY
 	depends on (ARCH_ROCKCHIP || COMPILE_TEST)
 	select GENERIC_PHY
 	select GENERIC_PHY_MIPI_DPHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support the Rockchip MIPI DCPHY with
 	  Samsung IP block.

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

