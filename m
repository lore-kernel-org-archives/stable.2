Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515892;
	b=WZvaWjvpY2qS1n3h0Q5SyWHnNNMZgDurJCvaQAn62jV6uujyvVdwol0+w4Sl0/giCL0u
	 krYz5UGtt+bEEGbtrrp0TfrekmVfUbPBTba1jklVfgba2v9Bo27b/ulITIDrzmFONakvO
	 w+NY0faPtuP0r2+/cjXQLVCL7/PaLZzrUGpu+kYW5nMWhswJ6V62lVF9uXDg2xjgB5iHY
	 r1wwVPvVIyUJTDw/3xeRhm9SeC8ihHoZu9VRhOutg6cpi454cFC/F+7rHSMhfn3Q+jMYk
	 EpCmvhEBaL5QEetSPHA1D9sRd41JnlJpxsn7Q1A4s01p96i8QoXs0KalBc1aJ6DKoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eFsXTV4JoGuGfEcSnrmrd3Rz4vRb8NklK4HamHailKE=;
	b=0iG3pv+fw/zcE12W2qBoiN8izTFkSqdVnLQCaUuqVahKRM4bVd2ANzdyLxeNtRD5P0tY
	 PVelgyWolZtiS07/2PMslc5GSNbXrS3Pj/SrH2vppn4oRVaL0OA/7M3hUQyKFfzy9P3i2
	 ewj2U0W1FEqiwzgLSL+C8NWeKIJwSxKpwWhJ5HbIx99rMGuD2/6sI5FlGbdAlRFn5l6oh
	 MEcBa2jLmgHTLj+G8fD9d8re/mg2u3f8yk//u4aSToBZ7Sz/Jm7d5kkxbock0wxJOTgll
	 161CN81c1J+avKBFlYcoyzqzYOjluBSFiNg3YV8M8VoMlip11kTyixa2KU8DHcM/Qdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6SoLoGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38FB606A333
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6SoLoGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B523E1F01564;
	Thu, 17 Dec 2026 13:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515892;
	bh=eFsXTV4JoGuGfEcSnrmrd3Rz4vRb8NklK4HamHailKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m6SoLoGjMpEVbT84iqi1SiPqLeYNtavJk7Ohf+QUcpB832c1rebtvCpNJ0xj1gCl/
	 hdQSsV/2fqVWXAR1qWH/p5wrZ4ofU+KWs6z8dJ2JQzpbmpqdfnRUdMJEgnvAuKX288
	 nZJZtdsVV5ZnR1+W/NnGDLyiKpc3IfRPfpMQ8jLKz0pa+tPOrYA6p+2Y57NvkDMwCm
	 +AFmjefa/vTKcK+lhfO4Sz5RfGM3G5UbGcDywVK7T7Z38Vb+BS3GtxwaUxgK1LiUOg
	 lNHBZ0pgnP9oF+Ypxe9NYpyiGaoqv3t6I/Yvhkq/MppBcy4pXn3hnS13Xdbh1Thawb
	 ZkJ5GkTKTs9nw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Petr Hodina <petr.hodina@protonmail.com>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] Input: stmfts - use sysfs_emit() instead of sprintf()
Date: Thu, 17 Dec 2026 08:58:09 -0500
Message-ID: <20261217135759.2862904-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121626-viper-debrief-05cb@gregkh>
References: <2026121626-viper-debrief-05cb@gregkh>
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

