Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400899;
	b=BmC6R9UKu7c6XTcZYGEoAikK3cLAy1kRZqdPC+VAGMi2C1OWSfqGwtJWGbCgrk2rTwMP
	 E84kj+3MpshPnB8Ty9PapFaFn//hAERoIBqLiOkw2d3XYkE/ROXHWPYTK7XNcldYN9GSM
	 PNdin1AFBjpry3Ow4JZ74+iL0siIx85d973iU9JMQHZ7PUWjjHhjbMz8gQvg7E2/XsY6D
	 RM7Ss1vt/ERcV6dNdhHZg5CdJnXUzicauTO+UI54ZA5tJc2/N/6w1REGE0M9JvYCawM+Y
	 vC9iyQIraSI0qvgYOQbMpiq4VfpGjSdW+0GBIuk61AeHnQgY3aWZ3qdfsp9WamkcTWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400899;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nolsxlp+VAzurb+5siPUTiReaLnLGqIJjnB0v6BwAqM=;
	b=UCO+UDKGJdo52HlGhq5dc+ibbkBzzhRiKpPk+AnyyG5Tz9Y8Jn++lrCFU9hJaMkVfaGl
	 uh/6Z5Xkut7a9yRb+uEnqZ6kKn0mx8i2drBoenPEFovpLqZN/cfB9+xw/bwXa0w9vq4nf
	 zs6J8IBgIdiuelAX+YuqvCcuhsUQTSs2FKqoI9Cf//HiOo1rfALSq+hSEhlVkDpkFbZiE
	 N4P9ktMIMZlla8RyIqBvWCd3AFvDzwyVYdc2zfPj/art971B1CQ8lvH4pMEM/BwJqDnJU
	 n6swDY3Y8b6wAeg7i2H094tEeKqxPt4WwGWADew8lm/aMlDuDtm5z5LrgmJxk3+tDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BB64606A322;
	Fri,  4 Dec 2026 16:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=nolsxlp+VA
	zurb+5siPUTiReaLnLGqIJjnB0v6BwAqM=; b=edEw8ewTJ5Pid7+sUahZ7ONK95
	A7XgYBXqrUay8ii+Dpa9PyBf8ro/PlU/H7SBFvh4XxgytBPpTpVWRxkXyrEV9Smx
	WGwaO6EbETR6tI49fPduelM6PjlqIHxk/Ik0O/OOwuSOrYeQjuYmnEl6zz82Q6FC
	gznXzIx7coMm8W7R4=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCmrgH45hJrazmNAg--.44825S2;
	Sat, 05 Dec 2026 00:14:49 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Sean Young <sean@mess.org>,
	Antti Palosaari <crope@iki.fi>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] media: dvb-usb-v2: only cancel rc_query_work if polling was started
Date: Sat,  5 Dec 2026 00:14:47 +0800
Message-Id: <20261204161447.17000-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkCmrgH45hJrazmNAg--.44825S2
X-Coremail-Antispam: 1UD129KBjvJXoW7CryxWF48Aryftw1DAry5Arb_yoW8uF48pa
	9xGFWYkFWUJrWDGws8J3W7uFZ5G3Z7Ja45Cry7WwnrWr4rCa1UCry0kFy5KF1kJr95Zrya
	vrZ8XryDCrn8Cw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUV1CJUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sS11oKJwAAsD

dvb_usbv2_remote_init() initializes d->rc_query_work only when the
driver asks for IR polling, that is, when rc.query is set and bulk
mode is not used. dvb_usbv2_remote_exit() however cancels that work
whenever an rc device was registered.

Drivers which register an rc device but decode IR in their own
interrupt handler, for example lmedm04, never set rc.query, so the
delayed work stays zeroed and cancel_delayed_work_sync() trips the
flush_work() sanity check every time the device is disconnected:

  WARNING: kernel/workqueue.c:4409 at __flush_work+0x8ed/0xaf0
  ...
  cancel_delayed_work_sync
  dvb_usbv2_remote_exit
  dvb_usbv2_exit
  dvb_usbv2_disconnect
  usb_unbind_interface
  ...

The same condition, d->rc_polling_active, is set when the work is
initialized and scheduled and is already used by dvb_usbv2_suspend()
and dvb_usbv2_resume_common() to stop and restart polling. Use it to
guard the cancellation as well.

Fixes: 05752890411c ("[media] dvb_usb_v2: remote controller changes")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
index bd86d250433d..c714b37169d6 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
@@ -185,7 +185,8 @@ static int dvb_usbv2_remote_exit(struct dvb_usb_device *d)
 	dev_dbg(&d->udev->dev, "%s:\n", __func__);
 
 	if (d->rc_dev) {
-		cancel_delayed_work_sync(&d->rc_query_work);
+		if (d->rc_polling_active)
+			cancel_delayed_work_sync(&d->rc_query_work);
 		rc_unregister_device(d->rc_dev);
 		rc_free_device(d->rc_dev);
 		d->rc_dev = NULL;
-- 
2.34.1

