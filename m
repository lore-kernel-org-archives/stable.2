Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401254;
	b=ZtPH5YxACYY65+UW824UkyrReXbo2LPJ7Rk4hzjQHkyhEhFPWxgZ+UnLU4RtzjBitS+D
	 X7q4hUO/2Kvr+NgkXZWPe7J/oDWjqc9TNRRa9JT5Swchn7yyd9YwxL2qVM390fuK+dmyE
	 OJOqQQ7Y6eM+uUG4n65YgSO3GNj7GeiPpbU3VPEt81iPWbRtSPv29fMmbtZy38wCOUUUI
	 AxziCCtN+C0G/IPxVLYjWLstSZw7rzTonUtrTWX4mto1VDqpm1mO7UgEzluR5gMNXA2fG
	 V5SvUmd0fz8gl9FXJDPSLLtTHT8U6EbAjw8pAVmLiUHKD8Xw3H+lr+nfyWnJeoqofvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401254;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X4U6E81MMkeIk9D0N5fd3d25f0SMaZFqqHglOBjbMbg=;
	b=DfIaNlxJSGuUI9SuQzfN4KLU796s+nMh18uatDTOfZuaXqlHKZYt36qLebJ3wtFgXZKU
	 cfDwbFhDHUBBct2EnguUnoZRaGksIyKrxpIWahBQ3myoi6wkOseLb+rmg0fe3qChY55hT
	 hU/fp4Zol9CegnSAOKMf5qYDqZ9L6j2lxCt6MtoIgWfE7Wm9FzvuWgb/9ndE6xrkazFVC
	 FR0oI32T5S926FvNUKp0Q4NaeiAIdsfYu7RyrW8vJa7M92cUsQZPuVpgxYNbxZZj9V886
	 K+IiwxIY17lPXYLjNtDZiw256Ob0Q8Ny+dCIPFi1T4IfhRqTxAMcaCQjk6eYdpxfAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87394606A322;
	Fri,  4 Dec 2026 16:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87394606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=X4U6E81MMk
	eIk9D0N5fd3d25f0SMaZFqqHglOBjbMbg=; b=2hGjUsviXa29NSIUt3H3IqUa3T
	GW2zRgJKuZcI1PmJ3VGXeB5fNp3SCnl+w+Y/zfT2y1ph6KIfHPKDSDP3WroS0ECp
	/wXel5QevcvV4M4WRxjHAkF91/Hm6gJV9IzG3XGFtsxJDZLfG9c9qsdBadxs2POl
	mVs3v4rzGEACI/ydk=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkD2OwFd6BJrR+2NAg--.54902S2;
	Sat, 05 Dec 2026 00:20:45 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] USB: serial: mos7720: fix use-after-free in write paths
Date: Sat,  5 Dec 2026 00:20:44 +0800
Message-Id: <20261204162044.17524-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkD2OwFd6BJrR+2NAg--.54902S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFy5Kr43WF4kZr47uFWDtwb_yoW7JryUpa
	13Kr4UtFW5Jw47uwn8GFs0yFyrtw40qa42kry09rZavr1rtryayas7CrZ0yFs7Ar9xCFyx
	tr4vvrWUCr1UJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UYxBIdaVFxhVjvjDU0xZFpf9x07j-6p9UUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sS11oLDQAAso

The write URB pool is allocated at open() and freed at close(), but the
TTY line discipline can still invoke the driver write_room() and write()
callbacks after close() has returned.  tty_release() calls the driver
close() before it flushes the flip-buffer work, so a port that is still
processing received data can flush pending echo characters to the driver
and dereference the freed URBs.

A KASAN slab-use-after-free was observed in mos7720_write_room() while
reading the status of a freed urb, followed by an "urb submitted while
active" warning when mos7720_write() tried to resubmit the same freed
urb.

Give the write URB pool the same lifetime as the port instead: allocate
it at port probe and free it at port removal, after the URBs have been
killed.  This matches how usb-serial core manages its own read and write
URBs and makes the write callbacks safe against a racing close().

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
 drivers/usb/serial/mos7720.c | 70 ++++++++++++++++++++----------------
 1 file changed, 39 insertions(+), 31 deletions(-)

diff --git a/drivers/usb/serial/mos7720.c b/drivers/usb/serial/mos7720.c
index 104f43a8f4d8..985a0ac51f98 100644
--- a/drivers/usb/serial/mos7720.c
+++ b/drivers/usb/serial/mos7720.c
@@ -843,13 +843,10 @@ static int mos77xx_calc_num_ports(struct usb_serial *serial,
 static int mos7720_open(struct tty_struct *tty, struct usb_serial_port *port)
 {
 	struct usb_serial *serial;
-	struct urb *urb;
 	struct moschip_port *mos7720_port;
 	int response;
 	int port_number;
 	__u8 data;
-	int allocated_urbs = 0;
-	int j;
 
 	serial = port->serial;
 
@@ -860,26 +857,6 @@ static int mos7720_open(struct tty_struct *tty, struct usb_serial_port *port)
 	usb_clear_halt(serial->dev, port->write_urb->pipe);
 	usb_clear_halt(serial->dev, port->read_urb->pipe);
 
-	/* Initialising the write urb pool */
-	for (j = 0; j < NUM_URBS; ++j) {
-		urb = usb_alloc_urb(0, GFP_KERNEL);
-		mos7720_port->write_urb_pool[j] = urb;
-		if (!urb)
-			continue;
-
-		urb->transfer_buffer = kmalloc(URB_TRANSFER_BUFFER_SIZE,
-					       GFP_KERNEL);
-		if (!urb->transfer_buffer) {
-			usb_free_urb(mos7720_port->write_urb_pool[j]);
-			mos7720_port->write_urb_pool[j] = NULL;
-			continue;
-		}
-		allocated_urbs++;
-	}
-
-	if (!allocated_urbs)
-		return -ENOMEM;
-
 	 /* Initialize MCS7720 -- Write Init values to corresponding Registers
 	  *
 	  * Register Index
@@ -978,14 +955,6 @@ static void mos7720_close(struct usb_serial_port *port)
 	for (j = 0; j < NUM_URBS; ++j)
 		usb_kill_urb(mos7720_port->write_urb_pool[j]);
 
-	/* Freeing Write URBs */
-	for (j = 0; j < NUM_URBS; ++j) {
-		if (mos7720_port->write_urb_pool[j]) {
-			kfree(mos7720_port->write_urb_pool[j]->transfer_buffer);
-			usb_free_urb(mos7720_port->write_urb_pool[j]);
-		}
-	}
-
 	/* While closing port, shutdown all bulk read, write  *
 	 * and interrupt read if they exists, otherwise nop   */
 	usb_kill_urb(port->write_urb);
@@ -1703,6 +1672,8 @@ static void mos7720_release(struct usb_serial *serial)
 static int mos7720_port_probe(struct usb_serial_port *port)
 {
 	struct moschip_port *mos7720_port;
+	struct urb *urb;
+	int i;
 
 	mos7720_port = kzalloc_obj(*mos7720_port);
 	if (!mos7720_port)
@@ -1710,16 +1681,53 @@ static int mos7720_port_probe(struct usb_serial_port *port)
 
 	mos7720_port->port = port;
 
+	for (i = 0; i < NUM_URBS; ++i) {
+		urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!urb)
+			goto err_free;
+
+		urb->transfer_buffer = kmalloc(URB_TRANSFER_BUFFER_SIZE,
+					       GFP_KERNEL);
+		if (!urb->transfer_buffer) {
+			usb_free_urb(urb);
+			goto err_free;
+		}
+
+		mos7720_port->write_urb_pool[i] = urb;
+	}
+
 	usb_set_serial_port_data(port, mos7720_port);
 
 	return 0;
+
+err_free:
+	while (i-- > 0) {
+		urb = mos7720_port->write_urb_pool[i];
+		kfree(urb->transfer_buffer);
+		usb_free_urb(urb);
+	}
+	kfree(mos7720_port);
+
+	return -ENOMEM;
 }
 
 static void mos7720_port_remove(struct usb_serial_port *port)
 {
 	struct moschip_port *mos7720_port;
+	struct urb *urb;
+	int i;
 
 	mos7720_port = usb_get_serial_port_data(port);
+
+	for (i = 0; i < NUM_URBS; ++i) {
+		urb = mos7720_port->write_urb_pool[i];
+		if (!urb)
+			continue;
+		usb_kill_urb(urb);
+		kfree(urb->transfer_buffer);
+		usb_free_urb(urb);
+	}
+
 	kfree(mos7720_port);
 }
 
-- 
2.34.1

