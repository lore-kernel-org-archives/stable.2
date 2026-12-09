Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824526;
	b=0IIWGk/rmbHKO15tJa/t3VI8s5s+cVb27tWQA9ZpI04RMV2n6qkutGwjq4M1lrv5FNm1
	 yoWOEbsLzddqPRXtyIwilWTgIcdGqlr7Sic+p+bofxOwiA3O6r9m5/eM/sTctwdRLA5Yt
	 V/cSMzmHwRu97A49UgY00JwxKf61flBJuZxX9k30y9Vy15+pM+kE0+/O9nc4aoXiupR6I
	 JTzKQVMp697FOQaDhN8WoFcaqj2xks3YmAM9wVv5Ecu9pVmJLNtOHrqDvarD9xgfx2e+g
	 zkJalld/z8SkUrZybJQ0KJu7zqN4x8Dph180WjyKGIOpbF9nBXilBHIE8l8qlxA70Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824526;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=;
	b=zOvLVgHTkArlEG11Y/DhfzMVEy/SNjF1fGGs1wtCT/y0wfofhEJrUmSPE39Cn8y2xjDM
	 qP9oorBj9pXTU2odohSGN/Mvc8rX/jsGrbvtwn87NGPFTkwYmdQdIW8t6UyeZ0Itp91pc
	 7ySYd+comXi43Cuoeu+Y9TobtleI0YWwqcz0PZ+FY3pChbdIwr7RZCdWpbUOq7Xy44Grz
	 byBi8bmcRvUHkzLteb9yX8ALuJF/Ujka61J6DyBTc9E0y8ScjXGM5YTFiC/Q7O9kRn5Fq
	 262TOaWRVpd8dykex5NfKpnu3qV6ZXlw53IRhTjTpqaLdGvRptP1xM5tzdJfv2o+PXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B232F606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B232F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3F1231A19E0;
	Wed,  9 Dec 2026 13:55:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 103DF601DE;
	Wed,  9 Dec 2026 13:55:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B632011ED1862;
	Wed, 09 Dec 2026 14:55:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824522; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=;
	b=I7mTVVM0uMZoRq8AOUmdvmtJxSAkz/Q9qzeDQe70MySOYmUgHD+jgrX9tWsq6s0yU7oYu9
	UzzgOMqk6FAo7/FyLi7amnuLtLe9N6lKP+7Ya50bslXdmycCvIRlWnikjB4Ygd+zm4W7xG
	35rhChM6bMXQmvuPHno3c8nd6T4HQV0P4hGngV3miSYXQvVCXI2xRGjsohk60GQtAu9qZk
	Bb9FLQahljKRHLhsAiTCS+r+66eMNb5yNewDZ599vLXo8RNrD3uYYybCmUxaQ75aGa3ef8
	iWFA0gJkzJfJAdghOH+voGMI7AUrKLCCg4tanPJm9VdCwVimO28UnwEkF9cOkQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
Date: Wed, 09 Dec 2026 14:55:08 +0100
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQ7CIBCG4asY1o6BoT/WlfcwLihMLYktDSDRN
 L27tBvjxrh8v2SemVkgbymw025mnpIN1o055H7HdK/GG4E1uRlyrPhRSJjIBweDkqUR8JhC9KQ
 GMDFA03SVMISaC83y/eSps8/Nvlxz9zZE51/bqyTW9R81CeDQtijrztRaajy3zsW7HQ/aDWx1E
 36shhe/LMyW5JqwLFXBRfdtLcvyBq08F0cQAQAA
X-Change-ID: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

I am in possession of an MA35D1 NuMaker board. The SPI controller has
been contributed, but:
1- it lacks a DT description
2- it does not work with current clock driver
   [fixed]
3- it can be improved
   [done]

This series is addressing #1.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v3:
- No change, just resending the DT bits alone since the clock bits have
  been applied.
- Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f@bootlin.com

Changes in v2:
- Edit the binding file to mention the new compatible.
- Add a model and a compatible for that board.
- Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2@bootlin.com

---
Miquel Raynal (5):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board
      arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
      arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +++-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 14 +++++++-
 6 files changed, 73 insertions(+), 4 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

