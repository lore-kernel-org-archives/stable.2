Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.138.187.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661473;
	b=jVAQXImNZL3fgp2JvxyUb04hKBxsjQL5eZCkvimaAqk9qON/JKOa6QI1YwSbu7kZPExZ
	 mzmuzqRZdF4yvhXu7pthOPbFp441a9Vpz5i79KPJtRZNcfIEsTeGL5yMBm5ddTyYOFtWm
	 4858S/Co5JZ9mae0yEzUk7ER5rxjbXpO8P6W+uywneBj0050X/94yZumoXELpitLbGxDl
	 +4rsS20A50GVW/94RLYFaQSc9fkQ8GdQmZcoDi5h2wfcx25vapHLE6MpE+oyc84R9G9nG
	 lnUnl4c7s715Teslv/mpLD1Ad9q8PcfsmleP6GzI1iV/qvgR098cdDxIODOrC8Gza5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661473;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cNBlt3S1zI8ayf4ykdC+aUWZcD2dTR8lFVmmRJ8LKsI=;
	b=0WgU1+MZcYlR7wRKKzTU7+mQGDSQSU00i8dXmGCt4lZgB+taj12/DrpI3e9zPT0azNlL
	 qChWbkiUuKlgpeWBcZPk/HRsRTD/A6WiXnDyBle1DqwCW7ZfY1adZ0CNzVlnKVfOMSjuq
	 fphfIOIqtO1uQ4UxAD1rKSkyD7dQUIcMeAr/XxNSejoOVMnzL1dMA4rNUJGA7v+7KJnFA
	 /TfWKu65JEPJAk8a/d8AxQFoYNqJsykQiKli9548wWKzsftm0XO+ur9gV0sAxOtvOgr8E
	 ZrJc/Ro958Cjg+OV98yIiBRv8J9H1CU9ufbiYU8WY85wCf+7s59qIeyMltYGBG6K5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=168.138.187.110
Received: from sgoci-sdnproxy-2.icoremail.net (sgoci-sdnproxy-2.icoremail.net [168.138.187.110])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6F51606A32D;
	Sat, 19 Dec 2026 06:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F51606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=cNBlt3S1zI8ayf4ykdC+aUWZcD2dTR8lFVmmRJ8LKsI=;
	b=Oa00hEtGoFpKfQaM6xxubXxPtTtjwZoN+88a6Rni+dKVgVqus3v7AS1WVKxX+t
	keQPglL3LS4aD/JwjNuNhsxlr8AsiX64VzaPCOQbvrvTH/qBuvYUY6vpgJ36JwW9
	jIGBWhbieyvsmUdSOWFsbhBm8bdmCvJcMFQZ8I0A2iu0s=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBW3gAXIyZrK9UDAA--.9632S2;
	Sat, 19 Dec 2026 14:24:24 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] media: marvell: cafe: Manage the sensor clock lookup with
 devres
Message-ID: <179764594236.5948.390117952760919402@stu.xidian.edu.cn>
Date: Sat, 19 Dec 2026 10:05:42 +0800
X-CM-TRANSID:BrQMCkBW3gAXIyZrK9UDAA--.9632S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrW3ZF1rurWkXr47uryfZwb_yoW5ZF4UpF
	ZxWa4jkrWUXr4jva1DXa17ZFy5KFs3Kay7CryIywn3uasxCrZYyFW8AF1xXFykJrWkZa1U
	t3WUt3WUWrWUAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBK14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2jI8I6cxK6x804I0_JrC_JFyl8cAvFVAK0II2c7
	xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE
	2Ix0cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjc
	xK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY
	6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr
	I_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxG
	rwACjI8F5VA0II8E6IAqYI8I648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r
	47MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUjzBT7UUUUU=
	=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUMCWslR4FJoAABsh
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

cafe_pci_probe() discards the lookup returned by clkdev_create().
If sensor creation fails or the device is removed, the lookup keeps
pointing at the clock hardware embedded in the freed camera.

Register the lookup with devm_clk_hw_register_clkdev() and allocate
the camera with devm_kzalloc(). This drops the lookup before the
managed clock is unregistered and frees the camera last.

Propagate lookup registration errors. Initialize the file handle
list before sensor setup so mccic_shutdown() sees an empty list if
probe fails before video registration.

Fixes: 81a409bfd551 ("media: marvell-ccic: provide a clock for the sensor")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/platform/marvell/cafe-driver.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/marvell/cafe-driver.c b/drivers/media/platform/marvell/cafe-driver.c
index 22034df6cba9643f27b322efa78ee3b8af42d58f..9346898c1ebe8062e7d891896147abb0879e2a06 100644
--- a/drivers/media/platform/marvell/cafe-driver.c
+++ b/drivers/media/platform/marvell/cafe-driver.c
@@ -480,18 +480,21 @@ static int cafe_pci_probe(struct pci_dev *pdev,
 	struct mcam_camera *mcam;
 	struct v4l2_async_connection *asd;
 	struct i2c_client *i2c_dev;
+	char sensor_id[I2C_NAME_SIZE];
 
 	/*
 	 * Start putting together one of our big camera structures.
 	 */
 	ret = -ENOMEM;
-	cam = kzalloc_obj(struct cafe_camera);
+	cam = devm_kzalloc(&pdev->dev, sizeof(*cam), GFP_KERNEL);
 	if (cam == NULL)
 		goto out;
 	pci_set_drvdata(pdev, cam);
 	cam->pdev = pdev;
 	mcam = &cam->mcam;
 	mcam->chip_id = MCAM_CAFE;
+	/* Probe can call mccic_shutdown() before the sensor binds. */
+	INIT_LIST_HEAD(&mcam->vdev.fh_list);
 	spin_lock_init(&mcam->dev_lock);
 	init_waitqueue_head(&cam->smbus_wait);
 	mcam->plat_power_up = cafe_ctlr_power_up;
@@ -508,7 +511,7 @@ static int cafe_pci_probe(struct pci_dev *pdev,
 	 */
 	ret = pci_enable_device(pdev);
 	if (ret)
-		goto out_free;
+		goto out;
 	pci_set_master(pdev);
 
 	ret = -EIO;
@@ -555,8 +558,12 @@ static int cafe_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto out_v4l2_device_unregister;
 
-	clkdev_create(mcam->mclk, "xclk", "%d-%04x",
-		i2c_adapter_id(cam->i2c_adapter), ov7670_info.addr);
+	snprintf(sensor_id, sizeof(sensor_id), "%d-%04x",
+		 i2c_adapter_id(cam->i2c_adapter), ov7670_info.addr);
+	ret = devm_clk_hw_register_clkdev(&pdev->dev, &mcam->mclk_hw,
+					  "xclk", sensor_id);
+	if (ret)
+		goto out_mccic_shutdown;
 
 	i2c_dev = i2c_new_client_device(cam->i2c_adapter, &ov7670_info);
 	if (IS_ERR(i2c_dev)) {
@@ -580,8 +587,6 @@ static int cafe_pci_probe(struct pci_dev *pdev,
 	pci_iounmap(pdev, mcam->regs);
 out_disable:
 	pci_disable_device(pdev);
-out_free:
-	kfree(cam);
 out:
 	return ret;
 }
@@ -610,7 +615,6 @@ static void cafe_pci_remove(struct pci_dev *pdev)
 	}
 	cafe_shutdown(cam);
 	pci_disable_device(pdev);
-	kfree(cam);
 }
 
 
-- 
2.34.1

