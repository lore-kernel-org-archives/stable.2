Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035205;
	b=QXGcqjs6pTsaCrYXrVGJWybUbOBpmWI2rGv/2Zp0UjcgSxV3HI2GGYpNQGKsR6eHo9qr
	 9T19grnewDvvsrphl+hJZ2jyGZawLf097DF+PWDPhJC0UoZrmUv7w6w7frUm39nIMLpmh
	 XiIR2UKUdG5/v2ubYGVCiOPodJXDkbx67XicIwtxxShh/nEPgCJAQty6GFcWfLEZU0L1l
	 QX7Frf2Zdlb5qtvSD3UwEtabFLUkbTXgHSjjRF3t7tQGvRdkMVw/V0Y2Q5TgXYHhHofQX
	 OpeLWn2ffN7n6yzvx1NDmImROCurEtHHVU/l20YZK4c++L9BnNC8QUdcrC+3Sr8gdEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035205;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PPobk+KTQdBmb1Cacr/NbZjil7l9T9U/B3GK1a1+8GY=;
	b=3IVv8M7jsfLPYYdFbU3TUOgSZWm4i+apU6Hc1qZvzIHVr+5EbrIZySP0Pt4pVSGTM+sI
	 twYHp9zQjF+8Ib4wz0gbd938W1TPghhpagiMzxt2PrWXo3NDybpETGuCNOJnj3s4j4NMB
	 IBCmqP8ynFrSsFZQ0GQRpgc9mg8Gm+OGHtF/Raqw8SlkTLeQWrccY+x5xJFUcO+CH8scK
	 y+rphFEAcJTIo7HDWOOsfwKIdmcGNwCWqGRTAhN4uPRQKZsnMMu/V8wJ0nxIctN2BC5Zk
	 HMijz53Z70Pj3Kl77/OjjqPApBlDbp3/hG/YzpJXZoZNzDy/s2DG9c2m4KirYGc/YRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94B15606A334;
	Mon, 30 Nov 2026 10:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B15606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=PPobk+KTQd
	Bmb1Cacr/NbZjil7l9T9U/B3GK1a1+8GY=; b=5ErWSr1vECYAzwh/FBY8Wk20Gg
	jarl1mcNA4Q9hNDNTAfjA6Gp+CGW8B02bbBjAGvPumPPkVFaCHS5PcpgyPZb/V3e
	ZXKAa9033T01tIOzO/cVNFqofZ/qrlzToRdfqi5Ra8aDeR1r2QaY1azGBK/7soY9
	Vot3WvxDm93LDRRD0=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkB2fP93Ug1r_itoAg--.45508S2;
	Mon, 30 Nov 2026 18:39:53 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] USB: serial: f81534: fix write urb reuse while still in flight
Date: Mon, 30 Nov 2026 18:39:50 +0800
Message-Id: <20261130103950.22937-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkB2fP93Ug1r_itoAg--.45508S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrWxtF4xKF13Zry8ur48WFg_yoWruF47pF
	WDKay3tFykJr4aqrsxJF42vF4Fkwn5Xr9rW347K39xZFy3Jry5Ka4FkryjyrWUJr97uFWS
	kF4jyFWUC34UAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUc038UUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9qg6wAAsP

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

Take the write urb from port->write_urbs_free under port->lock before
consuming the notification, and leave the notification pending when the
urb is still in flight.  The completion handler releases the urb and
submits the pending transfer.

Fixes: 0c9bd6004d25 ("USB: serial: add Fintek F81532/534 driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
v2: Use the existing write_urbs_free bitmap instead of a driver-private
    flag, and decide under port->lock whether to consume the TX_EMPTY
    notification.
---
 drivers/usb/serial/f81534.c | 40 +++++++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/serial/f81534.c b/drivers/usb/serial/f81534.c
index 8fc60c4d6166..60ff4c9eff81 100644
--- a/drivers/usb/serial/f81534.c
+++ b/drivers/usb/serial/f81534.c
@@ -506,16 +506,25 @@ static int f81534_submit_writer(struct usb_serial_port *port, gfp_t mem_flags)
 	/* Check is any data in write_fifo */
 	spin_lock_irqsave(&port->lock, flags);
 
-	if (kfifo_is_empty(&port->write_fifo)) {
-		spin_unlock_irqrestore(&port->lock, flags);
-		return 0;
-	}
+	if (kfifo_is_empty(&port->write_fifo))
+		goto unlock;
 
-	spin_unlock_irqrestore(&port->lock, flags);
+	/*
+	 * The TX_EMPTY notification only tells that the device drained its
+	 * transmitter; the write urb may still be owned by the HCD.  Keep the
+	 * notification pending in that case and let the completion handler
+	 * submit the transfer.
+	 */
+	if (!test_and_clear_bit(0, &port->write_urbs_free))
+		goto unlock;
 
 	/* Check H/W is TXEMPTY */
-	if (!test_and_clear_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty))
-		return 0;
+	if (!test_and_clear_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty)) {
+		set_bit(0, &port->write_urbs_free);
+		goto unlock;
+	}
+
+	spin_unlock_irqrestore(&port->lock, flags);
 
 	urb = port->write_urbs[0];
 	f81534_prepare_write_buffer(port, port->bulk_out_buffers[0]);
@@ -523,7 +532,11 @@ static int f81534_submit_writer(struct usb_serial_port *port, gfp_t mem_flags)
 
 	result = usb_submit_urb(urb, mem_flags);
 	if (result) {
+		spin_lock_irqsave(&port->lock, flags);
+		set_bit(0, &port->write_urbs_free);
 		set_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty);
+		spin_unlock_irqrestore(&port->lock, flags);
+
 		dev_err(&port->dev, "%s: submit failed: %d\n", __func__,
 				result);
 		return result;
@@ -531,6 +544,10 @@ static int f81534_submit_writer(struct usb_serial_port *port, gfp_t mem_flags)
 
 	usb_serial_port_softint(port);
 	return 0;
+
+unlock:
+	spin_unlock_irqrestore(&port->lock, flags);
+	return 0;
 }
 
 static u32 f81534_calc_baud_divisor(u32 baudrate, u32 clockrate)
@@ -1270,6 +1287,11 @@ static void f81534_process_read_urb(struct urb *urb)
 static void f81534_write_usb_callback(struct urb *urb)
 {
 	struct usb_serial_port *port = urb->context;
+	unsigned long flags;
+
+	spin_lock_irqsave(&port->lock, flags);
+	set_bit(0, &port->write_urbs_free);
+	spin_unlock_irqrestore(&port->lock, flags);
 
 	switch (urb->status) {
 	case 0:
@@ -1287,8 +1309,10 @@ static void f81534_write_usb_callback(struct urb *urb)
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

