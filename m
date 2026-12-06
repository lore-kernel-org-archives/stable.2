Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574118;
	b=N7LiDLPJkqsTuIZ8vs4pylADXQ8AtE1enb+79prGtz9iYyjK8Bq5t1Sc4N2RihDidUkA
	 JSACY0Coy2AhuRAvufLoaobwHTWAJJKPYqdZM9+NinjjVaEiAh+RwBOBTQ/jFD1G7TU2p
	 DNYJMR81NY2wv/rB94/cIJoEoGSZg5rQ4R2s9Ih9tgQ13l+nerugq7Ya9V/QiMMFAEfs/
	 x8Vq7Gf6ScXKsi6QY2xA1a9qf0HJH7ds/MOxWyFZ9Hvn+z0XI09mBoA0dN+Ez3cWsIGkd
	 JewBCiDpRwZDd6kmy0yisDKWX9VLVY4vEOiQAeCKMM/d2/htpaGUrDygkJ1vf8KbLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574118;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=q10fd7CR7MTyyjGdHrHzWzQD6/KjBflqCppBTgRBifA=;
	b=lXjkdvksrfkf2SZ8yNsFXM2hiwo6Ry4ivY/5jvkdW4Vdh+8eIOEe+wbTzcKynx14Mz+0
	 S9NIVHFOQ9t8JwGQHg+keCQUJ1kwn4Lus7BPpFdNzTcVcSZBBoJJGFzeB4OD3mWWF8eoH
	 A9GVG7YSf/gyGOMHuXtiAQbJY5OIZEoB1xH7cj+uGko53ZLBfHin78Mm2GFW0O13z4yqq
	 rxmKbTiPzFT8j/gzxNKqEBo6Pk108NW+JLz2Xu26DVotvfRiba8+M3ryPu869f3Syo6gc
	 S3GTVCKtaU29YE3uq7dKmlO09asKT1tqUnV2SdbEkFHgjwwvI5SwxkbZYhDtSLxLw5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E64F9606A31F;
	Sun,  6 Dec 2026 16:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=q10fd7CR7M
	TyyjGdHrHzWzQD6/KjBflqCppBTgRBifA=; b=QihrLOL6Kpz8RwJDPkIqtBaSoh
	OduFl50t+wAaxR97VHg78YzejM+6BoB7MTWnIgv+ZG+zIxOxuHgWPJxGhu0wq8V8
	lPgxpcceHDmzual9wvBEYiyUsVwOheckDMrfIanogOvU/wA4lVCe7Te0xYA3tk+K
	hvlEr+9gIrYAUbUF8=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBWG8WfixVro2IAAA--.144S2;
	Mon, 07 Dec 2026 00:21:52 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] USB: serial: mos7720: fix use-after-free in write paths
Date: Mon,  7 Dec 2026 00:21:50 +0800
Message-Id: <20261206162150.18405-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBWG8WfixVro2IAAA--.144S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFy5Kr43WF4kCFyUAF4rGrg_yoW5Cw1fpF
	W3KrWjvFWDtw4xCw1DGanxZFyFvw4xtryxCry8Z3s5Zr15try3X3Wxu3yYyFnxAr9xCFy2
	yFsYvrWUCr17Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUsBMKDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUTD2sVdX8JPwABsb

The write URB pool is freed at close(), but the TTY line discipline can
still invoke the driver write_room() and write() callbacks after close()
has returned.  tty_release() calls the driver close() before it flushes
the flip-buffer work, so a port that is still processing received data
can flush pending echo characters to the driver and dereference the
freed URBs.

A KASAN slab-use-after-free was observed in mos7720_write_room() while
reading the status of a freed urb, followed by an "urb submitted while
active" warning when mos7720_write() tried to resubmit the same urb.

Mark the port closed before the write URBs are killed, and refuse to
report room or submit data once the port has been closed, as the other
USB serial drivers do.

The issue was found by exercising the driver with a virtual USB device
during automated testing.  The change has only been compile tested; no
physical device was available for runtime testing.

Fixes: 0f64478cbc7a ("USB: add USB serial mos7720 driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v2:
  - Keep the write URB pool lifetime as it is and only gate the write
    paths on the port being open, matching the other USB serial drivers.
---
 drivers/usb/serial/mos7720.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/serial/mos7720.c b/drivers/usb/serial/mos7720.c
index 104f43a8f4d8..dde61131e1f9 100644
--- a/drivers/usb/serial/mos7720.c
+++ b/drivers/usb/serial/mos7720.c
@@ -954,6 +954,9 @@ static unsigned int mos7720_chars_in_buffer(struct tty_struct *tty)
 	int i;
 	unsigned int chars = 0;
 
+	if (!mos7720_port->open)
+		return 0;
+
 	for (i = 0; i < NUM_URBS; ++i) {
 		if (mos7720_port->write_urb_pool[i] &&
 		    mos7720_port->write_urb_pool[i]->status == -EINPROGRESS)
@@ -975,6 +978,8 @@ static void mos7720_close(struct usb_serial_port *port)
 	if (mos7720_port == NULL)
 		return;
 
+	mos7720_port->open = 0;
+
 	for (j = 0; j < NUM_URBS; ++j)
 		usb_kill_urb(mos7720_port->write_urb_pool[j]);
 
@@ -993,8 +998,6 @@ static void mos7720_close(struct usb_serial_port *port)
 
 	write_mos_reg(serial, port->port_number, MOS7720_MCR, 0x00);
 	write_mos_reg(serial, port->port_number, MOS7720_IER, 0x00);
-
-	mos7720_port->open = 0;
 }
 
 static int mos7720_break(struct tty_struct *tty, int break_state)
@@ -1033,6 +1036,9 @@ static unsigned int mos7720_write_room(struct tty_struct *tty)
 	unsigned int room = 0;
 	int i;
 
+	if (!mos7720_port->open)
+		return 0;
+
 	/* FIXME: Locking */
 	for (i = 0; i < NUM_URBS; ++i) {
 		if (mos7720_port->write_urb_pool[i] &&
@@ -1063,6 +1069,9 @@ static int mos7720_write(struct tty_struct *tty, struct usb_serial_port *port,
 	if (mos7720_port == NULL)
 		return -ENODEV;
 
+	if (!mos7720_port->open)
+		return 0;
+
 	/* try to find a free urb in the list */
 	urb = NULL;
 
-- 
2.34.1

