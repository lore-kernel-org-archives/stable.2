Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516551;
	b=vXCiN1GISC3D6x/1cLIX+l0sFnLTpSzifOJC9iJ7Y0xgLpUnaZ+LeRS+TwbrCcoXMX67
	 FUXX4w/0Ow5DkNgFsUoCUO6gd6N/c1Qkph/lHrkPpCLJV+ogKHIpDEvy4KadWCYgUCVZD
	 dwm9tLQJsx5cChLrmrFzALcKU+IeKdODYYPkeBoCYoQiPDX45BLw/MLkDVhhfLAVK8CGy
	 RIdjHffsUdQtiaYN/bf19h8FK4rTzG8EYisDCtn78PVjmZsnFnUTYKUPpduz4UCDf4cCR
	 QwZVjKbhzHlPbYpM/TvaR4hABY59+YL6aKPAzvPc9P/ffDgOUImy9kf6kG8c5RcEPEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fpIixG/YQDLUw50NcmQs8Vld0ac8qqX1QVKPnospPuo=;
	b=4PS/mOM9fu9sWZy3ZexFyReH9ruqkgFY4WGTkhqeZCH1Aojy90ihKFbs4jQyZbVea1I9
	 51ERSKjZgGBveuj9vuvfC0eIHdBPcazoz/QABskRhoUVjJc6bslHZH0qJ09doeREW0Pfr
	 Ow+eQF0XgVYBE99NegjQG6G5BYPvLTQMm923IeOatgjfGtpqiZy0WVVGXEkTLjuFoOwLE
	 FA/2FDU8XPIiB9mlVnlFuEe6kO3J9lrEXVfphRGV1cxulB2ObRMIuViWynaovhxlK3Ote
	 wG+x7S1WHhxevln2+EFx+F/Aal/W+BE39XRQB2HcclpH/Kj8fi01XfBITNegRjeaDqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiySYZRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBADC606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiySYZRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1861F00936;
	Thu, 17 Dec 2026 14:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516551;
	bh=fpIixG/YQDLUw50NcmQs8Vld0ac8qqX1QVKPnospPuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WiySYZRXxwNQw8knbKIz/eh7XIhHFeOXssHnmmv+6Q3rRSE9U7gVZE/S9vfr96uMd
	 u10w50crkcgPcWs9VFOWFJKoWHdZQCijS67lBGSEWy1Ew/ODOqxuu1VDVAP5KPOKU8
	 Zz5JVTCfMaJET7oih+iqdVM5t+Y9vXCoq8tsI8Dr9C2Lhj7+6OE/6lOsXVqbKTDH+4
	 QMBKCS293CPGw4dAE2MqR9DHbPkgPmw9RhnRp5GAtN0TWR3f2x9wsy/6QJImO45qKz
	 9Hyb592+aJOoArHGCcIZrmDZxGoZ0Z2ZUjlA90CvxKxNVvyGcQVVSiqzFn2eFTdy9x
	 fuNk0QwtxRFlQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Petr Hodina <petr.hodina@protonmail.com>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] Input: stmfts - use sysfs_emit() instead of sprintf()
Date: Thu, 17 Dec 2026 09:09:08 -0500
Message-ID: <20261217140858.2886348-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121627-ending-buffer-0348@gregkh>
References: <2026121627-ending-buffer-0348@gregkh>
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

From: Petr Hodina <petr.hodina@protonmail.com>

[ Upstream commit 995186145d682077470e1d4e657548d872602e6a ]

Follow the advice in Documentation/filesystems/sysfs.rst:
show() should only use sysfs_emit() or sysfs_emit_at() when formatting
the value to be returned to user space.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
Link: https://patch.msgid.link/20251215-fts-fixes-v1-3-8c1e3a63ebf1@ixit.cz
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: 82ebdcc2716d ("Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/stmfts.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/input/touchscreen/stmfts.c b/drivers/input/touchscreen/stmfts.c
index 56e371fd88fa1..e774c31d32e78 100644
--- a/drivers/input/touchscreen/stmfts.c
+++ b/drivers/input/touchscreen/stmfts.c
@@ -410,7 +410,7 @@ static ssize_t stmfts_sysfs_chip_id(struct device *dev,
 {
 	struct stmfts_data *sdata = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%#x\n", sdata->chip_id);
+	return sysfs_emit(buf, "%#x\n", sdata->chip_id);
 }
 
 static ssize_t stmfts_sysfs_chip_version(struct device *dev,
@@ -418,7 +418,7 @@ static ssize_t stmfts_sysfs_chip_version(struct device *dev,
 {
 	struct stmfts_data *sdata = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%u\n", sdata->chip_ver);
+	return sysfs_emit(buf, "%u\n", sdata->chip_ver);
 }
 
 static ssize_t stmfts_sysfs_fw_ver(struct device *dev,
@@ -426,7 +426,7 @@ static ssize_t stmfts_sysfs_fw_ver(struct device *dev,
 {
 	struct stmfts_data *sdata = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%u\n", sdata->fw_ver);
+	return sysfs_emit(buf, "%u\n", sdata->fw_ver);
 }
 
 static ssize_t stmfts_sysfs_config_id(struct device *dev,
@@ -434,7 +434,7 @@ static ssize_t stmfts_sysfs_config_id(struct device *dev,
 {
 	struct stmfts_data *sdata = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%#x\n", sdata->config_id);
+	return sysfs_emit(buf, "%#x\n", sdata->config_id);
 }
 
 static ssize_t stmfts_sysfs_config_version(struct device *dev,
@@ -442,7 +442,7 @@ static ssize_t stmfts_sysfs_config_version(struct device *dev,
 {
 	struct stmfts_data *sdata = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%u\n", sdata->config_ver);
+	return sysfs_emit(buf, "%u\n", sdata->config_ver);
 }
 
 static ssize_t stmfts_sysfs_read_status(struct device *dev,
@@ -457,7 +457,7 @@ static ssize_t stmfts_sysfs_read_status(struct device *dev,
 	if (err)
 		return err;
 
-	return sprintf(buf, "%#02x\n", status[0]);
+	return sysfs_emit(buf, "%#02x\n", status[0]);
 }
 
 static ssize_t stmfts_sysfs_hover_enable_read(struct device *dev,
@@ -465,7 +465,7 @@ static ssize_t stmfts_sysfs_hover_enable_read(struct device *dev,
 {
 	struct stmfts_data *sdata = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%u\n", sdata->hover_enabled);
+	return sysfs_emit(buf, "%u\n", sdata->hover_enabled);
 }
 
 static ssize_t stmfts_sysfs_hover_enable_write(struct device *dev,
-- 
2.53.0

