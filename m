Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391179;
	b=B04EH42zMBjpDapaSaRFZePO6Eq4tmGEpOs4TayDGO3B10LNppYhir1dEWqnlAi+2buS
	 YGIl8x2B6kuWs8+k2JYCTlc4CH6mpBF/+M0a9R/PKi729LeC1SwVdWOZsc4Tc9jIpOuiG
	 bdCBVIy6LLhc4wxLFxtMNxHlB44D13JIH27Oz3Tg1q8WYqTKySfx7xNs53NUt3cZ4pnM9
	 HUtt/b4Kc4uqneD2IBouKSNk/+ZjF0y2cEW4OvWp7lzaefHVR488sW0+SJWPjRkCMnMzq
	 eejJitJ21MKJeXy7QLiKt3NP98pb4WzwGvfrfyB18VfuBzbYQbC/mK4JFFwyVtHzwVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bj3S9uX+QeToDG55KfLy+sTohZW2FYknBk6sGxZWyN4=;
	b=znx3D4WTqTK7ooRvOl8314Cvp9PXOUTCdkTnwIwT+aJeTTdese49/h7ZASMr9jFKq2hF
	 1CbufINV+cerJjI48H2jiMuMCnqrRd2FGKisntFOi1rSci/JsT7ZFQtSCGlocZSIANQCV
	 fAnv7PAkigsgasOj1I7v7q+gGG+8X4O2dn8g21laosHLavIILKw+f1VrWJxaUyqY4sJ47
	 A1Iy7Rfxx8+XGkvKEvuUbVNPi91yyoF6u63zRQJlzk4IgQfNGlVt/VfUknCmQtwBlg6KZ
	 k8hCqEnYpH1J0+ylM5A5exTKx3hAyT/jA6x2Ivhz5eROEAs3R+Qt7LiC501u+PWMX/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coaBgh93;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE72606A321;
	Wed, 16 Dec 2026 03:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coaBgh93
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797391179;
	b=nS88tqjWh9M2tjfG3sgLQH+9wc+Q/3NQUUWCwB3sI7WcL5LhrSrjwJ6MUOL3eaZW24qW
	 FKVEg+K/EQH0y3HJoPY9g8gGysKfew8jqlDrUR59L5Nzb8IVpZcPccXN56cSkElKndygc
	 Ob9VeMIICAOvc6QtoyTgbnkLuNiCvN1DmGgpTrkkp/fUrepjablEE0HSzZQB6+htmm2/h
	 7dmE7oPHdu5UndD2pF3tEznpTKCtL9DzMggyz6vOywuq7OhLBvODzxv120Tzaa3BKM8I3
	 g06Dd2i5vVHao/V8zVJT7sgeDzq/Ff1XLbOS59QNvZvuizyF9C1K0gt8D6/OR9Ebc0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797391179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bj3S9uX+QeToDG55KfLy+sTohZW2FYknBk6sGxZWyN4=;
	b=XSzMXixXcgqbuJ5E+DoLm784naHL0fo8H9Eho+tH/8ZA66pOFofGlIFCrjxi0rcX4y5w
	 84iMprcEGDLrBdBYzqXlji0fPCzkgOXJPN+zseJpNIeAF9W8t7gm2+MVk6q1t1F4FRXoH
	 vCoCBHXSoNhJz8h+srqoIirJDO8431zdYFYuSEGvTuxmyniDnJrABmE+C5s4D59ijK7uu
	 /H36vMa9Ml9G1bYPfKYBpnMN27ZvfYCGkEQrkWvDy34lP+i4r26UO1Q6iI8pfGwTFClAF
	 vk8k9Y2yBrFmL9fFjJa6RqSHVcJ3RCxEclYq8wHDK84lU3VeBbfrq+KkQk44fCE1U4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B71151F00936;
	Wed, 16 Dec 2026 03:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391179;
	bh=bj3S9uX+QeToDG55KfLy+sTohZW2FYknBk6sGxZWyN4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=coaBgh93Ni3sE+EykXG6P/kmcDxaoNLw8MYylGSnvXaWPwwEjebjNNtaAL3HKqCeU
	 CLABkPBVtHDx14O8/pyoFnN+B/M1iRuXOQpmLvV57+pb5pT2m7J675WFRbyLt0Htkj
	 eUjp5FhGCL6fI2xpwee0h7/3wbACE/I63Mr3Uw7a6Y7mMM6z68UGGgYLhCAwzbSNWM
	 f+7DtIw/Fqy0TqzXTruTs913x7uMiyPnYiRFuxqH5nn6Ia6FrCiVMiOcTFGqV10vfU
	 oAsPorCEsC9nfMJcsZAiYeWK74kddfHZErWJyixfoe/d3sbWUJ35NI6YPq3Cwf0jAT
	 ayMJSd06BM8gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 137EF5446B;
	Wed, 16 Dec 2026 03:19:38 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 04:19:37 +0100
Subject: [PATCH] usb: common: usb-conn-gpio: skip charger registration
 without vbus-gpios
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
Message-Id: <20261216-b4-usb-conn-gpio-no-vbus-psy-v1-1-6cb77c8cacd5@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBAAv1L27EobYgN+RTxk17WNh6RkbaiU/
 t1EjzMMs4NKDqJw7XbIUoKGFCsMpw549nESDI/KYHozDmYYkSyuSsgpRpyWkDAmLLQqLvpBuvT
 OS2+EnYW6WLI8w/bb3+5/1pVewu/2bAV5FaTsI89NFXe2mNlh83AcXzikvQqgAAAA
X-Change-ID: 20261216-b4-usb-conn-gpio-no-vbus-psy-b507ae02ec74
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797391177; l=2099;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=IeNElC1h8++70ctgS10DfnQ2MW/VP1FArv9u+pJib28=;
 b=jHSYPp7RVwOKU760DwLjk70eQs6WEx1C6QVhT9BeaKZAb8qrZQ1MygKf2THn1x7NVTLOLiT2y
 dlngCGP35elBrVdxGVfVvwceUsOcdvvmqD17jIk7UJKXyEuxJtO3ywt
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

When vbus-gpios is omitted (for example, on boards with an ID-only
gpio-usb-b-connector where VBUS is sensed by a separate PMIC charger
driver), usb_conn_detect_cable() falls back to vbus = id. Whenever no
OTG host cable is attached (id == 1), last_role remains USB_ROLE_DEVICE
and the registered usb-charger-N power_supply permanently reports
POWER_SUPPLY_PROP_ONLINE = 1 even when unplugged. This prevents
userspace power managers such as UPower from detecting battery state
and triggering idle suspend.

Skip registering the charger power_supply when info->vbus_gpiod is
absent, and guard power_supply_changed() on info->charger.

Fixes: e3ee0e740c38 ("usb: common: usb-conn-gpio: Register charger")
Cc: stable@vger.kernel.org
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/usb/common/usb-conn-gpio.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/common/usb-conn-gpio.c b/drivers/usb/common/usb-conn-gpio.c
index 6850d45c1..00c9329fa 100644
--- a/drivers/usb/common/usb-conn-gpio.c
+++ b/drivers/usb/common/usb-conn-gpio.c
@@ -118,7 +118,8 @@ static void usb_conn_detect_cable(struct work_struct *work)
 		dev_dbg(info->dev, "vbus regulator is %s\n",
 			str_enabled_disabled(regulator_is_enabled(info->vbus)));
 
-	power_supply_changed(info->charger);
+	if (info->charger)
+		power_supply_changed(info->charger);
 }
 
 static void usb_conn_queue_dwork(struct usb_conn_info *info,
@@ -236,9 +237,11 @@ static int usb_conn_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(info->role_sw),
 				     "failed to get role switch\n");
 
-	ret = usb_conn_psy_register(info);
-	if (ret)
-		goto put_role_sw;
+	if (info->vbus_gpiod) {
+		ret = usb_conn_psy_register(info);
+		if (ret)
+			goto put_role_sw;
+	}
 
 	if (info->id_gpiod) {
 		info->id_irq = gpiod_to_irq(info->id_gpiod);

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261216-b4-usb-conn-gpio-no-vbus-psy-b507ae02ec74

Best regards,
--  
Devon Openheim <devopenm@proton.me>


