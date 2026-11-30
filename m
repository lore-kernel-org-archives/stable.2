Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041348;
	b=QmtOkmyq23IyH04TgR3w25i+JLSwdP1/sYuovStD3Td1dD8zBP38Q0uZCD0OreKtD0yo
	 3/wBCbjMglHAvXOkEr7RfFNwfn2RSUMMgGRor2KeODihguOU6s1Me+g6zAbtJvvbbM8Wq
	 i7zU06Pyy83tw1E0QxeOTg/QSWHYFbC6SFO/wOHTwSoVT0R6rJXRiUwSPVD3loTAFSjjt
	 8ja4y40HDFlLJ1PhcB8aenAInCeSIdS6dEEtYiMJe7ZVErDVtJIA4PswBMXhBYAWk+vi4
	 FP/MffoNjZU9ZtmmD+83IAtr2LKBRt298mlexnHFU9M1agnlAhiSWfSKCEK61PmtwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041348;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SjLxnGfirGJlI7O7qgvUKJ+FILt9SPmf/toacNCXn24=;
	b=gqhFqsPeLbVO10ChOH+ZB9f+AceNacKpwQ/lMII6bb3efCF9klHfiqfwja4WTrIPPUXx
	 Nf9HoSc5nalkg60WDYtOGoXgAJfTFQ4SViRIkSDuoAUnn9gZhH5g5dBP8JxXCecbLfDK8
	 DgRmU0M/JHnLWtpv2dbJ9t6+1p8p1GxosHWx8pm0D7UM+Va6+yIofL+QdthUqCYxbkx2L
	 X6k3Nx8inytsnJRNMQ2JK0Xeh/lmmfHoftW8Gw1OOPjDvXZje7g1f3N0jY7xP313L6z96
	 XzksNtOJcvKu4S3c5Qm8m9Mf0gZF54Q9ENpjItU7n5E8XS0DI1S9zS8+xoVdPiPEiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 282D5606A31C;
	Mon, 30 Nov 2026 12:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282D5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=SjLxnGfirG
	JlI7O7qgvUKJ+FILt9SPmf/toacNCXn24=; b=r+vHRUfpmQlxVcG+u/CHBPEvJU
	DcFiWvafOhGur/DODSJzJd89UblQQE10z2Xwm9MXghz3A4oVu3kk7bqCWh74uCNV
	+2m6kM/ZfFHv4gqBvkV++NzCRMcsAjWPYYZSwS/2UbtkTXwu4HEfedFDmSWYkxE6
	6iBwuQbE8Z+u8rmms=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBGagB2ag1r8jJpAg--.54497S2;
	Mon, 30 Nov 2026 20:22:15 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] USB: serial: opticon: fix use-after-free in write completion
Date: Mon, 30 Nov 2026 20:22:13 +0800
Message-Id: <20261130122213.11578-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBGagB2ag1r8jJpAg--.54497S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1xJFyfZryDGr17CrWxJFb_yoW8KFW7pF
	W3KFWqkFyDtr1ak3Z8Aw4fZF1ruwsrJFy7Cr92g34Yvr1aqw1FyFy0q3s0kFZ8GF92yFZI
	qw1qq3yUGa45KFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0bzstUUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9q2nwAAst

The write URBs are anchored in a per-port anchor that is embedded in
the driver's private data, but the anchor is never drained when the
port is removed.

The close callback does kill the anchored URBs, but it runs before the
line discipline is released: tty_release() calls ->close() before
tty_ldisc_release(), and some line disciplines (e.g. ppp) call
tty->ops->write() directly from their transmit path.  A write
submitted after the close callback has drained the anchor will
therefore remain in flight until the port is removed, where the
deferred giveback of the URB accesses the already freed private data:

    BUG: KASAN: slab-use-after-free in usb_anchor_suspend_wakeups
    Write of size 4 at addr ...
    ...
    usb_anchor_suspend_wakeups
    __usb_hcd_giveback_urb
    ...
    Freed by task 11:
    ...
    usb_serial_device_remove
    ...
    kfree

Fix this by killing any anchored URBs in port_remove() before freeing
the private data, as is already done by the garmin_gps driver.  The
completion handler also queues the port work, which
usb_serial_disconnect() cancelled before removing the port, so cancel
the work again before returning.

Fixes: e6421583953f ("USB: serial: opticon: stop all I/O on close()")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
v2:
- Cancel the port work queued by the completion handler: it is
  queued after usb_serial_disconnect() cancelled it and could
  otherwise outlive the port.

 drivers/usb/serial/opticon.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/serial/opticon.c b/drivers/usb/serial/opticon.c
index 152dfc901cd8..3477faff1e24 100644
--- a/drivers/usb/serial/opticon.c
+++ b/drivers/usb/serial/opticon.c
@@ -368,6 +368,12 @@ static void opticon_port_remove(struct usb_serial_port *port)
 {
 	struct opticon_private *priv = usb_get_serial_port_data(port);
 
+	usb_kill_anchored_urbs(&priv->anchor);
+	/*
+	 * Killing the anchored URBs may have run the completion handler,
+	 * which queues the port work after usb_serial_disconnect() cancelled it.
+	 */
+	cancel_work_sync(&port->work);
 	kfree(priv);
 }
 
-- 
2.34.1

