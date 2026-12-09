Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816241;
	b=gZuPXEWTU9ScljYxck+zJo0OFIEuuKiFdZlY/m0huSpWz/QTC/BuDa2yAiQNjnPAjG9q
	 JUZaAv6oUzhXInhfsJ7MVL86ehNE/q4sFfAtdyzTxht7BuyI0oau/IchthHqKx0MCsXr9
	 LXzg/q7xbZwvVwNjqX5F4o2+GU8EM050w0/JioVdTsk1mIFDfWsRADNDw9Wzr+1GGiGU1
	 oRrDiBIzRkvD2v0n43m2bGxpjkDml/52L9BfIpH/cvrOUzkGdO9mwFy55GFfmPGNO1N9u
	 SosSLUtMQmThl28KOSAEokbpYxg6WwaypQZeDS+Cn7rpvTKfGnaWBFBgAON/gzhjrrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816241;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9t36kT246349loCD5WzCRWe1OwHdtPa58oLVUXXb4qI=;
	b=AHhrflYtiEiDs9MEsSAJ3rY4/EOjamzNEmYpt5hk8Vd4+5p7noih9ZA99pFbDAzIyfou
	 PhX6neLspjdUyU/PKCCSMDPRyCBxlVG4UcmwEy9jN/e9aEQDSO7b0i8HQVJbcLvmIZvRt
	 RKreAJiJlTrYuYe+BvFNHSNVqeFYWCVQfBDKwL3RKIWWLw21sFoINlIe9YzLfiRaKuhtU
	 ajb57XXxI2i+etrY2Z2f2wNORnTkxFpV7pcsXAd6ZWVXnacA0amTBnonnSDgvBstsmKhI
	 jxywZE315J+yPdspa63t2Jv2raMUu0mfwSYBYIZC6GvANi1TCm2o4rd96up94q7A/5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=d16IRRci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.45
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011045.outbound.protection.outlook.com [40.107.74.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DB3606A685;
	Wed,  9 Dec 2026 11:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DB3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=d16IRRci
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bY3MoBnnwkCaB04F4TIS5ipVC8TqHfqKfAyW5wFHAqPyPDM/YQOd6LtDIFyCX/1JsFdDx0zGBVMGZ9FGPDaUUww8xb35o0v3/jMo7y147Dt3XIkUvGt9g/ClG5jYPqneviaDjOU6bWQRRhrF7f2r9yqcGtTNGWEZBQtGUMgv6fetD2iMUWOhGjyu8rFpf1rtkVksm+O6jWhljyFciHQnONSeBela5XKMAZk85iiIs0ROjkS9NZktQ63CRNzLGxu8UMsnSSyJPEvFgjgmMA4/VeRHIspf6s8C5RkR8Ip5wq0oMfKr9CLtHKrSCSqI3wBB9oVHmg3csqNfwWd2D+AByA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9t36kT246349loCD5WzCRWe1OwHdtPa58oLVUXXb4qI=;
 b=wYzWtKCaDDNpOSxrtwpFsgbWqJ0DaH5bm6qSc171NzQopyCbgNztKlWr7lqu1eqUwcquV6CdEa1qrNQWWNz/cBEVgoBWejdluthMTcreeloQp0Dl4a73xTgq1usyCykR3et/Ljpi6KA5TvPmRVLAnp/oBDtbMke9IR2lDIw+kpoZZnlCQNVc0R9udua/7PdyY3AcZP4mq0CIp2hae9R7kd4Ezim7uNl7tooUV5ii+Q+ZI9dKG4MQmo91EFUZBe/oiZhwEiMAVwh7HeL8npEbqgRz6JyTRm4oQrL/tEJAOapqZVc9sbWC32jx/X6Gi5JwGjhGB2EYaLtzToFIibdhtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9t36kT246349loCD5WzCRWe1OwHdtPa58oLVUXXb4qI=;
 b=d16IRRciEXKEY3+X67qRoIWMMcDB4CMjJ9OklupSL98XVsgLNPiRq6jjq3hHsYm/UF8KHerSgdRGXbimIBTbZc5qIJETDe6PQRqNxuywEQIhVTrf3YYgmJXoL5I/y9B3+Mmg54xqKAgbvK8x9Brzf3ul2dq0ghbdmyHdshrGLmw=
Received: from OS7PR01CA0191.jpnprd01.prod.outlook.com (2603:1096:604:250::10)
 by TY4PR01MB13821.jpnprd01.prod.outlook.com (2603:1096:405:1fb::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 11:37:16 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:250:cafe::5a) by OS7PR01CA0191.outlook.office365.com
 (2603:1096:604:250::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:16 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 62D7F3000207;
	Wed,  9 Dec 2026 20:37:06 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH v4 0/6] i3c: renesas: Add RZ/G3L support
Date: Wed, 09 Dec 2026 11:36:58 +0000
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NzQrCMBAE4FeRnI2km5+2nnwP8dCkG41oW7IaF
 Om7m+pBRRCPAzPf3BhhDEhsObuxiClQ6Lsc1HzG3K7ptshDmzMDAaYQIHgbUs+JtvEwOIqOQ20
 MD9Jx65pKW1X5WkmW50NEHy4Per15ZjrbPbrT5E2NXaBTH6+P71RMvT9uUsEFl6JRpQeNutCri
 B1SQwvXH9l0lOCdMj8oyBRgaWxVgqit/abkiwKhflAyU14LcMabWpXtJzWO4x2pbpswagEAAA=
 =
X-Change-ID: 20261020-divo-ssgrlpcsrc-2966-i3c-bca85b48f943
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>, stable@vger.kernel.org, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=3798;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=0qbB+aZrgxqeT5IsZf/f6h/SXF9Qq9H59a6eIlWTJZM=;
 b=330Ns64cRjzwBza18Dw/bqyLUdDLu+q+Ewd7GmMuQ3IrYHqcKHGWlO0UPAGqJ/EdEWNyRFmLo
 2MxZunlcIfhBwXKjTF994Blnkg6nzAEnzTYyznAtRWpaW8JQ6R1w7yQ
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TY4PR01MB13821:EE_
X-MS-Office365-Filtering-Correlation-Id: 379b171c-a4c0-4b0b-320e-08df55e8c68a
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|7416014|23010399003|6133799003|10067099003|18002099003|3023799007|13003099007|921020|261021123027099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261026140227099003|11063799006|56012099006|261102123227099003|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	mVVOgcPeE3+OwB3mAScToWv8MORR7G3I2e6OsFoK+KhAbt17MtuUFzCxqcg4YoSEJypgqdCdv+Mz5MGa68QISpZSWO8touNRDBYWgUZSiPuNtn0u7Z5jtvwplADy1U7gX69DVq1pDS9bblI166BtrLhn3v/F40bfY7qlnoaI02bScFrkl5WI/jKx2AvUyorRy+9cjStprzgYaV+vFgDI9g7AyWPlYui1wE/qvYQPUBGpXQiIb3ZXC9vfjxRHlY9BnaKa8PJ1vX7e2AQT3hPEJoPIJ2M8qUCzmSRUVEbPlNLPuI1xv7CrC0+G8v60y5ocs/sS3bJw4chqOH+ohZde4fGi5blUkXkHtupNrsE6mFi0CkGnjHbpcAzZcdGm16J/FMmgCQlN3yqcT5BUIAgKQG/43f7ZIkGu5eQabTWZwXzT5SGkWYaMwzvglNXxTQVQjVtYCfuratHcZdWDMU1YeMIKCcAJSqluLMbSbuJHlJxmPTIUwJSVwBH9yKiYj1c6/yXJjuZpIr+lYElr6mv0hBV6p0Gtsdq2zycYfYUIxIssINK0v3W/qOhEahF9nec5Dz0eLk8ytgjty/OnhUSY/bHawjOlNuB3ha7g+W1fD6a5xW5xu+miCWCKt419t4ks+nWxW2rJNHl+yXFdpuPNnLz/8iSSeoSmUeSCYzqyQOGsVFsdhb4y6R94TUsbAJpR
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(7416014)(23010399003)(6133799003)(10067099003)(18002099003)(3023799007)(13003099007)(921020)(261021123027099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261026140227099003)(11063799006)(56012099006)(261102123227099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ra22r3i+dTuA4nX272/HfzPuC1SAwvdaGvRxso41xYn/2ueH6qeeMof78G78v0DLVooJQCI6+ObCHmcIAERyyE5qAWALh7nWfgZP14oy8kFPFC6MP/auJnVDAZhxJlO/jhGXX8SDSwqYF5eFA7FOqS93jrFryu2L8H5hZC7pZ4piqYMC2TmdbWxsUxve13TJNaihFJPXz0Xl/gBNf3XUUJGUeuBVu1C0LNoyZxSq/WCv6+MW6zMkgXV3K/dYY4Fh/zvGTCyYwg1zqm8GJPCUg1HEwSvq7RI4nNgGpyern1FZFOuhbg7aQ03ddZoVsKE8WVA3kxNiCPxdAfe4Jg3cYH77j8GvkJwj8V86Mrl8nrh5DYt/Q6ASqLdYkTrB8CDd1DZCX/IiQU/m0YH/JL3y1Q0d/F387te2AB0PXNf1zoo3t5gGNiqWFcmYSELiqcii
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:16.0977
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 379b171c-a4c0-4b0b-320e-08df55e8c68a
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB13821

Hi,

this series adds I3C support for the Renesas RZ/G3L (R9A08G046) SoC and
enables the controller on the RZ/G3L SMARC EVK.

It starts with a driver fix, which is independently applicable and
marked for stable: on a pure I3C bus, the I3C core leaves the I2C SCL
rate at zero, and the driver used to derive a zero-width open-drain SCL
from it. It now falls back to min(1 MHz FM+, scl_rate.i3c) limit instead.
There is also a small cosmetic patch removing a comma after the sentinel
in the compatible table, for consistency.

The rest of the series adds the DT bindings and the SoC and board device
tree support for RZ/G3L. The driver only consumes resources that are common
to the RZ/G3L and the RZ/G3S (R9A08G045) (the tclk clock, the presetn and
tresetn resets and seven named interrupts), so no driver changes are needed:
the RZ/G3L is described by the SoC-specific renesas,r9a08g046-i3c compatible
with a allback to the renesas,r9a08g045-i3c compatible of the RZ/G3S, which
the driver already matches.

The board enablement is guarded by the SW_I3C_EN switch, as the pins
are shared with RIIC3 and the audio codec behind it.

The I3C I/O voltage can be set to 1.2V or 1.8V on the board through
the SYS.3 (I3C_IOVS) switch. As software needs to tell the pin
controller which voltage is in effect, the series also adds pin
controller support for the I3C power source on RZ/G3L together with the
matching board device tree configuration.

Patch 6 depends on the binding in patch 3 and the pinctrl support in
patches 4–5.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v4:
- Patch 1: Fallback to min(scl_rate.i3c, I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE)
  to avoid running Open-Drain faster than Push-Pull on pure slow I3C buses.
- Link to v3: https://patch.msgid.link/20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com

Changes in v3:
- Rebase on top of next-20261127
- Drop old patch 4 from v2 as it was already merged
- Flatten mask struct in new patch 4
- Link to v2: https://patch.msgid.link/20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com

Changes in v2:
- Drop the "i3c: renesas: Add RZ/G3L support" patch and express the
  compatibility of the RZ/G3L with a fallback to the
  renesas,r9a08g045-i3c compatible in the bindings and in the DTS, as
  suggested by Krzysztof.
- Split the clock and interrupt constraints in the bindings into
  separate if/else blocks to handle the RZ/G3S fallback on RZ/G3L
  nodes.
- Sort the &i3c and i3c_pins nodes alphabetically in
  r9a08g046l48-smarc.dts.
- Link to v1: https://patch.msgid.link/20261020-divo-ssgrlpcsrc-2966-i3c-v1-0-30a47f25e515@renesas.com

---
Diogo Ivo (6):
      i3c: renesas: Fix zero I2C SCL rate on pure I3C buses
      i3c: renesas: Drop comma after OF match table sentinel
      dt-bindings: i3c: renesas,i3c: Add RZ/G3L support
      pinctrl: renesas: rzg2l: Split SoC-specific masks in struct rzg2l_register_masks
      pinctrl: renesas: rzg2l: Add RZ/G3L support for selecting I3C power source
      arm64: dts: renesas: r9a08g046: Add I3C support

 .../devicetree/bindings/i3c/renesas,i3c.yaml       | 27 +++++++++++------
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         | 35 ++++++++++++++++++++++
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 21 +++++++++++++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  4 +++
 drivers/i3c/master/renesas-i3c.c                   | 15 ++++++++--
 drivers/pinctrl/renesas/pinctrl-rzg2l.c            | 22 +++++---------
 6 files changed, 99 insertions(+), 25 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261020-divo-ssgrlpcsrc-2966-i3c-bca85b48f943

Best regards,
--  
Diogo Ivo <diogo.ivo.sx@renesas.com>

