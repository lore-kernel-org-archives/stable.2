Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029259;
	b=YSfVLCTYMZmB6MNtTb3oiBUAOv2c4sS9BAjhnU7vYQvyPqaa1/3kOqA7i/kYKYTMq1ko
	 ByY1hMcvAoefZGhLe4XvLf+8FVKEZBiC3jxCN2k+5kHrugPSmUJ7YOaxOjpaBfROfADIG
	 ZxenWyqUEhu90k3r0xL02DSBsjbS3wP3UDw8Ac6bdm7Jm761Y3eNWPEU27beZvW6GTZCN
	 rj2gX+HqAJPOfAd7DLlVJ+iF0lmDC9hpamu3Gv6neCtEQ8qUlzV9aT5QJyD+GucK0YhzZ
	 MVe5pwNB67XooYtDK8IamkQcFb63qgSaAkEiqxcIyUv3ciqGrBk69WA2qwilCJEUDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029259;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3mHVq4NeUyQBMEFcKY+eOWW2566pEcsN5r8g6JekWbk=;
	b=cBfYCOiwVaWclwhdsXDq50Sm2sxwkn/Qz9USX1I/KcZtjl7WiM87skVwOW08FDfCb97E
	 bQ9AEY/lELLEPXXFb4nUifEbbhm7yc99x687hOiIiv4KFTYEDbhjuTPPEGLxxaAVLJ0mN
	 FV0xTiG0PmOANe4BAJXcuEVCdzbo7OolfKkl2wVXzHT1n9vtSxAOFPUQVO/24IlltgLLD
	 m5Paluk1XHd/B90wzVjL7TsBShXFi9hHKa1Xags/Yiv48STZBDfCyiD4n9NKaZVmuKvvE
	 67YrN+snUFTHwn0h5EdKzGWBcxZVYSISGstKqp9N22kWoAJQveuJ66H333xa26fGB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2914C606A31C;
	Mon, 30 Nov 2026 09:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2914C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=3mHVq4NeUy
	QBMEFcKY+eOWW2566pEcsN5r8g6JekWbk=; b=bfOBk/LY+Z9W4aMXD8DX21inJs
	c7fpb/cIfQcDzjo1UObjPgCWTfWUoLi8xKyW/8pq7QTo9SpQgsUkyIr4X79Ale2F
	YEFlhMOw4fxv4F6SJYKQTNwp4fYLFIzvoxRYmYEu24eYQ1jcYlX18PKL/+iTleDk
	3nti9p+FByo5QxzhA=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCGjwI2Ow1rUstnAg--.23350S2;
	Mon, 30 Nov 2026 17:00:39 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] USB: serial: f81534: fix write urb reuse while still in flight
Date: Mon, 30 Nov 2026 17:00:37 +0800
Message-Id: <20261130090037.24537-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkCGjwI2Ow1rUstnAg--.23350S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrWxtF4xKF13Zry8ur48WFg_yoW5Kry8pF
	Z0gay5tFWDJa12krn8JF4Svr1rC3WrZFy7Wa47K3yYvryaya43Ka4vk34Yyr4ktr97urZI
	yF4jyrWDCrWUJwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4fMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJV
	W8JbIYCTnIWIevJa73UjIFyTuYvjxU4WSoDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUND2sMQkx5LgABs6

The driver uses the device's TX_EMPTY notification as the only gate for
reusing the single bulk-out urb.  That notification only tells that the
device transmitter has drained; it does not guarantee that the host has
retired the previous transfer, which is completed asynchronously.

When a TX_EMPTY block is received while the tty layer is submitting the
next transfer, the block is parsed in the bulk-in completion handler and
f81534_submit_writer() submits the same urb again:

  URB 00000000f03a9f3b submitted while active
  WARNING: drivers/usb/core/urb.c:379 at usb_submit_urb
  ...
  f81534_submit_writer
  f81534_process_read_urb
  ...
  f81534_submit_writer
  f81534_write

usb_submit_urb() rejects the urb with -EBUSY and the transfer buffer is
rewritten while the controller may still be using it.

Track whether the write urb is in flight and only reuse it after the
completion handler has run.  A TX_EMPTY notification received while a
transfer is pending is kept and the completion handler submits the next
transfer as soon as the urb is available.

Fixes: 0c9bd6004d25 ("USB: serial: add Fintek F81532/534 driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/f81534.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/serial/f81534.c b/drivers/usb/serial/f81534.c
index 8fc60c4d6166..13bd29d5075b 100644
--- a/drivers/usb/serial/f81534.c
+++ b/drivers/usb/serial/f81534.c
@@ -159,6 +159,7 @@ struct f81534_port_private {
 	struct work_struct lsr_work;
 	struct usb_serial_port *port;
 	unsigned long tx_empty;
+	unsigned long write_urb_active;
 	spinlock_t msr_lock;
 	u32 baud_base;
 	u8 shadow_mcr;
@@ -517,12 +518,22 @@ static int f81534_submit_writer(struct usb_serial_port *port, gfp_t mem_flags)
 	if (!test_and_clear_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty))
 		return 0;
 
+	/*
+	 * The TX_EMPTY token only tells that the device drained its
+	 * transmitter; the urb may still be owned by the HCD.
+	 */
+	if (test_and_set_bit(0, &port_priv->write_urb_active)) {
+		set_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty);
+		return 0;
+	}
+
 	urb = port->write_urbs[0];
 	f81534_prepare_write_buffer(port, port->bulk_out_buffers[0]);
 	urb->transfer_buffer_length = F81534_WRITE_BUFFER_SIZE;
 
 	result = usb_submit_urb(urb, mem_flags);
 	if (result) {
+		clear_bit(0, &port_priv->write_urb_active);
 		set_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty);
 		dev_err(&port->dev, "%s: submit failed: %d\n", __func__,
 				result);
@@ -1270,6 +1281,9 @@ static void f81534_process_read_urb(struct urb *urb)
 static void f81534_write_usb_callback(struct urb *urb)
 {
 	struct usb_serial_port *port = urb->context;
+	struct f81534_port_private *port_priv = usb_get_serial_port_data(port);
+
+	clear_bit(0, &port_priv->write_urb_active);
 
 	switch (urb->status) {
 	case 0:
@@ -1287,8 +1301,10 @@ static void f81534_write_usb_callback(struct urb *urb)
 	default:
 		dev_dbg(&port->dev, "%s - nonzero urb status: %d\n",
 				__func__, urb->status);
-		break;
+		return;
 	}
+
+	f81534_submit_writer(port, GFP_ATOMIC);
 }
 
 static void f81534_lsr_worker(struct work_struct *work)
-- 
2.34.1

