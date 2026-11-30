Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050900;
	b=tp8g6KjFOibUNBFeiOtMWpNPLhl80KzsBOwMbAcx9c9NdHz+HumZyNkImIF4Zs9NBnBs
	 v5HFFdyrY4bCHD/d3hcogSXOVo+rQvAvRRkdgTsylYM3oQfbynaO5PoU+Rqzq2ks/rJ3H
	 lBqYpjiBAiIK1D2XY2Bkq1QgX5cT1KcBKIJwaSsv2GCkrAnhT35SV4Ixu7yQHDHidAPxh
	 6TBYxMHM/Kdf1zPNm6cH63C/gX1FkCe2k9hV8jBLykScub3cy3oFHbJn9HrkE+csLii8N
	 cHzkXyTnB5PBv/uB9gmLK/3Dhm8uTDmEAdArnoG9z6dAK0cCsbI6TOdu8iVlpBrnixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050900;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=khF6m3T3BL/KBuCVaeWfkI1xSJI0F4tqGgRrw+LjnJI=;
	b=CMTqtFj7pvFJLuFNl70xAydTS67B9q2vxRkCarGvs8hJcFOla9I1LbgbeDNWX04QYIdI
	 ZU7Oc1wGfENkEs/d3bWXBDDd4Q9fU2t34JQpE0X09e83lQMvKoovJ+y5hOR7ZJBhmdjaB
	 ZBmvrkHDpmO02cSqHDT3qvkL3YM4KcenXfXNJUGKpxF0+1tYFUHFaG2rA/v7kGpyJxcHy
	 KjC9RKTgwud7TkbDy/STe/z6Otr7DTMvepl4NR2vyJe/7hb558OkBg8cQYeLVs3lRvUSF
	 /nN9gdWw/ztR/KkuzHAsCiwpOPRfKDk7SemoIZl1/PPyIF1TFyBszt8WOJ1C31k3KtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5BDE606A31C;
	Mon, 30 Nov 2026 15:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BDE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=khF6m3T3BL
	/KBuCVaeWfkI1xSJI0F4tqGgRrw+LjnJI=; b=xKv5MqeMhWYTgFQGeqa+dcjolb
	IGZD5vU3wXC2G+s0m55Lt/zC7IyPphlQ2Fa2uoFAgFGdBPkISiagJBCNXKP6t1Pg
	YqUANgNx9LbzT7OjVAG6L78hwAE7noB/q+RIdzTJSK80SJnmxCbrStuoFSBhcx+i
	meeFXfKWmI0NNmuGs=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCmrgG+jw1r0n1pAg--.23397S2;
	Mon, 30 Nov 2026 23:01:19 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] USB: serial: ti_usb_3410_5052: fix read urb resubmission at open
Date: Mon, 30 Nov 2026 23:01:17 +0800
Message-Id: <20261130150117.7301-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkCmrgG+jw1r0n1pAg--.23397S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ary7trWDWry5tw47GFykZrb_yoW8Zr43pF
	Z8trWYkFZ8trsIyws8JrsrZa45Can7tF9xZFyxX39IvFnxXw4fKw12grZxtrnxtrWFkryj
	qFsrtr4UCa90krJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWlnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUsg4SUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9reqAAAsy

A port that has been throttled keeps TI_READ_URB_STOPPED across close as
the read urb state is never reset.

During the next open(), ti_set_termios() is called before the port has
been started and would therefore restart the read urb, which is then
submitted a second time at the end of open():

	URB 00000000b0fe02b4 submitted while active
	WARNING: CPU: 0 PID: 1840 at drivers/usb/core/urb.c:379 usb_submit_urb+0x14c5/0x1790
	ti_usb_3410_5052_2 ttyUSB0: ti_open - submit read urb failed, -16

The failed submit also leaves the read urb running after open() returns
and, as the port is never marked initialized, close() will not kill it.

Fix this by resetting the read urb state before termios is applied so
that the read urb is only submitted once, after the port has been
started.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org	# 2.6.12
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/ti_usb_3410_5052.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/serial/ti_usb_3410_5052.c b/drivers/usb/serial/ti_usb_3410_5052.c
index b3f00e315815..c71f1feac588 100644
--- a/drivers/usb/serial/ti_usb_3410_5052.c
+++ b/drivers/usb/serial/ti_usb_3410_5052.c
@@ -653,6 +653,12 @@ static int ti_open(struct tty_struct *tty, struct usb_serial_port *port)
 	if (mutex_lock_interruptible(&tdev->td_open_close_lock))
 		return -ERESTARTSYS;
 
+	/*
+	 * The read urb is only submitted after the port has been started;
+	 * make sure termios processing below does not restart it.
+	 */
+	tport->tp_read_urb_state = TI_READ_URB_RUNNING;
+
 	tport->tp_msr = 0;
 	tport->tp_shadow_mcr |= (TI_MCR_RTS | TI_MCR_DTR);
 
-- 
2.34.1

