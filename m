Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040364;
	b=25g+oeM1vS3wg5ygw0FNshyXES5o0BeITlImt0pT0la2NTPWZyjg2W62PUjgA2W6bOdS
	 I4nJBQUUXpvVlcJSqSGfs8NAirtOG5u9sJ3RR0Hgpfs/LFF92FPJQEqLI6UZp841anpze
	 WYlWHtsQ1PZypR6w0qT2ibfwsFRmYUTVsZv22rT7Uft5DEhPYpjlSR60BDvrW239aBgto
	 k40L9wmvehe32Vq+HVBX+qlbraAZmpImWT0I5y+rmyy/n/gGlmN4uzeQEocEWHektgw9F
	 kFaGktNxeMTiPGIDVHFAQPGzL1EM3WRWxAS7fmqnKixf9Pl+7D29PXbowsKWrms0qXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040364;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=y1td6M8WfGanBjadZmTkAZh3aUfRxjxNjk217TQkMVI=;
	b=O9/DZQ7IcRl9KD8N6/1Wv4eke85IOX/CESOnytWcnjXMO5OhbBobXEuy/xqTjqzhVksD
	 wZX0gxZ8LnVPPo9HPHGkHRxJxeUweEhyoJPihoS+Nj6X7eTDg3UXOd/zOrFYe8h79Dnac
	 LH7nNNJv7+e/T1hTvAGDnLWF/LkWcBE76bh6OLTHwM8/Wyqj7Yd8kcSDQCidpp3l4vvTN
	 v7L/GOpbpfKRywDLYCxg7Is7234oURYfRQShE3fMyBlEFR+hSuqqU0ofGsaQ8qPd92kLW
	 kW5XpK+rPksBnYMMQU1BwxJAZt+9qiPrL9ZkVlxdwMUR8gM9gK+8ZgU+kBEWR93zF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30ECB606A689;
	Mon, 30 Nov 2026 12:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30ECB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=y1td6M8WfGanBjadZmTkAZh3aUfRxjxNjk
	217TQkMVI=; b=RXzTZL8gvNZuG5dcbNCxhF2ixbvcb5+Aq0yvfUHsrOJDCSZv56
	7MW8ABqRjwJ/eQrKO6+s+t+nli6gEJG1BgkaoRUneUjIs6gSZfd7xKmy51+uknxt
	RdXqGVaedFzx5fKx9vZHGwThUYQxlQhARokn/8JwVrVC8dd/G62rS0mck=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzAGdZg1rcydpAg--.54897S4;
	Mon, 30 Nov 2026 20:05:58 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v3 2/3] USB: serial: kobil_sct: serialize concurrent writes
Date: Mon, 30 Nov 2026 20:05:47 +0800
Message-Id: <20261130120548.8509-3-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkCGzAGdZg1rcydpAg--.54897S4
X-Coremail-Antispam: 1UD129KBjvJXoWxAw4xtrW7JF4xArW7KF18AFb_yoW7Jw4fpa
	1YkrW3tFWDZr42qrn8Jr4FqF15uws7CFy7CFW7K3yftr12y34fKFyrKrs0va10gr9rKrWS
	gFyY9FyUCw47A37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmqb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x
	0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Xr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_
	JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIY
	CTnIWIevJa73UjIFyTuYvjxUV9YFDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9qzFQAAsi

kobil_write() and kobil_write_room() access the shared transmit buffer
without locking. The tty layer can call the write method concurrently,
for example tty_send_xchar() from an ioctl holds only
tty->atomic_write_lock while echo processing from the receive path
holds only the n_tty output lock.

Two callers can therefore both enter the chunking loop, overwrite the
interrupt-out buffer and resubmit the same URB while it is still active.

Serialize access to the transmit buffer, make a second writer return
zero (and report no room) while a block is being sent, and wake up the
tty layer once it has been sent.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/kobil_sct.c | 49 +++++++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
index f1c3b53c264f..aa4170ba3676 100644
--- a/drivers/usb/serial/kobil_sct.c
+++ b/drivers/usb/serial/kobil_sct.c
@@ -106,6 +106,8 @@ struct kobil_private {
 	int cur_pos; /* index of the next char to send in buf */
 	__u16 device_type;
 	struct completion write_done;
+	spinlock_t lock;	/* protects the transmit buffer state */
+	bool sending;
 };
 
 static int kobil_ctrl_send(struct usb_serial_port *port, u8 req, u16 val)
@@ -137,6 +139,7 @@ static int kobil_port_probe(struct usb_serial_port *port)
 	priv->cur_pos = 0;
 	priv->device_type = le16_to_cpu(serial->dev->descriptor.idProduct);
 	init_completion(&priv->write_done);
+	spin_lock_init(&priv->lock);
 
 	switch (priv->device_type) {
 	case KOBIL_ADAPTER_B_PRODUCT_ID:
@@ -277,7 +280,10 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 			const unsigned char *buf, int count)
 {
 	struct kobil_private *priv;
+	unsigned long flags;
 	int length, todo, result;
+	int offset;
+	bool complete;
 
 	if (count == 0) {
 		dev_dbg(&port->dev, "%s - write request of 0 bytes\n", __func__);
@@ -286,20 +292,36 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 
 	priv = usb_get_serial_port_data(port);
 
+	spin_lock_irqsave(&priv->lock, flags);
+	if (priv->sending) {
+		spin_unlock_irqrestore(&priv->lock, flags);
+		return 0;
+	}
+
 	if (count > (KOBIL_BUF_LENGTH - priv->filled)) {
+		spin_unlock_irqrestore(&priv->lock, flags);
 		dev_dbg(&port->dev, "%s - Error: write request bigger than buffer size\n", __func__);
 		return -ENOMEM;
 	}
 
 	/* Copy data to buffer */
-	memcpy(priv->buf + priv->filled, buf, count);
-	usb_serial_debug_data(&port->dev, __func__, count, priv->buf + priv->filled);
-	priv->filled = priv->filled + count;
+	offset = priv->filled;
+	memcpy(priv->buf + offset, buf, count);
+	priv->filled = offset + count;
 
 	/* only send complete block. TWIN, KAAN SIM and adapter K
 	   use the same protocol. */
-	if (((priv->device_type != KOBIL_ADAPTER_B_PRODUCT_ID) && (priv->filled > 2) && (priv->filled >= (priv->buf[1] + 3))) ||
-	     ((priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID) && (priv->filled > 3) && (priv->filled >= (priv->buf[2] + 4)))) {
+	complete = ((priv->device_type != KOBIL_ADAPTER_B_PRODUCT_ID) &&
+		    (priv->filled > 2) && (priv->filled >= (priv->buf[1] + 3))) ||
+		   ((priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID) &&
+		    (priv->filled > 3) && (priv->filled >= (priv->buf[2] + 4)));
+	if (complete)
+		priv->sending = true;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	usb_serial_debug_data(&port->dev, __func__, count, priv->buf + offset);
+
+	if (complete) {
 		/* stop reading (except TWIN and KAAN SIM) */
 		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
 				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
@@ -357,8 +379,13 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 				msleep(24);
 		}
 
+		spin_lock_irqsave(&priv->lock, flags);
 		priv->filled = 0;
 		priv->cur_pos = 0;
+		priv->sending = false;
+		spin_unlock_irqrestore(&priv->lock, flags);
+
+		tty_port_tty_wakeup(&port->port);
 
 		/* start reading (except TWIN and KAAN SIM) */
 		if (!result &&
@@ -375,8 +402,16 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 
 static unsigned int kobil_write_room(struct tty_struct *tty)
 {
-	/* FIXME */
-	return 8;
+	struct usb_serial_port *port = tty->driver_data;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	unsigned long flags;
+	unsigned int room;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	room = priv->sending ? 0 : 8;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	return room;
 }
 
 
-- 
2.34.1

