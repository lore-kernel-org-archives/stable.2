Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312387;
	b=oRLvCnOqkCaw+JqxhaIT3BRUum5pALDrmkVtIvESBKryg4hwRAPehIaLNb+neH3r89NH
	 QKv+ZQU3oSHiR5GOB/+CYLs2YhoCJVFkyJa0bNNxaKPreXrPLJiLPs3yqQ3zm2wQyiaun
	 9vtNDUkQwmVEvyExmV5nrhUohjEnZ24u2C6hBM10jbyCMnkG0GZm51bdMUTEyRWlMVxd8
	 mkVpzgGqwPwVygKGKpPfBqgRCQMToQlSrHi1lPyfSedZG3SyHnyL5ZAgfjecFCeII1G8Q
	 3EWDT8UcE5qXsz1HiK2kWAlGqc2fICfysHNr6WX0qivtLdgrklWqN2flMm4Vk28mJ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312387;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0b/pwETqtN57lduZARSRALgWhw9cjHtdXp1o3xjHri4=;
	b=wUa61WVARK0mrZwCVg8+Lqety+/xk9GuFZ/+bllUR6SUUn8aIkuFDOSPvTCklyyR4EkG
	 oSXSSrQRdjixnmVByfcIRuMushNhaBG3BznItT0XKYobEMTSVWFOO/blZPM+7lvf7JHNM
	 zs76HQtueBRgdaJYLq/H7MYrqscW0xe+hajfkIMBPYtGU0RlLYqTzcoKBbRXwLA3mJA6P
	 EFwHspmWnde5rfSVbV3hA1O8tlEw8kJ1ULLeRtQLDLARGe7WNYilo84+YwjlC4jQ6yvJH
	 vRm2pFquoRBRyxlbk7n2z9WZ8n6KHvXKRUh3S0CJCJEoLPb5l1l9UPhKcR9JzG8bR3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0CFF606A31F;
	Tue, 15 Dec 2026 05:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=0b/pwETqtN
	57lduZARSRALgWhw9cjHtdXp1o3xjHri4=; b=i9ZUjz/4SpjqRXgGNn+I2jo/l2
	Km0VJC/3Uqr3snQYn1lg6Dzn+8O/+9xOaWj20FF8m1Dsq2V81+1TETeFPYAb6h19
	cfJPseHsedIxcITzz8tRaoUsioJZjxnOhTmrrZZ4+w0rm+R6nXLWg4Pe0fOiycVX
	KjsrHnPKxv5lsne98=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBmK8V5zyBrNQ9LAA--.6994S2;
	Tue, 15 Dec 2026 13:26:18 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] media: dt3155: keep driver data until the last V4L2 reference
Date: Tue, 15 Dec 2026 13:26:17 +0800
Message-Id: <20261215052617.37293-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBmK8V5zyBrNQ9LAA--.6994S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWw18tF4kCFy8XF1rtrWfAFb_yoW5Xw4kpF
	9xJa4YyFW3KF4UuwsrJF40vFyrCrZYv34rCF42kw1fKr9xAF97AFWxtryUtF1rXrZ7A3W7
	X347trWxWr4jyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8KZX5UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUIBWsgA2BfPQABsB

The video_device and v4l2_device are embedded in dt3155_priv. An
open file can outlive PCI removal, but the device-managed allocation
is released when the driver is detached. KASAN reported:

  BUG: KASAN: slab-use-after-free in v4l2_release+0x39a/0x410
  Call Trace:
   v4l2_release+0x39a/0x410
   __fput+0x408/0xb60
   task_work_run+0x170/0x260

Allocate dt3155_priv independently and free it from the v4l2_device
release callback. Drop the driver's reference after teardown and
when unwinding a successful V4L2 registration. If registration itself
fails, free the allocation directly.

The fix was compile-tested on x86-64 with W=1 on Linux 7.3.1.
No runtime test of the fix was performed.

Fixes: f91fccde35cd ("[media] dt3155v4l: embed video_device")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/media/pci/dt3155/dt3155.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/dt3155/dt3155.c b/drivers/media/pci/dt3155/dt3155.c
index b6ff0a608..9389f4f4b 100644
--- a/drivers/media/pci/dt3155/dt3155.c
+++ b/drivers/media/pci/dt3155/dt3155.c
@@ -483,6 +483,14 @@ static const struct video_device dt3155_vdev = {
 		       V4L2_CAP_READWRITE,
 };
 
+static void dt3155_release(struct v4l2_device *v4l2_dev)
+{
+	struct dt3155_priv *pd = container_of(v4l2_dev, struct dt3155_priv,
+					      v4l2_dev);
+
+	kfree(pd);
+}
+
 static int dt3155_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	int err;
@@ -491,13 +499,16 @@ static int dt3155_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
 	if (err)
 		return -ENODEV;
-	pd = devm_kzalloc_obj(&pdev->dev, *pd);
+	pd = kzalloc_obj(*pd);
 	if (!pd)
 		return -ENOMEM;
 
+	pd->v4l2_dev.release = dt3155_release;
 	err = v4l2_device_register(&pdev->dev, &pd->v4l2_dev);
-	if (err)
+	if (err) {
+		kfree(pd);
 		return err;
+	}
 	pd->vdev = dt3155_vdev;
 	pd->vdev.v4l2_dev = &pd->v4l2_dev;
 	video_set_drvdata(&pd->vdev, pd);  /* for use in video_fops */
@@ -559,6 +570,7 @@ static int dt3155_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	pci_disable_device(pdev);
 err_v4l2_dev_unreg:
 	v4l2_device_unregister(&pd->v4l2_dev);
+	v4l2_device_put(&pd->v4l2_dev);
 	return err;
 }
 
@@ -574,6 +586,7 @@ static void dt3155_remove(struct pci_dev *pdev)
 	pci_iounmap(pdev, pd->regs);
 	pci_release_region(pdev, 0);
 	pci_disable_device(pdev);
+	v4l2_device_put(&pd->v4l2_dev);
 }
 
 static const struct pci_device_id pci_ids[] = {
-- 
2.34.1

