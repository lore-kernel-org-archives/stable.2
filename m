Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040362;
	b=dMz6vWSMadPBiTvaCKZ4Gb6IQNYc2QfkNOY6LPx+roF4CWoYT+VsCG4/wzIZmdWW2vko
	 uw9lG2OgfEQFrvsrR8ubfYnUC4CcZqcUytWSJh36iC8OOILyPewFk6oABW1sbkj/Hn5MX
	 GxnmHRD6ZdRlxsPs7eBtwtgxC189zH/W5TdWP0LQtbTPsF3Zyy/g/PssQOr7p9XNQrdTE
	 K7ropoYNpF9lm1X6est9Ovj0Eao0m03GmATvc1sPnsZLsPXAjO+VfrwaFrjpWLP54KUfN
	 UV0s3iLBMKTisF57R0blV0lhtDygumw195Os87uBmBurimnYeV6S31DLgwiodzDtAPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040362;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=F56oDxFIKcxr8YwSjBhY5BYpcNuLalQJZXymN7qCwh8=;
	b=RmxiZR0zPKvTEfKQTPEZqG1VT3a5T9UyG9Bx39yQefpztMIXu4P7i4Dnnq13XmqU45KL
	 vUsNFKACZQDH8Km4C+oS/hze2sEeu3hq89AKr5SxUTNFwl2QXEwYOjYn0wng94GwE+ADT
	 seeQPFIkkC7UaAFHzVq86Y3vatxcdvOg8TZTHieBnzDeOsvU4Oze4EZcD+PWO+n3BNxoI
	 28RNmYhz0SlYGSAZbLVmNSCDOMWULohVTbvqDJ3wAsWPERSjfIr+3a9qDgteFa3tcEWsb
	 cUqgPjZd5uhAJF4WzKBJqIfV0A3jN+tsI/u5JImRoL+FglOfLs+ModSrftNJ00E5H7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB4CC606A320;
	Mon, 30 Nov 2026 12:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=F56oDxFIKcxr8YwSjBhY5BYpcNuLalQJZX
	ymN7qCwh8=; b=KfyWhgrkPlIm2qmmDENZaTWeY6DT72WZqlsvaaNjvCbbU+0Y7R
	UvGcR0uBN7gmh8WTHtAGIKKCf5Xizp1/CX1vwKPitIeYlTv5lzdqkF7rMbhJQ9EC
	XSkJVmTOifsvgkLv7a9HUceWNPK2vmOZiQsWXvv8TH0ea0rbGp5mETnVg=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzAGdZg1rcydpAg--.54897S3;
	Mon, 30 Nov 2026 20:05:55 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v3 1/3] USB: serial: kobil_sct: fix URB submitted while active
Date: Mon, 30 Nov 2026 20:05:46 +0800
Message-Id: <20261130120548.8509-2-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkCGzAGdZg1rcydpAg--.54897S3
X-Coremail-Antispam: 1UD129KBjvJXoWxZF15CFWUCrW3WF17AF4DXFb_yoWrZFykpa
	yY93y5tFWDXr42g3ZxJr40vr1Yvw4kAF9rGFyUK3yavr1aq34rKa4Ikwn0v34rK3srJ34S
	vFZ0yrWUGw4UC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmqb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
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
	CTnIWIevJa73UjIFyTuYvjxUIznmDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUND2sMQkyxGwAAsG

kobil_write() splits a command block into interrupt-out URBs of at most
the endpoint packet size and submits the same port interrupt-out URB in
a loop, sleeping 24 ms between submissions. The completion handler is
empty, so nothing guarantees that the previous transfer has finished
before the URB is reused.

A device may delay or NAK a packet, in which case the URB stays active
and the next usb_submit_urb() call triggers a "URB submitted while
active" warning, after which the packet is silently dropped. The driver
also rewrites the transfer buffer and length of an URB that may still be
in flight.

Wait for the URB to complete before submitting the next chunk, stop
sending the block when the transfer fails or times out, and do not
restart the interrupt-in URB unless the block has been sent. Bail out
if the port was disconnected while waiting, since the private data may
already have been freed.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/kobil_sct.c | 44 +++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
index 4a622cf8e6ae..f1c3b53c264f 100644
--- a/drivers/usb/serial/kobil_sct.c
+++ b/drivers/usb/serial/kobil_sct.c
@@ -105,6 +105,7 @@ struct kobil_private {
 	int filled;  /* index of the last char in buf */
 	int cur_pos; /* index of the next char to send in buf */
 	__u16 device_type;
+	struct completion write_done;
 };
 
 static int kobil_ctrl_send(struct usb_serial_port *port, u8 req, u16 val)
@@ -135,6 +136,7 @@ static int kobil_port_probe(struct usb_serial_port *port)
 	priv->filled = 0;
 	priv->cur_pos = 0;
 	priv->device_type = le16_to_cpu(serial->dev->descriptor.idProduct);
+	init_completion(&priv->write_done);
 
 	switch (priv->device_type) {
 	case KOBIL_ADAPTER_B_PRODUCT_ID:
@@ -264,6 +266,10 @@ static void kobil_read_int_callback(struct urb *urb)
 
 static void kobil_write_int_callback(struct urb *urb)
 {
+	struct usb_serial_port *port = urb->context;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+
+	complete(&priv->write_done);
 }
 
 
@@ -301,6 +307,7 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 		}
 
 		todo = priv->filled - priv->cur_pos;
+		result = 0;
 
 		while (todo > 0) {
 			/* max 8 byte in one urb (endpoint size) */
@@ -311,9 +318,39 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 			port->interrupt_out_urb->transfer_buffer_length = length;
 
 			priv->cur_pos = priv->cur_pos + length;
+			reinit_completion(&priv->write_done);
 			result = usb_submit_urb(port->interrupt_out_urb,
 					GFP_ATOMIC);
-			dev_dbg(&port->dev, "%s - Send write URB returns: %i\n", __func__, result);
+			if (result) {
+				dev_err(&port->dev,
+					"%s - failed to send write URB: %d\n",
+					__func__, result);
+				break;
+			}
+
+			/* Do not reuse the URB before the transfer has completed. */
+			if (!wait_for_completion_timeout(&priv->write_done,
+					msecs_to_jiffies(KOBIL_TIMEOUT))) {
+				usb_kill_urb(port->interrupt_out_urb);
+				result = -ETIMEDOUT;
+				break;
+			}
+
+			/*
+			 * The port may have been disconnected while waiting, in
+			 * which case the private data may already have been freed.
+			 */
+			if (port->serial->disconnected)
+				return count;
+
+			result = port->interrupt_out_urb->status;
+			if (result) {
+				dev_dbg(&port->dev,
+					"%s - write URB status: %d\n",
+					__func__, result);
+				break;
+			}
+
 			todo = priv->filled - priv->cur_pos;
 
 			if (todo > 0)
@@ -324,8 +361,9 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 		priv->cur_pos = 0;
 
 		/* start reading (except TWIN and KAAN SIM) */
-		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
+		if (!result &&
+		    (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
+		     priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID)) {
 			result = usb_submit_urb(port->interrupt_in_urb,
 					GFP_ATOMIC);
 			dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
-- 
2.34.1

