Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906707;
	b=GEuCArL5nAtnTJFAQt/9zcPie8ce/h9AxcCloT3Y5M43HK8Tq93v8mpmzRnQTlfcl4Wr
	 qB+3PLImEMYZyxAsO35EOGTe/MHN0CYAZSe5Q+SkGquYoRYSy4tR0KN5xvkKqGHTFW+Cb
	 W3+r+gWYZtDIwQ8bkT0prI9ePvANVx3i5Q9gmv5coklBNUI9RaYqyARzkxIrqtlm2KvpN
	 9r5nI9ELWMeakifyKYYzNq+v0Hsq1weKu99BPXjgUgguVk/eCKwtjhX2BW6afKledtmM4
	 NDbO7Or8Xh09s6X6vofWQBhNJ3y0aZvxmF2/Pnn5UxSDwwiEhJ7TAeWxZHgThEwHtUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906707;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YnEkYtLDoou61MHDaODQPigUAFzwDg6Z4exy9ey8nLM=;
	b=yH7xO9RMThr0yIH+/9LSKpxWQUmK+r+oZYwpOxuxE8AyDynBVd2nsDRdmeW9kSKllSbX
	 0M6VWOq39sX/EydTySl5wQF+r6e8Xd0Jr/omsTv9RUorUdfAY8bGw8/A+pM4acwKF3k2w
	 egwNH2VHz6+aPhGhoe4K/+UTEE9v4iNPnr/DmZGA9FrAPXlLpzk88KLX0bJQ2/bz8PEtD
	 h1naAfME9RaGYYjSWPMJaFARQ0hJggTmcDumdJsywOU5JhDmy4+tkWmJoKiEmMi9roPSG
	 Vw5jL1rIaV0acPI6aXsqQY/KhA/tSDZtI3sDRu9RBjVdd2qe9VMPXkpMUNEuA/2i3Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F095606A31A;
	Tue, 22 Dec 2026 02:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F095606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=YnEkYtLDoo
	u61MHDaODQPigUAFzwDg6Z4exy9ey8nLM=; b=fCWkeP0ehQQToY4D9RiYt6lgXZ
	GPs9BzuFW3bAb3if/oQdIwFI32fI5fMlsfpTpQjxNebL2dUV/1djJS/M/KiTN+ms
	w+k/KWmqyna7uJyXRNsxMdCSIjHjHgwvmQ7l7hAaRjClm/AeS0GNEHLmbG3drRWt
	9FbAlyNMIFOM4N8RQ=
Received: from stu.xidian.edu.cn (unknown [113.200.174.124])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBWnyL14ClrMhMYAA--.11401S2;
	Tue, 22 Dec 2026 10:31:18 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH net v2] net: natsemi: remove broken dspcfg_workaround sysfs attribute
Date: Tue, 22 Dec 2026 10:31:17 +0800
Message-Id: <20261222023117.22587-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkBWnyL14ClrMhMYAA--.11401S2
X-Coremail-Antispam: 1UD129KBjvJXoW3JF4ktF13uryDXr4rZr18Xwb_yoW7ZF4xpa
	9xXayqkrWxtr1vgw4DAw47Xa4a9rs3t3yfGFWfK3WS9rn0qr1kKa48CFy0kry3Gr95Cr13
	Ja1kJry7Gr4kAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_
	Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU5gzV7UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUPBWspPAJGNgAAsC

The dspcfg_workaround sysfs attribute is attached to the PCI device via
NATSEMI_CREATE_FILE(pdev, dspcfg_workaround), so the struct device
passed to natsemi_show_dspcfg_workaround() and
natsemi_set_dspcfg_workaround() is &pdev->dev rather than &netdev->dev.
Both callbacks call netdev_priv(to_net_dev(dev)), interpreting a
struct pci_dev as a struct net_device and triggering KASAN
slab-out-of-bounds accesses:

  BUG: KASAN: slab-out-of-bounds in natsemi_show_dspcfg_workaround+0x86/0x90
  Read of size 4 at addr ffff88800d32cdf8
  Call Trace:
   natsemi_show_dspcfg_workaround+0x86/0x90 [natsemi]
   dev_attr_show+0x5b/0xe0
   sysfs_kf_seq_show+0x1fa/0x410

  BUG: KASAN: slab-out-of-bounds in _raw_spin_lock_irqsave+0x4b/0x70
  Read of size 1 at addr ffff88800d0f8e20
  Call Trace:
   _raw_spin_lock_irqsave+0x4b/0x70
   natsemi_set_dspcfg_workaround+0x8d/0x150 [natsemi]
   dev_attr_store+0x5c/0x90

Since this sysfs interface has been completely broken ever since it was
introduced, remove the dspcfg_workaround sysfs attribute, its show/store
callbacks, and the now-unused NATSEMI_ATTR/NATSEMI_CREATE_FILE/
NATSEMI_REMOVE_FILE macros. Keep the working dspcfg_workaround module
parameter and netdev_timer() logic intact.

Found while testing with syzkaller in QEMU. Compile-tested on x86-64
with W=1 (no physical hardware).

Fixes: 1a1478096088 ("Subject: natsemi: Allow users to disable workaround for DspCfg reset")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
Changes in v2:
- Remove the broken dspcfg_workaround sysfs attribute, its show/store
  callbacks, and the unused NATSEMI_ATTR/NATSEMI_CREATE_FILE/
  NATSEMI_REMOVE_FILE macros instead of trying to fix it, as requested
  by Jakub Kicinski.

v1: https://lore.kernel.org/netdev/20261214084320.519512-1-26031212453@stu.xidian.edu.cn/

 drivers/net/ethernet/natsemi/natsemi.c | 59 +-------------------------
 1 file changed, 1 insertion(+), 58 deletions(-)

diff --git a/drivers/net/ethernet/natsemi/natsemi.c b/drivers/net/ethernet/natsemi/natsemi.c
index 35a63b788..21654e15e 100644
--- a/drivers/net/ethernet/natsemi/natsemi.c
+++ b/drivers/net/ethernet/natsemi/natsemi.c
@@ -650,56 +650,6 @@ static int netdev_get_regs(struct net_device *dev, u8 *buf);
 static int netdev_get_eeprom(struct net_device *dev, u8 *buf);
 static const struct ethtool_ops ethtool_ops;
 
-#define NATSEMI_ATTR(_name) \
-static ssize_t natsemi_show_##_name(struct device *dev, \
-         struct device_attribute *attr, char *buf); \
-	 static ssize_t natsemi_set_##_name(struct device *dev, \
-		struct device_attribute *attr, \
-	        const char *buf, size_t count); \
-	 static DEVICE_ATTR(_name, 0644, natsemi_show_##_name, natsemi_set_##_name)
-
-#define NATSEMI_CREATE_FILE(_dev, _name) \
-         device_create_file(&_dev->dev, &dev_attr_##_name)
-#define NATSEMI_REMOVE_FILE(_dev, _name) \
-         device_remove_file(&_dev->dev, &dev_attr_##_name)
-
-NATSEMI_ATTR(dspcfg_workaround);
-
-static ssize_t natsemi_show_dspcfg_workaround(struct device *dev,
-				  	      struct device_attribute *attr,
-					      char *buf)
-{
-	struct netdev_private *np = netdev_priv(to_net_dev(dev));
-
-	return sprintf(buf, "%s\n", np->dspcfg_workaround ? "on" : "off");
-}
-
-static ssize_t natsemi_set_dspcfg_workaround(struct device *dev,
-					     struct device_attribute *attr,
-					     const char *buf, size_t count)
-{
-	struct netdev_private *np = netdev_priv(to_net_dev(dev));
-	int new_setting;
-	unsigned long flags;
-
-        /* Find out the new setting */
-        if (!strncmp("on", buf, count - 1) || !strncmp("1", buf, count - 1))
-                new_setting = 1;
-        else if (!strncmp("off", buf, count - 1) ||
-                 !strncmp("0", buf, count - 1))
-		new_setting = 0;
-	else
-                 return count;
-
-	spin_lock_irqsave(&np->lock, flags);
-
-	np->dspcfg_workaround = new_setting;
-
-	spin_unlock_irqrestore(&np->lock, flags);
-
-	return count;
-}
-
 static inline void __iomem *ns_ioaddr(struct net_device *dev)
 {
 	struct netdev_private *np = netdev_priv(dev);
@@ -951,9 +901,6 @@ static int natsemi_probe1(struct pci_dev *pdev, const struct pci_device_id *ent)
 	i = register_netdev(dev);
 	if (i)
 		goto err_register_netdev;
-	i = NATSEMI_CREATE_FILE(pdev, dspcfg_workaround);
-	if (i)
-		goto err_create_file;
 
 	if (netif_msg_drv(np)) {
 		printk(KERN_INFO "natsemi %s: %s at %#08llx "
@@ -970,9 +917,6 @@ static int natsemi_probe1(struct pci_dev *pdev, const struct pci_device_id *ent)
 	}
 	return 0;
 
- err_create_file:
-	unregister_netdev(dev);
-
  err_register_netdev:
 	iounmap(ioaddr);
 
@@ -1781,7 +1725,7 @@ static void init_registers(struct net_device *dev)
  *    and there exist boards that aren't quite right.  An unexpected voltage
  *    drop can cause the PHY to get itself in a weird state (basically reset).
  *    NOTE: this only seems to affect revC chips.  The user can disable
- *    this check via dspcfg_workaround sysfs option.
+ *    this check via dspcfg_workaround module parameter.
  * 3) check of death of the RX path due to OOM
  */
 static void netdev_timer(struct timer_list *t)
@@ -3236,7 +3180,6 @@ static void natsemi_remove1(struct pci_dev *pdev)
 	struct net_device *dev = pci_get_drvdata(pdev);
 	void __iomem * ioaddr = ns_ioaddr(dev);
 
-	NATSEMI_REMOVE_FILE(pdev, dspcfg_workaround);
 	unregister_netdev (dev);
 	iounmap(ioaddr);
 	free_netdev (dev);
-- 
2.34.1

