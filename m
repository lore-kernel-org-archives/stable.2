Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970134;
	b=Vs4eam30BjhqCvMY/F6mHIH+R3h1mg2I8ructHrSwUh7lIbnPh2t3FEZsxvO/CkyK5Jn
	 VHQ3Vf77fJBuFEUcFWEX2Q9vSYARsfDBqWHujW4yNXee2TGYDzK+Ky3156MH88ALjGR6n
	 JpoIgYDcT7fxKlbi0F12mK/VNz7KPuHXvh3H1wyn8rRJNrZ7+rSBypLIdEDcch402YL3T
	 VGu0zF0pdmeHJLqapBiuKsn+qiRP7i9q1TZXv91wil9oNo2X9PbRV5CxXIgGeTDseOuNQ
	 +IDj6nsoM7uqz6KUWORcJyRc1u0P4OypcQyh1gPhZTyugoRnaaXSNduwJ60tDEfpKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
	b=cGpYvY0FjKw/ExTGGNNV1+6jHUQeBrH/2ILEEajK++my6wAs3U6af0NvXd3X4FXuvXrY
	 uIAusjYb+3VH+nIysm+TrInC7M6jtl3mBBU/cbB9DGX/oKW04UR/103RskXwGrxzoUUZY
	 dNpA9sqAyUGy03oS6Wj38x5qRepmR4avdo13adf2bFPKT20qH8ITuvq7cB+Eqh2WtUY/f
	 HwondQym9aZdSoZBW/+ntTxzuWJ1Se3BHSnH/HIvTXqEcB9a0gLltTtBXxgDU4Sfs9kZj
	 +ky7OP53CM7lHvdH8Muh/JpRF0U6qpuvDLQp0e284/OM3u5RBQobsOQ8kGYAYKd8Dqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFujgY1T;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAC5606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAC5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFujgY1T
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56c8410f28so248929266b.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970133; x=1798574933; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=AFujgY1TaXyySedUC/eTbusBiBpt4/Nsm/mOZoXR/eUKkcCMzvyP3g1tvMsKEZ6G3Y
         xYWDGtJ664tBzWO57gxxRfJY0NpkX6L6HZnJ7hThZvmHMjaUvWMMGXpbcWj39ygzHf0V
         wsG0f3knhwHoExg64O0SeJAN02KrEFg2no2EzXidg1indPct24XuKXgseasMNy8IqM/J
         MXNDrQvne62/Q3xsLzkFsZMrxzld8P05iSYKjl16qNFLBiklfzNoLOBMNG7AJHDTYmfj
         i6dRsJ/ALlD2Lyd1pdzkGTV1ubmHdKLQhU9pNZSkgjdmLuYQpp7mjwX+iG/+TZlqDNfd
         XPLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970133; x=1798574933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=q154sTR82y7YO1VpqyFGZe6ggAUOMYZQJFO0hucOWzMvDa88XfbTswey3ctHuyTYBZ
         0OV2K9rNdtqMPJewWE5yusH05iwudNPpPkY4nG56/ecUmWFJoXFrNBfpr6RRy7/EUaJq
         c4/H/hDnaJTZup3FIiVfsuyTfVy7lbFuNsqKErzmxSbHISmUQ/OiD/QSGaakEbpM16ac
         BnJUJAuPGyvBpQfbrd80CPVrOMK93S0U8hOt+1InaO/8FL2Cq4GQIcUxhTr1xSI6UMCD
         a6wUj+mUSx/yfwX1Az1lcDG+eyLkUksptO+O49eUHl5yAq7HfkwQFda6moKPpGPLJio9
         TFwA==
X-Forwarded-Encrypted: i=1; AL+hErG6Yy9p6BiMR9NF3rjUXBy4AgXMbroE6a1P482gjEStxb0n82AGL+qcDIk4pLTORDMqkqAcE1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD4ZQG/Iyj7+7qpz+JA9WJB4csmrXMI9j+0d4OjcPdk5Ibof87
	3gCAi/SPo/0s4aBJTdkitUB1BrGxSmejDXmspi1ZaNb1RHbgqR0l6JCtQZfcIzBVdgU=
X-Gm-Gg: AZFdTZf9VRkBaMvryqdIJ+KD7jlAHHfz2e4kBhcpdnzM6xLDEM+HO4U+EfpOtvZcjx1
	s2yYtF+/zNSK5rZ5280wK+3TAS7rfT0EdOaWlRKu4fpmsehSZ8ds1zzE0uzju9vQy6oILehQ3yy
	He3IbIZqR0B0rcuw1dtYZ8LxzT5IV2ny8edV0KkQGGtgWKl5lFLxnPhD7OytfYJqXxdiKd09/FD
	EO7MwQuZ4cs2ke6z62Ubka4cdKubKEGFoJ9qyuPxriZ/52Rnp85AUxlFd2T6LX995b8NUmS6qlL
	xdZNZVEWuWRj4EDM9MLPW3WKP8Hern+cd33mptPfx/8HgJEUmajdrQ2buf08YAoDKfpmD/iQzPy
	izAOC10OigKvXGSmUr1stovOUxGV0J7sF3cN3OiaQRjFK3wLCIzoznXw6TmoCGfoxl4dcmZ4Wto
	ycrgwlmwUICk+yQoZ3yYGUbCbjDB+XHOdRCoHoLt81krMOkmhMZy7KQGX6QwNWMXNum+CHx/qEr
	kALJJbRzOAUDRauIgQL37uEYL2/78mNgUuduV+rSnxTujo1c/GQ+j7xI3Y1YCH+SG7PBlPS4YjM
	JYFMbr0WpXxbTwOEzXfOPCKg9/g+yVvHZOTipkkeWcpOyYAgTD1vGohQ5T8ERDCsYoOiquG00Pv
	xF/96Qns8rdsNd0BQvOw0HCzDFAYe7zOoSfN0zq0=
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c59ea7f83cbmr241995066b.11.1797970132767;
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:46 +0000
Subject: [PATCH 4/4] phy: phy-google-usb: fix premature runtime suspend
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
Message-Id: <20261222-lga-usbphy-rpm-v1-4-e94f1ea817d5@linaro.org>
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

gphy->dev can runtime-suspend while the USB2 or USB3 PHY is still
initialized, causing google_usb_set_orientation() to drop SYS_VBUSVALID
and TCA updates and leaving gphy->dev marked RPM_SUSPENDED while its
clocks and resets remain active.

This is because both PHYs enable clocks, deassert resets, and program
hardware in .init() until .exit(), while the driver relies solely on
external runtime PM references. phy-core holds a runtime PM reference
only across phy_power_on()..phy_power_off(), dropping it right after
phy_init() and before phy_exit(). Without a fw_devlink=rpm supplier
link holding the parent active, gphy->dev can therefore suspend between
phy_init() and phy_power_on() (during dwc3_core_soft_reset()), between
phy_power_off() and phy_exit(), or whenever a consumer suspends while
keeping the PHYs initialized without holding them powered on.

Acquire a runtime PM reference on gphy->dev in google_usb2_phy_init()
and google_usb3_phy_init() outside phy_mutex, and release it via
pm_runtime_put() in google_usb2_phy_exit() and google_usb3_phy_exit().

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index c28d6f080840..b1c4af309f9b 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -138,6 +138,8 @@ static inline void google_usb_phy_rst_disable(struct google_usb_phy_instance *in
 DEFINE_FREE(inst_rst_disable, struct google_usb_phy_instance *,
 	    if (_T) google_usb_phy_rst_disable(_T))
 
+DEFINE_FREE(google_usb_phy_rpm_put, struct device *, if (_T) pm_runtime_put(_T))
+
 /*
  * combo_phy_state
  *	COMBO_PHY_IDLE: The ComboPHY has been torn down and USB3 has not completed
@@ -291,6 +293,11 @@ static int google_usb2_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb2 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	regmap_read(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, &reg);
@@ -320,6 +327,7 @@ static int google_usb2_phy_init(struct phy *_phy)
 	regmap_write(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, reg);
 
 	retain_and_null_ptr(clk_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -341,6 +349,8 @@ static int google_usb2_phy_exit(struct phy *_phy)
 	reset_control_bulk_assert(inst->num_rsts, inst->rsts);
 	clk_bulk_disable_unprepare(inst->num_clks, inst->clks);
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 
@@ -359,10 +369,17 @@ static int google_usb3_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb3 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	if (gphy->phy_state != COMBO_PHY_IDLE) {
 		dev_warn(gphy->dev, "usb3 phy init called when combo phy state is not idle\n");
+		/* Keep the runtime PM reference for the matching .exit(). */
+		retain_and_null_ptr(rpm_dev);
 		return 0;
 	}
 
@@ -415,6 +432,7 @@ static int google_usb3_phy_init(struct phy *_phy)
 	retain_and_null_ptr(rst_dev);
 	retain_and_null_ptr(clk_dev);
 	retain_and_null_ptr(pmgt_ref_clk_req_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -434,6 +452,8 @@ static int google_usb3_phy_exit(struct phy *_phy)
 
 	gphy->phy_state = COMBO_PHY_IDLE;
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

