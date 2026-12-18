Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579163;
	b=NjRGBr4R/5M/Gx/rpuE5AH4/9ouVnwDgbucoDNNemQiPdus1QrZkvc4pRdXZcAN53rOZ
	 z3W/6zHexMYO7DOUsPMmtI+9DCEiDZxFRmPR8wy+1d9js7Jn4w0UXtKhmHBKxDHUm1VHQ
	 Lp4oQMbzRNj1bxQqE3gG3nH64gfMS0cZMrMuemMLpHC4Pt+aPONHgg3yEeQrOVPTxMGdT
	 5SnL8F8YCkUNp9+mNc/QngpnvkQw/ScYDlts8ATjrFa5g6l20BN8SCeLz7YX9+7+lL2LV
	 qPgub5HZwGYLxc8dGRLiWnDW5b0O25nrgZJ6IadJuyrwpfZ9a/xWoVfOL2wG2zxjR4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579163;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5RlbSAPpBd69JxxJjw9WaL44y779cUagewW5FnKsSyg=;
	b=OG4rLoPhb4sgL1BKSBMgonwemfxBSdrcGDUb1E+dORvPVHK4h7hAUO7rkhUclIvZG4WW
	 aeyIrTp8NM2MkyOUXRoLL3akfPFxaUdjzMHKvNCHrW5SJA9vYWJV/dWp2uOnxILUYC/5P
	 2xb20Z8fLGCGzz9/5CWyfm4FnnOtTMSbOV4qiA1ArI5JGCcmebHcGRRIrB/PHhe2iNHFB
	 Qre57qGquw8HQrNHoWTx+vKDmeDv0cakBg+6Rsv1r7x8ZmNoV/gJI8OlXYVoKEx21tE7j
	 AZqoNivku2RFqIx7WRczcwq16BRgPHpSBUAoWdJUF808VvmDtwvHC86o3XoKg2zNwlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwGWceJx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CF6606A32D;
	Fri, 18 Dec 2026 07:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwGWceJx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797579162;
	b=rGGEp+mx6NloLUagNc1sj83q/oMlGLQNhBmxGovJ5BQkPXFD4nVQYQXHslXehS3jUEnk
	 HK9G/A6/L1W0JzCJuP75X5Ld4xUyDYLRnG0+ZG8pozhvKHfJKhxKS4dT4D1Y1q3XzNWke
	 QF6eZgzxhBlBBSayKunIFVGYcUHqPO1ogBBgHR/A6hpV7bKwXSXkVE4XEAk3w5DaDrG0x
	 Kn5yg0dZQJ9pH/x8jRwhWkUDHCMixI6ClImyeH70Uru0vHBRXcI7DBOrVmsEYsDK6E4Pe
	 O/vRT1X/hI8n+1drbk8DiFFP7DAt/ZXc0hlKGhwrn1ML0aa6MgXHBA5YWOlg4tYde7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797579162;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5RlbSAPpBd69JxxJjw9WaL44y779cUagewW5FnKsSyg=;
	b=h6zwEwMuEbIBQgLz9pDTOZThsywuZ6agXEIlxBWuhRdqUCP0F1J1xB4tlur2ooUHue/Y
	 /+QRxJ9HcIt7sxwlDW/Co3LGMQjBHv42RjG4wmdCN0N/b6DoPZ5VZ08TdORLo/zer/OBF
	 HcG7Xxx3WMJozWG8EAZdYG4uUoW/ZPk+4qDFsJasVik1EJVGtKU2WSf1gO4+cA38IwRBp
	 6yI2/4sF98rRzqWPkvVTbLvd/53oiEp+I9+FThns9PResGuXaFl8esMdt+oVy1ksnO23K
	 ivUYfEJFjcNn6O55wciaFuAh9ys05yNeyn7NhhVLrwO4lHLOjhllu5/Rixj0oqDDaVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C57F1F000D9;
	Fri, 18 Dec 2026 07:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579162;
	bh=5RlbSAPpBd69JxxJjw9WaL44y779cUagewW5FnKsSyg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OwGWceJxlJe/y/qf1t0SwiozgGt30ZUwbHR6mE8JXoGlYlctouv4vJe1wLZ23kUOp
	 VlZuB4N/QTRl2ekGLGqCmlLM53/hISsvkMerkN6x2xTAmV+wvhdColcsAbwj4Ru8Iu
	 T1IxKxBuOvt7JNkQi6fMBaYATGhWqxMP0DkicU1VrzVRy1GznJoY/bYVUgu8aAEgsB
	 I4Rbt08d3EuvC1ptegtDzNRDo7Eryx4yPPE0bzBDFe6oS9vaFj92YNMC10WI0QJQFE
	 F9Ke13AnWoY0WS+tBtQhfXlZIbTsizqpfNqvWq9O+EiK/26Zjbuys1xKD8wxjRQdQr
	 QilJTyEQGhHGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A344849669;
	Fri, 18 Dec 2026 07:32:41 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 01:32:37 -0600
Subject: [PATCH v4] usb: musb: sunxi: Unregister the generic PHY after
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
Message-Id: <20261218-musb-sunxi-unbind-v4-1-4c3edb431010@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJThJGsC/33Nyw6CMBCF4VcxXVtDL5TqyvcwLnoZdIwUQ4FgC
 O9uwYXGEJd/cuabkURoECI5bEbSQI8R65BCbjfEXU24AEWfmvCMK8ZYRqsuWhq7MCDtgsXgKTd
 W+swr6wpF0t2jgRKHxTyd3x07ewPXztC8uGJs6+a5PO3ZvPvn94xm1GvOci1LJ408XiqD952rK
 zL7Pf8InMk1gSfBFEpY0OCVtr+C+BbyNUEkwQonhIZ9UebltzBN0wuxJ/nASAEAAA==
X-Change-ID: 20261110-musb-sunxi-unbind-2ab4d0d6bc76
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: regressions@lists.linux.dev, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
 Hans de Goede <hansg@kernel.org>, Chanwoo Choi <cw00.choi@samsung.com>, 
 Maxime Ripard <mripard@kernel.org>, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579161; l=5846;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=uNBNtapASZrWVAvju5Gxab2cK0jkYAC9drT3Kg+iEkM=;
 b=alSjyKcZ9gIFs3FYIm/NcLi/ErOtvjQQPnGLclrYM27d1dF3awcr54bOf4VmyEl1tCK+gnUIm
 5aTHzgYPRW2CwXZgO812uZpV4/cQibHu+FfHWNUIpsIgj/zgchuUeo/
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
probe error path for a failed musb-hdrc registration does the same. The
reference can't be dropped in exit() instead; see commit 498dbd9aea20
("usb: musb: sunxi: Fix accessing an released usb phy").

Let devres unregister the PHY, and add that action before
devm_usb_get_phy(), so the reference is dropped first. glue->usb_phy is
then only used in probe(), so make it a local variable.

Tested on v7.4-rc7 with KASAN on the K5C: 12 unbind/bind cycles, no
report. A test-only hook forcing the devm_usb_get_phy() and musb-hdrc
registration failures gave no report and left no generic PHY device
behind; without this patch, the musb-hdrc failure gives the
use-after-free.

Fixes: 744543c599c4 ("usb: musb: sunxi: Add support for the Allwinner sunxi musb controller")
Fixes: 498dbd9aea20 ("usb: musb: sunxi: Fix accessing an released usb phy")
Cc: stable@vger.kernel.org
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v4:
- Drop patches 2 and 3. They will follow as a separate series, with the
  state sync discussed on v3 3/3.
- Make glue->usb_phy a local variable in probe() (Sashiko), in this
  patch instead of a later cleanup.
- Add Fixes: 744543c599c4 for the probe error path (Sashiko).
- Commit message: name the one probe error path with the bug; describe
  the v7.4-rc7 tests, which now cover both probe error paths.
- Link to v3: https://patch.msgid.link/20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com

Changes in v3:
- No changes.
- Link to v2: https://patch.msgid.link/20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com

Changes in v2:
- Rewrote the message and moved the AI note here; the code is unchanged.
- Link to v1: https://patch.msgid.link/20261110-musb-sunxi-unbind-v1-0-d821584fc4a4@gmail.com

Not tested: other sunxi SoCs (arm32 builds only), and glue unbind in
host mode or with traffic.

I used Claude Code (Anthropic, Opus 5.5) on this patch.
It found the cause, wrote the fix and the tests.
For v4 it made the code change, wrote the test-only hook, built the
kernels, ran the v7.4-rc7 tests on my K5C over the serial console,
and wrote this changelog.
I reviewed the code, ran the first v7.4-rc1 tests, flashed the SD card
and power cycled the board.
---
 drivers/usb/musb/sunxi.c | 35 ++++++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
index a17b1c150626..381e2d52f90b 100644
--- a/drivers/usb/musb/sunxi.c
+++ b/drivers/usb/musb/sunxi.c
@@ -84,7 +84,6 @@ struct sunxi_glue {
 	struct clk		*clk;
 	struct reset_control	*rst;
 	struct phy		*phy;
-	struct platform_device	*usb_phy;
 	struct usb_phy		*xceiv;
 	enum phy_mode		phy_mode;
 	unsigned long		flags;
@@ -674,6 +673,11 @@ static const struct musb_hdrc_config sunxi_musb_hdrc_config_4eps = {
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
@@ -681,6 +685,7 @@ static int sunxi_musb_probe(struct platform_device *pdev)
 	struct sunxi_glue		*glue;
 	struct device_node		*np = pdev->dev.of_node;
 	const struct sunxi_musb_cfg	*cfg;
+	struct platform_device		*usb_phy;
 	int ret;
 
 	if (!np) {
@@ -761,18 +766,28 @@ static int sunxi_musb_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(glue->phy),
 				     "Error getting phy\n");
 
-	glue->usb_phy = usb_phy_generic_register();
-	if (IS_ERR(glue->usb_phy)) {
+	usb_phy = usb_phy_generic_register();
+	if (IS_ERR(usb_phy)) {
 		dev_err(&pdev->dev, "Error registering usb-phy %ld\n",
-			PTR_ERR(glue->usb_phy));
-		return PTR_ERR(glue->usb_phy);
+			PTR_ERR(usb_phy));
+		return PTR_ERR(usb_phy);
 	}
 
+	/*
+	 * Registered before devm_usb_get_phy(), so that devres drops the
+	 * reference to the PHY before the PHY device is unregistered.
+	 */
+	ret = devm_add_action_or_reset(&pdev->dev,
+				       sunxi_musb_unregister_usb_phy,
+				       usb_phy);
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

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261110-musb-sunxi-unbind-2ab4d0d6bc76

Best regards,
--  
Rajan Yadav <rajanyadav0307@gmail.com>


