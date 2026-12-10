Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910532;
	b=FKWLHLnEVe5srTkcDoOTks0OBP4BqMqFrOKxWlGDjUuLLzlpqPovgXlMuxOyK4uBrJqS
	 PDkPjrzCCVN/IW6rL2L/6FclwH+H8AZ+xSrkW3FSWYPOUr/A8aYJ3FlIlI/53l8TLJQoi
	 /SBCu/3XqBVr+qCfKB2szLTQplJ8Wlhqc9OUdmSbdH3FlZAdTpapAfeAxkmRWLBBurAvC
	 Ab+PrkyLdE1qnngkUuzZoQ/UrBncJ7LUn8arJ2cQ+04H4EtK5Fd4dSdY5oDV4VDkCs4nx
	 OijisrmgMx8vP0sTYmU3+GT0i3tG25c1ovXrGd916Tw6Tmcdhb6xej+8sp65ya3+wng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910532;
	h=DMARC-Filter:From:DKIM-Signature:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=ad1X2s0tTAhPmvbmo7edHEmKBU3ZqMMwc7Q3t9NcV0A=;
	b=HFNcj1xL4z2zePeKgfxWWLQfXHLY1pSiS/p9SGEqGzbnZ3FtvfuGwgx++AT3qRatPscJ
	 adfDRTV/VZEvbv+PN9Ti6hli8kXOFYlrOujwcuNQ8W3IHpw972KgCFUHfaUZPXkX9AOdN
	 m3jneJ0SMM0b8GBhIP/4/WR8sglJqyJEuuEZSprjGeDm9Omn28TH1gkA7KFlkgNqBzgQt
	 HKETUhHATukzKBtL8zH507s18Lx+l7ZfY9mlIqbeU+gP0KR6MFxbL5fP0tPdpqtotZdKP
	 IKclC33H+oWGPWNoc34oDNQsteM6VLQrW3lOAW5dJy9J3Do6CJrfy0PCDw3RM8s5wyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=AhOhXBv8;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11904606A31D;
	Thu, 10 Dec 2026 13:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11904606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=AhOhXBv8
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ad1X2s0tTAhPmvbmo7edHEmKBU3ZqMMwc7Q3t9NcV0A=;
	b=AhOhXBv8/X9Vh2TkAqwI/V3pE2/K7ivCOLx1gsqkbOGaUetdtCBcTTDvMBIP9LKJtiQrBF
	YJUJmSUe483z2oj2bFQKU9ms8MIRRfOtK89nHNK5StfEEeduyi7DDdxPoc53hJjLg/WjcO
	WPQ//EU2/X1MlafAxpggd8Q6qouRZ4AsiucxAlo/idtMqcP8Thkxxwpilho7GaJdNhklJx
	+veIBWqcYKWtkAO4WYfp5AUq0VSfu20M0GSc5XI1JpUkakM6kMA5+Gm43Tmv0mAonO4MUS
	vfn5/GyaerRuax/0YxcMCQlQUMPhiMqKHcoQnNSJp+tZNWzqmGg6yedy3gVJuA==
Subject: [PATCH 0/5] arm64: dts: imx8mm/imx8mp-kontron: Fixes and
 improvements
Date: Thu, 10 Dec 2026 14:47:55 +0100
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDQAwAvyI5N7AJWKFfKT3obmojdCubVQTx7
 43tcWZgdjApKga3Zociq5p+sgNdGoivPo+CmpyBA1+JKeAyWy3SvzWPeEokxlTxqZsXHBJ3JDF
 yGwT8MRfx8vvfH3+2ZZgk1nMKx/EFeF/lT4EAAAA=
X-Change-ID: 20261210-upstreaming-2026-12-dt-fixups-bd271ecc250e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, stable@vger.kernel.org, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1275;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=AwYT8uVlA/ZE0ytNadBtb44ALIOGChLNM6BWdV0rzhY=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7ep7i64mrVDdxpglsSdb6/ma348+2Qrd/BdaG93hN
 PtJ49z6jlIWBjEuBlkxRRYpfovXtmaxPvLHqqNg5rAygQxh4OIUgIkESjIyXHp5+1Vf+pZPUaf9
 IiZNnPHV1XCZ71cVpU/3/mb19Zlu0mT4XzTdv1U2+iFn9xqv9G+SfGJNW3zWlncef3FWaXdMtdl
 vdgA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

This series fixes the SPI NOR flash clock frequency on the Kontron
i.MX8MM SL and OSM-S modules, adds missing GPIO line names for the LTE
extension board and runs the eMMC at the full 200 MHz in HS400 mode on
the i.MX8MM and i.MX8MP modules.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
Eberhard Stoll (1):
      arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO descriptions

Frieder Schrempf (3):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on OSM-S module
      arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in HS400 mode
      arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in HS400 mode

Oualid Derouiche (1):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on SL module

 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 4 ++--
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi  | 4 +++-
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi     | 4 +++-
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi  | 2 ++
 4 files changed, 10 insertions(+), 4 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-upstreaming-2026-12-dt-fixups-bd271ecc250e

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>

