Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573157;
	b=XsRrLEMHhKk9NLurpaVx6jP5Fyk/M0ukO//IHfTLAgPUk1d1EJw+w4EhPxyG3jelJB3l
	 YhfL/+vAancfCC81xZE3DkfHgE2+f6X8PAe1RzHhzb5VRu5oVGtHBfZ0JKXua7CnrPvty
	 0oYhPQpXHU+UJIXpk5Q9zQVhcj4oUexbtKAuMWCJVpUdakgD8UGbjL97fY48wTX2pnOjN
	 fDobI+L46Uvs4uQgX41Xc8B4oXp94QK6raFnCWyYc6aDOGpbMMwVj+WK6fK6Sv6rtwn6X
	 lvV7HBqqqZfREp8qurOAbtEep46A7ugbmh0iR+RuKztY8v6nMyKyH43eMSadFppP/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573157;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=INeA20nGWS0AqqWHZqaJHxt2/W1JqEyUcFeY/G0seR8=;
	b=DhIzattPgCJCStlyHkvgv9FxjYop5ToYYp5ULHD0xICq6zf6oW4dA/L7XzWoOO8MbwbC
	 Lgy8rVUzrfXhtXqBHVaP2/OBiL7InVPuVPK5NOoGGG1oPmzB4GfBNpHtewfogWHfQ6SlD
	 O193pkLYJ/rtSbqJZUcdfOO2uG63RzSyegFbKUx+3AjfdB+AnLjId81UzKKfuyKPhobjE
	 U9pinWi5ydJL2jxMHhnFSoJj3U+hlPBjW+CQZfZw0B3ldzztFm6ZoRdyGvMbC+DLLraAc
	 3pP0k4ABWLSWUyE551UBBCKtOJ4BIg+NRA3Ama4P7Z/SAec2e0BDEe2Op4HjHAoqp9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 377F7606A31F;
	Sun,  6 Dec 2026 16:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=INeA20nGWS
	0AqqWHZqaJHxt2/W1JqEyUcFeY/G0seR8=; b=LZO7NZJRbO9HLspb7aO7lMQAGi
	r1cs37CkOFyVRY9BrufBbQf9s5LjOscsPmELRtbaDQJpMdnIjnL3xx7s6/AThYnD
	oX4YtGceDDgrRXOxH6pIZSL6h0bg2rUZODssFUYTl24zeEcqhlrsRUpKLP5Jy0hK
	ZRCBsUwp9wbiiJaXg=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW3JLXhxVrs0sAAA--.242S2;
	Mon, 07 Dec 2026 00:05:44 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] media: ir_toy: fix urb resubmission on transmit
Date: Mon,  7 Dec 2026 00:05:42 +0800
Message-Id: <20261206160542.17553-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkAW3JLXhxVrs0sAAA--.242S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GFy5XFyfGFWxZFW8Cr4rZrb_yoWxAw1xpa
	yqqayakF4DXr1UJrnrAr40qrWY9a1kX34DK3yYg398JFnrGr1kXa48K34Fqr4DJrZrCry2
	yr15tFW3KF1UCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Fb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Jr0_Gr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1r
	MI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJV
	WUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcS
	sGvfC2KfnxnUUI43ZEXa7IUYoxRPUUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14HRwAAsM

The driver uses a single out urb for commands and tx data.  A command is
completed by a response on the in endpoint, but that response does not
guarantee that the out urb has been given back by the host controller.
The in endpoint handler also submits tx chunks directly.

So when the device delays an out transfer, for example by NAKing it, the
driver can submit the out urb while it is still active.  usb_submit_urb()
rejects this with a warning and -EBUSY; the transmission then fails and
the driver tries to reset an already confused device.

Track whether the out urb is in flight and serialize it with the state
machine, since a completion can run in interrupt context.  A tx chunk
requested while the urb is busy is submitted from the out completion
instead, and a command waits for the urb to be idle before reusing it.

Fixes: 261463dbc34f ("media: rc: add support for Infrared Toy and IR Droid devices")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
This was found with syzkaller against a virtual USB IR Toy device.  The
warning was observed on 7.3.5, and the code is unchanged in v7.4-rc5 and
media-committers next.

The change was compile-tested with CONFIG_IR_TOY=y only.

Changes in v2:
  Do not use urb->hcpriv to decide whether the out urb is busy: it is a
  host controller private field, some controllers never set it and dwc2
  clears it before the completion runs.  Track the state in the driver
  and serialize the in handler, the out completion and the command path
  with a spinlock; only submit a deferred chunk after a successful
  completion, and abort the transfer on an out urb error.

 drivers/media/rc/ir_toy.c | 95 +++++++++++++++++++++++++++++----------
 1 file changed, 72 insertions(+), 23 deletions(-)

diff --git a/drivers/media/rc/ir_toy.c b/drivers/media/rc/ir_toy.c
index 58b23d08a897..8b75dc206318 100644
--- a/drivers/media/rc/ir_toy.c
+++ b/drivers/media/rc/ir_toy.c
@@ -68,6 +68,9 @@ struct irtoy {
 
 	void *tx_buf;
 	uint tx_len;
+	uint tx_pending;	/* chunk to send once urb_out is idle */
+	spinlock_t lock;	/* protects state, tx_* and urb_out submission */
+	bool urb_out_busy;
 
 	uint emitted;
 	uint hw_version;
@@ -77,6 +80,29 @@ struct irtoy {
 	char phys[64];
 };
 
+/* Caller must hold irtoy->lock. */
+static void irtoy_tx_submit(struct irtoy *irtoy, uint len)
+{
+	int err;
+
+	memcpy(irtoy->out, irtoy->tx_buf, len);
+	irtoy->urb_out->transfer_buffer_length = len;
+	irtoy->urb_out_busy = true;
+
+	err = usb_submit_urb(irtoy->urb_out, GFP_ATOMIC);
+	if (err) {
+		dev_err(irtoy->dev, "fail to submit tx buf urb: %d\n", err);
+		irtoy->urb_out_busy = false;
+		irtoy->tx_pending = 0;
+		irtoy->state = STATE_IRDATA;
+		complete(&irtoy->command_done);
+		return;
+	}
+
+	irtoy->tx_buf += len;
+	irtoy->tx_len -= len;
+}
+
 static void irtoy_response(struct irtoy *irtoy, u32 len)
 {
 	switch (irtoy->state) {
@@ -164,8 +190,8 @@ static void irtoy_response(struct irtoy *irtoy, u32 len)
 		} else {
 			// send next part of tx buffer
 			uint space = irtoy->in[0];
+			unsigned long flags;
 			uint buf_len;
-			int err;
 
 			if (len != 1 || space > MAX_PACKET || space == 0) {
 				dev_dbg(irtoy->dev, "packet length expected: %*phN\n",
@@ -175,22 +201,14 @@ static void irtoy_response(struct irtoy *irtoy, u32 len)
 
 			buf_len = min(space, irtoy->tx_len);
 
-			dev_dbg(irtoy->dev, "remaining:%u sending:%u\n",
-				irtoy->tx_len, buf_len);
-
-			memcpy(irtoy->out, irtoy->tx_buf, buf_len);
-			irtoy->urb_out->transfer_buffer_length = buf_len;
-			err = usb_submit_urb(irtoy->urb_out, GFP_ATOMIC);
-			if (err != 0) {
-				dev_err(irtoy->dev, "fail to submit tx buf urb: %d\n",
-					err);
-				irtoy->state = STATE_IRDATA;
-				complete(&irtoy->command_done);
-				break;
+			spin_lock_irqsave(&irtoy->lock, flags);
+			if (irtoy->state == STATE_TX) {
+				if (irtoy->urb_out_busy)
+					irtoy->tx_pending = buf_len;
+				else
+					irtoy_tx_submit(irtoy, buf_len);
 			}
-
-			irtoy->tx_buf += buf_len;
-			irtoy->tx_len -= buf_len;
+			spin_unlock_irqrestore(&irtoy->lock, flags);
 		}
 		break;
 	}
@@ -199,13 +217,27 @@ static void irtoy_response(struct irtoy *irtoy, u32 len)
 static void irtoy_out_callback(struct urb *urb)
 {
 	struct irtoy *irtoy = urb->context;
+	unsigned long flags;
 
-	if (urb->status == 0) {
-		if (irtoy->state == STATE_COMMAND_NO_RESP)
-			complete(&irtoy->command_done);
-	} else {
+	if (urb->status != 0)
 		dev_warn(irtoy->dev, "out urb status: %d\n", urb->status);
+
+	spin_lock_irqsave(&irtoy->lock, flags);
+	irtoy->urb_out_busy = false;
+
+	if (urb->status != 0) {
+		irtoy->tx_pending = 0;
+		if (irtoy->state == STATE_TX)
+			irtoy->state = STATE_IRDATA;
+	} else if (irtoy->state == STATE_COMMAND_NO_RESP) {
+		complete(&irtoy->command_done);
+	} else if (irtoy->tx_pending && irtoy->state == STATE_TX) {
+		uint len = irtoy->tx_pending;
+
+		irtoy->tx_pending = 0;
+		irtoy_tx_submit(irtoy, len);
 	}
+	spin_unlock_irqrestore(&irtoy->lock, flags);
 }
 
 static void irtoy_in_callback(struct urb *urb)
@@ -236,22 +268,37 @@ static void irtoy_in_callback(struct urb *urb)
 static int irtoy_command(struct irtoy *irtoy, const u8 *cmd, int cmd_len,
 			 enum state state)
 {
+	unsigned long flags;
 	int err;
 
+	/* the in endpoint can complete the command before urb_out is idle */
+	usb_kill_urb(irtoy->urb_out);
+
 	init_completion(&irtoy->command_done);
 
+	spin_lock_irqsave(&irtoy->lock, flags);
+	irtoy->tx_pending = 0;
 	irtoy->state = state;
-
 	memcpy(irtoy->out, cmd, cmd_len);
 	irtoy->urb_out->transfer_buffer_length = cmd_len;
+	irtoy->urb_out_busy = true;
+	err = usb_submit_urb(irtoy->urb_out, GFP_ATOMIC);
+	if (err) {
+		irtoy->urb_out_busy = false;
+		irtoy->state = STATE_IRDATA;
+	}
+	spin_unlock_irqrestore(&irtoy->lock, flags);
 
-	err = usb_submit_urb(irtoy->urb_out, GFP_KERNEL);
-	if (err != 0)
+	if (err)
 		return err;
 
 	if (!wait_for_completion_timeout(&irtoy->command_done,
 					 msecs_to_jiffies(TIMEOUT))) {
 		usb_kill_urb(irtoy->urb_out);
+		spin_lock_irqsave(&irtoy->lock, flags);
+		irtoy->tx_pending = 0;
+		irtoy->state = STATE_IRDATA;
+		spin_unlock_irqrestore(&irtoy->lock, flags);
 		return -ETIMEDOUT;
 	}
 
@@ -409,6 +456,8 @@ static int irtoy_probe(struct usb_interface *intf,
 	if (!irtoy)
 		return -ENOMEM;
 
+	spin_lock_init(&irtoy->lock);
+
 	err = -ENOMEM;
 	irtoy->in = kmalloc(MAX_PACKET,  GFP_KERNEL);
 	if (!irtoy->in)
-- 
2.34.1

