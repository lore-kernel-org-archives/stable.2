Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574972;
	b=uH4xEPR7170djvoLKbTPAM4RRshOdBers9x9Up3RzXeWzLZ9IwftHQ28or48Cavz5Wt/
	 /uxu+053eIRC0lpLyCNJTfmlKtsY3iC36oXW/Uzstor94G2583V3JCpCZu/y2cp1ttLBr
	 u0kpiZmbNcqQHKH9uwgLZytioGoTvR0EAaHmhKbP+M8Ejd6P91lmIm3d6Em2B9CG4cA3N
	 TgJPUaFt4zsWbXkoMTjDC+JeIhV4VSPOplX4AfbeEK8HKZC3C4DR1YRrpdKe9Sfh6OALf
	 apT71mchubjupMt52MQTANJ1wgHVPNdLvmQCOQ2ZR4OFwHoqUGJmklkdU4DTKENoHhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574972;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tbtluP4rnTOK+lv1EallxLcMruW4YsWi4Tby4iJDCRo=;
	b=2cO8m+SwM9KQKG9xcCqtb1/TkV6xka3QjlbIAcsxO2UCQ7iq0vBKhFnyt07hjm4ycDvw
	 8+MIMs20MLsLMABLc2LP6C7HJMEuCWzQ4wvHiRJcSALQsrk3xhQoyKc8C5OSGwD7fvWcK
	 OeE6v3/ccT80C5aJZ/UG3Bo1ZKLWoqvhtP4ZCYcBOjbR30Jg5icus7Kk8VwsrhY4EMe02
	 u6pcjX6iM/auDs3FmeK1z60addfoHLWnDUsfLCt+7i+qV5qH58wD1aDGViOYDpklLTTs6
	 Q3kskZDpmG3oZ/jdYPmR/gruPXFRXzpnjpxhvpRY8o28gG/KyUFZqeymI5FVzFYZz1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF3EC606A680;
	Sun,  6 Dec 2026 16:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3EC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=tbtluP4rnT
	OK+lv1EallxLcMruW4YsWi4Tby4iJDCRo=; b=yskdIFkkog5jKaJBb9eDtgpiZG
	vdLp+shfY9npQJ83PIqyRrXH8XpjHhgiNP0OXk62JsUvdotsknf20G1Rpy/Qzka9
	eHjBtDCzgSrqyPQiFJ9h9tqysq37VEZKft1MCJ29jQrgyAAGrSJapc9WeOO5C2Sj
	83oOK+ylGhimAJmrU=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAWPJL2jhVrn4AAAA--.471S2;
	Mon, 07 Dec 2026 00:36:06 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] USB: serial: cypress_m8: fix write URB double-submission race
Date: Mon,  7 Dec 2026 00:36:05 +0800
Message-Id: <20261206163605.3589-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAWPJL2jhVrn4AAAA--.471S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCw1UXFW7Jr48tw47tw4kXrb_yoWrWF43pF
	WSkaySyaykZr4jvwsxJr4jqr4UA3Z8Xry3Cry8G395AwsxA34UKw1Skr90gFy5Jr9aq3yY
	vF4qvrW8C3yUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU3b4fDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14JzgAAsL

cypress_send() is called from both the tty write path and the
interrupt-out URB completion handler.  It uses priv->write_urb_in_use to
ensure that only one write URB is in flight, but the flag is checked in
one critical section and set again in another, after the shared
transfer buffer has been prepared.

Two concurrent callers can therefore both observe the flag as clear and
submit the same URB twice.  The host controller then tracks two
transfer descriptors for one URB and the second urb_priv overwrites
urb->hcpriv.  When the first transfer descriptor completes, the
giveback frees the second urb_priv while its transfer descriptor is
still queued on the endpoint ring.  The next submission then writes
through the stale ring entry:

  BUG: KASAN: slab-use-after-free in prepare_transfer
  Write of size 8 at addr ffff888012dd1908
  ...
  prepare_transfer
  xhci_queue_bulk_tx
  xhci_urb_enqueue
  usb_hcd_submit_urb
  cypress_send
  cypress_write_int_callback

The stale transfer descriptor later causes a general protection fault
in xhci_td_cleanup().

Keep priv->lock across the in-use check, buffer setup, and draining of
the write FIFO, and only set write_urb_in_use when a transfer is going
to be submitted.  Data and line-control updates are queued under the
same lock, so a concurrent cypress_send() either makes it into this
transfer or sees the flag clear and submits the data itself; no wakeup
is lost, and the URB can no longer be submitted twice.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
v2: Keep priv->lock across the in-use check, buffer setup and FIFO
    drain, and only set write_urb_in_use when a transfer is going to
    be submitted.  Setting the flag before draining could strand data
    or line-control updates queued by a concurrent cypress_send().

 drivers/usb/serial/cypress_m8.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/serial/cypress_m8.c b/drivers/usb/serial/cypress_m8.c
index 78fb1389b34c..560f25866d28 100644
--- a/drivers/usb/serial/cypress_m8.c
+++ b/drivers/usb/serial/cypress_m8.c
@@ -703,13 +703,11 @@ static void cypress_send(struct usb_serial_port *port)
 		spin_unlock_irqrestore(&priv->lock, flags);
 		return;
 	}
-	spin_unlock_irqrestore(&priv->lock, flags);
 
 	/* clear buffer */
 	memset(port->interrupt_out_urb->transfer_buffer, 0,
 						port->interrupt_out_size);
 
-	spin_lock_irqsave(&priv->lock, flags);
 	switch (priv->pkt_fmt) {
 	default:
 	case packet_format_1:
@@ -730,17 +728,18 @@ static void cypress_send(struct usb_serial_port *port)
 	if (priv->cmd_ctrl) {
 		priv->cmd_count++;
 		dev_dbg(dev, "%s - line control command being issued\n", __func__);
+		priv->write_urb_in_use = 1;
 		spin_unlock_irqrestore(&priv->lock, flags);
 		goto send;
-	} else
-		spin_unlock_irqrestore(&priv->lock, flags);
+	}
 
-	count = kfifo_out_locked(&priv->write_fifo,
-					&port->interrupt_out_buffer[offset],
-					port->interrupt_out_size - offset,
-					&priv->lock);
-	if (count == 0)
+	count = kfifo_out(&priv->write_fifo,
+				&port->interrupt_out_buffer[offset],
+				port->interrupt_out_size - offset);
+	if (count == 0) {
+		spin_unlock_irqrestore(&priv->lock, flags);
 		return;
+	}
 
 	switch (priv->pkt_fmt) {
 	default:
@@ -751,13 +750,12 @@ static void cypress_send(struct usb_serial_port *port)
 		port->interrupt_out_buffer[0] |= count;
 	}
 
-	dev_dbg(dev, "%s - count is %d\n", __func__, count);
-
-send:
-	spin_lock_irqsave(&priv->lock, flags);
 	priv->write_urb_in_use = 1;
 	spin_unlock_irqrestore(&priv->lock, flags);
 
+	dev_dbg(dev, "%s - count is %d\n", __func__, count);
+
+send:
 	if (priv->cmd_ctrl)
 		actual_size = 1;
 	else
-- 
2.34.1

