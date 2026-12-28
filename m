Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462166;
	b=SbVib0DbzLZu4v4rC8zR2rL5u+7rsDbus6Sv+ZSlsVydw3X1GvqUqBT5//v5fU8A0HyK
	 DxD2DuKi+qnzeTYCXTX4IXRFyzqzisWbRjZuagwaDTY9DMOJJWuV9F6UpX5NV9806h+dQ
	 Dsx3oumL7ubE3SDvnli3/OQiQ57ceWs+5GKZwlxdvHDX07VnUpl6LScz9lRNKMnYD8Kls
	 0oirSvPB4UmRQMkdW2AySsg4RcuMsuJyZmAFxSvfBRbEILRZei3l44MK+hrOqw1VS3BYt
	 JasoF+8OEA4S6nIcDrlpjkvdaqJy191shPaLzCCwoNn/8bEEMK3JWJpw4/7C9ZBdX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462166;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ti5Ge1lfkUlDDo48QYf6c6Sb3vpPC/st2Ny++xg4Mo8=;
	b=1N4voz2GsQ45pljSZ8+6o0a30rcUC8JoxtvbRD+k1SfUz/alamsLghA5Lv2bWAWMK6Y0
	 UaDZ0vrHA9uXrTuCP7OA6CoAYJ6Io+F0fN0N8nALQXmXUlZWUiRIqfucgoDwyMw1W6tBJ
	 mAjrQ+vi9Y7gjPMnLe36TofRgp83YGzq6Fz0tItf30bb4IWpZIY/Y21NyzIQopvb2ri8D
	 UqKQTZjijpTBsyOsDNmhVDUO3/D+FOxiL7zHyWUOMN8Fdfbce6PZAbGX5QU3Sn9vs81s2
	 6/oZrrDbH9Y79XlEJ06ZSb6WXRtqH3aGqLfoQCLCgarQOV4RFJG/mXe2KNDLUVcHLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cQabHMdz;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8FE606A31F;
	Mon, 28 Dec 2026 12:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cQabHMdz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ti
	5Ge1lfkUlDDo48QYf6c6Sb3vpPC/st2Ny++xg4Mo8=; b=cQabHMdzWflDEjPqWA
	8l9HaD/fpwDkdJzaNJ/VvwTClg5zfwh+FaDlmx0NmTyqEh4aZTaIZgiUX/xFvIUY
	LDZXqwEexPLvWTgM3qQb9I3VSZ4zUFb+kSex1fj0aRKlHQqRZXv2zT33GXP0Xx2B
	ta8cp0pa9SBfHXl1a5m5izBxA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCHT8+rWjJr_I+eRg--.51760S2;
	Mon, 28 Dec 2026 20:48:44 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/1] drm: panel-novatek-nt36523: keep initialized power rails across unprepare
Date: Mon, 28 Dec 2026 20:48:40 +0800
Message-ID: <20261228124840.3901-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-02-drm-panel-cover-20261228@163.com>
References: <river-02-drm-panel-cover-20261228@163.com>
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
X-CM-TRANSID:_____wCHT8+rWjJr_I+eRg--.51760S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr1DWFW5WF43ZF1fWFy5CFg_yoWrCw48pF
	1xGr9IyrZ7XFyFkrZrCFsFv3W5ZF4xtFy3KFs3G3yrA3WavFWUXw1kJF45ZF4Fyr4kJFs8
	tF4xtF18Aa1qvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7YFAUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wwpLWsyWqymCgAA3g

---
 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 89 +++++++++++++------
 1 file changed, 60 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 01e7bd278..4037b8f11 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -36,6 +36,8 @@ struct panel_info {
 	struct regulator *vdd;
 	struct regulator *lab;
 	struct regulator *ibb;
+	/* Set after the first successful panel init. */
+	bool rails_kept;
 };
 
 struct panel_desc {
@@ -1007,44 +1009,66 @@ static void nt36523_reset(struct panel_info *pinfo)
 static int nt36523_prepare(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
+	bool keep_rails = pinfo->rails_kept;
 	int ret;
 
 	/*
-	 * Power-up order and delays copied from the vendor dsi_panel_pwr_supply:
-	 * vddio (+20 ms), vdd, lab, ibb (+20 ms). The panel does not answer
-	 * DCS if the order is wrong; the symptom is the init sequence timing
-	 * out with -110.
+	 * s2idle resume bug on Y700 (2026-12-24): the vendor power-up order
+	 * enables lab/ibb successfully at boot, but after nt36523_unprepare()
+	 * disables them, regulator_enable(ibb) times out on resume
+	 * ("ibb: Enabled check timed out") because PM8150L's IBB never
+	 * reports VREG_OK again through this driver.  The panel then never
+	 * gets its reset/init sequence and the screen stays black (backlight
+	 * is independent).  Disabling the rails (r4) instead garbles the
+	 * display, so LAB/IBB are definitely required.
+	 *
+	 * Keep the exact boot configuration: once the panel has initialized
+	 * once with all rails at their original (unchanged) voltages, retain
+	 * those rails across unprepare and do not re-enable them on resume.
+	 * This changes no voltage/current setting and no register sequence.
+	 * Only the first successful prepare ever touches the regulators.
 	 */
-	ret = regulator_enable(pinfo->vddio);
-	if (ret) {
-		dev_err(panel->dev, "failed to enable vddio regulator: %d\n", ret);
-		return ret;
-	}
-	msleep(20);
-
-	if (pinfo->vdd) {
-		ret = regulator_enable(pinfo->vdd);
+	if (keep_rails) {
+		dev_info(panel->dev,
+			 "reusing retained panel power rails across unprepare\n");
+	} else {
+		/*
+		 * Power-up order and delays copied from the vendor dsi_panel_pwr_supply:
+		 * vddio (+20 ms), vdd, lab, ibb (+20 ms). The panel does not answer
+		 * DCS if the order is wrong; the symptom is the init sequence timing
+		 * out with -110.
+		 */
+		ret = regulator_enable(pinfo->vddio);
 		if (ret) {
-			dev_err(panel->dev, "failed to enable vdd regulator: %d\n", ret);
-			goto err_vddio;
+			dev_err(panel->dev, "failed to enable vddio regulator: %d\n", ret);
+			return ret;
 		}
-	}
+		msleep(20);
 
-	if (pinfo->lab) {
-		ret = regulator_enable(pinfo->lab);
-		if (ret) {
-			dev_err(panel->dev, "failed to enable lab regulator: %d\n", ret);
-			goto err_vdd;
+		if (pinfo->vdd) {
+			ret = regulator_enable(pinfo->vdd);
+			if (ret) {
+				dev_err(panel->dev, "failed to enable vdd regulator: %d\n", ret);
+				goto err_vddio;
+			}
 		}
-	}
 
-	if (pinfo->ibb) {
-		ret = regulator_enable(pinfo->ibb);
-		if (ret) {
-			dev_err(panel->dev, "failed to enable ibb regulator: %d\n", ret);
-			goto err_lab;
+		if (pinfo->lab) {
+			ret = regulator_enable(pinfo->lab);
+			if (ret) {
+				dev_err(panel->dev, "failed to enable lab regulator: %d\n", ret);
+				goto err_vdd;
+			}
+		}
+
+		if (pinfo->ibb) {
+			ret = regulator_enable(pinfo->ibb);
+			if (ret) {
+				dev_err(panel->dev, "failed to enable ibb regulator: %d\n", ret);
+				goto err_lab;
+			}
+			msleep(20);
 		}
-		msleep(20);
 	}
 
 	nt36523_reset(pinfo);
@@ -1052,9 +1076,14 @@ static int nt36523_prepare(struct drm_panel *panel)
 	ret = pinfo->desc->init_sequence(pinfo);
 	if (ret < 0) {
 		dev_err(panel->dev, "failed to initialize panel: %d\n", ret);
+		if (keep_rails)
+			return ret;
 		goto err_ibb;
 	}
 
+	if (!keep_rails)
+		pinfo->rails_kept = true;
+
 	return 0;
 
 err_ibb:
@@ -1099,7 +1128,9 @@ static int nt36523_unprepare(struct drm_panel *panel)
 
 	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);
 
-	/* Tear down in reverse order */
+	/* Tear down in reverse order only before the first successful init. */
+	if (pinfo->rails_kept)
+		return 0;
 	if (pinfo->ibb)
 		regulator_disable(pinfo->ibb);
 	if (pinfo->lab)
-- 
2.43.0

