Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912781;
	b=BbUVHLwr38yXtH34LDDCnGWA5UPVotvxNZx7vA/Rv+tnNfeA9rAYMMwfr/uimhdujSN1
	 bvuzllQgdp9iVmS11d4NnihxKdASv7mf8tZORvHToFP+Pu+lAKJTtB8yc+OHaxiKP3FoC
	 BeyKwpf6nyvtw5AjtQrTYOjPcMtuNSAThoZFxvDYCcUg0hAAWiQYkekgn3irVfKEqP4QE
	 ua8vMicS1tXy+AcHSEpwoj5Uuc9p6MmFYam/W/H8XXVfNP3wuqJDhNqamAeG1wxs9W7tH
	 c3l8agbsJECPFIndxLU3kpX+1ggfuMKHzcOO6LUlExi9PKv9a07W51CDOIOHXPeREIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912781;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=q29YD0chRs1jICh+fsrISKm81Szl3ERxEWOc9RsfMf0=;
	b=0x1pAnm8Hl1cSeN4/yZs6mA2t96J9srYcZsLOdUDIEfaFHQRfQLi4m1389RRRn2IVd/i
	 mucRFMDZH9mmQow3jbXxSqvKAIS5ygkeC+Ku0E0Nwjc864Bpe9oOEw3GPs71EW3yEk4Sy
	 bx3YXCvrHISHoM20b+VOgpZ9Cb+nxcNg3BECxZnGCNVVS9QGLY+5DXiXFeGItD9Qtf/sr
	 HzPp31SHPW38VxHE9ZIULfCjByLP6UNhS8G2sbNzTMh5RLCGLJejimCEoeZIoQa8V4zYX
	 oagF+FGAXc+UXf/2WtwKmpLbQTAphnYAMOZ1JXkW9xaUuDkEcYHVsUEHgVDZtBEqndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Zu6NxbTC;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBF1606A329;
	Thu, 10 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBF1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Zu6NxbTC
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912779;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q29YD0chRs1jICh+fsrISKm81Szl3ERxEWOc9RsfMf0=;
	b=Zu6NxbTCIfKiNJdPDOIx2EhJ5WI8RmSvGRagJcoDuzHhU7TKTJS/YDJs2EIPJMsIZqtuyQ
	lSb979fKKovRb7TouSSQTYxN0GUOIoY3qwvuP1uzQParJx/ipOkAueMSJlaCL9iAhrV4eg
	8ZPE9OF/R/QoDZE2JhCHc4v1pDctepPYCuB22y02bCHe4SpcMPilQmLt88+lSem7d8obkS
	TdjM3aEg3j9m4p1cZhCsdDszvO/y0xVO9ouxjfYtVsZwuQ3P0O9Nv/Hl7WrJkmD8VAXhAS
	O/zchXNN+X79EJKn94NRmTZRHadmjjpkGxtYTIp7wBx06POAZmctfZhN6erDdA==
Date: Thu, 10 Dec 2026 15:25:57 +0100
Subject: [PATCH v2 1/5] arm64: dts: imx8mm-kontron: Fix NOR flash SPI max
 frequency on SL module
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-1-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=1227;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=shbX6/11LSpHJbKcQ1FARUmYU0PlXASLvlsQxD86IdQ=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW2fAq90LvnUIMjzJb69j28X18Vn2yiWXnn4ojjdu0
 bG1Os/RUcrCIMbFICumyCLFb/Ha1izWR/5YdRTMHFYmkCEMXJwCMBG9tYwM75pauL5yz/nPmJdp
 c2h393/LPKX3Px6cWFLhvMRhIcvFVob/Xi4lspIBJu7fKvk9Vkq9f+iu5/9it6LGLeFdzba8h5g
 5AQ==
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Oualid Derouiche <oualid.derouiche@kontron.de>

The MX25R1635F datasheet specifies f_RSCLK (clock frequency for plain
READ instructions) at 33 MHz max. The 80 MHz figure only applies to
FAST_READ and other high-performance-mode instructions, not to the plain
READ opcode.

Lower spi-max-frequency to 33 MHz, matching the flash's f_RSCLK
specification, to avoid data corruption during plain reads/writes.

Fixes: 8668d8b2e67f ("arm64: dts: Add the Kontron i.MX8M Mini SoMs and baseboards")
Cc: stable@vger.kernel.org
Signed-off-by: Oualid Derouiche <oualid.derouiche@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index 2076148e08627..dbdf503980fe7 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -64,7 +64,7 @@ &ecspi1 {
 
 	flash@0 {
 		compatible = "mxicy,mx25r1635f", "jedec,spi-nor";
-		spi-max-frequency = <80000000>;
+		spi-max-frequency = <33000000>;
 		reg = <0>;
 
 		partitions {

-- 
2.56.1

