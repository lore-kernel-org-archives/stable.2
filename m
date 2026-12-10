Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925777;
	b=XlZw5eJDEGlCfUbP6LAC81G14GT5Z05RKDRgx28gN4tzdD/1gV9Pi+18BwPBKmfwX8/1
	 Ioo0lmdirUbuV0ty+awraArlBQCtqiCQB002GKFMqtGHvHkT+j12+xx8yWIdRrSXox347
	 r90XwJK5BI2jVLEnaGEwn/YYuk3C82kVGQESQo5M3WFdc0D2s6AsgUDkn5T0Havb7f242
	 l5ypxi+RFvukCEO/avDRpmSMma2D5g040dgaM/AbSR2NhU78YhiL39zv07hf+rkqJkE7M
	 F51jGkiqx7IR8zeCvjkfhbmIRNHeUsKuip5C/qqlTew/cGLC3t4esoSGW8OpPw9epEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T6+IUE2RiXoUmYWjVMkpgyjhijsKYJJAj8OhsFsRRJs=;
	b=o4wnM9mgLO6XL8Rm/du7TFQEDhqmzFDZyrVjjyqrj95fKoQBLRjztNWIkupdFTWhnSD7
	 rCH6oGdD2pdXEoHYq5IL/q/OTO/8V7rhvTfaG6Hr9/7BV7Hj7ZrTRlpl4NaR7a6sM+0DG
	 Qt3Yzvsd0/Q3GC9EYDc9APxV8mKQPp4EqYE3Zn414hHG5Jme6O0Lwp0rKuhO8mdvSTnIG
	 V7injn9VKcm1o8uPo8Zf6YbZpcv4pvITzUs2REDrY4xaeKnmiKuNQMEjO2ezIOmndeU9m
	 wzaaNESL/Kni5h4I2JY42sLMvTfp5qUIsekS74g9+J+pxScE8SOn9XAEXDbtR05UyaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYXKmJyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A742606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYXKmJyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A451F0092B;
	Thu, 10 Dec 2026 18:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925776;
	bh=T6+IUE2RiXoUmYWjVMkpgyjhijsKYJJAj8OhsFsRRJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DYXKmJyfXopkZSMkXgD+5hGETJOKpLcKxsHO/a1P/LbZlNZub/P/xxMA8XH0S4PB6
	 CbZ8ue/8qMTFYXaJhtY0QpvXigv8mnDKr0weFZaogc7ayNDWKD7mi4h+G46DvWIHOt
	 8AtUhzUOTyruhxF3quacxFHqE4BGcjulFK64rAbLfBajB4c4wSHk2ZQU2XngArQmQx
	 m41UGG3C/syaW7SWBR7S8bpDJYma4u6QGD302tWN1udFr3nueXOoXJaGPB/Oa99+Xa
	 0SCPzaZmFEPdGwlbo6Z/TtTs4PeRVqEab1Eb6jupJxaYNHgrODoj/bNLVIdF3Rte2G
	 +3UriaUfd77dQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Xu Yang <xu.yang_2@nxp.com>,
	stable@kernel.org,
	Frank Li <Frank.Li@nxp.com>,
	Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data
Date: Thu, 10 Dec 2026 13:02:54 -0500
Message-ID: <20261210180230.3995779-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121043-cherisher-hatchback-cced@gregkh>
References: <2026121043-cherisher-hatchback-cced@gregkh>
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

From: Xu Yang <xu.yang_2@nxp.com>

[ Upstream commit ce05cc49d8c4d41549f53c382a1588a43cb1c0be ]

When cdns_imx_remove() calls of_platform_depopulate(), the child
platform device is destroyed. platform_device_release() then calls
kfree(pdev->dev.platform_data), but cdns3-imx assigns a pointer to
a static global variable as platform_data, so kfree() on it triggers
a kernel panic.

[   56.809541] Call trace:
[   56.811982]  kfree+0x44/0x398 (P)
[   56.815300]  platform_device_release+0x24/0x4c
[   56.819747]  device_release+0x3c/0xa0
[   56.823413]  kobject_put+0xa0/0x120
[   56.826906]  klist_children_put+0x18/0x28
[   56.830920]  klist_prev+0xb4/0x1c0
[   56.834325]  device_for_each_child_reverse+0x7c/0xc8
[   56.839294]  of_platform_depopulate+0x34/0x80
[   56.843664]  cdns_imx_remove+0x34/0xcc [cdns3_imx]

Fix this by iterating over child devices and clearing platform_data
to NULL before of_platform_depopulate() is called, preventing the
invalid kfree().

Fixes: ff6d6e6c6778 ("usb: cdns3: imx: add glue layer runtime pm implementation")
Cc: stable@kernel.org
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Peter Chen <peter.chen@kernel.org>
Link: https://patch.msgid.link/20261019084944.2051097-1-xu.yang_2@oss.nxp.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Replaced device_is_compatible() with a direct comparison to &cdns_imx_pdata in the int-returning cdns_imx_remove() callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/cdns3/cdns3-imx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/cdns3/cdns3-imx.c b/drivers/usb/cdns3/cdns3-imx.c
index 59860d1753fd5..ccc549466420e 100644
--- a/drivers/usb/cdns3/cdns3-imx.c
+++ b/drivers/usb/cdns3/cdns3-imx.c
@@ -222,8 +222,18 @@ static int cdns_imx_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct cdns_imx *data = dev_get_drvdata(dev);
+	struct device_node *node;
 
 	pm_runtime_get_sync(dev);
+	for_each_child_of_node(dev->of_node, node) {
+		struct platform_device *child = of_find_device_by_node(node);
+
+		if (!child)
+			continue;
+		if (child->dev.platform_data == &cdns_imx_pdata)
+			child->dev.platform_data = NULL;
+		put_device(&child->dev);
+	}
 	of_platform_depopulate(dev);
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
 	pm_runtime_disable(dev);
-- 
2.53.0

