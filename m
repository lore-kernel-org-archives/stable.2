Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040366;
	b=bIWzP/vE+jznkf0pEqJ82YS+xmToOOlKvAgr40AKUyTLLtArdae6TIaEV6m7sFq73jk6
	 hnKObpiX6+TeZuiz44eXvXuEXj+GFi1oaDc2IhcM41aUAfzBYdtDm86xwRHLGP3PgZAh+
	 dzDS9Hd6NdgIc6Ke1xXQscxdVc2hHQ/PKb7XjU8WhFuJLd6xRVTBNDVvW+zJcepdyCkJ1
	 uuDfjKqmIPGWHQXnrgmw95mf3ieoi3vHrzbrqEQFTnNPBEszm7YidfUKiQLyF049X9QZK
	 8p5I//lw23kejnY4TpYRIBqGHqLbzSSvzLTlRyho40j5K7PIUTZGi56Nn6gGPz4gg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040366;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=xxSudAQwxWcPvIWOuMjAMX3Pq2fFYGRoHHjxAPWlDrA=;
	b=x5uFwR6Ss/Xntzz7ijfX1a5xY/QpG3Q6Bk8rZ8tYa+WxW13AVBCkU6ajrSMRnHUeEiKi
	 ngiGIsPyvi5MJwXDm2euDAC+x5BlGMrlHUguCU+4hapEH0HOkm0Qmg095L3wPF2JICNIH
	 nixxPz6EUnoj2k+OR5h7NQ4XrgUX5BGladSs5vsb/mdezwHcVYIsCdFFuIb1Uhs28FSuH
	 tZ/9iTMfS+55cMPzWvINtIR3sh0AgnaXToSohb6CPK5aInu0yRXe+N3g7ACHcGGB0TMSl
	 JtX8wshGLRl59SuNL40nayoONlqU8nauHjHMnDHccXizqqSPsImPq0Y3oZsERcJpYyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 661E2606A33A;
	Mon, 30 Nov 2026 12:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661E2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=xxSudAQwxWcPvIWOuMjAMX3Pq2fFYGRoHH
	jxAPWlDrA=; b=6Ml17gKpLBza/vAx/pBhjpjMgrd/6stuE4Wzw1uHwr38Gixa0w
	0xI35h0jw/I40EZ7jRQHM0zFDPohVIN4Av/EYx+GIYoROwa5FFteq8QE++v44MgC
	K733QQWKtJC+HL6iTjiyCECX1CjuMMrVS8OzxHLB7yDbQzx3E/HZbmrY4=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzAGdZg1rcydpAg--.54897S5;
	Mon, 30 Nov 2026 20:06:00 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v3 3/3] USB: serial: kobil_sct: move block transmission to a work queue
Date: Mon, 30 Nov 2026 20:05:48 +0800
Message-Id: <20261130120548.8509-4-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130120548.8509-1-25031212351@stu.xidian.edu.cn>
References: <20261130120548.8509-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkCGzAGdZg1rcydpAg--.54897S5
X-Coremail-Antispam: 1UD129KBjvJXoW3Kw1rGF15XFy5CF1xCrWrAFb_yoWDXrWUpa
	yYk3y5tFWDZr4jgF1DJr4jvr1Y9w1kCF9rCa48K39Iyr12y34FgFyIkr90vFy5Kry7KrWS
	9a45tFWUCw47Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmqb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x
	0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Xr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_
	JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIY
	CTnIWIevJa73UjIFyTuYvjxU4GNtUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUND2sMQkyxHQAAsA

kobil_write() stops the interrupt-in URB, submits a block in chunks and
waits for every transfer to complete, so the write path sleeps. The
completion it waits on is embedded in the port private data, and the tty
layer may call the write method from atomic context (for example, line
disciplines such as N_GSM call tty->ops->write() under a spinlock).

Move the block transmission to a work item. The write path now only
copies data into the buffer and schedules the work, while the work item
stops the interrupt-in URB, sends the chunks at the existing pace,
handles transfer errors and restarts reading.

Cancel the work in close() and port_remove() so the private data cannot
be freed while the work item is still using it, and restart the
interrupt-in URB only when the whole block was sent.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/kobil_sct.c | 190 +++++++++++++++++++++------------
 1 file changed, 120 insertions(+), 70 deletions(-)

diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
index aa4170ba3676..0b52ae7fa165 100644
--- a/drivers/usb/serial/kobil_sct.c
+++ b/drivers/usb/serial/kobil_sct.c
@@ -26,6 +26,7 @@
 #include <linux/tty_flip.h>
 #include <linux/module.h>
 #include <linux/spinlock.h>
+#include <linux/workqueue.h>
 #include <linux/usb.h>
 #include <linux/usb/serial.h>
 #include <linux/ioctl.h>
@@ -59,6 +60,7 @@ static int  kobil_tiocmset(struct tty_struct *tty,
 			   unsigned int set, unsigned int clear);
 static void kobil_read_int_callback(struct urb *urb);
 static void kobil_write_int_callback(struct urb *urb);
+static void kobil_write_work(struct work_struct *work);
 static void kobil_set_termios(struct tty_struct *tty,
 			      struct usb_serial_port *port,
 			      const struct ktermios *old);
@@ -108,6 +110,9 @@ struct kobil_private {
 	struct completion write_done;
 	spinlock_t lock;	/* protects the transmit buffer state */
 	bool sending;
+	bool closed;
+	struct work_struct write_work;
+	struct usb_serial_port *port;
 };
 
 static int kobil_ctrl_send(struct usb_serial_port *port, u8 req, u16 val)
@@ -140,6 +145,9 @@ static int kobil_port_probe(struct usb_serial_port *port)
 	priv->device_type = le16_to_cpu(serial->dev->descriptor.idProduct);
 	init_completion(&priv->write_done);
 	spin_lock_init(&priv->lock);
+	priv->closed = false;
+	priv->port = port;
+	INIT_WORK(&priv->write_work, kobil_write_work);
 
 	switch (priv->device_type) {
 	case KOBIL_ADAPTER_B_PRODUCT_ID:
@@ -166,6 +174,7 @@ static void kobil_port_remove(struct usb_serial_port *port)
 	struct kobil_private *priv;
 
 	priv = usb_get_serial_port_data(port);
+	cancel_work_sync(&priv->write_work);
 	kfree(priv);
 }
 
@@ -183,11 +192,19 @@ static int kobil_open(struct tty_struct *tty, struct usb_serial_port *port)
 	struct device *dev = &port->dev;
 	struct kobil_private *priv;
 	unsigned char *transfer_buffer;
+	unsigned long flags;
 	int transfer_buffer_length = 8;
 	int result;
 
 	priv = usb_get_serial_port_data(port);
 
+	spin_lock_irqsave(&priv->lock, flags);
+	priv->filled = 0;
+	priv->cur_pos = 0;
+	priv->sending = false;
+	priv->closed = false;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
 	/* allocate memory for transfer buffer */
 	transfer_buffer = kzalloc(transfer_buffer_length, GFP_KERNEL);
 	if (!transfer_buffer)
@@ -237,9 +254,27 @@ static int kobil_open(struct tty_struct *tty, struct usb_serial_port *port)
 
 static void kobil_close(struct usb_serial_port *port)
 {
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	unsigned long flags;
+
 	/* FIXME: Add rts/dtr methods */
+	spin_lock_irqsave(&priv->lock, flags);
+	priv->closed = true;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	usb_kill_urb(port->interrupt_out_urb);
+	usb_kill_urb(port->interrupt_in_urb);
+
+	/* The work item may have resubmitted a URB before it saw closed. */
+	cancel_work_sync(&priv->write_work);
 	usb_kill_urb(port->interrupt_out_urb);
 	usb_kill_urb(port->interrupt_in_urb);
+
+	spin_lock_irqsave(&priv->lock, flags);
+	priv->filled = 0;
+	priv->cur_pos = 0;
+	priv->sending = false;
+	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 
@@ -281,7 +316,6 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 {
 	struct kobil_private *priv;
 	unsigned long flags;
-	int length, todo, result;
 	int offset;
 	bool complete;
 
@@ -315,91 +349,107 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 		    (priv->filled > 2) && (priv->filled >= (priv->buf[1] + 3))) ||
 		   ((priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID) &&
 		    (priv->filled > 3) && (priv->filled >= (priv->buf[2] + 4)));
-	if (complete)
+	if (complete && !priv->closed) {
 		priv->sending = true;
+		schedule_work(&priv->write_work);
+	}
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	usb_serial_debug_data(&port->dev, __func__, count, priv->buf + offset);
 
-	if (complete) {
-		/* stop reading (except TWIN and KAAN SIM) */
-		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
-			usb_kill_urb(port->interrupt_in_urb);
+	return count;
+}
+
+static void kobil_write_work(struct work_struct *work)
+{
+	struct kobil_private *priv = container_of(work, struct kobil_private,
+						  write_work);
+	struct usb_serial_port *port = priv->port;
+	unsigned long flags;
+	int length, todo, result;
+	bool closed;
+
+	/* stop reading (except TWIN and KAAN SIM) */
+	if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
+			priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
+		usb_kill_urb(port->interrupt_in_urb);
+	}
+
+	spin_lock_irqsave(&priv->lock, flags);
+	todo = priv->filled - priv->cur_pos;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	result = 0;
+	while (todo > 0) {
+		if (READ_ONCE(priv->closed)) {
+			result = -ENODEV;
+			break;
 		}
 
-		todo = priv->filled - priv->cur_pos;
-		result = 0;
-
-		while (todo > 0) {
-			/* max 8 byte in one urb (endpoint size) */
-			length = min(todo, port->interrupt_out_size);
-			/* copy data to transfer buffer */
-			memcpy(port->interrupt_out_buffer,
-					priv->buf + priv->cur_pos, length);
-			port->interrupt_out_urb->transfer_buffer_length = length;
-
-			priv->cur_pos = priv->cur_pos + length;
-			reinit_completion(&priv->write_done);
-			result = usb_submit_urb(port->interrupt_out_urb,
-					GFP_ATOMIC);
-			if (result) {
-				dev_err(&port->dev,
-					"%s - failed to send write URB: %d\n",
-					__func__, result);
-				break;
-			}
-
-			/* Do not reuse the URB before the transfer has completed. */
-			if (!wait_for_completion_timeout(&priv->write_done,
-					msecs_to_jiffies(KOBIL_TIMEOUT))) {
-				usb_kill_urb(port->interrupt_out_urb);
-				result = -ETIMEDOUT;
-				break;
-			}
-
-			/*
-			 * The port may have been disconnected while waiting, in
-			 * which case the private data may already have been freed.
-			 */
-			if (port->serial->disconnected)
-				return count;
-
-			result = port->interrupt_out_urb->status;
-			if (result) {
-				dev_dbg(&port->dev,
-					"%s - write URB status: %d\n",
-					__func__, result);
-				break;
-			}
-
-			todo = priv->filled - priv->cur_pos;
-
-			if (todo > 0)
-				msleep(24);
+		/* max 8 byte in one urb (endpoint size) */
+		length = min(todo, port->interrupt_out_size);
+		/* copy data to transfer buffer */
+		memcpy(port->interrupt_out_buffer,
+				priv->buf + priv->cur_pos, length);
+		port->interrupt_out_urb->transfer_buffer_length = length;
+
+		priv->cur_pos = priv->cur_pos + length;
+		reinit_completion(&priv->write_done);
+		result = usb_submit_urb(port->interrupt_out_urb, GFP_KERNEL);
+		if (result) {
+			dev_err(&port->dev,
+				"%s - failed to send write URB: %d\n",
+				__func__, result);
+			break;
 		}
 
-		spin_lock_irqsave(&priv->lock, flags);
-		priv->filled = 0;
-		priv->cur_pos = 0;
-		priv->sending = false;
-		spin_unlock_irqrestore(&priv->lock, flags);
+		/* Do not reuse the URB before the transfer has completed. */
+		if (!wait_for_completion_timeout(&priv->write_done,
+				msecs_to_jiffies(KOBIL_TIMEOUT))) {
+			usb_kill_urb(port->interrupt_out_urb);
+			result = -ETIMEDOUT;
+			break;
+		}
 
-		tty_port_tty_wakeup(&port->port);
+		if (port->serial->disconnected) {
+			result = -ENODEV;
+			break;
+		}
 
-		/* start reading (except TWIN and KAAN SIM) */
-		if (!result &&
-		    (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-		     priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID)) {
-			result = usb_submit_urb(port->interrupt_in_urb,
-					GFP_ATOMIC);
-			dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
+		result = port->interrupt_out_urb->status;
+		if (result) {
+			dev_dbg(&port->dev,
+				"%s - write URB status: %d\n",
+				__func__, result);
+			break;
 		}
+
+		todo = priv->filled - priv->cur_pos;
+
+		if (todo > 0)
+			msleep(24);
 	}
-	return count;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	priv->filled = 0;
+	priv->cur_pos = 0;
+	priv->sending = false;
+	closed = priv->closed;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	/* start reading (except TWIN and KAAN SIM) */
+	if (!result && !closed &&
+	    (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
+	     priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID)) {
+		result = usb_submit_urb(port->interrupt_in_urb, GFP_KERNEL);
+		dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
+	}
+
+	tty_port_tty_wakeup(&port->port);
 }
 
 
+
 static unsigned int kobil_write_room(struct tty_struct *tty)
 {
 	struct usb_serial_port *port = tty->driver_data;
-- 
2.34.1

