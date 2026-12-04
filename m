Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404820;
	b=WPKAlZ+NHGoynN0Zl/0SqIzXjW4TB8EKgyyLyVVc+yRd6aL80fVf0MPXrqOtQqPpFoTK
	 5Bi28oVvAYka1q1bai4iwo/I3ySRK0w1tkBeumELCJsYbUNMIZwUueMk8uick0Nozw5sU
	 OrzRhmvP12yiaVRMOg822+EpROiCSTCbHaiKmrC/1TbWqaqrr86Qj7FPQGX9eU7iJXSqh
	 EihxLJXzyfsCP2vc//kRQ1pbVFf4efJvkPqyXpoTuBqseA0wkgGKg0OCNZx9UUxDRP1jv
	 mv0k2+H6Gl1/Hl/fp6a9JzSHmZ8/BOwT/XXrUmz5bUYUDz+S7Lvbo34FQOIH28DO9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404820;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3aiTMSQ0o/rx6VLIJIkiK/Cn96foFRBud1C3HuAd+Vk=;
	b=K/GQyLymjIYi66jruuK/MDrTOsuEEnI4IARcu3WMYzLMTH0nQOG0ocPPbbhuJoM9pyzA
	 YSaOfvh/WgX8zNbNzjhqwFgzyb7qPBlp6Blv0Zm2gOi4wXLavALS/JJxjSnBAXgFS1V4b
	 QSW+c4bbvHu+sd8DTg9RKvtsCIbuOVM4FbLT2jU3WA7QgDkoliavsP6DjSfvDHAQZZ77W
	 LShx5lYihLZGBAm9t/y+9D5o5ABo06OY3lcqx681f2luqn0sJCgHbpykwuzmUr+KuIdg3
	 rvbg+a1KGrXAbEYGjoNytkITGWcMlkeBRijI6e3P8mnSkOO0T253xnJiFmgD7vGZEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7306C606A33F;
	Fri,  4 Dec 2026 17:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7306C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=3aiTMSQ0o/
	rx6VLIJIkiK/Cn96foFRBud1C3HuAd+Vk=; b=7RfcqZ+u/BkSbHm8KW5woZJz0N
	JxM3yxQltDkh2f3MsqDIt9EWH85kzNcC0b4hfqXsEK3Gr7KrO77rLzbp2U5ca8u3
	JJF5bb6GUX0quDi4I2MC2tt+2ZxBFCqSFtMYcojhz8ynfOl1hNsJORs90PYPTxsW
	CLgAdF7ap7nMwJKGM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkC2+wBH9hJrfESOAg--.54990S2;
	Sat, 05 Dec 2026 01:20:08 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] USB: serial: mos7840: fix use-after-free in write path
Date: Sat,  5 Dec 2026 01:20:07 +0800
Message-Id: <20261204172007.5822-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkC2+wBH9hJrfESOAg--.54990S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtFWUurW8Gw43XF43Jr4xWFg_yoWxWrWkpa
	98Kw4UtryDJw4UGw1DJan0vF4UKa1rXFy7ur1UJrZIvr1Sy34S93Z7C3s0yF4UZryfKFyf
	tr4vvrZI9r1UJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8MxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_
	Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr
	UvcSsGvfC2KfnxnUUI43ZEXa7IUYov35UUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0QgAAAsk

The write URB pool is allocated at open() and freed at close(), but the
TTY line discipline can still invoke the driver write() callback after
close() has returned.  tty_release() calls the driver close() before it
cancels the flip-buffer work, so a port that is still processing
received data can flush pending echo characters to the driver and
dereference the freed URBs.

A KASAN slab-use-after-free was observed in mos7840_write() while
reading the transfer buffer of a freed urb, followed by an "urb
submitted while active" warning when the same freed urb was resubmitted.

Give the write URB pool the same lifetime as the port instead: allocate
it at port probe and free it at port removal, after the URBs have been
killed.  This matches how usb-serial core manages its own read and write
URBs.

Stop the read URB first and then poison the write URB pool in close(),
unpoisoning it again in open().  A write that still runs after close()
is then rejected by usb_submit_urb() instead of leaving a bulk-out
transfer running on a closed port, which could otherwise race a reopen
or a suspend.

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
Changes in v2:
- Point Fixes at the initial driver commit, which already allocated the
  pool at open and freed it at close.
- Set status to -ENOMEM before the new probe error jumps.
- Kill the read URB first and poison the write pool at close, unpoisoning
  it at open, so a post-close write cannot submit a URB or race a reopen.
---
 drivers/usb/serial/mos7840.c | 81 +++++++++++++++++++++---------------
 1 file changed, 48 insertions(+), 33 deletions(-)

diff --git a/drivers/usb/serial/mos7840.c b/drivers/usb/serial/mos7840.c
index ef803e74ab4b..fa4516775a33 100644
--- a/drivers/usb/serial/mos7840.c
+++ b/drivers/usb/serial/mos7840.c
@@ -193,6 +193,7 @@ struct moschip_port {
 	struct urb *write_urb_pool[NUM_URBS];
 	char busy[NUM_URBS];
 	bool read_urb_busy;
+	bool write_urbs_poisoned;
 
 	/* For device(s) with LED indicator */
 	bool has_led;
@@ -501,27 +502,16 @@ static int mos7840_open(struct tty_struct *tty, struct usb_serial_port *port)
 	struct usb_serial *serial = port->serial;
 	int response;
 	int j;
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
+	if (mos7840_port->write_urbs_poisoned) {
+		for (j = 0; j < NUM_URBS; ++j)
+			usb_unpoison_urb(mos7840_port->write_urb_pool[j]);
+		mos7840_port->write_urbs_poisoned = false;
 	}
 
 /*****************************************************************************
@@ -699,13 +689,6 @@ static int mos7840_open(struct tty_struct *tty, struct usb_serial_port *port)
 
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
 
@@ -748,20 +731,13 @@ static void mos7840_close(struct usb_serial_port *port)
 	int j;
 	__u16 Data;
 
-	for (j = 0; j < NUM_URBS; ++j)
-		usb_kill_urb(mos7840_port->write_urb_pool[j]);
-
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
 
+	for (j = 0; j < NUM_URBS; ++j)
+		usb_poison_urb(mos7840_port->write_urb_pool[j]);
+	mos7840_port->write_urbs_poisoned = true;
+
 	Data = 0x0;
 	mos7840_set_uart_reg(port, MODEM_CONTROL_REGISTER, Data);
 
@@ -1521,7 +1497,9 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 	struct usb_serial *serial = port->serial;
 	unsigned long device_flags = (unsigned long)usb_get_serial_data(serial);
 	struct moschip_port *mos7840_port;
+	struct urb *urb;
 	int status;
+	int j;
 	int pnum;
 	__u16 Data;
 
@@ -1542,6 +1520,23 @@ static int mos7840_port_probe(struct usb_serial_port *port)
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
@@ -1696,6 +1691,13 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 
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
@@ -1706,6 +1708,19 @@ static int mos7840_port_probe(struct usb_serial_port *port)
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

