Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516800;
	b=B6C+ragAf4JmPmdcAjGzWwSLXHPqJzth/acug7FY85BgXfH5EsR5l4MGlvIOQrEX/6J0
	 l79z6dUx+ULaZy9pIgL7qTcTyaB2CV7vY2e6od+OkkZaX00je+L6zV20adk4ZR9sbkQLl
	 TZ2nvr2q3AYe2rHJHAjC09k3TyMpvoEpV8MgSlkq1WFsN7IDwwoKESiZURFv5+9U7l0wr
	 QmQ50T954uKjtAs90JQv077YVNt3tGfzDRDN+b3CNfK9NUdybcfVFgrhviwh2t6LvxrzJ
	 4BuPomKuUsdMVqMkXI/cXH9/pf8kd/FjMxDMLXpOJaKQrdJOQMmg1y9LXFj6mXcq5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n7bEsRToj5wEivmAbCAncFwUmjwAUsj6BClLGOCBQPY=;
	b=2kP/O9MUmMYqIl/m3DeHIHtqgwquQK3wHVWbSJR3NXLqCBD4CAKI4fhT3Jn4gjLQWePC
	 OfdlXONN3CNviq0dp6iiHxbrtJbCgfq0m37iHkfYMCGAuUcgSjJ3EGhKOeoCxtA5ZobFg
	 bTxrvwnWu3flmVpxTs9pSQy5SSlib5M2o8hHut2NpiYjdbBZAPxwy+O48jl1sogFo+kG3
	 Pyymsw4hVC4W1TTXU/6bMYRtC0xqWNDS+vXKLHXT6UELH/FNKEnKhHFgJNv6XRvfZhYrO
	 DXfIqm2otF5FtvP/Bprm/IGLkZOL+eXYpKHGEoNWXwRlFfr0/AqDDpI3ukoRMMah9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFbSGVJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33657606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFbSGVJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79BB51F00936;
	Thu, 17 Dec 2026 14:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516800;
	bh=n7bEsRToj5wEivmAbCAncFwUmjwAUsj6BClLGOCBQPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EFbSGVJfXOMrGIYK5C0TgSxbfyZ5tafrZF4bfvbmO9Rrg4Gj5ck8T+aWQlaE0Dzgy
	 MGnmZ/EN7zIu7FuFDaCv581AEtleD0H61uS+gVKoj4shcU2yUwKBhkaxtOZ/spsoZv
	 NEjAIvhCEP7woYQPjSTwl/ZNW/IzqpI2VWPzbKkzUFhPKjDmPtu2LHtOUHZsHkz7Ym
	 szsc29lJNs0SCuBAvlhYm7bFPPgmshTD4V9p92jDB7U4VdwaF2e/M/3f2s617dK/p0
	 5KOEiUo+2IDl612Kp7/zD3h0YJbxcEOKq1AkoX/6ScXIU0GUV67iP+DFaoqQ2EkaVn
	 coAzaMVWeJx0Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Petr Hodina <petr.hodina@protonmail.com>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] Input: stmfts - use sysfs_emit() instead of sprintf()
Date: Thu, 17 Dec 2026 09:13:17 -0500
Message-ID: <20261217141307.2906138-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121628-refining-evade-a5ff@gregkh>
References: <2026121628-refining-evade-a5ff@gregkh>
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
index d5bd170808fb1..95291de274c72 100644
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

