Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036271;
	b=G5wPC68C5G1SebWm9gaiDgaREoASTzEJsIS1OdBlPwytjmxGQzTOAccTTCzUwn3CCn9c
	 QLAn2O0lpVsLLekUyWKm35TyY++ZFHfPKRyLbhBL1klR7dM+XyAskXMzL/1Jdupf0J2Zs
	 DmP+4uWd/fK6WpEQmBhV6GQE/brlFv+P0wXQDXzfO6dRZKWLPfBXcZ18xxpocKsNw+jD+
	 yI+7KI2IMea6wqB07C55AFKMTauVAiaUj13rmY/wwMN5pjprPcZE2cPcc5XnmnJgjEyAS
	 hlGFG97l5Pv0Kq4XJh3U1tqsZGEUTHhuVPzGNNg1ODUm/pP4JMZKFNe38DgUnG9yKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036271;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=J+yDxdJggCRqdSDA+lFZwTfYP+2dG0pFMAl0czhfTOw=;
	b=U+X1QN6JgY21k5Eju6VD/S3u4eAhQR8KogAyD8N3cJ7/QpbBHjU7m0JyDcurVlvoVj9q
	 qgOdFLGBsEaEJhlnKUVlFiW7j+1ZN5BEPdyqpgSGHq2oF9EqRGzRkHDx9oLqJpexpcGlp
	 aoWddi5d5wiBdytoD/Yw2fElEb8v+M4xDjFArZ9bi8fDP+xnP/L70PPhk6d5dRs1DQ0of
	 37tXh+HpU4sMYrQT5vUNxqIOZvQCuiMXT/nLiIxhtfAyTVxVcRRKsI4+0009Mthg5wDeg
	 ZIVFmlk7M9OqyWBK6fxGiS3OsoDm7CUc6Ub1JtKOa1DF7EmQaTqhK9PJi625DioMuvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E4A0606A327;
	Mon, 30 Nov 2026 10:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=J+yDxdJggC
	RqdSDA+lFZwTfYP+2dG0pFMAl0czhfTOw=; b=DW3+ZaVOz33EwcJ1yZa+gND07q
	8K4jeMV+GPYVdcevrXgfVjwb2xRFFGvxOuk+jVdpoNaFXIQ73mw9Vjzy87nZ+6yF
	zxTprvbappJ2DdEtkq46pF8n8LgRMsFGd/qTAYj6JoRXyijh/lhX4UkhrlwUiSGZ
	8ycfxB4SpkFj/TtCY=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkD2GwKgVg1rv9loAg--.4110S2;
	Mon, 30 Nov 2026 18:57:36 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] USB: serial: kobil_sct: fix URB submitted while active
Date: Mon, 30 Nov 2026 18:57:35 +0800
Message-Id: <20261130105735.26286-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkD2GwKgVg1rv9loAg--.4110S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZF15CFWUCrW3WF17AF4DXFb_yoW7Jr1rpa
	yY93y5tFWDXr4293ZxJr40vF1Yyw4kAF9rGFy8K3ySyr1aq34rKayIkwn0vFyFg3srJ34a
	vFZ0vrWUGa1UC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8kb1UUUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9qg6wACsN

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
v2:
- Check urb->status and stop sending the block when the transfer fails
  or the URB is killed (for example at close).
- Only restart the interrupt-in URB once the block has been sent.
- Bail out if the port was disconnected while waiting.

Note that kobil_write() already sleeps between chunks (msleep), so the
completion wait does not introduce a new requirement on the calling
context.
---
 drivers/usb/serial/kobil_sct.c | 44 +++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
index 4a622cf8e6ae..59fa951e34b8 100644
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
+		if (result != -ENOENT &&
+		    (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
+		     priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID)) {
 			result = usb_submit_urb(port->interrupt_in_urb,
 					GFP_ATOMIC);
 			dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
-- 
2.34.1

