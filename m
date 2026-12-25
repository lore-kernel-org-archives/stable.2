Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212171;
	b=2prQ3NYm6yLwcTUeJ7S8imy7hOIxKtyhdmh2KIMUcDOxsGp7UAAcjV1Pz56Qn+Z7xVwu
	 XLcZwiqKilxZ8sCK92wQh3p2UZ8OcK70VbFB/uBhCMJKhQxVQFjRGRkltqqC+pcqWHtQ/
	 UaBOjhNMOpcs32E9mUMgKBCxEMvxD6zFiZDiQpM7jXZG19iaAAiS5IWHrvtSIob3CV0bx
	 H9cu3dTYXBLwsAFeR1f2X2NwpO/ktn0aqOhWlXSv+rMTtk2LYXAvoPBcj/ETVXoIR/MjY
	 xVfnuJjTmHqrUCBHmteg48igURKo6MGNqk4CKl33KGvdBBzsKBnG/gVNwju+pOWMGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
	b=R/x3O8i9UWTEs2rd8Ix9H7/36Y2dFni3+7HhXbnafr8Hvf5aWok3VBCJayDV/ZQNihnQ
	 23/OivZN/WeSY8xDndQOnPDE1Q+FWb17cgFCn9LxU3YEP0rKxDZWl/hLEhSB0IEhrhL67
	 kEbLqRSnvO3Ku4xoZI7NNrX7geIkuPSCCinjZ4x1rdiYVnqyMi+qq6LH9LTqfQUpkmnPG
	 mCS2ZuSyJpAOSReoKnqRLMOB9jlvWqX/4VVU/Yh0f73RregkKyX4P84jlVTpZF5Xb49Gt
	 Kw8RYrWpHfXwaxm5DiXfeN3/vPWBlXtXYWksQZN6FGq43EejzujzOl/sLUtGY8pWhOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCHGbj7N;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED76606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 15:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCHGbj7N
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d397221d8so10327eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 07:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212170; x=1798816970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=wCHGbj7NHQmGXTrpO1qln/FLkv1QtcmMYiqRbIZLG10TTIXXZ9fwN39dSxOmERyYFH
         qc/qbsN2oL1NI6fXTTJVOtYApqRe/R6/WpElKYkPOj3TysM6ro3RRYg7A2f+P4EnNokh
         /RqI0PSh3aFRpgJ7PgbbR8f8BOTnYaZcCIv+89RBMkt5FWCY+Jcak2CT5a+Q0JSgISK8
         5/klamnrtWnBZ+tths9Mhx+YkwLq+LEoDTbNkjaPwqe5qJoDYGCAv5rHoZnG7RjQSejt
         r1YebXb9xp1QCX2mVtvYTNUHRY8ikrNnb/Ha5p/a0Wx07KIF3897mTgXCytIbQ3zDsbS
         JDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212170; x=1798816970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=xzguyFooqnIvXmAO+SY0caE2m8/F9oAlCaFE4rduXEnDaSql5WyWN8ZwdI3+07+Cff
         Fa2JDvCg6n66VMUtkC5iwbx+6U5Dgb7WgVC7lbOcTaewt6EC7jQ7x1YmzN35TaearzSt
         8Vvec2Yer4Rvq1JBvJ6xTH/jb6mJJMizzDgv7aPjqPvKQpKdgDl4hyj2BuNSyFWT/fQM
         0xXG+9UQ7zCBDRJv/7xuB4lPipmRnC0JWG11en+lpxBuWD9AUrW7IZRPYttIXUC/v56S
         4iQg9TgFsn8Fm4T1Fm79De2cvULYy0SZlheJ0BmBxAXap4mTaw9X+W/UH3eHNiOzijcV
         1FQQ==
X-Forwarded-Encrypted: i=1; AL+hErHBcLSSDdo4H0kbNsLcHCwBFi8VNLr0ixD3Y0nfn0LH+yWaQmVkklZt6ziC/myt+cO8riJyLUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uELFlATuEDbgMMEE6nD4UBlRU6m9fKm+yYjOiWrZ0LU2QqkMcZl
	GrQBmLwqP7TowbPTj661t8RtCLnARzZ062I0KdQ/BPqo0wJozjAE4xh1
X-Gm-Gg: AZFdTZfqdtVbIbJWzzT520FAGo1UWHL7RxA2qiDbxlkS4y3anvFu68j8OkGhmOeeODW
	OoyYNSgBIOPCv/TyBgBj547DmHhrW4t9RoKTjiMalQF18NdaFJstYxopCy8VpQEDj/6+9DSTZon
	oHP7hz2bTvFPRagqGYtOH/6G+TCy9YyjjZAoA4XD6lGWZc3OUc1XKFfcL/cxsomjh1zPbFgFhH7
	mzT0xRRtmg/kqAIYUba6XFeGamqg633Y7YFYsRCZUVYlHv10Uz/ULgL/aa/7v32KuasARtFJ5X6
	CCFOuve+Iol8nykSLdo6tXy4v53nof2e1hkr3IApNChpH5szwkiGoWQ8j3zfhmP/E1DMmD889+t
	xrwRa3g3fUp6okJkY+QEKOem3NUvsZ8tVnVc7v+Dup8sxQ1+jYauvvTIqoYuSHie8VS2jsFf7XA
	OYwcVITsR0hrrYfiLRBndMP+/KBivKEMZARpMy9OrBwypU55Jn8LPDeEqekQXOhcz4xgk8nmcTF
	oLdEbniB1/CP3uGK9k3rio+0Oa6Y8ukz1VuUirJkUkCg4FI+uUqmYgEapUOfo0R4XAQaTvkGUO4
	rrUIdf1krH0VR9xAmlvjeKiynhJqoLQj4EI+DtsPA6MvqkqSucUaOn8BGnaXqZ2wHAibHccfkx9
	i
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr15361432eec.6.1798212170090;
        Fri, 25 Dec 2026 07:22:50 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm1057923eec.18.2026.12.25.07.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:49 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bigfoot@classfun.cn,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Coia Prant <coiaprant@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode
Date: Fri, 25 Dec 2026 23:21:11 +0800
Message-ID: <20261225152110.4089097-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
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

When the Ariaboard Photonicat runs on battery, the USB port has no power
output and attached devices are not detected. With the external supply
connected, the same port works fine.

Per the schematic, the USB load switch (U12, enabled by USB_HOST_PWREN_H)
is powered from the 5V_OUT rail. When running from battery, 5V_OUT is
provided by the VBAT boost converter (U16), which is enabled by BOOST_EN
(GPIO4_D2). However, the boost converter is currently not modelled, so it
is never enabled and the USB power path remains unpowered in battery
mode.

Model the boost converter as a fixed regulator supplied by VBAT, and make
the USB power switch depend on it through its vin-supply. When external
5V is present, the hardware automatically supplies the USB power path via
the diode-OR circuit, so no additional software modelling is required.

This restores USB host functionality when the board runs on battery,
matching the vendor firmware behaviour.

Link: https://github.com/immortalwrt/immortalwrt/issues/1534
Link: https://github.com/photonicat/photonicat-hardware/blob/main/Photonicat_rk3568_sch_20221116.pdf (Page 15,18)
Fixes: ba124e06ce7b ("arm64: dts: rockchip: add dts for Ariaboard Photonicat RK3568")
Cc: stable@vger.kernel.org
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
Changed since previous:
- Drop 5V_OUT.

Link: https://lore.kernel.org/all/20261102174450.3000397-1-coiaprant@gmail.com/

 .../boot/dts/rockchip/rk3568-photonicat.dts   | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
index 0de422d67342..ce680428bf88 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
@@ -59,6 +59,27 @@ hdmi_con_in: endpoint {
 		};
 	};
 
+	regulator_5v_boost: regulator-5v-boost {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio4 RK_PD2 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&boost_en>;
+		regulator-name = "5v_boost";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vbat>;
+	};
+
+	vbat: regulator-vbat {
+		compatible = "regulator-fixed";
+		regulator-name = "vbat";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vcc_1v8: regulator-vcc-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_1v8";
@@ -148,7 +169,7 @@ vcc5v0_usb30_otg0: regulator-vcc5v0-usb30-otg0 {
 		regulator-name = "vcc5v0_usb30_otg0";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
-		vin-supply = <&vccin_5v>;
+		vin-supply = <&regulator_5v_boost>;
 	};
 
 	vccin_5v: regulator-vccin-5v {
@@ -447,6 +468,12 @@ pcie_pwren_h: pcie-pwren-h {
 		};
 	};
 
+	power {
+		boost_en: boost-en {
+			rockchip,pins = <4 RK_PD2 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	sdmmc0 {
 		sdmmc0_pwren: sdmmc0-pwren {
 			rockchip,pins = <0 RK_PB6 RK_FUNC_GPIO &pcfg_pull_none>;
-- 
2.47.3

