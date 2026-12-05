Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490029;
	b=2Wz1O8nNGBDMDNrSLeMDlCWUGjQiuWCIWMLQwcyrleb2Q0QAacoocqMaU7xqgJS/D2F0
	 fqviXWPPMkEOTX3eKwhrJ6yd4OLNdojGgQMadIlfredpxnc3kyt6bVLweMLex54iCrL0u
	 Ao5Czed2NrWNg+wFRERiKFOUSXSvYZz551v7oE8l6KPzQ/sAjNB62Fv4Huj2zQXhrVzl2
	 NzAWNbscg5Ly5XiiB7yFf5H8fPcrFK2VKli/TQw+MQB/jHQos1Tfp7hYQ6deuZlYuFJBt
	 5pFdx7ayxwGXuWmLm/m68UP8v6w/bnzq4Cv4jVTetLHzU7TLS8EoG2yYzlRLYrc1PaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490029;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gwWkEdx0jIExOs3qcMksX5WA/5sMueoy1VEu3Qk6PUc=;
	b=VnX2AHsqd/nYKL6g5wGqcwTVPe5D5B/BWcC+dGLK5PuyGq2bMc9LEiJGJdPdRil1Gj4q
	 rcrG5gHxgH1TG1fpYgMmuuFRAuvYRA29c0FDYzL/XXNin495Y8tSdZZAh/JFQENgtmIq7
	 98ubs3hDxPhyj0vBb2E3MRQUXx+lBBIa0dqtqDyEEBnd43I4BhFU9cc14bg3hjrk4vThF
	 zZNpqfD6yAr3BLyQjv6/jhXYL68zaDU9M3oGl4UZLPx7qd3D+1pYdmV5h8GXN5iXx0CRs
	 7V0rt7yaIQ7Vg4boPSJtYkkiuzAxDT76mii5iMCyMRhm45YAstkWLt0GC7Z919VkcUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE631606A31F;
	Sat,  5 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE631606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=gwWkEdx0jI
	ExOs3qcMksX5WA/5sMueoy1VEu3Qk6PUc=; b=NVAGaS8SZQW8fkKynf3MxddVJW
	Z0jN204Z5rpCzn6JqFUo7R2fjXDwEyf8jXLwKC9i90al5UNEnnPo0qZaxKNhILVN
	kMXlbREITJzQhiW3Aps8GWBmsXM4oqZwsaaQkwx6xV5gYs56EirKQoXcXMA9Trqd
	EzSW0DmTBXtENAEes=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkD2OP4mQxRriiSVAg--.33872S2;
	Sun, 06 Dec 2026 01:00:23 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] USB: serial: cypress_m8: fix write URB double-submission race
Date: Sun,  6 Dec 2026 01:00:22 +0800
Message-Id: <20261205170022.4906-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkD2OP4mQxRriiSVAg--.33872S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCw1UXFW7Jr48tw47tw4kXrb_yoW5Ww4UpF
	WfK3yFyFWDZr109w4DJr4jqr4UAan8WryfCry8W398AwsxX34kK3WIkr90gFyUJr9ag3yY
	qF4qvrWrC3yUCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUInNVDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUSD2sUK00IvwAAs0

cypress_send() is called from both the tty write path and the
interrupt-out URB completion handler.  It uses priv->write_urb_in_use to
ensure that only one write URB is in flight, but the flag is tested in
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

Set write_urb_in_use while testing it, so that setting up the transfer
buffer and submitting the URB are covered by the same guard, and clear
it again when there is nothing to send.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/cypress_m8.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/serial/cypress_m8.c b/drivers/usb/serial/cypress_m8.c
index 78fb1389b34c..340863affc65 100644
--- a/drivers/usb/serial/cypress_m8.c
+++ b/drivers/usb/serial/cypress_m8.c
@@ -703,6 +703,7 @@ static void cypress_send(struct usb_serial_port *port)
 		spin_unlock_irqrestore(&priv->lock, flags);
 		return;
 	}
+	priv->write_urb_in_use = 1;
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	/* clear buffer */
@@ -739,8 +740,12 @@ static void cypress_send(struct usb_serial_port *port)
 					&port->interrupt_out_buffer[offset],
 					port->interrupt_out_size - offset,
 					&priv->lock);
-	if (count == 0)
+	if (count == 0) {
+		spin_lock_irqsave(&priv->lock, flags);
+		priv->write_urb_in_use = 0;
+		spin_unlock_irqrestore(&priv->lock, flags);
 		return;
+	}
 
 	switch (priv->pkt_fmt) {
 	default:
@@ -754,10 +759,6 @@ static void cypress_send(struct usb_serial_port *port)
 	dev_dbg(dev, "%s - count is %d\n", __func__, count);
 
 send:
-	spin_lock_irqsave(&priv->lock, flags);
-	priv->write_urb_in_use = 1;
-	spin_unlock_irqrestore(&priv->lock, flags);
-
 	if (priv->cmd_ctrl)
 		actual_size = 1;
 	else
-- 
2.34.1

