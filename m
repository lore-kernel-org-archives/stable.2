Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390556;
	b=xsNjGqZVAjh0/2IM+JcZpHxWmR3BTkvgWGp6Y4LkwOm2kEKI5Z2CFkG5WwNqNF9ee/F+
	 v99rE1ClCXtHCAwAz9H456Hx4Pc/WMemSnD/yGXe23W8aqmMPSfJgKxxa66yRrziTH/xN
	 IzAjepx67OtolHJ7ZGZGBrGZJh2zDgdHyXvkgI9WggG5kkGMN7zEMhCKEgCJMHTaQoJ6/
	 tPEcmJaX/VlReUDoutMk9hMiSASlFEIX+REGMQpWArkzHgx8WsJn0V55Zit6pDEs44fbm
	 0BcwHKz9vvNYj5tf/4tWuOOOd9fUyQTLSrZTXwtFMYRCa+8VbenkDxN8jk37erN3JMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390556;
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
	bh=q5PfgWnSW9wL6iZf4Vfmv9Xt4t9R+T9rJk+Y6oKN0FA=;
	b=g+tWQ65rOkqO33isQTGskWc2BWqMZUAJkkttD5+gKdZtW2y9OeoASt64wzbSufHA37EO
	 4TtGn57A4OCJu7JDglLqbbNrZwOP9+xjwnCbKt4QnPmK+wuWqmTNdJixChgznD3XW7QKZ
	 QDn2XiDbWL/uUDYVlkKOOur+xCm/VQpkOoOSSySl7ubZxnjIJAVuI75/eTVe2uLcAClqm
	 U6WdZ15o/uJPTYfGukOULKIGHcl/r+MfDN1ZbBqw+xE6xixdJlC/kTTNswG6m2SWacf4S
	 bFY6AyzfYAGd+TWLQhD+FWAsyJj9sog8lAFTUsPo7KGU/Zr9oGxl6zJujr0uvnLQ+dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AdLXWGCx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010052.outbound.protection.outlook.com [52.101.229.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF46606A322;
	Fri,  4 Dec 2026 13:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF46606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AdLXWGCx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l69CRI8AL3izqdns/RPFIJqvNB7ANH8QY4VJ/QpTmxSRco7WXNzIgvy0vMmU2EBnFCjmeFSMIG3AQQEaiQSRErXF9jU7itiMqPxAb3u0fy4CR57M1SWeOxrmLKa6kQbBySYtfjPHTVvwYheRmnH6BQ6XiZiuFgScdlt+wtI0FidLXPqLEKbhRMzNrfL0iEjSlkJgzwUgF93ErJJGtLrgARr5oUD0sZeRG6m/m8Xl098Lwp9zd6oZqOoCh0kljh/OoTr+OkCUnaBPDNQ49QpAHyl3NK6fJsqA9aeSQWyfECs5XLzUi7yCC/10v1hgIV/tuJgLXjRzrFGHkP5/Ds+jfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q5PfgWnSW9wL6iZf4Vfmv9Xt4t9R+T9rJk+Y6oKN0FA=;
 b=gMePfvz9PC1CCkjRf+OFIcCwG0BcHlMGrMpz3M5fzXChslFp1RHe36No9GrXqImzz8qXy+mIlKlLsfv/J18ndyBVGlJ2JNldwOaoZfYJaJiGA45C3ObegfC3B7Ig/t+mSGAhy5J+Zpr6KRVPZgMhvpRn1cIDeiWkH253u5Mkee26Usj3O6+B0eg1O8zytNAyUGN2s82QkYV+EAHwhjszEKLgN83MKgdfMizSaMs0DE9wSpgBl695Ju8oPZbiYi0+HzIZHmNbW9T8zEXhZBK3H79E5xm8EdE4BGd1l6CUtNCaeUjaT9waF1ieh6irK1uiDaDI1v7GvnyZvRaQjURdkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q5PfgWnSW9wL6iZf4Vfmv9Xt4t9R+T9rJk+Y6oKN0FA=;
 b=AdLXWGCxtwYqHGQUFqhjVyHGqieMTBmC4jV24Chwea0nsv9reqlcQoL1kD4Y4p6mJZYuG7tk8pHZkLGU+sOn971j8mbkPoQIlPALsEZEPOBq/fL1Wh8wqW6hzc31EjnnwSaei47UGzqeowbIGryyKjT3bs76GgVkEp8KVH2R/EI=
Received: from TY4P301CA0123.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:37e::6)
 by OSZPR01MB6645.jpnprd01.prod.outlook.com (2603:1096:604:fd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:22:29 +0000
Received: from TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37e:cafe::48) by TY4P301CA0123.outlook.office365.com
 (2603:1096:405:37e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:22:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005023.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:22:28 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 5DE8C3000226;
	Fri,  4 Dec 2026 22:22:20 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH v3 0/6] i3c: renesas: Add RZ/G3L support
Date: Fri, 04 Dec 2026 13:22:00 +0000
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NwQ6CMBAFf4X0bE1ZaAFP/ofx0JYFapSSLjYaw
 r8LeNGL8TjJezMTIwwOiR2SiQWMjpzvF8h2CbOd7lvkrl6YgQCVChC8dtFzojZcB0vBcqiU4i6
 z3FhdSpOXTZVnbLkPARv32NSn85vpbi5ox9W3LjpHow/PrR3TdfdHJqZc8EzovGhAokzlMWCPp
 Glv/Y2toQifKvVDBYsKsFCmLEBUxnyr5nl+AbEgC0IfAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=3505;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=oKzTttJaSWIcqXWD0M9n280mU8mtok2KU8Ptaq9VfhI=;
 b=PnIXs7m6MryAcsMa2ehXExn+W2FOQ+CZq9bdD0GgErnHoaRfR+vWxDuOtag7Rv483FXOjqjaN
 nwRQqJeyDqyD9em0agLeQNMwQYpndvMLkTZ219T0nehVuPLDR5vofc+
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005023:EE_|OSZPR01MB6645:EE_
X-MS-Office365-Filtering-Correlation-Id: ac18cbb6-b1bf-46e8-a8d4-08df5209a53b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|82310400026|23010399003|1800799024|261009221227099003|261009223027099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261022075727099003|10067099003|261102123227099003|56012099006|11063799006|3023799007|6133799003|13003099007|18002099003|921020;
X-Microsoft-Antispam-Message-Info:
	9zxCCjhv//nyRcN5A5vC3MyQmV54MUlO617fQMLpsAeipCOq0OzcPbYX7seIFNYEHN0GHBeMF8J1AQfUk92vA345qYD1jRy/hDPlkClRv2l7v7dlqrMni/cl++xOjnMM+k6617mbeUeITJcYFtWxu8knfeUojTejUfpkpGXdl6+jyEL03W8iXKyCvIk2P1wwEldWCF947oiAxBkfswowjAXOnwcWABkh+X+RAC7KvUl7bgauiWEBtu9LutYIEzxf37Fqpivimvu94tS3WeGNoHeq3hy6cgIXHuO3ZLcURdSgn6YZtGL+JsLebRsfgi2yliI1RzFyhlWW43p4698EbO+UUOw8VXK+xjdatXXcVH39UfJ+vJg1HYu06omJ65oLzkqLugzse9kT1lUIgyva5iucIF2FEMqBprmB+cltNqwbF6ZLfwWY3Ev5QLS67RK/Cq4q2J4GBB3a4dmxEFqiy71L9XEbps0OGymP2VhDzRiYZinWFmsigHxaPZngzskYGcQvGWhUs/ghdpjbZj3nhXbf9pKDep3k/NetqqoIHrXPw+iYiy8WNpyyT4Wjkt29epB5dgnOrQRjvW7QGcrrvEL2QTaAfyeRJjcFmXR6zZB3jcKmQUViIF1TG6fPmqvWpYvCzJ0L066v0rj7UxTmBKXJTlEP01B4e4YPPbOmPbzr/PRR4+QhEaq/OI3SOeKO
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(82310400026)(23010399003)(1800799024)(261009221227099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(10067099003)(261102123227099003)(56012099006)(11063799006)(3023799007)(6133799003)(13003099007)(18002099003)(921020);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2MPqVJFuyjeDnM2g3KmuCovBJm9bcFWzaHq2x0rjoVGmF2STkJLV/clnosd6Kkc5EfHHzq7TrQ6l/HTrTGIJBAPfUM03YBPBfd/qNx1la9DYXNEigEO6Ydu5Dx5intqq6Jp+lVO0QDVZ8/Igr65O0uPaz7Czmjv5EeclNL8LZNCcLolLh+PmoFHC5cITTSC4pQLqujOjz8DjaqRziNU5gVomRQHreF8pGYMcLonjZq6/3vmYNG3yjl5umupfiahrrglIByXGXW1sVOIYfTxBcjNiw9BakGpm86QIwM0e1RatVMsH3sjc85UWuqvA8LE8Bmh5eMw1g95gYlWZ4vXzN8v0Zgw5/RoU5f3IDTp/L9Gm6OadoEz+Y5x5GJVMlFIathFl+TZZMNHqRY9JOqAoNrCAHcIz/d/8G+Z4q11Z1Pktcy8PRKc1NR8KCsolAMFW
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:22:28.9717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac18cbb6-b1bf-46e8-a8d4-08df5209a53b
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB6645

Hi,

this series adds I3C support for the Renesas RZ/G3L (R9A08G046) SoC and
enables the controller on the RZ/G3L SMARC EVK.

It starts with a driver fix, which is independently applicable and
marked for stable: on a pure I3C bus, the I3C core leaves the I2C SCL
rate at zero, and the driver used to derive a zero-width open-drain SCL
from it. It now falls back to the 1 MHz FM+ limit instead. There is also
a small cosmetic patch removing a comma after the sentinel in the
compatible table, for consistency.

The rest of the series adds the DT bindingsand the SoC and board device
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
 drivers/i3c/master/renesas-i3c.c                   | 12 ++++++--
 drivers/pinctrl/renesas/pinctrl-rzg2l.c            | 22 +++++---------
 6 files changed, 96 insertions(+), 25 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261020-divo-ssgrlpcsrc-2966-i3c-bca85b48f943

Best regards,
--  
Diogo Ivo <diogo.ivo.sx@renesas.com>

