Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573535;
	b=mt6lmuxYWWwjB7EbCyaYQAYfv1weRROVwcP8QBlrGxTUXfT2SjWaZkxca9NbV6xDM7tv
	 yVIl807yfiB39jtOd4yesClx3lsZqXZtea5WBNOFCJdKyBhLVVbWlnk0xniajAikPHLSP
	 JC9O+NVuOgaZT0r8i359EiPasyGnMpfcLQS2eEn4Sdc9Fhk9aB0LFjZ8A0hmMTRSb5aiT
	 rY+poigLuZUhtyNH4lBqBtEP7WWjRVJ47D1gj8KWyM1UDabW/iOt/4MKpOX6hOTy5f+oL
	 J4geMDqU+s7aP4+DNbWx93qQtIX2iQDjCVDv8VN7mCUYN0Y9ciZjnF+miSPWA/mb30A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573535;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=N9H5IM6f388nw1E0PhphzNZsMFO6of+a4+ljKic/DeM=;
	b=iWILEwaj9m0dFTo2ybfCMTgQVVv+kLRs9NyTHcy3tNEzcrXDfoMwSzu2VZCbstWF7brH
	 n5yklLtu6M0lkJO2jKMP6TfUgTLUlSozieSSXXJuD6ip4gCh/gf/2azaCex2dBexy2v9B
	 OWYRnRbefPDwlKvGRKRC0v5ld1n1k7H9t76/vrTk2e8u/eVoaVvbfgXlkIqkgjfivCASm
	 F4ITPvANgzP6X+eO+ek4MS3n6MifqEhTG0Rx5YQwd557lLGnXDz0DGZQPHQ1H+AZFE38/
	 /vAfIWJaHnuX6XyC656n83yu7Tt5mrR+b5KitJucOoS4OFN0OJK5dcHOI20gt2OJY2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF85F606A31F;
	Sun,  6 Dec 2026 16:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF85F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=N9H5IM6f388nw1E0PhphzNZsMFO6of+a4+
	ljKic/DeM=; b=z2sD9TxxEkXAQOoIVC2HsTWkJ51R1549ERVgMuam3EVxI/4iEG
	xm/9kvCQS3sj3/1jGV6wDjqnPNZxPDcAbrVLvNcAl2n+C7nARF4taeehlCNxVik2
	QhchDSyV8GcdGBtZm+a2bLmE/sw+skyVrPPN842lrXmDKnfaM9wbDOYkE=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDG75VXiRVrl1gAAA--.350S2;
	Mon, 07 Dec 2026 00:12:07 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Sean Young <sean@mess.org>,
	Antti Palosaari <crope@iki.fi>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] media: dvb-usb-v2: initialize rc_query_work for all rc devices
Date: Mon,  7 Dec 2026 00:12:06 +0800
Message-Id: <20261206161206.17797-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204161447.17000-1-25031212351@stu.xidian.edu.cn>
References: <20261204161447.17000-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDG75VXiRVrl1gAAA--.350S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4UZryfWF4fCr47Xr47Arb_yoW5XFyUpa
	y3GFWYkFWUGrZxCws8Xw18W3Z5W3Z7AFyUAw4agwnrWw4ru3ZrCry0kFW5tF1kGrWvva4F
	vF90gayDCFn8Cw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUssjjUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14IBQAAsB

dvb_usbv2_remote_init() initializes d->rc_query_work only when the
driver requests IR polling, while dvb_usbv2_remote_exit() cancels that
work whenever an rc device was registered. Drivers which register an rc
device but decode IR in their own interrupt handler, such as lmedm04,
never request polling, so the delayed work stays zeroed and
disconnecting the device trips the flush_work() sanity check:

  WARNING: kernel/workqueue.c:4409 at __flush_work+0x8ed/0xaf0
  ...
  cancel_delayed_work_sync
  dvb_usbv2_remote_exit
  dvb_usbv2_disconnect
  usb_unbind_interface
  ...

Initialize the work item as soon as the rc device is registered, so
that the exit path can keep cancelling it unconditionally. Cancelling
an initialized but never queued work item is a no-op.

Gating the cancellation on d->rc_polling_active would not work: the
polling worker itself clears that flag when rc.query() fails, which is
what happens while the device is being disconnected, so the exit path
could skip waiting for a worker that is still running.

Fixes: 05752890411c ("[media] dvb_usb_v2: remote controller changes")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
v2:
- Initialize rc_query_work unconditionally instead of gating the
  cancellation on rc_polling_active: the polling worker clears that
  flag itself when rc.query() fails, so the exit path could skip
  waiting for a worker that is still running.

 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
index bd86d250433d..c97e6abd2d38 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
@@ -161,11 +161,14 @@ static int dvb_usbv2_remote_init(struct dvb_usb_device *d)
 
 	d->rc_dev = dev;
 
+	/*
+	 * Initialize the work item even for devices which do not use
+	 * polling, so that it can always be cancelled on disconnect.
+	 */
+	INIT_DELAYED_WORK(&d->rc_query_work, dvb_usb_read_remote_control);
+
 	/* start polling if needed */
 	if (d->rc.query && !d->rc.bulk_mode) {
-		/* initialize a work queue for handling polling */
-		INIT_DELAYED_WORK(&d->rc_query_work,
-				dvb_usb_read_remote_control);
 		dev_info(&d->udev->dev,
 				"%s: schedule remote query interval to %d msecs\n",
 				KBUILD_MODNAME, d->rc.interval);
-- 
2.34.1

