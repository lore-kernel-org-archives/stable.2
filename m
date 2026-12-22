Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970132;
	b=xMzlaybFMebYoHbLbLCSonGv7cZTonRJnKYVuhLT1SMTP6Pg3TjcrrAgKNtUqWjXCWlS
	 d33UsrIe+/k+y1cxitCJjEJ7qfSChwjLH/zmHIN/YbL1rpkR9SQgIp1LzfIzfkJV1XdxQ
	 r/RdGM+Picz4O4dFkeuQjwbLH3gM3gknpuvtZSeDQc7zMAIKD6cTa2zSwuSm79A1CYnkL
	 bQTbdZQ6EN/LHWZRtV+S3gWdtuwtHQh2AadDPFAsu1jI1MdJMzxVmp62E603YazX1zl4b
	 FGqDs0HK9bfab2Ike1bvljKQJhBKPr0+R79swVIVfTwakKtqQ4pMRMTeh1MV3hgSpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
	b=Rq2yuRE+1zO4tLlLYPaN8o4unMnVj9EULwZ6Qlf6dj3wirWOhJZlRYkiRwNMKkyHZPVZ
	 lHoTFghaHC7yapMv9eXZobb4oxrZNG+IUZJ9rGYqAT1m8YiK8FzLUmU+EO0EmU+R7QFh/
	 OlsG7h8KANELI5IjwKwh0VfY2Q3zcygN/vRzQMD3K0VqLkG/G2Qa4fOak6d33SEhbKuZY
	 TspXFtfEt3yOd7G8JxZ4Dci8nRYAiCuklF9sQK8IXRUH65FF9KzykGIXi1G9O6pGck/K4
	 7EEO+l1LqskzmbBXYPsd97AQruX9DiLLR6rh1hI0qx6YQm729p/P7t0Bah89i8iwFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="w5/w1vZb";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115B1606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115B1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w5/w1vZb
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5588e01920so246967866b.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970130; x=1798574930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=w5/w1vZbd3nMlfrkBUm7hh3Lew3m2LBlBezRX9N9iIzXeGcaIB7PnviPr+xErzNE80
         SJK8F13+Qh3oY7yo4QbJ5rk/iiol+xq1Dtu9u3uLlZlKFd1Ns3HCJBzgCHAFwjSS9yxU
         SjHFW/j0UVzFuni3G5R/4Cnj8Tbqni0daXxC6dz7MGj5RnpRh2TIGfPEow4BcSQM694Q
         /8L82OjMBZLtGcEcBJYWBCINzNv6w3f8r0lEdKotTnVdBt4Weav9Fw+HaBmnGOsJLhij
         iAP+5M6A0fZmYcJ/KMFdD2D4bCkw2+uiIV4CFcaW791WcTznazjHXRtXblA2qp+BHR2h
         +ayQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970130; x=1798574930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=lTOWgxFBIw1+xuAQOPRQBpFkwQrF7eX2XliVs+mFu3yHLNVrnO9jNollLipfpqi7B4
         9YiGFvEAMdlACodU6B/RUCbZMmu5T0uzPZiIfPl+UE5oZwZdqdce6l8x14aU1I+5ZufA
         7CvNTkfPWBbNc1+FF+ZjGuKZVOJ1tja7F1WKqCS5sO6EcSuO1OASglkgF2iphQD7ldv8
         N7QoAxOpVBbqls0c9HDpEm7IHDsKJtCPKxfk5l3UYE1/XKWHNSJ3vfO8vG0ALz684Wmo
         5NP1vD2OpDB4vZsBlc1i35LaMX0BFeaUzE0ezqH/id1WBDb5NHPxdR72GrVExrdUvjkP
         GUqQ==
X-Forwarded-Encrypted: i=1; AL+hErFuU0tJGhuoIso19APAXzbkIscdxNtsgB31XnqE3F5dEwRWX/Q7heLKioISTUpcNJPi8tF6Xt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFONdKXZtCPtQqBIPa/Mkx3O5CzLvmwwOk+IcHpbyftgYboFYYF
	Ms/jqDo/7ID6fEobkIYQcwZJy5sBmhiOIoGJgSCwCGAYOd8mtkw3PsOGirMDJq85AaI=
X-Gm-Gg: AZFdTZcEj61Xg5+E8GdY9OjOvhHPEHCBa0PdLxzVPvwWOxM/VZZPS4jnCxo+2vrmKMO
	CveDazkJbZIbz1WO0qaF8HQ0+oHBOvGkbS9wgMfwA7VodzCbiAym7H4karBjsdGgOM1Q0hBlwsS
	EyfmtyinT80pQRZy4FTwp88yC+NXROmviwbfebMdqoUlFtJnnDSFzFmH361qYYajmeYn9Jcgzh6
	0+6eJMX8LK0OBh1ysWBEFhMh0P2xc0VV3puyLEXZd+/VPCHX2ke7U6qszvQZXGGjBbSgOLTX/FH
	tq+skt8KrTfkyc/MmCHbJqGhUgtyn1iysApA+dR8cUSHlo37dZcWDczj/atcrKYcAi4ZFCsLXFE
	JAQ5fXstMfoVwA0yhZDm28IdtYhbDbG2uLvTHlD7Gz3q9dgx3GyeUohtWTB2EgS8K+Jd4milxeS
	gATshb2Z1mz3R9PJo1ZatvFvvRnZQ0jvj4LfbdKFOO76XbGLn0OnPl2ti4bQSSyYbwEDXoCKblR
	6qvt/yKTmHSdosk+yJHUROzUVcimrT2PUbnyz85ukeN4DkIl13801BJIWyCoyG4kW9mkNRHP4FU
	ksQzJ51aMlFRjHfDTPS/fNdaS/gelqZRfvCAztzyPiv23RnzqiRxyhxGiDbCsrHMTqH+psBIN5E
	QZTeW2IYEnMz+ezjQEOqo3yt3S9u0GvFD8EjjDF0=
X-Received: by 2002:a17:906:a49d:b0:c59:e7dd:ab08 with SMTP id a640c23a62f3a-c59e7ddabc3mr234052466b.3.1797970130398;
        Tue, 22 Dec 2026 12:08:50 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:44 +0000
Subject: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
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
Message-Id: <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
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

A failed google_usb_phy_probe() can leave concurrently probing PHY
consumers holding handles to freed gphy and gphy->insts memory, leading
to a use-after-free.

This is because google_usb_phy_probe() publishes the OF PHY provider
via devm_of_phy_provider_register() before calling
typec_switch_register(), which can fail. Without fw_devlink
serialization (e.g. fw_devlink=off or fw_devlink=permissive), a
consumer can acquire a struct phy handle in that window, and neither
of_phy_provider_unregister() nor phy_destroy() waits for existing
consumers to release their handles during devres rollback.

Register the Type-C orientation switch with a devm release action before
devm_of_phy_provider_register(), allowing google_usb_phy_remove() and
the sw pointer in struct google_usb_phy to be removed.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index b820b1e34ad9..102382a9bd13 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -165,7 +165,6 @@ struct google_usb_phy {
 	 * concurrent access to phy_state.
 	 */
 	struct mutex phy_mutex;
-	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
 	enum combo_phy_state phy_state;
 };
@@ -535,11 +534,17 @@ static int google_usb_phy_parse_resets(struct google_usb_phy *gphy)
 	return 0;
 }
 
+static void google_usb_phy_typec_switch_unregister(void *data)
+{
+	typec_switch_unregister(data);
+}
+
 static int google_usb_phy_probe(struct platform_device *pdev)
 {
 	struct typec_switch_desc sw_desc = { };
 	struct phy_provider *phy_provider;
 	struct device *dev = &pdev->dev;
+	struct typec_switch_dev *sw;
 	struct google_usb_phy *gphy;
 	u32 args[1];
 	int ret;
@@ -606,6 +611,20 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	sw_desc.fwnode = dev_fwnode(dev);
+	sw_desc.drvdata = gphy;
+	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
+	sw_desc.set = google_usb_set_orientation;
+
+	sw = typec_switch_register(dev, &sw_desc);
+	if (IS_ERR(sw))
+		return dev_err_probe(dev, PTR_ERR(sw),
+				     "failed to register typec switch\n");
+
+	ret = devm_add_action_or_reset(dev, google_usb_phy_typec_switch_unregister, sw);
+	if (ret)
+		return ret;
+
 	phy_provider = devm_of_phy_provider_register(dev, google_usb_phy_xlate);
 	if (IS_ERR(phy_provider))
 		return dev_err_probe(dev, PTR_ERR(phy_provider),
@@ -615,26 +634,9 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	sw_desc.fwnode = dev_fwnode(dev);
-	sw_desc.drvdata = gphy;
-	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
-	sw_desc.set = google_usb_set_orientation;
-
-	gphy->sw = typec_switch_register(dev, &sw_desc);
-	if (IS_ERR(gphy->sw))
-		return dev_err_probe(dev, PTR_ERR(gphy->sw),
-				     "failed to register typec switch\n");
-
 	return 0;
 }
 
-static void google_usb_phy_remove(struct platform_device *pdev)
-{
-	struct google_usb_phy *gphy = dev_get_drvdata(&pdev->dev);
-
-	typec_switch_unregister(gphy->sw);
-}
-
 static const struct of_device_id google_usb_phy_of_match[] = {
 	{
 		.compatible = "google,lga-usb-phy",
@@ -645,7 +647,6 @@ MODULE_DEVICE_TABLE(of, google_usb_phy_of_match);
 
 static struct platform_driver google_usb_phy = {
 	.probe	= google_usb_phy_probe,
-	.remove = google_usb_phy_remove,
 	.driver = {
 		.name		= "google-usb-phy",
 		.of_match_table	= google_usb_phy_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

