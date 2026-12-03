Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264706;
	b=frhovWeFhRIJ73c5R+bBvoGSxO4PAS82kzucUNTWxqtE96noNFLPRg191+Tz7WcjriJQ
	 Q6LNCSnqoXEAX0+Ghp3GxvVWlG/q8l1KzrzqBmeQTL526TuJI1y5KHCxpmlbsZ73VXZ/y
	 QnkIRPBMcWBtzye3F1F/3j0Fn0XRw1AXfeEKrv2f6imWVDJdUPb9bQRsjKPBu887NjFYh
	 OIyObpIvnnogAG8WHXeM4m8hCbhg+HdpV9IBQwumSbIJ3EMCv6lv+VIj9rH8JvmdK3Ndk
	 2GPzuIS4alQkA89D4kDiacJVZW4EdBHfWp8CUe1FmpC1AbDcux7FY89McHQyMYeeVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264706;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kkatH1QAX02pFKcY0FPLTAVE6oZBHUoogOatU1zmR2c=;
	b=XJ9MAJYWy0p82cXkFwr7pJho66mH1x0wQ0yh6uTZjWN5ABAzp8sgQcgxxWEjO8cFESPg
	 nCBg8kMqH1G2/dnL7WqsRTT7CtYuNIY0Ih1RIlCDnuzB7OAcd6HC7w0ZFk68JRyRX4xf+
	 rAABCMim2LfXtzYY1d8deAcUUGRkS21X5TDfF9xxVPIEpf2BLxrTvAg3XCiTCgdZbXthm
	 QOsDIOiRDwKEDjNpgeRQmdl0mGOYgulCSOix2uKFdabpHywsUCkB9EOB8LYl+4fWn9Xi9
	 HR14/aUJuIc9hurcuKeEGUnt9MN2WUZCUyFpkiiyKS1YTu+m6h7KiYVMs6gosdr0ODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B04C606A322;
	Thu,  3 Dec 2026 02:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B04C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=kkatH1QAX0
	2pFKcY0FPLTAVE6oZBHUoogOatU1zmR2c=; b=5Ry4jgdc7JH07AOicJ2WING6jv
	qLu4LAfL9wtGk5C2Mf6u8xOQYwN0+eaFv00eQx8HtX3HBDgsHN5zgxFql6ho6diP
	UtzRCVVJTvFYDDIPGW3yb7VYR0KqKmkqQ6juB2pbSyoV4Zg8EHlWiSmhD2hRQzXr
	SF0cS6zx+pohMbkRs=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkAWOwHY0hBrb39+Ag--.89S2;
	Thu, 03 Dec 2026 10:24:48 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Bluecherry Maintainers <maintainers@bluecherrydvr.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH v2] media: tw5864: Keep video state alive until the last file is closed
Date: Thu,  3 Dec 2026 10:24:24 +0800
Message-Id: <20261203022424.22126-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkAWOwHY0hBrb39+Ag--.89S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GF1Utry3GFW5Xw4fCFy8Zrb_yoWxGrW5pa
	95JFyYyay7tF4DCanrJw42gF95uan3X3yrGFWUGw10qrsxWFy8JrWfXFyUXFy8Xa97Cayj
	qFyYga1DWr45uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
	x0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73Uj
	IFyTuYvjxUgaL9DUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUQCWsQNsxXfwAAs3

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

Notes (codex-tw5864-lifetime-v2-final):
    Changes in v2:
    - Rebase onto media-committers.git next at d99d0a5a82f5 to address the
      Media CI application failure reported for v1. That tree still uses
      devm_kzalloc() in the code being replaced, while v1 was generated
      against a tree using devm_kzalloc_obj().
    - Keep the resulting driver source unchanged from v1. The target tree
      already provides kzalloc_obj(); only the patch base/context changes.
    
    v1: https://lore.kernel.org/r/20261202120303.15306-1-23159100078@stu.xidian.edu.cn
    
    Validation: strict checkpatch, git am without three-way fallback, tree
    comparison, and an x86_64 W=1 build of drivers/media/pci/tw5864/ with
    KASAN and lock debugging enabled. No hardware runtime test was performed.
    
    OpenAI Codex assisted with source analysis, fix preparation, rebase,
    commit-message drafting and validation commands. The requested work was
    to keep TW5864 state alive across unbind with open files and to rebase
    the fix for the Media CI target tree.

 drivers/media/pci/tw5864/tw5864-core.c  | 25 +++++++++++++++++++++----
 drivers/media/pci/tw5864/tw5864-video.c | 11 +++++++++--
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/media/pci/tw5864/tw5864-core.c b/drivers/media/pci/tw5864/tw5864-core.c
index 6ec8bce4ac4fef522fd7fe4522548348530527b4..1fd6e9ba256a2da413e046ba40f947044658f2cb 100644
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
 
-	dev = devm_kzalloc(&pci_dev->dev, sizeof(*dev), GFP_KERNEL);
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

base-commit: d99d0a5a82f54a169b45b81a5da8a0985008a205

