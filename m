Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362198;
	b=mogYW5kKb9dC5gJpaD87xvLnWM+Igq33K8DJacp0kaqYOmDBoFiZPtfGGl51ygw2UQoE
	 FJ0GcEu/DpQ8jWxB87x9/QVjRBuuIyPcxG28cPQDY/s8R85r4yvuohLSQGt9hkr2JcP4V
	 l+M7h6Yv2t+NWdVQt9mO5cOy1BO29FHazpCURlzxHDTb7HYx16F9OcLgvqxdkfbRiR3zi
	 /Z6Kj89suGdZ54loi4ZAzZvuXEJetaKigqfE5wYCfIFBZipH4JhzeE8RehpET5kxKwGWZ
	 UeIPNdXLhzVYcGtkpKVKYPXhjizTskn8bXMpA9XQPW1ey+tHIHebPt+3bXzLC6RNLbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0JSoPDCHq9KnkGN8qx8D2NDFlRjIEwrTWlNXnFHp0U0=;
	b=KvMQe2mVxNrBcceLgRVpHvaYYNfaTXu1jPeSJ12Rerg+lnLJ8LIRktYQN4wKlddlyjTM
	 OcDslC2D9dgrefaCSeOl2DCwm53/t6syyVeS//r8mcLzm/zqXl5Z+9/Vfq/WF3WEsumtV
	 L9twRqAZH3NlyKZkWaYaLRYKGbdVhdTzt0bZkcXwDBVLaSBhomKlUJO2PG3lr8PM+uC1O
	 nMnGnXNBefVNLE87g/z8Wao5waXJQ8maURx/ctqd+e32gFGpm0eKZ53rt2JRCIkGG0sE6
	 nhYQL1FxhCCn12RX+q9DqViwA+L6Cxyj+3nzmFmPD+Sg809oBcHKdtxttDIy/SZR9rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8wlUiml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF8A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8wlUiml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB66A1F01565;
	Tue, 15 Dec 2026 19:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362198;
	bh=0JSoPDCHq9KnkGN8qx8D2NDFlRjIEwrTWlNXnFHp0U0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8wlUimlgbpqrB8emetJtzghsMYAn7kAI06Mt69DRcPz1atWbH8UhU6NUIwMNSVT3
	 VZCHdgQTNf4Et5LQ15+vksupfcyAL10WlPAyVrRm7OXnLXTwpU/4lrfF9fgyrlvCB9
	 D1RflaS9IzbcoIkOGHCxxDdnUOuPl3cnvDvElRKt2VhPyYV52UPMgjSOEiF3a4IEYJ
	 l+NLDWUiHh+lZxC4tiN7bamqzv9x836ndUT1yECsH/Kxlbunuo+QDWa8DD4XuT7Ddr
	 ZQHL3QdxZCTEzxZVjvq8Q0eeMm+9M2Sh5slTBNE87PvKyRk64l8TZcHcLL20dlXzua
	 2Bm+Ve2uaOnDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Navon John Lukose <navonjohnlukose@gmail.com>,
	Sergio Melas <sergiomelas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] hwmon: (yogafan) Fix fan paths for Yoga Pro 7 14IAH10
Date: Tue, 15 Dec 2026 14:16:36 -0500
Message-ID: <20261215191626.1515096-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215191626.1515096-1-sashal@kernel.org>
References: <2026121513-sliceable-pavement-abf3@gregkh>
 <20261215191626.1515096-1-sashal@kernel.org>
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

From: Navon John Lukose <navonjohnlukose@gmail.com>

[ Upstream commit 03699c24d1ca308e117c5500dc4360b884719412 ]

The Yoga Pro 7 14IAH10 entry names \_SB.PC00.LPCB.EC0.FANS, which this
machine's DSDT does not have, so probe matches on DMI, fails to resolve the
path and returns -ENODEV. The EC exposes its two fan tachometers as FA1S
and FA2S, and loq_15iax9_8bit_dual_cfg already describes that layout. Point
the entry at it, and update the reference table row to match.

Fixes: 9c110a467686 ("hwmon: (yogafan) Add support for new Lenovo models")
Cc: stable@vger.kernel.org
Signed-off-by: Navon John Lukose <navonjohnlukose@gmail.com>
Link: https://patch.msgid.link/20260913214713.205208-1-navonjohnlukose@gmail.com
Acked-by: Sergio Melas <sergiomelas@gmail.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/hwmon/yogafan.rst | 3 ++-
 drivers/hwmon/yogafan.c         | 8 +-------
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index a1c89a0f30300..afe9a07e3a827 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -108,7 +108,8 @@ has no dedicated DMI entry.
  83KF           | XiaoXinPro 13ARE    | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  82KU           | IdeaPad 3 15ALC6    | 0x06      | \_SB.PCI0.LPC0.EC0.FAN0        |  8-bit | 100
  83RU           | Legion Pro 7 16     | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
- 83KF           | Yoga Pro 7 14IAH    | 0x06      | \_SB.PC00.LPCB.EC0.FANS        |  8-bit | 100
+ 83KF           | Yoga Pro 7 14IAH    | 0x104     | \_SB.PC00.LPCB.EC0.FA1S (Fan1) |  8-bit | 100
+ 83KF           | Yoga Pro 7 14IAH    | 0x137     | \_SB.PC00.LPCB.EC0.FA2S (Fan2) |  8-bit | 100
  83BS           | Yoga 7 16ARP8       | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  *Legacy*       | Pre-2020 Models     | 0x06      | \_SB.PCI0.LPC.EC.FAN0          |  8-bit | 100
  -------------------------------------------------------------------------------------------------------
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 195051479b78e..303d103aad253 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -84,12 +84,6 @@ static const struct yogafan_config xiaoxin_8bit_dual_cfg = {
 	.paths = { "\\_SB.PCI0.LPC0.EC0.FANS", "\\_SB.PCI0.LPC0.EC0.FA2S" }
 };
 
-static const struct yogafan_config yoga_pro_7_14iah10_cfg = {
-	.multiplier = 100,
-	.fan_count = 1,
-	.paths = { "\\_SB.PC00.LPCB.EC0.FANS", NULL }
-};
-
 /*
  * Lenovo Yoga Pro 9 16IMH9 (83DN) uses the PC00 namespace and has two
  * 8-bit fan tachometer fields.
@@ -234,7 +228,7 @@ static const struct dmi_system_id yogafan_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_PRODUCT_FAMILY, "Yoga Pro 7 14IAH10"),
 		},
-		.driver_data = (void *)&yoga_pro_7_14iah10_cfg,
+		.driver_data = (void *)&loq_15iax9_8bit_dual_cfg,
 	},
 	{
 		.ident = "Lenovo Yoga 7 16ARP8",
-- 
2.53.0

