Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574424;
	b=Ou+1ccg+I/++NiKEc7jSc/LXKlrawwcvFTQUUaxsANpCWh2kojkyPV1DtBZAp1sOGpoI
	 FcuIaMEFdd2hap1Z0g1G5LG6/11xPsSaCDE+yOEStlDzn0oNF3GIufCSu17vidqdXE2fv
	 2lK8zehOiEDgssIhfftOvi3yd78n6QjRQUwNlhOnXsdM/SAnBj5yk7V0KCAVporSRGjg+
	 1y/G0T00znNSH0F97DmD9j7NEu5yAIakA0EXE49qtpc0Z91VDXvC1TXHxP+ZFUIrrNpz5
	 QHlaggMJEw9z+C6Qa1AymXVrkGMHJlL8m11QJ+pk1mFZSza/UneI/uIZ08cDZOkJL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574424;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9tngMWxbkQ9KUV1JzMDnkl64b56eh0P5IK0BZ2vNuro=;
	b=IeLfG4j0wSiD3kUC6VTLgdGLAnQe2XJGEvDYAbG2S40Q0JlhqQK3H7MZCHcYmHddE8s/
	 jhUtZz7GakX1kmK8AsIt9nIYdyNL2kywl+8mbnNqQoSvXSyiKlJmM/ygHMaDjzaJY+3mn
	 bTL3wtIe15SV0dh0wV3k4dRlceaiPxI+BU+VhYCGs9Dbs9flj9sGSWc2KL87BaRagLcNS
	 sDvh7e8mSDKRlikw2iin9wlGOIXrpP5d6Ep14sudZOWxrcaEIh7FtHprZbM7Q3JCzj7AC
	 IcgyFsAKq9nJb5wLb8Y3Jbjeln6j8JdYYlvBXug58emrqcZX7Q9AQXzEomu4FOmURfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE94D606A31F;
	Sun,  6 Dec 2026 16:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE94D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=9tngMWxbkQ
	9KUV1JzMDnkl64b56eh0P5IK0BZ2vNuro=; b=YYsP9qPfF5qVzYhaLRwIBN34iD
	uua0ZvSltGUntECiGIwwmhUYeZ/HPUZXiTMZB+5pMDXGaD5dMeM9USp3iqL45G47
	z5swerIaiiZq7Ck6fGrfTgDblnicIl+SGlOW3HtnuSxcYBt/Qf9NTLGD7Jxo4f6f
	avxDLASuEYODvWpq8=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAWPJLTjBVrenMAAA--.389S2;
	Mon, 07 Dec 2026 00:27:00 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] char: lp: fix use-after-free when a port is removed while open
Date: Mon,  7 Dec 2026 00:26:59 +0800
Message-Id: <20261206162659.2950-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAWPJLTjBVrenMAAA--.389S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Ar1rXrykCF45uw43XF17Awb_yoW3WF1kpa
	1Fg3s8trZYqF17ua9rCa1q934Yyr1xJF1xAanrKa4Iywn8GrWYva9rtasI9Fs5Cry8AFW5
	XF4jga4UCayUJF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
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
	IYCTnIWIevJa73UjIFyTuYvjxUk9mRDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUTD2sVdX8JuwAAse

lp registers one pardevice per port when a parallel port is announced
and keeps it in the static lp_table[] array.  The character device is
destroyed when the port goes away, but a file that was already open
keeps using the same entry.

lp_detach() unregisters the pardevice, and device_unregister() frees it,
leaving lp_table[n].dev dangling.  Closing the still-open file then runs
lp_release(), which calls lp_claim_parport_or_block() and writes
dev->waiting in parport_claim_or_block(), touching freed memory:

  BUG: KASAN: slab-use-after-free in parport_claim_or_block
  Write of size 8 at addr ...
  parport_claim_or_block
  lp_claim_parport_or_block
  lp_release
  __fput

The same dangling pointer is used by lp_write(), lp_read() and the ioctl
paths.

Keep the port device registered until the file is closed: lp_detach()
clears LP_EXIST and, when the minor is busy, leaves the unregistration
to lp_release(), which is what ppdev does for the same problem.  The
port and the low-level driver stay referenced until then, and
parport_remove_port() installs dead_ops, so a file that outlives the
port only reaches no-op operations.  lp_wait_ready() and lp_read()
return -ENODEV instead of spinning on a detached port.

lp_release() drops the port claim before taking lp_mutex, and lp_detach()
takes the same lock, so a close cannot block behind an open that is
waiting for the port this close is about to release.  lp_attach() skips
a minor that still owns a deferred port device, otherwise re-plugging
the adapter before the old file is closed would overwrite
lp_table[n].dev and alias the state of the old and the new open.

---
v2:
 - Do not hold lp_mutex across the port claim in lp_release(), so it
   cannot deadlock with lp_open() waiting for the same port.
 - Drop LP_PARPORT_CLAIMED when the port is gone, so it cannot leak into
   the next open of the same minor.
 - Release the low-level driver's module reference when the deferred
   unregister happens; port->ops->owner is already NULL by then.
 - Report -ENODEV from a read or write that outlives the port instead of
   spinning on it.

Fixes: d6318c0e8318 ("char: lp: detach the device when parallel port is removed")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/char/lp.c  | 79 ++++++++++++++++++++++++++++++++++++++--------
 include/linux/lp.h |  3 ++
 2 files changed, 69 insertions(+), 13 deletions(-)

diff --git a/drivers/char/lp.c b/drivers/char/lp.c
index 24417a00dfe9..e7896d92b839 100644
--- a/drivers/char/lp.c
+++ b/drivers/char/lp.c
@@ -182,7 +182,27 @@ static void lp_release_parport(struct lp_struct *this_lp)
 	}
 }
 
-
+/*
+ * Drop the busy flag and unregister a port device that lp_detach() had to
+ * leave registered.  Called with lp_mutex held.
+ */
+static void lp_put_minor(unsigned int minor)
+{
+	if (!(LP_F(minor) & LP_EXIST) && lp_table[minor].dev) {
+		/*
+		 * port->ops is dead_ops by now, so the reference
+		 * parport_unregister_device() would drop through ->owner is
+		 * already gone; release the one taken at registration here.
+		 */
+		module_put(lp_table[minor].port_owner);
+		lp_table[minor].port_owner = NULL;
+		parport_unregister_device(lp_table[minor].dev);
+		lp_table[minor].dev = NULL;
+	}
+	kfree(lp_table[minor].lp_buffer);
+	lp_table[minor].lp_buffer = NULL;
+	LP_F(minor) &= ~LP_BUSY;
+}
 
 static int lp_preempt(void *handle)
 {
@@ -287,6 +307,8 @@ static int lp_wait_ready(int minor, int nonblock)
 	}
 
 	do {
+		if (!(LP_F(minor) & LP_EXIST))
+			return -ENODEV;
 		error = lp_check_status(minor);
 		if (error && (nonblock || (LP_F(minor) & LP_ABORT)))
 			break;
@@ -447,6 +469,10 @@ static ssize_t lp_read(struct file *file, char __user *buf,
 	}
 
 	while (retval == 0) {
+		if (!(LP_F(minor) & LP_EXIST)) {
+			retval = -ENODEV;
+			break;
+		}
 		retval = parport_read(port, kbuf, count);
 
 		if (retval > 0)
@@ -525,24 +551,24 @@ static int lp_open(struct inode *inode, struct file *file)
 		lp_release_parport(&lp_table[minor]);
 		if (status & LP_POUTPA) {
 			printk(KERN_INFO "lp%d out of paper\n", minor);
-			LP_F(minor) &= ~LP_BUSY;
+			lp_put_minor(minor);
 			ret = -ENOSPC;
 			goto out;
 		} else if (!(status & LP_PSELECD)) {
 			printk(KERN_INFO "lp%d off-line\n", minor);
-			LP_F(minor) &= ~LP_BUSY;
+			lp_put_minor(minor);
 			ret = -EIO;
 			goto out;
 		} else if (!(status & LP_PERRORP)) {
 			printk(KERN_ERR "lp%d printer error\n", minor);
-			LP_F(minor) &= ~LP_BUSY;
+			lp_put_minor(minor);
 			ret = -EIO;
 			goto out;
 		}
 	}
 	lp_table[minor].lp_buffer = kmalloc(LP_BUFFER_SIZE, GFP_KERNEL);
 	if (!lp_table[minor].lp_buffer) {
-		LP_F(minor) &= ~LP_BUSY;
+		lp_put_minor(minor);
 		ret = -ENOMEM;
 		goto out;
 	}
@@ -569,13 +595,20 @@ static int lp_release(struct inode *inode, struct file *file)
 {
 	unsigned int minor = iminor(inode);
 
-	lp_claim_parport_or_block(&lp_table[minor]);
-	parport_negotiate(lp_table[minor].dev->port, IEEE1284_MODE_COMPAT);
-	lp_table[minor].current_mode = IEEE1284_MODE_COMPAT;
-	lp_release_parport(&lp_table[minor]);
-	kfree(lp_table[minor].lp_buffer);
-	lp_table[minor].lp_buffer = NULL;
-	LP_F(minor) &= ~LP_BUSY;
+	if (LP_F(minor) & LP_EXIST) {
+		lp_claim_parport_or_block(&lp_table[minor]);
+		parport_negotiate(lp_table[minor].dev->port,
+				  IEEE1284_MODE_COMPAT);
+		lp_table[minor].current_mode = IEEE1284_MODE_COMPAT;
+		lp_release_parport(&lp_table[minor]);
+	} else {
+		/* The port is gone; drop a claim left by an earlier write. */
+		lp_table[minor].bits = 0;
+	}
+
+	mutex_lock(&lp_mutex);
+	lp_put_minor(minor);
+	mutex_unlock(&lp_mutex);
 	return 0;
 }
 
@@ -929,6 +962,7 @@ static int lp_register(int nr, struct parport *port)
 						      &ppdev_cb, nr);
 	if (lp_table[nr].dev == NULL)
 		return 1;
+	lp_table[nr].port_owner = port->ops->owner;
 	lp_table[nr].flags |= LP_EXIST;
 
 	if (reset)
@@ -971,9 +1005,13 @@ static void lp_attach(struct parport *port)
 			return;
 		}
 		for (i = 0; i < LP_NO; i++)
-			if (port_num[i] == -1)
+			if (port_num[i] == -1 && !lp_table[i].dev &&
+			    !(LP_F(i) & LP_BUSY))
 				break;
 
+		if (i == LP_NO)
+			return;
+
 		if (!lp_register(i, port))
 			lp_count++;
 		break;
@@ -981,6 +1019,8 @@ static void lp_attach(struct parport *port)
 	default:
 		for (i = 0; i < LP_NO; i++) {
 			if (port->number == parport_nr[i]) {
+				if (lp_table[i].dev || (LP_F(i) & LP_BUSY))
+					break;
 				if (!lp_register(i, port))
 					lp_count++;
 				break;
@@ -1002,14 +1042,27 @@ static void lp_detach(struct parport *port)
 	}
 #endif /* CONFIG_LP_CONSOLE */
 
+	mutex_lock(&lp_mutex);
 	for (n = 0; n < LP_NO; n++) {
 		if (port_num[n] == port->number) {
 			port_num[n] = -1;
 			lp_count--;
 			device_destroy(&lp_class, MKDEV(LP_MAJOR, n));
+			LP_F(n) &= ~LP_EXIST;
+			if (LP_F(n) & LP_BUSY) {
+				/*
+				 * Still used by an open file; lp_put_minor()
+				 * unregisters it when that file is closed.
+				 */
+				wake_up_interruptible(&lp_table[n].waitq);
+				continue;
+			}
 			parport_unregister_device(lp_table[n].dev);
+			lp_table[n].dev = NULL;
+			lp_table[n].port_owner = NULL;
 		}
 	}
+	mutex_unlock(&lp_mutex);
 }
 
 static struct parport_driver lp_driver = {
diff --git a/include/linux/lp.h b/include/linux/lp.h
index be8a07eb2083..87af45e2ee64 100644
--- a/include/linux/lp.h
+++ b/include/linux/lp.h
@@ -43,8 +43,11 @@ struct lp_stats {
 };
 #endif
 
+struct module;
+
 struct lp_struct {
 	struct pardevice *dev;
+	struct module *port_owner;
 	unsigned long flags;
 	unsigned int chars;
 	unsigned int time;
-- 
2.34.1

