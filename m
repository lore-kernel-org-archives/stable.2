Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970133;
	b=Zag1U+8ZxwR5ix4xOxK2eC6O/1tj62XWFmbujCiAC1ap8YvNWwKl3y/vrii6ECUHGtt1
	 6/UjvfYRoVUmTLopUlR2ctapt/qsweNJ24/hCj5/1FctM558MomzD/4PvISLH6NWZt2iE
	 wkWfUEFlPxZCGLouDvGIn9hpKURIoVklO2NquKC00AmVjVDMFmtdL1pgINGt4pbW4Xcp7
	 60wVAf1aDx/TVdIUQojvbarbHKy0Dmk3+JsOODKj1s251dm56FfZ2daTyxG5/IqmcAUxO
	 h/5i+YUYr7tnWMk+plD3HT+yMdxyfyDVsju+ZtjTrWXn5M6n+vPb3C8jlruf/Hz2KNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
	b=e+ZMaVZ2D5YARjOY/DdB8VA5Wvy29lptrCWy0NP53Tjkfohva4O6gXTfc17L17g00YYE
	 w8P5KAvcq7F584wkQdopdFs70aCSVOOboalRAxBtXyfsVoH4Vxhid0An1jCbW25EI2T3n
	 scITACwK1UAJbd7hNXO4wY8W4LBSsxAKbICBoUs0CxPpF6JfwjPlSlOGb/Wdhj9OEYK5l
	 GHiN+OQ5lU97y5PJbLbhDmEs+xb6G+VwgI/1Repi7VlCtxmdYXqQO7Lrcg/lYsBlbFNI6
	 IWP7qOuAEARjj+lvVy3IuOL8ZfFG2PJav2ek7hMmVKsUsPP3YJDaCe3t88vjqjG5KKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="b6x/DusV";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27227606A339
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27227606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b6x/DusV
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c567aacc198so199550666b.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970131; x=1798574931; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=b6x/DusVntA87yVLGNL6j9diHmEoDQ/5Hr9+uwxR24ucLtr7M5U81Nk0i8l3GK2wdG
         +NFzNEyQlQzZnXSAUoItPr9mMdsOwAXfP5oX+30PKmSkgfbHdy2CftPpIF+Df4wck36B
         dP9glYKMqkCnxEr94g3Jg9/8NXQ3z+VZq/EhA7lk5jCKy6GgIPcF4+soR5TkJ5avKnoM
         8mkpgdRfAedYJIXI2/WhlG2WictMA6g11JutTGQ1Er6GxR02Aa9MTCDu+iAvPAfc8dBG
         4WWoB+sS0XuZAbWI1or30WmJC7VegdktuLpcXHYlwOWI2TwqhydyUs8JWb5pdVOc+Pws
         lHaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970131; x=1798574931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=LcmzFqjZISZWwBNzZbVaPnDpZtDcmo1lGC25ME09IDu75JgjGf/7r0e0A2uLcPhoDp
         wlWmnuixur0p0qN7Lf2yx+K21tQZH2DrQRFrFLzQl/DmjXriWHJJhlKKG9GbPV7xU3wY
         rzIfL0kbZvnPydeEQ6E9JQfxIrpopc4g2MuU28nyAgmsL6G8a7WfZ339F20LZKa9Ikii
         W9TqDCd/ljSmSUEEKsSMxdyzqlKpKXrATfX4CdEhBUumYYEiMudZrN/MopsUed42gxnF
         6N/VSYiVx7wp7vezOElViv2pXXJciayws2sfDtYZT6JCIiZIzTAAcwWE/J5YdKwdjM3m
         1wvQ==
X-Forwarded-Encrypted: i=1; AL+hErH7SpaIXRKYoWs0x41ezpBKtfVTfHOAE9rSXOve/zvYQykAhBN7i9zcgjqf39PS0HnsK0+pi4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiUmhLVKMsgQd0kWpcAG1k2Z3FsJ+Env8lpvDUvTD0Ay+/QPH9
	thwOR7+GeFtlkPeo6pOSY7Hqiqajg3B4Yfz+QRAupuSfIpBaNFx0WHXvtB5d8swFqe4=
X-Gm-Gg: AZFdTZduHumBA27CkX7FDpzqkcZLpKSoY+ewhWXor1ubgqdazMn/q1Qi0kU06LHSotA
	/CcZUexDTB0elPOvrNSUf/1anVfjUnzATSq4HPJ8t2ZuZNi9HlVr6ydSI01kUOq8qDYEogdTpby
	aIT9lck5bqycQvDgeYbYhElWeku5yOr2Z47ykkNMyfRy1UBmDo/uxAqkzb29s0+1oLe9HKZLLP7
	fuWxcp30rXu4j2ee7F8H46zlDlb5HaC675hXM2h20KQ7z+XuOpxDOU3WdAOjMqbvG/SHf2eESH6
	/ELVii6CjC6lN2MtdrNpxgVTV2aGNPoK6WPo51yUuvwyrovHiMKIyupZEvcjm0g3ljMVJkDN/hY
	XkJb7E2pDQVuYKtQXS9mTUE68Y8KdB1eBga+1UyOL0/nfAYCf83Px3Ei7qQIn7k+8o19KPAKqKI
	8N/EQ1S7MDjr6Xl4bwd59bN3QbANnRJXoUXQoGSHBMupzt+wGpaGJo4Cye+wZTUjmeZGDDyNXNm
	SMLB625w8dFHaNBQ4lt34ltobZKzGuGTUOeqe5TacqgF9LpmuNJIoYC7rrvcZPjGgRNSyQwGkga
	KTpu5Qr1fcmXnFH2HQXUs7f6F8ABIaWVQf9axCLLcskRjdzJxHOAYn3HvpjeaxPyrB6EfmXImT0
	Dzg/d2eKYeq62b+36Dksh2SXxwW7DdJe7UjWisPs=
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id a640c23a62f3a-c59ea825042mr219394666b.39.1797970131595;
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:45 +0000
Subject: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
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
Message-Id: <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

The USB2 and USB3 PHYs never participate in PHY-core runtime PM.
Without fw_devlink=rpm adding a supplier link from the consumer,
gphy->dev stays RPM_SUSPENDED while USB is in use, causing
google_usb_set_orientation() to drop orientation updates.

This is because google_usb_phy_probe() calls devm_pm_runtime_enable()
after devm_phy_create() and devm_of_phy_provider_register(), while
phy_create() enables runtime PM on child PHYs only when it is already
enabled on the parent. This ordering also leaves gphy->dev marked
RPM_SUSPENDED despite platform_probe() powering on its PM domain, lets
consumers call phy_init() before runtime PM is enabled, and causes
devres to disable parent runtime PM before destroying the child PHYs on
unbind.

Parse clocks and resets first so they are available before creating the
PHYs and are released only after devres destroys the child PHYs. Then
hold a usage reference with guard(pm_runtime_noresume)(dev) and mark the
device active and enable runtime PM with
devm_pm_runtime_set_active_enabled() before creating the child PHYs;
the driver core triggers the post-probe idle via pm_request_idle().

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 102382a9bd13..c28d6f080840 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -587,6 +587,19 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (!gphy->insts)
 		return -ENOMEM;
 
+	ret = google_usb_phy_parse_clocks(gphy);
+	if (ret)
+		return ret;
+
+	ret = google_usb_phy_parse_resets(gphy);
+	if (ret)
+		return ret;
+
+	guard(pm_runtime_noresume)(dev);
+	ret = devm_pm_runtime_set_active_enabled(dev);
+	if (ret)
+		return ret;
+
 	gphy->insts[GOOGLE_USB2_PHY].phy = devm_phy_create(dev, NULL, &google_usb2_phy_ops);
 	gphy->insts[GOOGLE_USB2_PHY].index = GOOGLE_USB2_PHY;
 	gphy->insts[GOOGLE_USB2_PHY].parent = gphy;
@@ -603,14 +616,6 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 				     "failed to create usb3 phy instance\n");
 	phy_set_drvdata(gphy->insts[GOOGLE_USB3_PHY].phy, &gphy->insts[GOOGLE_USB3_PHY]);
 
-	ret = google_usb_phy_parse_clocks(gphy);
-	if (ret)
-		return ret;
-
-	ret = google_usb_phy_parse_resets(gphy);
-	if (ret)
-		return ret;
-
 	sw_desc.fwnode = dev_fwnode(dev);
 	sw_desc.drvdata = gphy;
 	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
@@ -630,10 +635,6 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(phy_provider),
 				     "failed to register phy provider\n");
 
-	ret = devm_pm_runtime_enable(dev);
-	if (ret)
-		return ret;
-
 	return 0;
 }
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

