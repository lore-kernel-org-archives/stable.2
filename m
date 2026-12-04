Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347634;
	b=RBPo/co+63xBdXDPCm+q7mbxNRl/0FCQZdDWVBhufcwaour/OilSAy3u60FYg3Vze85t
	 HvP1e2x20X9zJWb+vJjHcDzW8AtO+cblgl+52ykK27UILSow8Abhfv7Rk4Z5WWddDv4Ca
	 Wtph8nOAdMovHmAckwa2uMxzrgzTBgvePAuY9E8qMuhj3jMFfX50ODUZHCEoXNnXnF14r
	 8QA0jwRG9f+tPxo5KAFSv5oeESFsriEVO5+DJst1a867gBaHMeCvFOKdeVgrrPT/+YbF8
	 k5AhsaKkUilf4v2o3kHeoTJw+fZg6mNhooL5A9riSimZ1xzgK7tXH061izYBXFxvVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dw8QGoT/ywCva3yLhLmq+RiSSLmRijnbns1L67rmYws=;
	b=3qsTRtM9P0HhZPpCgvaAp3ZjYZ2ju1n1wVU7zwZGrTploEUzrWo2NgebMZwS4cCLLAVq
	 OVZgn33vLIn6ha8teFP+xmqfkIcNyUMJlXqJfP7S3We9W2z3l7WCQQPDe9Z86kzeBBbQO
	 dJpj9vpPpqwm4fX6TzzysO+NQdqFic1wHjbE9litqh3Zujed0DiWMhMl3Miq/ZfUZJAkl
	 aiF90WYQSorG6AsQQCSwMdxMlR8slnfrNyGnxYqFCj+OH4zlI3u+QYG5C50HFa9q9tj7g
	 RAzgc2cVWCKvzZAFJ5T2SBqAnRZwTISkXr1Gl2T05kpp12LcuA4LGR/8meaqL5WsdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KSe590k/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EF9606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSe590k/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3DE1F000CE;
	Fri,  4 Dec 2026 01:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347633;
	bh=Dw8QGoT/ywCva3yLhLmq+RiSSLmRijnbns1L67rmYws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KSe590k/b3OitXRKZbODBZMkUV9ZFhcxjbWgYSogJYT8B7LxIKljKvIW3wyn1SYA5
	 6W8BVEANwFcCNecWYCuipy6RjTj0jGew2z+JJzknnOal5qKtv4bZlXWyoX4fbquZ+B
	 ws+JBkc6bBUa/t/Euu5JavrOBfvcAwNWzgK4uaI4ljcUHCrSL7n8Jn/5DVERi09MjK
	 c6pfsaGReeBc6z7/DRQl7OR9v5ejdDRODuOieVfgw8JCwIPHR6BtqZYuwDmhd75QC9
	 BVqCcjwSjo5k8v3RYzpOfR3RBdhAlzi9LAOARgt0OlghBUeOkU6UC0RAwPstVeJy/q
	 tPaTTTbV4U5vg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wentao Liang <vulab@iscas.ac.cn>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
Date: Thu,  3 Dec 2026 20:27:11 -0500
Message-ID: <20261204012651.1629282-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120259-onboard-version-d1e8@gregkh>
References: <2026120259-onboard-version-d1e8@gregkh>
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

From: Wentao Liang <vulab@iscas.ac.cn>

[ Upstream commit af200e91c7b996177aa90981b2f0e794b085d43a ]

The firmware reference taken via rpi_firmware_get() is leaked when
either of the devm_clk_get() calls for the core or display clocks
fails, as both error paths return without releasing it.

Fix it by moving the firmware lookup below the clock lookups, so that
the reference is taken right before the firmware property is read and
released immediately afterwards.  The rpi_firmware_find_node() call
moves with it: the device node reference it returns would otherwise be
leaked by those same error paths.

The candidate was found by our static analysis tooling, and this change
was prepared with assistance from DeepSeek-V4.1-Flash and GPT-6.1-Sol.

Fixes: 2a001ca00ad5 ("drm/vc4: hdmi: Rework hdmi_enable_4kp60 detection code")
Cc: stable@vger.kernel.org
Suggested-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106092016.2282805-1-vulab@iscas.ac.cn
Signed-off-by: Maíra Canal <mcanal@igalia.com>
[ sashal: Moved the rpi_firmware_find_node()/get() block back after the core clock lookup, and the core clk_get uses a plain NULL name because the context differs from upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_hvs.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_hvs.c b/drivers/gpu/drm/vc4/vc4_hvs.c
index 4e74617e493e0..45a4733e69c8f 100644
--- a/drivers/gpu/drm/vc4/vc4_hvs.c
+++ b/drivers/gpu/drm/vc4/vc4_hvs.c
@@ -853,6 +853,12 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 		struct device_node *node;
 		unsigned int max_rate;
 
+		hvs->core_clk = devm_clk_get(&pdev->dev, NULL);
+		if (IS_ERR(hvs->core_clk)) {
+			dev_err(&pdev->dev, "Couldn't get core clock\n");
+			return PTR_ERR(hvs->core_clk);
+		}
+
 		node = rpi_firmware_find_node();
 		if (!node)
 			return -EINVAL;
@@ -862,12 +868,6 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 		if (!firmware)
 			return -EPROBE_DEFER;
 
-		hvs->core_clk = devm_clk_get(&pdev->dev, NULL);
-		if (IS_ERR(hvs->core_clk)) {
-			dev_err(&pdev->dev, "Couldn't get core clock\n");
-			return PTR_ERR(hvs->core_clk);
-		}
-
 		max_rate = rpi_firmware_clk_get_max_rate(firmware,
 							 RPI_FIRMWARE_CORE_CLK_ID);
 		rpi_firmware_put(firmware);
-- 
2.53.0

