Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516123;
	b=CySkxE1zuPGDkgngYw1uvShhYPACHZOHKAZPt4T7182/Hol/99/VHBqVIWGhUdMfjjbw
	 0mLe6M3sMWBa5AY/od0l0fdFgWMycHoT+l5PfNnUZ3pb5GIqsxR3uO8Y7aOdeNlT58abU
	 H5QJOY2ibhekTRhg/FjVkR1LvBgK1NE8J8MWS5Lv0lYRYrETFEEg4RNwrPd3nKVZQ1mZQ
	 feiQ9sJ/mazNgZiozoMIFcmN1tiICgQCkssv87aVOGhIEJw9GhNiM1pkKgIPBwrhImMVg
	 k4FOyNTosw7mDgSFK/PTtlrHzsJ3poa3t+IujmAjX2n8tJbNOfnqPDMRK7vZmMQPqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eFsXTV4JoGuGfEcSnrmrd3Rz4vRb8NklK4HamHailKE=;
	b=NgqbSclfaxjp9Nb0FMCBg4/ZzFkiC1+RojLpP1ShkxgkxpjeB77fscAasZLRM8ptS84t
	 rGfRfFCm+FSB+EpkKcKV6YvjwNUDkRiNysPks7pFhSM8NzmNpCQS3ioEfsUMUAi9LA24k
	 7dr/fT5qdw9omCX16P8oQDWBYenFARArb2wjrsYB5sv9zYxt/zn4B6K+ljPnprXLNe+ho
	 ZjhJYKj08Ua6CDyB1a05JLXradXrEVJnKMU6kOWjnc6bYVHyJhapxJAknQ/TyPVJ+VAxs
	 cm+PdqmyFsUqatEY06AYomYPcRYdfsuqZf1+ah46Zm0cOzvKszodteCcOxXUAkQ3N2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+LXheXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3628A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+LXheXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385901F00936;
	Thu, 17 Dec 2026 14:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516122;
	bh=eFsXTV4JoGuGfEcSnrmrd3Rz4vRb8NklK4HamHailKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k+LXheXMX/cRRAff4dghvW5Z6NkFRSH9+7LHYdhn5z9PhBYEI6KD+bc51wPwVvjAQ
	 Z78QCfvtY/UabVTRq16vU4QGmFrTXOnGfTwhPZFJwn6PLS0Q+nijXEdtwedxQaLOdX
	 O7iCgzepL2656EAjBlpEy0AeYksz02kV8ZSIt+4zx7vA/w0kPHZ69bNYqiNEhgQXl4
	 Iauhauqb4btH+BM07GI2aPe74ZYxn5UgLAIk0kIrMuROtdxxIejZ+6GQdHiru0sbXq
	 3KtpIr+e7CqMMl+8VZrS4d082/773nFXfyJeA9RhjFc4227wsfOCoDQMqm4sPAFGVz
	 q+5SnTx6smoFA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Petr Hodina <petr.hodina@protonmail.com>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] Input: stmfts - use sysfs_emit() instead of sprintf()
Date: Thu, 17 Dec 2026 09:02:00 -0500
Message-ID: <20261217140150.2879774-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121627-autistic-flagship-8a0c@gregkh>
References: <2026121627-autistic-flagship-8a0c@gregkh>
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
index 119cd26851cf6..6b8cd83e875f3 100644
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

