Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425502;
	b=ldTMAS83YyND0AFaWrD6Gn3q0b/MSYewXcQlLFECqXwAK8YG304jPW3codwDrhANfrvP
	 IlzmPwmK7kVBPb9SnZBUbk30M5OiP1P9W+39aTjna2lZ0DmCoVkZl5O46TglGr+OIXOKA
	 4ZGZnS8iqI9m/favElS/WvgTp9L/rgbl4A4bSg98OamMCjjeNyeRbS/DpuQNWoxghOCxT
	 t1UA+HObZJnnMGYgqo5MLOcdwfm1ZBjjJJZS0sFJ2z3U9jtrw31/xkBv/puEQqFikoLw1
	 o8nbSrvAJSpXob7kTomM94j8oer4xYt0wOlN65WCj8OkYf0w0JWAxMVzfD7tf7ULtyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425502;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=wv5ImnZDkG/2mdf3OfeFa6/HqhI5oA0jyjBI99rmz1U=;
	b=HEaa3LefOHWGtpgEaHAtM9mIgeIwM310cmeNOn0cWFLaOTrcdbx6Sa39FGMmXi/IrcMI
	 h84j0wF1/POHOFCZ2G6P6unMa1zrnAVPC14fLiNYdgw3WmA5Nswirle6473RxtXfiEb3h
	 sxbR3Fl634kY7cG7Cj+sKu7XXTiFLYHQJtrM/RTKCj38Pl7Gh1WwcLOinQjSWBp+2iBbu
	 1klwCG+Z/eok2giluGK4RwfqSUGQ+Su2rOCc38/5g+auRuriDTC+JChf9ZSzy09uOJFoM
	 ZUjZ45LdXde1N7yJX/SaYzctvOIiSiIPU4xIT+02I9SRusfdGZTqpb/tgAVSQQSd4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEC8606A31F;
	Mon, 28 Dec 2026 02:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz8t1798425354tcf2b6d07
X-QQ-Originating-IP: JVjzf6txyR5Lw8rPRlU+5xrRHlScnrNli19HvZmzWSg=
Received: from arch ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 28 Dec 2026 10:35:51 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5086568084028710745
From: Luo Qiu <luoqiu@kylinsec.com.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ike Panhc <ikepanhc@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] platform/x86: ideapad-laptop: Fix DYTC profile use-after-free
Date: Mon, 28 Dec 2026 10:35:08 +0800
Message-ID: <F06BA9926C942537+20261228023508.182979-1-luoqiu@kylinsec.com.cn>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Nw9C1WBu09hPvr+h7yjUrmwwDXcFSMBbwwin2LlV2GLixN9a1mzT/1+G
	3bUUWid5qWfic1YZC77IXEk6fKiFM2/oeiQ1BoSu/xjrw7bdyZCuocZQVtqgXCi/8DNzfJq
	S59CEFEfKYWa3eKl27FbGuriVRkjlWjUqFflxKDN3C8Q7al3cUqhmdaLXLTSVXsE5ou4UDR
	Cy5jbdcyvjmBQZO2Zdig/k5woMuR3/0lW+A6tGzJwPsAT12FeNsv1dAUjIz08ZMVgoYldjK
	ohU4ZPaGH1yeWTsUk0J2RR/8v23D2LiV0YCzd0CPQohg53njoRMYLMs0pJsxwvVjmKix10l
	e2z3LGvQD41Y9kdAuKtgq91obSzaSxy/r+ToQQBwiE2IQd+Iu5vnR2IIQ0ysrrWrY/8zOJt
	jDvrxTX7/NZgPNctlDTzkhxlKgoLdtN4gyjKznGVYEMt9hxSI7RXULa/Y2VX/ULM9j5FrSs
	VdriY6LweshZq+atnnOzMgi92Pq7bNNhy4ExAU1urVOw8WpXHVyG5v7fsj9m71wX5feLKFA
	8tRyZUMPhMnpQmHKEUP9+RmZt9EIbe0B7zENRZfLGDWdbhMgoWHuDs9MSdvoHkJUnLj66Xd
	yn9Zvcn8ioO25nHcJZTZMIRM1RrvAorA6Vgu+VXTytQDSe43BsJ3WlMmqPiZ4jwtLV2kgKO
	S9tIVXojs2QEaLExer5jc6NXn9YyT6nXdu5AfYTq5G3DMh/IiyDKzvWwum7deYyHudJGoit
	l5Er4r9Gd526Y2nYlg36luI1ixne/aJ9jK+e0vK58BPFMpGFj93cIQEnnMwUmsvio/diiPy
	1MVXte1l2vEKBUVgamXzkOHQCzV6rq6khALJbFQv+IwCsgBS3OsZShWafO2kF9wkoIEb0qM
	Y9tofGzPZxQdfIXkj9avhBJl3xfWJe4VuEe/SVenfmEM8PT9KbD+DWPnhzJYKJQ537W2im2
	XlluHvWnQEDtsFUZwQpDq4cdhne2pfrTLP15asG5tMx7Y1gKkCEgzcpv6xcdMKCxvGCiRwo
	clCgUYYQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

ideapad_dytc_profile_exit() is called from both
ideapad_acpi_remove() and the probe failure path. It destroys
priv->dytc->mutex and frees priv->dytc, but the platform profile
device is registered with devm_platform_profile_register().

Devres cleanup runs after the driver remove callback, so the profile
device remains registered after its drvdata has been freed. A concurrent
read of its profile sysfs attribute then calls into the driver with the
stale pointer:

  BUG: KASAN: slab-use-after-free in dytc_profile_get+0xb1/0xe0 [ideapad_laptop]

  Call Trace:
    dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
    profile_show+0xe4/0x1d0
    dev_attr_show+0x4a/0x90
    sysfs_kf_seq_show+0x29e/0x4a0

  Allocated by task 411:
    ideapad_acpi_add+0xd1f/0x2420 [ideapad_laptop]

  Freed by task 7150:
    kfree+0x1c7/0x500
    ideapad_acpi_remove+0x148/0x3d0 [ideapad_laptop]
    device_release_driver_internal+0x35c/0x560
    unbind_store+0xde/0x100

Subsequent reads through the stale drvdata also observe corrupted
values. They trigger WARN_ON(val >= PLATFORM_PROFILE_LAST) in
get_class_profile() and fail with -EINVAL.

Keep the DYTC allocation and mutex lifetime under devres with
devm_kzalloc_obj() and devm_mutex_init(). Register the platform profile
last so reverse-order devres cleanup unregisters it before destroying the
mutex and freeing dytc.

The caller continues probing when DYTC setup fails. Wrap the optional
setup in a devres group and release the group on error so partially
initialized resources are cleaned up without a custom devres callback.

Fixes: 0d882fae334b ("platform/x86: ideapad-laptop: Use devm_platform_profile_register()")
Cc: stable@vger.kernel.org
Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Link: https://lore.kernel.org/4130b5c2-34e8-8a3f-562a-a39f64a314b7@linux.intel.com
Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
---
Changes in v3:
- Use devm_kzalloc_obj() and devm_mutex_init() and remove the custom
  devres release callback.
- Wrap the optional DYTC setup in a devres group, release the group on
  failure, and remove it on success because ideapad_acpi_add() logs the
  error and continues probing.
- Add a Link tag for Ilpo's suggestion and links to v1/v2.
- Note that the v1 Reviewed-by tags were dropped because the
  implementation changed substantially.

v2: https://lore.kernel.org/DA72EC727754554D+20261225162842.4041-1-luoqiu@kylinsec.com.cn
v1: https://lore.kernel.org/E3DE35B39E153ADC+20261122133456.48054-1-luoqiu@kylinsec.com.cn

 drivers/platform/x86/lenovo/ideapad-laptop.c | 54 +++++++++-----------
 1 file changed, 25 insertions(+), 29 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 692408886933..8e1c0132e8c9 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1145,6 +1145,9 @@ static const struct platform_profile_ops dytc_profile_ops = {
 
 static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 {
+	struct device *dev = &priv->platform_device->dev;
+	struct ideapad_dytc_priv *dytc;
+	void *devres_group;
 	int err, dytc_version;
 	unsigned long output;
 
@@ -1176,47 +1179,43 @@ static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 		return -ENODEV;
 	}
 
-	priv->dytc = kzalloc_obj(*priv->dytc);
-	if (!priv->dytc)
+	devres_group = devres_open_group(dev, NULL, GFP_KERNEL);
+	if (!devres_group)
 		return -ENOMEM;
 
-	mutex_init(&priv->dytc->mutex);
+	dytc = devm_kzalloc_obj(dev, *dytc);
+	if (!dytc) {
+		err = -ENOMEM;
+		goto err_release;
+	}
+
+	err = devm_mutex_init(dev, &dytc->mutex);
+	if (err)
+		goto err_release;
 
-	priv->dytc->priv = priv;
+	dytc->priv = priv;
 
 	/* Create platform_profile structure and register */
-	priv->dytc->ppdev = devm_platform_profile_register(&priv->platform_device->dev,
-							   "ideapad-laptop", priv->dytc,
-							   &dytc_profile_ops);
-	if (IS_ERR(priv->dytc->ppdev)) {
-		err = PTR_ERR(priv->dytc->ppdev);
-		goto pp_reg_failed;
+	dytc->ppdev = devm_platform_profile_register(dev, "ideapad-laptop",
+						     dytc, &dytc_profile_ops);
+	if (IS_ERR(dytc->ppdev)) {
+		err = PTR_ERR(dytc->ppdev);
+		goto err_release;
 	}
 
+	devres_remove_group(dev, devres_group);
+	priv->dytc = dytc;
+
 	/* Ensure initial values are correct */
 	dytc_profile_refresh(priv);
 
 	return 0;
 
-pp_reg_failed:
-	mutex_destroy(&priv->dytc->mutex);
-	kfree(priv->dytc);
-	priv->dytc = NULL;
-
+err_release:
+	devres_release_group(dev, devres_group);
 	return err;
 }
 
-static void ideapad_dytc_profile_exit(struct ideapad_private *priv)
-{
-	if (!priv->dytc)
-		return;
-
-	mutex_destroy(&priv->dytc->mutex);
-	kfree(priv->dytc);
-
-	priv->dytc = NULL;
-}
-
 /*
  * Rfkill
  */
@@ -2491,8 +2490,6 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 	ideapad_backlight_exit(priv);
 
 backlight_failed:
-	ideapad_dytc_profile_exit(priv);
-
 	for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
 		ideapad_unregister_rfkill(priv, i);
 
@@ -2520,7 +2517,6 @@ static void ideapad_acpi_remove(struct platform_device *pdev)
 				   ideapad_acpi_notify);
 
 	ideapad_backlight_exit(priv);
-	ideapad_dytc_profile_exit(priv);
 
 	for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
 		ideapad_unregister_rfkill(priv, i);
-- 
2.98.0

