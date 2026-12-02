Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213035;
	b=rnF1QJqEH78C4siD1p89iWNdHHWZR2KZWRiOdoGKN6PtQIhooRPLgkEQ2Y10P4/W2k2x
	 HxQQ332eScCNKYy5A/Gc+OACtI0cC+OO/xgV3g4/BiASs+/DN8K+8D08YhAQSYCG3rUvf
	 CuvULdVTjWqQ8N3cQpsiYTVNRs9YCKCvpfGZE3nKVqc5ceUQvSusyhO6kAVy2SBy0xUXV
	 uQS0atL9a2X6+YjUnb7Yl5k31/jTFctchOQctqcp82MZZ9iJ+/YA7W4+GziG2BMxgRZ0s
	 lHA/l7sww2QA9Ej047NE1ZHlWgyFXI22owwSEYMnxJL8hro8+Wbo4hASOz2xWh4sMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213035;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HADXydiT/pZQBzzhX9RDVfJgO7Tu0tm/ef4Viz3X07w=;
	b=mjQz4vL36xfDT/xydm0Ez/fBgl2mSHnAb9GzqCK5OcgsjRYHwLrPzvePLHIA2wqC5wlk
	 sHK9kcQn4RsJxEFoRyOxlHzFlxTxViSAHwwSjbnVr6A3Pf7FpPAVXqQupf7VSZ4T20vTR
	 RCwN0H4+NBz3QPaDMMaxNjDJ4oramrBEo7G1QECxY+gWsF9x03Hb+eUDa/n8Akg/k3KNT
	 oOg4ED2bBuA+c61vK8HLr+FnYhXAQcvuHzSkK2AW1/q9D7+Vv28DDbDslCWtLWY5lQihs
	 eN8JAzPZrvsjMJ44If/K2E8hSbAdNdta2rsdk/mzxfef/6+nWoqqqauSiJWQGMi/Duw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D679B606A325;
	Wed,  2 Dec 2026 12:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D679B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=HADXydiT/p
	ZQBzzhX9RDVfJgO7Tu0tm/ef4Viz3X07w=; b=kxv30m5NCRyY4Fv5Gkm9Jshmjr
	5ZczvlAwuhEKqjG7aOrmRC/auLtRzFTsr0SkefSEg2y4VCcrfzEandddCgl11B16
	QuOBmNOWsMNVsacuBB8fgN/farz9uS2iqdhPFX4AQTh/DsfMHMkijzIOVEjV6xi+
	MRiaHmv+r2qbskhdI=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBWlvv3CBBrFIV3Ag--.3638S2;
	Wed, 02 Dec 2026 20:03:30 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Bluecherry Maintainers <maintainers@bluecherrydvr.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] media: tw5864: Keep video state alive until the last file is closed
Date: Wed,  2 Dec 2026 20:03:03 +0800
Message-Id: <20261202120303.15306-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkBWlvv3CBBrFIV3Ag--.3638S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GF1Utry3GFW5Xw4fCFy8Zrb_yoW7Xr1kpa
	9xXa4Yya47KF4Dua17Jw42gF95Zan3X3yrCrWUGw18trsxuFy8AryrXFyUJrW8Xa97CF4j
	qryjgF4UWr45uFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvlb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvj
	DU0xZFpf9x07j5txhUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUPCWsO4trEtAAAsv

Unbinding a TW5864 device while a video file is open can leave that file
pointing to freed driver state. The input, video_device, VB2 queue and
control handler are embedded in a devres allocation. Unregistering the
video nodes does not wait for all open files to be closed, but remove
frees the control handlers immediately and devres then frees the inputs.
Closing an old file or registering a new video node can consequently
access freed memory.

Allocate the parent independently of devres and free it from the
v4l2_device release callback. The references taken for registered video
nodes then keep the parent alive until all files have gone away. Release
each control handler and input mutex from the video_device release
callback, after file-handle and event cleanup has finished. Hold a PCI
device reference for the same lifetime.

Keep the initial V4L2 reference until probe failure or remove has finished
cleaning up the hardware, queues and buffers. Explicitly free the managed
IRQ before cancelling frame work so the handler cannot queue new work
after the work has been drained or outlive the parent allocation.

Fixes: 34d1324edd31 ("[media] pci: Add tw5864 driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/pci/tw5864/tw5864-core.c  | 25 +++++++++++++++++++++----
 drivers/media/pci/tw5864/tw5864-video.c | 11 +++++++++--
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/media/pci/tw5864/tw5864-core.c b/drivers/media/pci/tw5864/tw5864-core.c
index 7e38900f71c34f2d0cebd98b63fd5e5ca69ed0cd..1fd6e9ba256a2da413e046ba40f947044658f2cb 100644
--- a/drivers/media/pci/tw5864/tw5864-core.c
+++ b/drivers/media/pci/tw5864/tw5864-core.c
@@ -238,25 +238,35 @@ static void tw5864_timer_isr(struct tw5864_dev *dev)
 	}
 }
 
+static void tw5864_release(struct v4l2_device *v4l2_dev)
+{
+	struct tw5864_dev *dev =
+		container_of(v4l2_dev, struct tw5864_dev, v4l2_dev);
+
+	pci_dev_put(dev->pci);
+	kfree(dev);
+}
+
 static int tw5864_initdev(struct pci_dev *pci_dev,
 			  const struct pci_device_id *pci_id)
 {
 	struct tw5864_dev *dev;
 	int err;
 
-	dev = devm_kzalloc_obj(&pci_dev->dev, *dev);
+	dev = kzalloc_obj(*dev);
 	if (!dev)
 		return -ENOMEM;
 
 	snprintf(dev->name, sizeof(dev->name), "%s:%s", DRIVER_NAME,
 		 pci_name(pci_dev));
 
+	dev->pci = pci_dev_get(pci_dev);
+	dev->v4l2_dev.release = tw5864_release;
 	err = v4l2_device_register(&pci_dev->dev, &dev->v4l2_dev);
 	if (err)
-		return err;
+		goto free_dev;
 
 	/* pci init */
-	dev->pci = pci_dev;
 	err = pcim_enable_device(pci_dev);
 	if (err) {
 		dev_err(&dev->pci->dev, "pcim_enable_device() failed\n");
@@ -308,6 +318,11 @@ static int tw5864_initdev(struct pci_dev *pci_dev,
 	tw5864_video_fini(dev);
 unreg_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
+	v4l2_device_put(&dev->v4l2_dev);
+	return err;
+free_dev:
+	pci_dev_put(dev->pci);
+	kfree(dev);
 	return err;
 }
 
@@ -317,13 +332,15 @@ static void tw5864_finidev(struct pci_dev *pci_dev)
 	struct tw5864_dev *dev =
 		container_of(v4l2_dev, struct tw5864_dev, v4l2_dev);
 
-	/* shutdown subsystems */
+	/* Drain the IRQ handler before cancelling the work it can schedule. */
 	tw5864_interrupts_disable(dev);
+	devm_free_irq(&pci_dev->dev, pci_dev->irq, dev);
 
 	/* unregister */
 	tw5864_video_fini(dev);
 
 	v4l2_device_unregister(&dev->v4l2_dev);
+	v4l2_device_put(&dev->v4l2_dev);
 }
 
 static struct pci_driver tw5864_pci_driver = {
diff --git a/drivers/media/pci/tw5864/tw5864-video.c b/drivers/media/pci/tw5864/tw5864-video.c
index 0a08708e52b08283074db66611969312762182a8..593c01641c081c6c35e70209e4936a9052e71b94 100644
--- a/drivers/media/pci/tw5864/tw5864-video.c
+++ b/drivers/media/pci/tw5864/tw5864-video.c
@@ -918,11 +918,19 @@ static const struct v4l2_ioctl_ops video_ioctl_ops = {
 #endif
 };
 
+static void tw5864_video_release(struct video_device *vdev)
+{
+	struct tw5864_input *input = video_get_drvdata(vdev);
+
+	v4l2_ctrl_handler_free(&input->hdl);
+	mutex_destroy(&input->lock);
+}
+
 static const struct video_device tw5864_video_template = {
 	.name = "tw5864_video",
 	.fops = &video_fops,
 	.ioctl_ops = &video_ioctl_ops,
-	.release = video_device_release_empty,
+	.release = tw5864_video_release,
 	.tvnorms = TW5864_NORMS,
 	.device_caps = V4L2_CAP_VIDEO_CAPTURE | V4L2_CAP_READWRITE |
 		V4L2_CAP_STREAMING,
@@ -1190,7 +1198,6 @@ static int tw5864_video_input_init(struct tw5864_input *input, int video_nr)
 static void tw5864_video_input_fini(struct tw5864_input *dev)
 {
 	vb2_video_unregister_device(&dev->vdev);
-	v4l2_ctrl_handler_free(&dev->hdl);
 }
 
 void tw5864_video_fini(struct tw5864_dev *dev)

