Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912782;
	b=OOVCv9I5AlU35mfbhn1QJdPC2Z2LmCJL5C/1JFUWy1+ei2fitu5FtTi65S5MUfeX6hSF
	 BINg0h3ydxZMGprL1LZLrtYv/QxHnbgNoK9T0QIN+mKF2vT5pv+RuhDgOpdGiKP6+YttT
	 pfZDje/9xS6kQiL0x8h1P/yAlSTXKAdp6YIRRdAnHSV5UJum/lsdJZbME8WjmmFL3vuJh
	 qmMPc06/NpoloPUXq43mtLxah4nSDf8PhLWHr6vg5PC8DKanQwxoTT3ROKPvCDHuDDab0
	 Wl+QbsTdXnM9Uw+4Op2fWoZABvFZ0LiStq+YyHjfwVkZ/HEspM/HLdRw/KnUaSciHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912782;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=;
	b=fRxqPSLsWxxvMnMFBGXRVjHq4uSX1jKYy6zpqSG/2C+H9djfPeW+ZsTWHLh4zEngup9r
	 9JGJzUvPvWK+T7d6/4haUGb5b23FgjZt1F1njWpMU14aVOtPnj7Frx33Fh/fCT377JqMv
	 9Du6s+AQNNlvA0HmB6tCafG4ukpUBT2AJwWHz67r9iOgaYqOuDmOQrr/+9NcOwk9Ap9Vo
	 91bELrnv0nfN9vbYNGJyvUAeZzLndEW0t/itSqWa6dOkWLOlsIE+LofZQduHnVOm9Gmoe
	 wZRZ3GrE3YPNjKdRyZnnSKhFUqJa6k4wR6oez85P+/Apl3GOUd6Tp4Vc7OyNC+CTKaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=3+Qo4IC9;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71AC606A32E;
	Thu, 10 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71AC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=3+Qo4IC9
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=;
	b=3+Qo4IC9D/m9wag1MUNQbvODRYH5ifELZM437AmsyzxBiQJkCL1CnULtImldPRDjs60Up8
	mMGvL9t5mY0S7xEv/1g5OQnpCnyFJDvs7nqUz8uNQkprjBEzARLCFszWNPMUWFegYCJuiL
	Aj4wHid0wyPASWNRwbvAI73ZRT3PUZxS6vRJtcLqp0qxrTrdroHfGiKiicj1L8ixsFG10x
	TV0yFE6Uvx7fleHDhEgWbU9lqdDU9Rn/v/XTXvq3/o2br/FPBQQHOp/YQP8aoaYRe0c2kw
	jVhlJUsKcZKqdy7gYDaCXWVzRedJVRl7o8zTpQkJWrBSFcwAPHPh/jtmNtpv7A==
Date: Thu, 10 Dec 2026 15:25:58 +0100
Subject: [PATCH v2 2/5] arm64: dts: imx8mm-kontron: Fix NOR flash SPI max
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-2-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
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
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW2fwn0WLAnzm+Nd/uBkQXRb9/JfZ7OpFKcw9ejqb2
 9iTV7p2lLIwiHExyIopskjxW7y2NYv1kT9WHQUzh5UJZAgDF6cATIQpluGf2lvW6ie1xnlvLzA0
 ROt6/HzbZHhMbF2Cw0HpR5PjV33wYvgrZ+kawX5iu0tS7o0rjIFsl3j873Zqqr9MmHn/tvuUuDA
 +AA==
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

