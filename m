Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194876;
	b=E3xp55z2dD5r3BQPgSW6Mwb77p2gi3pYLesz9xw3mwIu3pRGSsK+9XcBQeT/rnFhDDgg
	 +ziyUlEyyd0pa0y9FkuUkkOVsR7s3YAVOwIi3mP0vKefV1xC3bnYdKr/bO+leMAQdA92L
	 PXjAB5baG7tFN7FsJnMZRWCTSjt54MAIzsKuyNFmrdehXBsXdv9gEMXLPYuscmIUu9fd1
	 m4BuicMgzFNxWwDBsFUtm88+HVagbpWCvRpPFmLOs0pjvJqffcX0hoLNFqcgcv5wbKVFI
	 vmM5Ft2TU60TkeVFsQLeYMVDVrqbG0nPVFxz8+xZtzARZl4m3iuqvupK6R0F8ZKsY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
	b=xeDVQd8St6PGsXqDKM5ORdannCs1BxAGnNs9IKjdkSdkzJIsGPe7Hp+AETTAWa9LYDHe
	 WlwmXhq95bS9xaWl4rp2pLpcHcqttq9x5iSaILjBVJxTUCGZDSbXXjbrEPr+w2bqgSUNz
	 YZWcIxGVzhObOamYOfpYYivzwPSPk0UbOtNQL6nLPZ1c8yVPqFE0iTj3GAURwOn+KB0Vx
	 OudahQlS4BvXh902p6U3Q1EVvqDfYi7SZ9Zd4uZbcr0HG2DsJW7c1DlyYCrdqjkVXfVIH
	 ezv1WLTGKTAbzOAxwcS59eakQShocNBz1GD7ZoxhEFAm78CNfNyAT5UJnmVFfmoFmeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjgYQO3;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B331606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B331606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjgYQO3
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso4996379a12.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194875; x=1796799675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=oSjgYQO35QPvnWaxn8d55BEiC67avDkgHQ0QtxDbLTV9mUqfVk8B0GzMqoN8KmAplw
         4my2Zh5SEbhEI6clvGAzztz7FBAG899NzGY53jWQO9lygpFtfU8uMj3uutlogSPgMhKo
         i0D1H5U4aGIrQrnx0QfMuGg4b08idj1yLAWSF2Ku3GKJ4I7+YslzM2b43U1gdNnIZc1J
         rpWvNKtgx14Z8892Tsu6acGSqZdgtYiD7W8h5hrKaTIrQWrWH1SgXJ0uOFkQgeDWUaww
         TScIeYTZiX7k/P4UYcGVH8L5GefmdmYiPN4LiHxeiIqoDRyCib1We5Bzrm7hbzi870+c
         JpPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194875; x=1796799675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=SB/ygMXcshc6vgLzB6/0SDoDlpYLRQpUDCyxhyw+AJ+AeW2JNySgnJfM70nyM5S17A
         UTEhlzE/INw2LS1afdB3fB+kd3iol7YCgFDSYqNE9C+drIsIDaGuEkoi1Uxecv5cCcPB
         dlZ8sb6LwDa3N8w0FKKA/KTPie8JXqny8OLWyl65MxkngRfMVUHGS0YS8XA6vbtOfm+A
         q5zxjIye9yUErNT2Z5uxyGeTFvoddgVLVVxRXyKr1QSNG+oEd50eCqhQYbsB6Zc4Sfjs
         mhFbEEKhLNRj79LrmrCltylGvs63r5VNwQgTBklvnzB5uj0hxHaB3NXSIUNWpvbEG2W4
         JCCg==
X-Forwarded-Encrypted: i=1; AL+hErHLEsDhXWm9j1c0UFB7FYs6RLwrx/UviW5z/gmoRD4Z0XaZMTBbfxXx+uxn/D9ixrG3kTlVKbc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bf+oGCyWoOu9pch7L8jAMbFiqA+bBt3mwBns2wG74Am+jMI19
	4Efw5ptbLc448iwtp+PCi/vKwkA8CFC/MCFCVy+RW8mHqT5UwJ0EDHk=
X-Gm-Gg: AZFdTZcPgXYF3xEmcBdf+AGi6Sgz2jrLlXvJO4RzAcM1sjLhXhQdPkW2c3WgEDjrgZ0
	WYES1xIkbaDZcpedhPUDcr/GvmwRLbJ5WdMJhoPzSmtbB4mZB2gArQIo1PYuVOBe65+SsamZY6U
	TCnxcSw4UftJ1BFFKAesLVIeqUwd0iCNo45eNp9RbhT6/fbs4/B+r41DJ4pwd0gigXnzsTmpB7/
	vPmcdvB+CBEYYQWzEbfo6D1fOwSK7KQenwcnKusKEiukySbhXwG7dqGaeQ6ZCDUBG34VTYHMESi
	UNsbIgzlqRLp+ylPS3iB4MD5B9K3PyZBGfQTGfKUMIwe0GKBwgErfUpfEzi3skq2lqSyVEpMI+X
	7ijUmj0XCnZPjxSVw0dK5r9rM+/gFQmmIP4/ZdCZl2Ny6Cwze6R4y7dlKQ5Wl9CNKDJBdJZsk9M
	ZSBq88SV0WNUo+5XLQov2XzhU6qTu8CQcW2Hbi3uWb1Xxi/tuex1jRNxfAzNNna3oFKwKqaUzPH
	Y8EGzZHXytsC1p671A2weFPAxrAh5EWuwh2auMFBkP8ZmNLzFhgpB8O0TqrXGROLzFtc5rCqoWw
	pIA/rCIg9+y9mGIBvG+S/A0MV6wLGtA/m1pmFyENKwgAL4XNflaGKlNySon+5OCIMaib
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39742435a91.24.1796194875008;
        Tue, 01 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45824244a91.14.2026.12.01.23.01.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:01:14 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] interconnect: imx: Hold a device reference for main NoC QoS
Date: Wed,  2 Dec 2026 15:00:45 +0800
Message-ID: <179614499784.318.14935344223464085211.imx-icc-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Updated the commit message. No code changes.

v1: https://lore.kernel.org/r/20261201183829.474c6efd48b8.imx-icc@gmail.com/
Review: https://lore.kernel.org/r/aw71FFXhTWEVqUm0@SMW015318/

 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {
