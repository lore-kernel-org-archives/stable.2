Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402706;
	b=tRtNVwf7Lc5l5umRN3/cr82kTmgTIGdGpFFAqgJML8z+9F0wWdCEif8/vVRYdDw5wnVF
	 kOszsx0WnAnfRrUJGlqszMraI3Q2vk+7RQfXKWMkYeeFEhAhDsy5hRgvLk46IyVo5Ixtw
	 hSFgVZI+rOyHkCKzdS/YjeTsS+SiBsncHmjDwHk32tW8gfEbCMNIBdlvujpq08y7pGcX5
	 IjwTGk2DPn1AKnrxgb/pn3OK44r0Nh7gLlFdlUxsWgI37TBU3gDIKYHAnV+hQpQ3fYM42
	 Cvn7QV8F133ZDml/nCAndB0hBjIebHafQFlkTu0HHDSbFP4VEVHx92We8eLRaKey+fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402706;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QiMsyPufjpyJA96/V6s8no9APbzYM5Qz88e9Gp65pQM=;
	b=bUfCEeg2ma0aCgc0d6m1k00wA8/BNa9/7bx+nB7qDsmhxDko3Zgm2rq+xxVq8EX4j2AD
	 fPeOORfkEcKW/2T2ZuFckEaEP4j3ahlP18L+6SSDWbuHj2yFrBf4Vkkfuzx0hQvQDtFVI
	 FFTCUqgFyYe3zmolCIgwoJjGxKHJFok3JRG6GKmkkSMB0N9yktZgGvfZwJmWnAyDZm9oo
	 HnSPo8jfBOpY6XA0gOTbigVH7za702jQT6N69l+WEmnb4lHJfcta40GeNynRABRtWAqBf
	 TEJ/YE+GINh5cZh8ymt7/MtOs/rpVA4KGDu9Q8DUIDivvLUl8pldU0UYt2EVGEUoEEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7953606A322;
	Fri,  4 Dec 2026 16:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7953606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=QiMsyPufjp
	yJA96/V6s8no9APbzYM5Qz88e9Gp65pQM=; b=hRCT5m9uVa05dgM6vmtKMRXK5M
	FA53WV6Ki8sx34jsfa81N3p7g0oCS6+5PVrUCq9wlDJqMi1vHaM/dyqHBV23W52H
	85DyQoAqs/1HRs31UmW0QdmQxf+zqtPpN/kO4xGLBxDCBIMMqpX2oTYcwx4z8C65
	VqxHSrBRb+VJjMVzA=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkD2+_4J7hJrVmSNAg--.16158S2;
	Sat, 05 Dec 2026 00:44:58 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-core: do not touch a removed adapter at frontend release
Date: Sat,  5 Dec 2026 00:44:57 +0800
Message-Id: <20261204170000.kern178-v5@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkD2+_4J7hJrVmSNAg--.16158S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWrWxJF47WFWkJry5CFyrtFb_yoW5trW5pa
	93JFW5KayUtw4kur1Dta17Zrn0vw48tay5Ga43Xa4Yyw4rJr97Kry8t34DWr1fGr97Ar42
	qwn2qFW3C3y7ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU3nNVDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sS11oNdgABsU

A frontend file descriptor that stays open across USB disconnect is
released after the driver has freed the adapter.  dvb_frontend_release()
then dereferences fe->dvb unconditionally:

  KASAN: slab-use-after-free in mutex_lock
  Write of size 8 at addr ffff88800aa30690
  ...
  dvb_frontend_release (dvb_frontend.c:2942)
  __fput (fs/file_table.c:512)
  ...
  kfree (mm/slub.c:6802)
  dvb_usbv2_disconnect (dvb_usb_core.c:1025)

dvb_frontend_stop() already records that the frontend was removed in
fe->exit before the driver releases the adapter.  Serialize the release
path with frontend_mutex and skip the media source teardown when
fe->exit is set: the media device has been unregistered by then, and
fe->dvb must not be dereferenced.

The debug statement at the top of the function is the other
unconditional user of fe->dvb; remove it, as this path can run after
the adapter is gone.

This replaces the earlier attempt to keep the whole dvb_usb_device and
its I2C adapter alive past disconnect; the release path only needs to
stop touching the adapter.

Fixes: 68ff5767ddc4 ("[media] media: dvb-frontend invoke enable/disable_source handlers")
Cc: stable@vger.kernel.org

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/media/dvb-core/dvb_frontend.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f382..bdedf6cc8a25 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -2927,8 +2927,6 @@ static int dvb_frontend_release(struct inode *inode, struct file *file)
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
 	int ret;
 
-	dev_dbg(fe->dvb->device, "%s:\n", __func__);
-
 	if ((file->f_flags & O_ACCMODE) != O_RDONLY) {
 		fepriv->release_jiffies = jiffies;
 		mb();
@@ -2939,14 +2937,24 @@ static int dvb_frontend_release(struct inode *inode, struct file *file)
 	if (dvbdev->users == -1) {
 		wake_up(&fepriv->wait_queue);
 #ifdef CONFIG_MEDIA_CONTROLLER_DVB
-		mutex_lock(&fe->dvb->mdev_lock);
-		if (fe->dvb->mdev) {
-			mutex_lock(&fe->dvb->mdev->graph_mutex);
-			if (fe->dvb->mdev->disable_source)
-				fe->dvb->mdev->disable_source(dvbdev->entity);
-			mutex_unlock(&fe->dvb->mdev->graph_mutex);
+		/*
+		 * dvb_frontend_stop() sets fe->exit before the driver frees
+		 * the adapter.  If the frontend was removed while this file
+		 * was open, the media device has been unregistered already
+		 * and fe->dvb is gone; do not touch it.
+		 */
+		mutex_lock(&frontend_mutex);
+		if (fe->exit == DVB_FE_NO_EXIT) {
+			mutex_lock(&fe->dvb->mdev_lock);
+			if (fe->dvb->mdev) {
+				mutex_lock(&fe->dvb->mdev->graph_mutex);
+				if (fe->dvb->mdev->disable_source)
+					fe->dvb->mdev->disable_source(dvbdev->entity);
+				mutex_unlock(&fe->dvb->mdev->graph_mutex);
+			}
+			mutex_unlock(&fe->dvb->mdev_lock);
 		}
-		mutex_unlock(&fe->dvb->mdev_lock);
+		mutex_unlock(&frontend_mutex);
 #endif
 		if (fe->exit != DVB_FE_NO_EXIT)
 			wake_up(&dvbdev->wait_queue);
-- 
2.34.1

