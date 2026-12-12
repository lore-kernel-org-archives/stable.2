Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050471;
	b=eSszfCPYN2ZxPCMqbsewTCefBMP/h+LtZtpzO64EPmof/m6viizpyjFgCc56cIgTcHTP
	 WfVgY654vabkLc1ORI8VdvzLuJZNNnGv52heUpBgyBSEWjNnMNT+kQyPuUA4l4P3PZ/BG
	 regOhcvJJGbz3TXwz1An9Wx4ycqXuIbA2ReFfx1vW2QvX0W/6+GK3PmAs2a1BQfWWc+WY
	 T5LHyV9hk7E3rfoJvi/XXY1v6HF7S6LgdidX5WW+PrrLn+nXXnqF4KxdSYWgH2G5CrCs/
	 nZtadKdXpe6G6faGcvqVOzr+xcGPhMjenB01SuDudMTdRtIYVkj8NMuQrnFVoqdmzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050471;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zl1AnboZxNzBrUUd/AT65cNk83H1k0lp18BIJF37e24=;
	b=tbhlsFECYpmHx62INFFIOuu4h81IYtq7G8ncdp5IpVfdMf2jJjHSea2D0QYBSG7DTOMM
	 kDjdYkj6iiek2oakKvxfSXkd7KiIBE+oqNfyp4Nl/nDPQhHQnRGONRLRc/GK19vO+9TUo
	 rS03tP4NyWOSrIAVDTDRMh/7OE2rg1Ta9pEJcCF1d+BxGQPS8HZkkv8fPEdwmMMQNQ9nj
	 Ika4yBsNKuDbYGIqwzNgdCHMRjlmeqQoSMQK+9vq2SVaGkObsRPKusrrMMp6I+QtEGUNn
	 xAOHfJ01meUQoqVrM4N/7g4lTzBDab6WgdZYKtkkitC2KNr0uhr0YnTIwWNNoPzuRZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AEJVDj0B;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4CC606A31A;
	Sat, 12 Dec 2026 04:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AEJVDj0B
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa1e336;
	Sat, 12 Dec 2026 12:41:06 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] media: mtk-mdp: set drvdata before registering video device
Date: Sat, 12 Dec 2026 12:41:04 +0800
Message-ID: <20261212044104.2934732-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2688dff1c03a1kunm301678b410346d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUhKVktLHxkZSh9NT0hNSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=AEJVDj0BD+l1nNCCnE4ODYMCq8rcYwTRkr5QG+BXyIvYKFf+H7Z26tbGQ3L/I0n7D74C0l/bmhv5ToAVdoeyn5xWw4yS/exODHJiAt7SquyWDkUyGl9178xSbN0mETEpQx0lBwBucxXgdC1n9kq4Mr07DqaiQn4uMFpLzYI41yA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=zl1AnboZxNzBrUUd/AT65cNk83H1k0lp18BIJF37e24=;
	h=date:mime-version:subject:message-id:from;

mtk_mdp_probe() publishes /dev/videoN by calling
mtk_mdp_register_m2m_device() before the VPU side is set up:
mdp->vpu_dev is not assigned yet and platform_set_drvdata(pdev, mdp)
has not run.

v4l2_device_register(), called just before the m2m registration, has
already set the platform device drvdata to &mdp->v4l2_dev (it only sets
it when it is empty, drivers/media/v4l2-core/v4l2-device.c).  An open()
landing in this window therefore reaches mtk_mdp_vpu_register(), which
takes platform_get_drvdata(pdev) and uses it as a struct mtk_mdp_dev *
-- but it is a struct v4l2_device *.  Reading ->vpu_dev at that wrong
pointer loads from beyond the end of struct mtk_mdp_dev, into the
zeroed tail of the surrounding devres allocation, and yields NULL,
which vpu_ipi_register() dereferences:

  BUG: KASAN: null-ptr-deref in vpu_ipi_register+0x32/0xc0 [mtk_vpu]
  Call Trace:
   <TASK>
   vpu_ipi_register+0x32/0xc0 [mtk_vpu]
   mtk_mdp_vpu_register+0x51/0xa0 [mtk_mdp]
   mtk_mdp_m2m_open+0x77d/0x8d0 [mtk_mdp]
   v4l2_open+0x11a/0x250
   chrdev_open+0x159/0x370
  </TASK>

Move vpu_get_plat_device(), vpu_wdt_reg_handler() and
platform_set_drvdata() before v4l2_device_register(), so the video
device is only published with the VPU data in place;
v4l2_device_register() then finds drvdata already set and leaves it
alone.

The failure labels move with the code so that each error path undoes
exactly what the completed steps took: vpu_get_plat_device() holds a
reference to the VPU device (it looks the VPU up with
of_find_device_by_node()), so a failure of vpu_wdt_reg_handler() or
v4l2_device_register() now falls into a label that releases it with
platform_device_put() before the workqueues are destroyed, and a
failed mtk_mdp_register_m2m_device() undoes v4l2_device_register()
first -- it must not call mtk_mdp_unregister_m2m_device() because the
former frees its own state on failure.

Fixes: c8eb2d7e8202 ("[media] media: Add Mediatek MDP Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 .../media/platform/mediatek/mdp/mtk_mdp_core.c | 39 +++++++++++-----------
 1 file changed, 20 insertions(+), 19 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
mtk-mdp module built from an unmodified v7.3 source.  x86 has no MT8173
device tree, so three test-only modules provide the environment: one
registers the "mtk-mdp" platform device with a minimal device node, one
fakes the VPU platform device, and one holds the probe for 1.5 s with a
kretprobe right after vpu_wdt_reg_handler() returns, which is still
before platform_set_drvdata().  The natural window is the two statements
between video_register_device() and platform_set_drvdata(); it was not
tested by itself -- all runs used the window widened to 1.5 s.  A
userspace loop opened the published /dev/video2 in that window and
produced the report above in 3/3 runs.  With the fix applied the same
test gave no report in 1/1 run, and none of the 525 opens produced the
driver's "vpu_load_firmware failed" or "mdp_vpu register failed"
messages.  The patched run used a module built from this exact patch
(default and W=1 builds, no warnings); the failure-path rollback was
rechecked against the resources each completed step acquires.
checkpatch --strict is clean.  The publish/set_drvdata order is
unchanged on master 07aa4b02beee4a45, where the patch applies; the
master file differs from the tested v7.3 file only in two
devm_kzalloc_obj() lines (:113, :152), outside the patched hunks.

A reproducer is available privately on request.



diff --git a/drivers/media/platform/mediatek/mdp/mtk_mdp_core.c b/drivers/media/platform/mediatek/mdp/mtk_mdp_core.c
index c065cdede7b0..2ae82f2c897f 100644
--- a/drivers/media/platform/mediatek/mdp/mtk_mdp_core.c
+++ b/drivers/media/platform/mediatek/mdp/mtk_mdp_core.c
@@ -180,19 +180,6 @@ static int mtk_mdp_probe(struct platform_device *pdev)
 	}
 	INIT_WORK(&mdp->wdt_work, mtk_mdp_wdt_worker);
 
-	ret = v4l2_device_register(dev, &mdp->v4l2_dev);
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to register v4l2 device\n");
-		ret = -EINVAL;
-		goto err_dev_register;
-	}
-
-	ret = mtk_mdp_register_m2m_device(mdp);
-	if (ret) {
-		v4l2_err(&mdp->v4l2_dev, "Failed to init mem2mem device\n");
-		goto err_m2m_register;
-	}
-
 	mdp->vpu_dev = vpu_get_plat_device(pdev);
 	if (!mdp->vpu_dev) {
 		dev_err(&pdev->dev, "Failed to get vpu device\n");
@@ -209,10 +196,23 @@ static int mtk_mdp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, mdp);
 
+	ret = v4l2_device_register(dev, &mdp->v4l2_dev);
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to register v4l2 device\n");
+		ret = -EINVAL;
+		goto err_dev_register;
+	}
+
+	ret = mtk_mdp_register_m2m_device(mdp);
+	if (ret) {
+		v4l2_err(&mdp->v4l2_dev, "Failed to init mem2mem device\n");
+		goto err_v4l2_register;
+	}
+
 	ret = vb2_dma_contig_set_max_seg_size(&pdev->dev, DMA_BIT_MASK(32));
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to set vb2 dma mag seg size\n");
-		goto err_reg_handler;
+		goto err_m2m_registered;
 	}
 
 	pm_runtime_enable(dev);
@@ -220,16 +220,17 @@ static int mtk_mdp_probe(struct platform_device *pdev)
 
 	return 0;
 
-err_reg_handler:
-	platform_device_put(mdp->vpu_dev);
-
-err_vpu_get_dev:
+err_m2m_registered:
 	mtk_mdp_unregister_m2m_device(mdp);
 
-err_m2m_register:
+err_v4l2_register:
 	v4l2_device_unregister(&mdp->v4l2_dev);
 
 err_dev_register:
+err_reg_handler:
+	platform_device_put(mdp->vpu_dev);
+
+err_vpu_get_dev:
 	destroy_workqueue(mdp->wdt_wq);
 
 err_alloc_wdt_wq:
-- 
2.43.0

