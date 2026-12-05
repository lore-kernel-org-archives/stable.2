Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488710;
	b=re00igUhTnUoPmJWCFTe8wz0+cVfP3vQyLJ1vcZ89SMzE2/IiezILSgVYkn4fKlY1fwv
	 ug66ItXCIeKbmVaG60et/J5FSRgJiX80Q6hgXICR7CFNKRRBbesmw2SfznwIjHRIcA2xa
	 7HExM1bAwpbi+fW3kiR3BKfPM22TkSKtTQaN2temQVDuji3EbFqSZeczbuH4zyUXUV7i6
	 +ikkOZXabN1IgZk9T4XL1Tyzrt32XKC1syyY7r++w4EPmYv69KbtB5kkVdiylX9zBaQSE
	 7cooCPa+KSalHEZexTk9u3ogQmvrJVBxz+1Da9UK2OdH8piZINw3ZgTeGSCa951YlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488710;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=O7yCSNlCvcMEfgz3OB1OSdQrCr1h9wlETLGIspVfIC4=;
	b=EMTD8nihmiRHbpn2NCw+alEB3rx8nPQDwy4UZZpQhpc1ep0RXkBlbyze0M2myufplaPp
	 M4CQ9a+ilO4AdFsA/fm8PnfmpFRiWBut1O5SphhC2s1JG5mSgHRxTaZNwiVobYoK8Yv6G
	 xnjpFy/NPPXVtk/fPh+laTIxgI97vWTAqVdMxNvrDZL/viNKHTLVopKUErFpxnxwDkOuL
	 OVdzlglLdrk1AXTiAR7Vwx5ITv1sNQZIfjk084UgjVNoqEK7A2TGEODBzG8O4ZErFLbLF
	 3d6wux9Dcvemr+bEy+oKdrDIi6YjtAkqv+84rUPaqpBM5H8BJm0ktR9Dkz6kHHtjO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E26C606A31F;
	Sat,  5 Dec 2026 16:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E26C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=O7yCSNlCvc
	MEfgz3OB1OSdQrCr1h9wlETLGIspVfIC4=; b=Nx5EHbIfp5VSlQaG3IzYUn6/Di
	k5pkuxXtJ5jhSyxifiu3S9cWku6Doe42ccUVRsyQ5aCt4BEM7YWXq7Q7g5X69G9G
	A0n7ynPIWCzE+a5rLlbdUMI3iL4RhotKncuL7n4fORHGI26x+09PCA4oxf8ptcAl
	3zxx/hC8jmqq+uUjI=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBWfwX9PRRr_fuUAg--.10353S2;
	Sun, 06 Dec 2026 00:38:22 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] char: lp: fix use-after-free when a port is removed while open
Date: Sun,  6 Dec 2026 00:38:21 +0800
Message-Id: <20261205163821.3433-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBWfwX9PRRr_fuUAg--.10353S2
X-Coremail-Antispam: 1UD129KBjvJXoW3WF1kur48Ww1kJrykWF4DJwb_yoW7Xr15pa
	1Fg3s8trZYqF47ua13J3Wq9FyYyr1xZF48Ja17ta42vw1DGr42va9rtas0kFZ5Cry8AFW5
	XF1jga4UuFWUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU92b7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
	BIdaVFxhVjvjDU0xZFpf9x07jTxRhUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUSD2sUK00HRwAAsD

lp registers one pardevice per port when a parallel port is announced
and stores it in the static lp_table[] array.  The character device is
destroyed when the port goes away, but a file that is already open
keeps referring to that entry.

lp_detach() unregisters the pardevice, and device_unregister() frees
it, while leaving lp_table[n].dev dangling.  Closing the still-open
file then runs lp_release(), which calls lp_claim_parport_or_block()
and writes dev->waiting in parport_claim_or_block(), touching freed
memory:

  BUG: KASAN: slab-use-after-free in parport_claim_or_block
  Write of size 8 at addr ...
  parport_claim_or_block
  lp_claim_parport_or_block
  lp_release
  __fput

The same dangling pointer is used by lp_write(), lp_read() and several
ioctl paths.

Keep the pardevice registered until the open file is closed:
lp_detach() now clears LP_EXIST and defers parport_unregister_device()
when LP_BUSY is set, and lp_release() unregisters it after the last
user is gone.  This is the same lifetime model ppdev already uses.
parport keeps the port and the low-level driver referenced until the
deferred unregister, and parport_remove_port() switches to dead_ops, so
no operation after detach reaches the removed device.

lp_attach() must also skip a minor that still owns a deferred
pardevice, otherwise re-plugging the adapter before the old file is
closed would overwrite lp_table[n].dev and alias the state of the old
and new opens.

Fixes: d6318c0e8318 ("char: lp: detach the device when parallel port is removed")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/char/lp.c | 52 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 45 insertions(+), 7 deletions(-)

diff --git a/drivers/char/lp.c b/drivers/char/lp.c
index 24417a00dfe9..cdf27f9d306d 100644
--- a/drivers/char/lp.c
+++ b/drivers/char/lp.c
@@ -569,13 +569,29 @@ static int lp_release(struct inode *inode, struct file *file)
 {
 	unsigned int minor = iminor(inode);
 
-	lp_claim_parport_or_block(&lp_table[minor]);
-	parport_negotiate(lp_table[minor].dev->port, IEEE1284_MODE_COMPAT);
-	lp_table[minor].current_mode = IEEE1284_MODE_COMPAT;
-	lp_release_parport(&lp_table[minor]);
+	mutex_lock(&lp_mutex);
+	if (LP_F(minor) & LP_EXIST) {
+		mutex_unlock(&lp_mutex);
+		lp_claim_parport_or_block(&lp_table[minor]);
+		parport_negotiate(lp_table[minor].dev->port,
+				  IEEE1284_MODE_COMPAT);
+		lp_table[minor].current_mode = IEEE1284_MODE_COMPAT;
+		lp_release_parport(&lp_table[minor]);
+		mutex_lock(&lp_mutex);
+	}
+
+	/*
+	 * If the port was removed while this file was open, lp_detach()
+	 * deferred unregistering the parport device until now.
+	 */
+	if (!(LP_F(minor) & LP_EXIST) && lp_table[minor].dev) {
+		parport_unregister_device(lp_table[minor].dev);
+		lp_table[minor].dev = NULL;
+	}
 	kfree(lp_table[minor].lp_buffer);
 	lp_table[minor].lp_buffer = NULL;
 	LP_F(minor) &= ~LP_BUSY;
+	mutex_unlock(&lp_mutex);
 	return 0;
 }
 
@@ -960,20 +976,26 @@ static void lp_attach(struct parport *port)
 {
 	unsigned int i;
 
+	mutex_lock(&lp_mutex);
 	switch (parport_nr[0]) {
 	case LP_PARPORT_UNSPEC:
 	case LP_PARPORT_AUTO:
 		if (parport_nr[0] == LP_PARPORT_AUTO &&
 		    port->probe_info[0].class != PARPORT_CLASS_PRINTER)
-			return;
+			goto out;
 		if (lp_count == LP_NO) {
 			printk(KERN_INFO "lp: ignoring parallel port (max. %d)\n",LP_NO);
-			return;
+			goto out;
 		}
 		for (i = 0; i < LP_NO; i++)
-			if (port_num[i] == -1)
+			if (port_num[i] == -1 && !lp_table[i].dev)
 				break;
 
+		if (i == LP_NO) {
+			pr_info("lp: ignoring parallel port (max. %d)\n", LP_NO);
+			goto out;
+		}
+
 		if (!lp_register(i, port))
 			lp_count++;
 		break;
@@ -981,6 +1003,9 @@ static void lp_attach(struct parport *port)
 	default:
 		for (i = 0; i < LP_NO; i++) {
 			if (port->number == parport_nr[i]) {
+				/* Still used by an open file from a removed port. */
+				if (lp_table[i].dev)
+					break;
 				if (!lp_register(i, port))
 					lp_count++;
 				break;
@@ -988,6 +1013,8 @@ static void lp_attach(struct parport *port)
 		}
 		break;
 	}
+out:
+	mutex_unlock(&lp_mutex);
 }
 
 static void lp_detach(struct parport *port)
@@ -1002,14 +1029,25 @@ static void lp_detach(struct parport *port)
 	}
 #endif /* CONFIG_LP_CONSOLE */
 
+	mutex_lock(&lp_mutex);
 	for (n = 0; n < LP_NO; n++) {
 		if (port_num[n] == port->number) {
 			port_num[n] = -1;
 			lp_count--;
 			device_destroy(&lp_class, MKDEV(LP_MAJOR, n));
+			LP_F(n) &= ~LP_EXIST;
+			/*
+			 * An open file may still use the parport device after
+			 * the port has gone away; keep it registered until
+			 * lp_release() runs.
+			 */
+			if (LP_F(n) & LP_BUSY)
+				continue;
 			parport_unregister_device(lp_table[n].dev);
+			lp_table[n].dev = NULL;
 		}
 	}
+	mutex_unlock(&lp_mutex);
 }
 
 static struct parport_driver lp_driver = {
-- 
2.34.1

