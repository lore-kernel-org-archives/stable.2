Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910532;
	b=c5QlQ5lx1ep7YGv3ljGTkNeUt11wYEe69EkBTO13Qa4I3UHRZ7scUgb3jnKqWeQZG4+l
	 iyttC9RHvUmkvczncgTqcLcVI2twlgQgvJ+9Bw0bWTWw2hiLTCMy0ZQo+Tq7P1oqeCX4g
	 Vs4EYoydeBeVEAU4BXlxZb1KBY5dyXYQ7Zts5i3ElstP3h6FQXlo4w2KrsSN97wYFIt6b
	 AHLrGSpi1p7rqsP4LpsS+s3pkZGgTCtrPvX2usiyxTBxxHUlx4R8CNISs6mqnW18yIhWp
	 1pUM5z/dYewHFtkgcrbXnXQSW3M6wjxMkRt9uEmmPcLb2+uvyzlhGs5xZrkCfMppXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910532;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=;
	b=wYnfimFJ3chrn1cibyUHti9PW7t38JXlr1nzFYKUm99n0iWSPXkuFygf2dD6Od7o4W/v
	 iW8b7Y5DOZKNP5YNtMBwCe4VsIthTNj09queCcODFcHyyXc3rI4NHbFd12GugGY9tgku/
	 Db+vwOU+yVLnQnY/RRMIqH9ZkONhBbeGl8Id6Nquvua0Vp4tdPbQm44mQzD3FL/Ku/sIp
	 zvSgWqgJYJ7AfsjI71v1fvhkCoTEmutAidg+oMkHJb9rnSZmQaoIHORa6Gux56ljejpP5
	 +JFnCE6MtLNKdGjUM1gNUr4cffGO4fNmZGj4a6RbVqEW14+zqDpOmEdgPaCAXMY+CDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=hqvXKpof;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4C9606A32E;
	Thu, 10 Dec 2026 13:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4C9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=hqvXKpof
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=;
	b=hqvXKpof1aiJPl0RLr7A1pTvUPeN+YCCprZmMloDXmGtyS8zpTy9isZsXOKy9qO9KThUXN
	FI95rVaBzfvEHHjVg5exndWljl0NFxacp8VS4nfrJ+J+FJN32QmyqdHmiYmA4y6SvmFwzR
	4zragGU20cYfFGMNpL9EsT1ykIInlLGKFKsj4ToVNqYpMmarSwV0B3rP14vIGTWgiudERj
	afJh2LWu1aQ4d7UEwRsI8UGorZ9wp3NgP+CvlaCTBzaY52xmGqK+kJ9KUeXKdY6GY/mF+0
	GPJwkDG3ouOJC2K2VM6JRqVjuVTtn/2ya4j5qTSiNBS6TW1H/eARBRcNxOhKMA==
Date: Thu, 10 Dec 2026 14:47:57 +0100
Subject: [PATCH 2/5] arm64: dts: imx8mm-kontron: Fix NOR flash SPI max
 frequency on OSM-S module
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-2-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=1177;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=n0dzo1UyF1KsHOUDjWBXWjBSOqI/y2r+1pVFajCSFFI=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7U6OmAvORfuUqwovLZxyd6/rKY/3am0iu26nPYjOr
 fv+iHFtRykLgxgXg6yYIosUv8VrW7NYH/lj1VEwc1iZQIYwcHEKwESClzP80/3zKnjt8bsXf0/U
 u52dtv7ZS1nnusWrnjBwnn7AMMPbwIPhf13cnvkZL1mzyp5t1zCIPrP41NG2DXH5dxdsPrV4bah
 aKDsA
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The MX25R1635F datasheet specifies f_RSCLK (clock frequency for plain
READ instructions) at 33 MHz max. The 80 MHz figure only applies to
FAST_READ and other high-performance-mode instructions, not to the plain
READ opcode.

Lower spi-max-frequency to 33 MHz, matching the flash's f_RSCLK
specification, to avoid data corruption during plain reads/writes.

Fixes: de9618e84f76 ("arm64: dts: Add support for Kontron SL/BL i.MX8MM OSM-S")
Cc: stable@vger.kernel.org
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 4fb13d8ecfd45..06b6de220a803 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -138,7 +138,7 @@ &ecspi1 {
 
 	flash@0 {
 		compatible = "mxicy,mx25r1635f", "jedec,spi-nor";
-		spi-max-frequency = <80000000>;
+		spi-max-frequency = <33000000>;
 		reg = <0>;
 
 		partitions {

-- 
2.56.1

