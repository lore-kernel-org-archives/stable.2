Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366787;
	b=MORa+0DiaWVN/9T0lnDrDTKN5f2InTEmMdSddxXI2BRwO4s7j9Y5+NeSC5pyuKlp9Eco
	 F4/LMyubuvTv/d5j9Lskjc1vvzhsHdnMCl3W1YKD47NP+Uuzq6aaTMr5TlKjnil/o2FdJ
	 MAWWpmm8LhY/hNhhA3R9yhZWqYR+U8jLCpg9pkim280ep6TAM04GsOqo9k1tFa6JyBoCJ
	 yeFRS7+PoAb4y+w3kExOQVr1v469dVDqOpBk/Og7jJOK6cUExUcgvwwpSZEpLGIuxbi5J
	 VyJy5TAK1TgHvlykeXQqjIAD0bX96wZrlX8QQSd/DsB/MZAa49bOiCfW0pXyW0JdS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6ZCBMhLn/vCK7PuM8uBnJuRa71uk3sdBhfIaaDVovMc=;
	b=KJQTgBeZ9qeYfheIu5jPJZwkBKukIE/KB5UsN8hgbyTAy8Vlwf9bQphIngPgH11sNmdL
	 HNGaAk8G0i9XUdaC+08EWroZ7qh1OguIGCzhdvs8nzg+7rJ8wZZSRCfULfWzO4kAJ4IcE
	 2WXuFqTE3D0uPusRACN8VbVkKbGTNrPV3K+13JJeJBbjzV4e+EJiMq8srNULa736Td9LN
	 b0cLKIK+nVqGnWbSn92VmXkAicpM0hhqcCRyKkMyJn+Pt6L8yMvRxzPADSGzgGpGXhoyA
	 zh8qLJDoqc87RrDiifORT9CWpSdTquxy4j56ic7fCFrxBHNjRO5Ug5W0x68PD6TgAlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMBaLeAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32768606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMBaLeAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFEC1F01564;
	Tue, 15 Dec 2026 20:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366787;
	bh=6ZCBMhLn/vCK7PuM8uBnJuRa71uk3sdBhfIaaDVovMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MMBaLeArZdkpZnSApE5GUdUYMGBxBguzXJecbYzqE9zivxOOHa+SRaiRH3ccMyYz3
	 TonDfcSNQrPZLfSg3U6VlJuPkFSZTF6vpZSLK18yrDyeyJwtkObk9w7+CVXBejYBiK
	 N5B3xmH5TJomKbIhjrp9ClU4AoM295cPIOxpZjW17qjJDtqPF6nqt1OZv0yZAHYK07
	 oW600l6UjJnJJR/kM9Ax7uAfZ6d1yJMaAgAswiGCipGsIE2Ub2TB9DRRA2aBR7gby5
	 SzTkzpnUSbCKT3CHHubOg10JjIWlE69j/65DsbKum87mK0y056uqeDOKPDadanGNXp
	 9P4SzSG/wLKKA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stanley Jhu <stanleyjhu@google.com>,
	Bean Huo <beanhuo@micron.com>,
	Alexey Charkov <alchark@flipper.net>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus
Date: Tue, 15 Dec 2026 15:33:05 -0500
Message-ID: <20261215203238.2110577-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121531-phrasing-treachery-210f@gregkh>
References: <2026121531-phrasing-treachery-210f@gregkh>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit b1de2bd5a4d64d190156aa442c5295ce635f9992 ]

ufs_rpmb_probe() assigns ufs_rpmb_bus_type to dev.bus without ever calling
bus_register(). Since commit 36f35b8df697 ("driver core: reject devices
with unregistered buses"), device_register() rejects unregistered buses
with -EINVAL and UFS RPMB region registration fails.

ufs_rpmb_bus_type defines no callbacks and has no drivers, and consumers
look up regions through /sys/class/rpmb. Drop ufs_rpmb_bus_type and leave
dev.bus unset.

Fixes: b06b8c421485 ("scsi: ufs: core: Add OP-TEE based RPMB driver for UFS devices")
Cc: stable@vger.kernel.org
Reviewed-by: Bean Huo <beanhuo@micron.com>
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Tested-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261112004112.3059801-4-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Adjusted context in ufs_rpmb_probe() to match the existing hba reference instead of sdev. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/core/ufs-rpmb.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/ufs/core/ufs-rpmb.c b/drivers/ufs/core/ufs-rpmb.c
index aa925cbb07e86..eb50daada21ec 100644
--- a/drivers/ufs/core/ufs-rpmb.c
+++ b/drivers/ufs/core/ufs-rpmb.c
@@ -24,10 +24,6 @@
 #define UFS_RPMB_SEC_PROTOCOL		0xEC	/* JEDEC UFS application */
 #define UFS_RPMB_SEC_PROTOCOL_ID	0x01	/* JEDEC UFS RPMB protocol ID, CDB byte3 */
 
-static const struct bus_type ufs_rpmb_bus_type = {
-	.name = "ufs_rpmb",
-};
-
 /* UFS RPMB device structure */
 struct ufs_rpmb_dev {
 	u8 region_id;
@@ -175,7 +171,6 @@ int ufs_rpmb_probe(struct ufs_hba *hba)
 
 		ufs_rpmb->hba = hba;
 		ufs_rpmb->dev.parent = &hba->ufs_rpmb_wlun->sdev_gendev;
-		ufs_rpmb->dev.bus = &ufs_rpmb_bus_type;
 		ufs_rpmb->dev.release = ufs_rpmb_device_release;
 		dev_set_name(&ufs_rpmb->dev, "ufs_rpmb%d", region);
 
-- 
2.53.0

