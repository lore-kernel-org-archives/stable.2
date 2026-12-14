Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266829;
	b=n4AQRC4hieXO6DJlQYFhtP6or0QR5jbroJba0RKEb7ND96VFKgitX/UCNL9Un6uy3FVY
	 CgYSvRMKktX2tctHCWlqarFBeWacsBUB0pAYz1cwaZzuZPaPJKD3Z9Iim+drS4dZXCVFg
	 rFL5rMd7fBPh8/V18pvdMhE4mYWucrYmCVIh/wEtHt+7BM3OMAttme9pEka4krOdGIRI/
	 Ars+f51A8r1q5pduuHvJiNtw7/xyAtUP+chuQKUfX5nOmN0T5Nh5Ab3wbgXXRGAjDjOBc
	 VP/GiOwanlFVpUFJt3ceWeCa70JWl30UXerLqqsHaubDi/UVj2guu+d7wEQ5k+WwmyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266829;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bd5fxrlR+cDefogx4LkxM1RVLxCNJGT83tnQApMzj5w=;
	b=4n3vVuTQrJQz/jEUntRjVscY6bcECukECvXxoiZo15bgj1KN+7j58fLMsfYq/fV3xxQ+
	 r8GOd5EQtiZ+MVvcpIx6cKqYbtiWD4PJg8pdyoZtjT4sW8dUEQaYBKPDTkqZaEqch4wMe
	 Lf+X1zszaZjeWnwSTzzruzw2cD+GOvvDUqgqk2FmSR6wu58JoBEwrsRr6KPbOSJBp1b88
	 1TmsJNN2Nky0nXkecqdUhWULd1l96VCokAMHnM9EPoMWdR4/8oS5tKIdxZBSTMh8sbEhK
	 UODVaUkwYlUqUNXx4MwcT475JMWBNS9yQOECv2T6h3iwAgSUxDmCMKd2jzMh6A64C0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtJDQSHc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A4B606A33B;
	Mon, 14 Dec 2026 16:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtJDQSHc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797266829;
	b=mDLE0Le7oT198SXORcx+yjQpElEVoSN1kYfoKcvk7jAypoOuE1m+OIXLDYpE1rojXokG
	 odxUV2tf6DPID/vTs8Q1IG4PNR0iqXylXo6wVnILQ131WVqIfoHdZvA+UjuD8Q/TLgYet
	 a52mR37p2CfrRsdCp6iqG2dfWZqt/XSpRKbZzSg7BjtKC31apkkjDj1pvp5xdbz+q3WH6
	 nuAWgen9mh0UlFXaYV27gKBZqUk11w5toWO3CXGh3YNQM4FVudaUQAq7nSx6FuJjAhSE1
	 gWmSjaxpqg6uwEifO5VxSB/FT34tyUhXzHKaX2Cqj4OPiMsfi1kwUQqeLQ5pp0tsWDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266829;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bd5fxrlR+cDefogx4LkxM1RVLxCNJGT83tnQApMzj5w=;
	b=oPVsAjsBiAZF3fXuoi3X3AulayY2iENw0BcZkfrbvtlb6rtCCvNqukFGVZ3rp71ca8UL
	 YURlBwbIW8KNMTbqQJf3HD7HHISPKZaDz/UetSNo6kPd5yLub6Jb4lVYorkp1bSB/I/oy
	 V4Nc4q3u2jXGF9zfRC+o7vEJpC+eqJSbn7vQ/mexNIj5oTZef7oztWY1ZoZJk0wVUcR6/
	 IQr6J2lM0KWCbK3nSqAFayrNtbWDaCYqzAHrJcSHu0zPiGA0r7BXLVqBp+RPZgBi+2/iK
	 cfTpTG/6K0tZwBEK8mRxTpbAhGdfokp+/+7/kDXQfB0iN5lmbowhIUe+p5w00rtWeZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD17F1F01568;
	Mon, 14 Dec 2026 16:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266829;
	bh=bd5fxrlR+cDefogx4LkxM1RVLxCNJGT83tnQApMzj5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XtJDQSHcGqvJmRF3QRVDyCPh7kk5EJc5J+wHgt3QpegAM/yiA4ZzfHF8gcHK8M2CT
	 QxcdP7qE1W9DN6co/FKIcp+UdCHNOJ/kgMyltK9Gah3SAJJ4W+0l3AzWtGzy1ehKPU
	 Caq1ajfmi5qxVtp+EszSoOWPIeNqVTnNVK02G39BAfqa7DgkF7pnQqwn4ec0PLLGJr
	 v0i5wE7CFTW30G0kAK8jTzWIjaVKQzDNnxcdT/2tQ6v6xV5XuW1/+5fjuSMaFaPBOZ
	 LGUwE4/151Xt433XMXnES97GA4MpCYp94vnpvhdeirQYzUBvwwfztxqzChOYXI3KIz
	 6WzsFrKk9PCMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EAFF53C42;
	Mon, 14 Dec 2026 16:47:08 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:07 -0600
Subject: [PATCH v2 1/2] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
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
Message-Id: <20261214-musb-sunxi-unbind-v2-1-a763be8ed68b@gmail.com>
References: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
In-Reply-To: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: regressions@lists.linux.dev, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Maxime Ripard <mripard@kernel.org>, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Rajan Yadav <rajanyadav0307@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797266827; l=3359;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=uN4O6mxA8VsX8VjBquiAGvrEEkO9tyzr9ao2TZSzS10=;
 b=3m7JNarSNxMxON67LXTQHt4nl561trQ80Cv+VG+kN4/XAWeAHucy+uctYCIJbCxSwqer7I5Pm
 rjKRXdLs0tSBhIQsgJxgFtV9QUhGe/pmOv7CLQSXgdk9IwUHJCqhENP
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com
Content-Transfer-Encoding: 7bit

From: Rajan Yadav <rajanyadav0307@gmail.com>

Unbinding musb-sunxi gives a use-after-free (v7.4-rc1, KickPi K5C):

  BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0x2c/0x68
  Freed by task 329: ... usb_phy_generic_unregister+0x10/0x1c
                         sunxi_musb_remove+0x44/0x54
  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000010

remove() unregisters the generic PHY before devres drops the
devm_usb_get_phy() reference, so usb_put_phy() reads freed memory. The
probe error paths do the same. The reference can't be dropped in exit()
instead; see commit 498dbd9aea20 ("usb: musb: sunxi: Fix accessing an
released usb phy").

Let devres unregister the PHY, and add that action before
devm_usb_get_phy(), so the reference is dropped first.

Tested with KASAN on the K5C: 11 unbind/bind cycles, no report. The
probe error paths were not tested.

Fixes: 498dbd9aea20 ("usb: musb: sunxi: Fix accessing an released usb phy")
Cc: stable@vger.kernel.org
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- Rewrote the message and moved the AI note here; the code is unchanged.

I used Claude Code (Anthropic, Opus 5.5) on this patch.
It found the cause, wrote the fix and the tests.
I reviewed the code and ran the tests on my K5C.
---
 drivers/usb/musb/sunxi.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
index a17b1c150626..285bb7d510a7 100644
--- a/drivers/usb/musb/sunxi.c
+++ b/drivers/usb/musb/sunxi.c
@@ -674,6 +674,11 @@ static const struct musb_hdrc_config sunxi_musb_hdrc_config_4eps = {
 	.ram_bits	= SUNXI_MUSB_RAM_BITS,
 };
 
+static void sunxi_musb_unregister_usb_phy(void *usb_phy)
+{
+	usb_phy_generic_unregister(usb_phy);
+}
+
 static int sunxi_musb_probe(struct platform_device *pdev)
 {
 	struct musb_hdrc_platform_data	pdata;
@@ -768,11 +773,21 @@ static int sunxi_musb_probe(struct platform_device *pdev)
 		return PTR_ERR(glue->usb_phy);
 	}
 
+	/*
+	 * Registered before devm_usb_get_phy(), so that devres drops the
+	 * reference to the PHY before the PHY device is unregistered.
+	 */
+	ret = devm_add_action_or_reset(&pdev->dev,
+				       sunxi_musb_unregister_usb_phy,
+				       glue->usb_phy);
+	if (ret)
+		return ret;
+
 	glue->xceiv = devm_usb_get_phy(&pdev->dev, USB_PHY_TYPE_USB2);
 	if (IS_ERR(glue->xceiv)) {
 		ret = PTR_ERR(glue->xceiv);
 		dev_err(&pdev->dev, "Error getting usb-phy %d\n", ret);
-		goto err_unregister_usb_phy;
+		return ret;
 	}
 
 	platform_set_drvdata(pdev, glue);
@@ -792,23 +807,17 @@ static int sunxi_musb_probe(struct platform_device *pdev)
 	if (IS_ERR(glue->musb_pdev)) {
 		ret = PTR_ERR(glue->musb_pdev);
 		dev_err(&pdev->dev, "Error registering musb dev: %d\n", ret);
-		goto err_unregister_usb_phy;
+		return ret;
 	}
 
 	return 0;
-
-err_unregister_usb_phy:
-	usb_phy_generic_unregister(glue->usb_phy);
-	return ret;
 }
 
 static void sunxi_musb_remove(struct platform_device *pdev)
 {
 	struct sunxi_glue *glue = platform_get_drvdata(pdev);
-	struct platform_device *usb_phy = glue->usb_phy;
 
 	platform_device_unregister(glue->musb_pdev);
-	usb_phy_generic_unregister(usb_phy);
 }
 
 static const struct sunxi_musb_cfg sun4i_a10_musb_cfg = {

-- 
2.34.1


