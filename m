Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574305;
	b=Aua/RWXeVDVu+NgfVhrQ6A7M+RjtHX8ESqbsJDj0EVmxw7P5bIu3v3OlJmxhE6T04PtM
	 5SFdvDR4XWHxfXXa4DiWc0lRc8i1ghLMrlgzI51QG6rPpvIJllk/hvghU261KNEZFmCPB
	 NUs9+RXXSHYy/YlXY+GHiF+9b9Fd1v+Cty+5bRcl8laUJfVa0tlLjoKLfAziMp4ToBkr5
	 w9OFAK7uyUmHmDtKCc7Duko9IwC8MJv4y8PUeIPNaGlM1nxWeMnVsgkbTmnCURSC2zXlf
	 egZK6oi5sD2VU3q/u3hSCNatJCTUWISSvk6nvx6OW1sF2TbU6Sb4kL8NWneIm3gwpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574305;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uz+gW5dXkWlZe7SjmpK6ZcJEcGgDSJqACG8tiC8rshc=;
	b=y53TXpa5RgBNNxjulvXJy+L/+MZQbBHfdsEYE+ABiJOlF25EtlxOa2pybBSCICmSImva
	 uYwGvZkwzerJGo29L+eowwyBHr0085RuKeX7sKL9UXZXDcplrbtm8MUu577zj0Jyitydx
	 v1RG1E93E2x5I75bY8NWWJ/cLov/EmLB6PnjoqhB7/T/aJcBpxOhXvjrfSmi0bZS+abrE
	 /gKyHdd7sybx8g/BCgfqsZ4OF0DT5SLnFO+sZFoRtTrIR29RdA1cMB2iP8K7QvOT0IMOE
	 a0uxteZ1kBZJ/RIJic0WH7j30qzByPoet5gnAYdJVxjIlbmZY+6Er3WCfijTiz4gLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 574A3606A31F;
	Sun,  6 Dec 2026 16:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=uz+gW5dXkW
	lZe7SjmpK6ZcJEcGgDSJqACG8tiC8rshc=; b=SZw3mRx+J2cHO5hU1/PthpMr8M
	KiJYxYy/mvYeRlwV95BXtUMoG1Ymtd4FUp8GfN6EbLakBJ9qOZnnj8toTCVzj+a2
	/XALENxPo7mkDaImldq1av4N/S1iTW+kR7g8X/8+iRR/nULuLC6b8VrC2ykEThTQ
	bRLIB5ZJsjZYMTxhE=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAWO5FcjBVrK3EAAA--.386S2;
	Mon, 07 Dec 2026 00:25:01 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v3] USB: serial: mos7840: fix use-after-free in write path
Date: Mon,  7 Dec 2026 00:25:01 +0800
Message-Id: <20261206162501.2655-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAWO5FcjBVrK3EAAA--.386S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtFWUurW8Xr15uFW3GrWxZwb_yoW7Kr1Dpa
	y5Kw4UtryDJw4UGw1DJan0va1UKa1rXFW7ur17t39xZr1Sy34S9wn7Cr90yF1UZr97KFyf
	tr1vvrZI9r1UJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUk9mRDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14JDAAAsJ

The write URB pool is allocated at open() and freed at close(), but the
TTY line discipline can still invoke the driver write() callback after
close() has returned.  tty_release() calls the driver close() before it
cancels the flip-buffer work, so a port that is still processing
received data can flush pending echo characters to the driver and
dereference the freed URBs.

A KASAN slab-use-after-free was observed in mos7840_write() while
reading the transfer buffer of a freed urb, followed by an "urb
submitted while active" warning when the same freed urb was resubmitted.

Allocate the write URB pool at port probe and free it at port removal,
after the URBs have been killed, so that the URBs live as long as the
port does.  The write callback can then run at any point up to port
removal without touching freed memory.

The issue was found by exercising the driver with a virtual USB device
during automated testing.  The change has only been compile tested; no
physical device was available for runtime testing.

Fixes: 3f5429746d91 ("USB: Moschip 7840 USB-Serial Driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v3:
- Drop the close()/open() poisoning added in v2.  No other usb-serial
  driver poisons private URBs, and usb_serial_generic_close() only kills
  port->write_urbs, so gating post-close writes is not the driver's job.
  This also removes the window where a failed open left the pool
  unpoisoned.
- Keep the pool lifetime change and the uninitialized status fix.

Changes in v2:
- Point Fixes at the initial driver commit, which already allocated the
  pool at open and freed it at close.
- Set status to -ENOMEM before the new probe error jumps.
---
 drivers/usb/serial/mos7840.c | 72 +++++++++++++++++++-----------------
 1 file changed, 39 insertions(+), 33 deletions(-)

diff --git a/drivers/usb/serial/mos7840.c b/drivers/usb/serial/mos7840.c
index ef803e74ab4b..b2ce3ee80338 100644
--- a/drivers/usb/serial/mos7840.c
+++ b/drivers/usb/serial/mos7840.c
@@ -500,30 +500,12 @@ static int mos7840_open(struct tty_struct *tty, struct usb_serial_port *port)
 	struct moschip_port *mos7840_port = usb_get_serial_port_data(port);
 	struct usb_serial *serial = port->serial;
 	int response;
-	int j;
-	struct urb *urb;
 	__u16 Data;
 	int status;
 
 	usb_clear_halt(serial->dev, port->write_urb->pipe);
 	usb_clear_halt(serial->dev, port->read_urb->pipe);
 
-	/* Initialising the write urb pool */
-	for (j = 0; j < NUM_URBS; ++j) {
-		urb = usb_alloc_urb(0, GFP_KERNEL);
-		mos7840_port->write_urb_pool[j] = urb;
-		if (!urb)
-			continue;
-
-		urb->transfer_buffer = kmalloc(URB_TRANSFER_BUFFER_SIZE,
-								GFP_KERNEL);
-		if (!urb->transfer_buffer) {
-			usb_free_urb(urb);
-			mos7840_port->write_urb_pool[j] = NULL;
-			continue;
-		}
-	}
-
 /*****************************************************************************
  * Initialize MCS7840 -- Write Init values to corresponding Registers
  *
@@ -699,13 +681,6 @@ static int mos7840_open(struct tty_struct *tty, struct usb_serial_port *port)
 
 	return 0;
 err:
-	for (j = 0; j < NUM_URBS; ++j) {
-		urb = mos7840_port->write_urb_pool[j];
-		if (!urb)
-			continue;
-		kfree(urb->transfer_buffer);
-		usb_free_urb(urb);
-	}
 	return status;
 }
 
@@ -751,14 +726,6 @@ static void mos7840_close(struct usb_serial_port *port)
 	for (j = 0; j < NUM_URBS; ++j)
 		usb_kill_urb(mos7840_port->write_urb_pool[j]);
 
-	/* Freeing Write URBs */
-	for (j = 0; j < NUM_URBS; ++j) {
-		if (mos7840_port->write_urb_pool[j]) {
-			kfree(mos7840_port->write_urb_pool[j]->transfer_buffer);
-			usb_free_urb(mos7840_port->write_urb_pool[j]);
-		}
-	}
-
 	usb_kill_urb(mos7840_port->read_urb);
 	mos7840_port->read_urb_busy = false;
 
@@ -1521,7 +1488,9 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 	struct usb_serial *serial = port->serial;
 	unsigned long device_flags = (unsigned long)usb_get_serial_data(serial);
 	struct moschip_port *mos7840_port;
+	struct urb *urb;
 	int status;
+	int j;
 	int pnum;
 	__u16 Data;
 
@@ -1542,6 +1511,23 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 	mos7840_port->port = port;
 	spin_lock_init(&mos7840_port->pool_lock);
 
+	/* Initializing the write urb pool */
+	for (j = 0; j < NUM_URBS; ++j) {
+		urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!urb) {
+			status = -ENOMEM;
+			goto error;
+		}
+		mos7840_port->write_urb_pool[j] = urb;
+
+		urb->transfer_buffer = kmalloc(URB_TRANSFER_BUFFER_SIZE,
+					       GFP_KERNEL);
+		if (!urb->transfer_buffer) {
+			status = -ENOMEM;
+			goto error;
+		}
+	}
+
 	/* minor is not initialised until later by
 	 * usb-serial.c:get_free_serial() and cannot therefore be used
 	 * to index device instances */
@@ -1696,6 +1682,13 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 
 	return 0;
 error:
+	for (j = 0; j < NUM_URBS; ++j) {
+		urb = mos7840_port->write_urb_pool[j];
+		if (!urb)
+			continue;
+		kfree(urb->transfer_buffer);
+		usb_free_urb(urb);
+	}
 	kfree(mos7840_port->led_dr);
 	usb_free_urb(mos7840_port->led_urb);
 	kfree(mos7840_port);
@@ -1706,6 +1699,19 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 static void mos7840_port_remove(struct usb_serial_port *port)
 {
 	struct moschip_port *mos7840_port = usb_get_serial_port_data(port);
+	struct urb *urb;
+	int j;
+
+	for (j = 0; j < NUM_URBS; ++j)
+		usb_kill_urb(mos7840_port->write_urb_pool[j]);
+
+	for (j = 0; j < NUM_URBS; ++j) {
+		urb = mos7840_port->write_urb_pool[j];
+		if (!urb)
+			continue;
+		kfree(urb->transfer_buffer);
+		usb_free_urb(urb);
+	}
 
 	if (mos7840_port->has_led) {
 		/* Turn off LED */
-- 
2.34.1

