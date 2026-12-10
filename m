Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897637;
	b=nnVu9vN6mZ9cRhWbkLrn8PEbPds8/N3t0LrYaSe8YMgXpoZOdewA394iGJMhJ3IcPZBn
	 zFuX+3pJwMcLlr4AKQWIL+ZBKBMVrP44A7vOJ/MzCPttkAF5BjUD95ee2EigRsq8gt0ky
	 vxCVNyuH6xu+m+SvPAZ249IiDnixZMA58FVhHbPpCuipVCcfwabSUvio9nT32BQBNHnP9
	 +SYD4RAGC+3HCcOYVB88WNon4coitBL0kG+K8jXRqKXN+TKW+7sBVHo2nKQhTSpvlLSuO
	 G2W3r9rggreVNHZ2y6xxTztx/QqHwiRrxAZ2XOYfGE1Rf5TD4Tyb9WXL/u2CwYU9NMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897637;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=gSNZI5q28MwduagGvwYetoVhoFpJSRcSDVXOU3aPXHQ=;
	b=MOlP5dhV3lR5QCTz3dwPuFaMjfLK37NF/WV1x9fpSLSmsY0KE5DL3aohzeOzbuebEYh0
	 eEzBfjwZ81jiYiimMieAOzWgJmhgIZPf95jrBRz/5KQNkrqV74YAZHrdMmcQoY+vR50SW
	 PtKgTRP7JzIemcLngNkpttXKkcBv4W1pZmpI2sToVNeTBu0hbtkAEG9XA6E1AhPQHIxbC
	 ORUccRCKkTRpBmsoA5nLaGtB2iv5uv2yS17bRyj23rKpajB+CbjrPNb5q0eaIU83PYfQt
	 NhSafHqG4y39wqgRQos/0JFK+fw9YS3b5H+YVutnePEtdH5wPv0G/47z5l9hPNfvFkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KFxIEBed;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1A4606A684;
	Thu, 10 Dec 2026 10:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1A4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KFxIEBed
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5E3E94E418FB;
	Thu, 10 Dec 2026 10:13:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22116604ED;
	Thu, 10 Dec 2026 10:13:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B08D111ED1CBD;
	Thu, 10 Dec 2026 11:13:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897631; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=gSNZI5q28MwduagGvwYetoVhoFpJSRcSDVXOU3aPXHQ=;
	b=KFxIEBed+a4YKYtVhTvoH+zdS2PRlhgY3OldeuZlbqKmgQ2op/c1ASlKV3kWY07l0rfJoL
	T29j0OqlFZw7Ijs0I/b/xX4Oz7lG2bhieMCvfPDo/AIsq1maCPLZug2hEQRVGbIkS7yWBE
	kX5zgGCtFHaRS988VV4uEGxICSXFBR+I/hmVX0d5XQyOa2w4nF3c/Hmmv2on6/Q4Xvd4gR
	j1/vLQOaSxEncUGah/E6HZ79iy33835A6tFbQk5uNaHQJO05/eQFHV/Vuz9KUMq8fJOBoj
	eAqYPHK8bUUD3A1dhiofpqx7Y+1DQgx49N+FIfphzUKKJO15yfh44qapyW6ipg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v4 0/2] arm64: dts: nuvoton: Improve MA35D1 support
Date: Thu, 10 Dec 2026 11:13:39 +0100
Message-Id: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQrCMBCG4atI1kYmk/4YV95DXKTJRAO2KUktS
 undjS4UEYrL94N5ZmKJoqfEdquJRRp98qHLUaxXzJx1dyLubW6GgBVsheQ9xRR4q2VpBb/2aYi
 kW26HxJVylbCEBoRh+b6P5PztZR+Ouc8+DSHeX69G8Vz/UUfBgTcNytrZ2kiD+yaE4eK7jQkte
 7ojfiwFxZKF2ZJgCMtSFyDcryXflkBQS5bMFmmpXY3GbUF9W/M8PwBJfe3dXAEAAA==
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
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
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
Changes in v4:
- Patches 1-3 applied, just resending 4 and 5 reorder with respect to
  each other in order to make sure the series is bisectable. 
- Link to v3: https://lore.kernel.org/r/20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com

Changes in v3:
- No change, just resending the DT bits alone since the clock bits have
  been applied.
- Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f@bootlin.com

Changes in v2:
- Edit the binding file to mention the new compatible.
- Add a model and a compatible for that board.
- Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2@bootlin.com

---
Miquel Raynal (2):
      arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
      arm64: dts: nuvoton: ma35d1: Drop HXT clock output name

 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 7 ++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 7 ++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
 3 files changed, 14 insertions(+), 3 deletions(-)
---
base-commit: ec9dd9dd026d4992840854beb9ca39f45266722e
change-id: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

