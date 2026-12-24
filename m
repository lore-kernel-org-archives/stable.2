Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096173;
	b=bZySLGAy+Qzx1IxHmu9JfyvaK76TLvFUStbNZUqGlAyCWS5MLShzM6AnXjkgOkzPTwB+
	 xQpzYlJ9jG1VquXx9j1yDp2aqBsqYdmG5DfZ2weabK1LdgtAnga4yfJlZjUEqvLhZDhtX
	 tEhslSIRC5ohEqZHwI0sCVSO9W9/5PxjMN1z+PkH7sJKz9FbR3wBFUuF3hlUnfHZU3zH4
	 n+WQySC3H/rxSKQRjyRsuQcY3dtNVwrUei9qdbTw4aCSuFdCdPurrZuTkpd+o028juyKk
	 PYMnEcQZozxnUEos9/ANdRSmmYIyMPpvrqJILsSbLO/55zAuXtxiF2hM0SjKhjdqCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f+BI6rn2lgy9BFlzr3SxYlhbC0RE/aqBZM/PlDbrGBo=;
	b=AbjMDrNmb3RE0GcX/j2fcZzCy918a2V5PF7Dz8s0HFgi50tl/DUNCI50OrepgmLip/Td
	 VSD2ANOEMg5H2GR2F8IrnkIl/wpKV5IvOPEOizx1xHEHKctwHSYCKVeKf9ZKqwCcYdT0H
	 rEF6Yg6Uf7wA9zaEWFs4c4J3BLZq5TJe3WEGkx7g2iVrOmpBilTHRdab9StnDeIBx5zum
	 jjX2laU53scHcP7Sn2yQwkFkTsE3jyzeeoPRZc2KLu1CXOUMKlwudgi3pqZlNK48ohMHj
	 PzB0Hxbxvu8yQuVqv6O8OP1ddJ5zQhKjyZ7fhz5npNxFFjcBVwPoU5VgZT8s7v6VwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EstvEqKs;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7401606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7401606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EstvEqKs
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b271e573adso1231178b3a.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 23:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096172; x=1798700972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+BI6rn2lgy9BFlzr3SxYlhbC0RE/aqBZM/PlDbrGBo=;
        b=EstvEqKslf6a28lr/aPmLsCNeE5hP3ujEguxwC+Ja/upMmeXfEwwV+SrRvQ0mUVaO0
         sDjgLDKtGjnsOwbqE0nTciV6cErEk/sMkzQmvoCYhxasUtV9x9QwL4mEs2CMx3AqimkL
         g4jE9hN1V+HGlCPP2Gm7w1FcZQYReTpnxnU461awVOoifH7ZL+uLfo3cr9JiWmpNcFjY
         PaZ/u+QCMjem8rfHBeUfB5iO+Q9K2tNrPGkVxcS3irs/MkSffk27q32cC9AF6dF+WEqF
         ihGln+QMvd+yMs3h87Q8t0L6PSshZ3hsROTa4lY/7k5nGXTSLdTJNnEqD0/l+5cu8GSC
         0nvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096172; x=1798700972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+BI6rn2lgy9BFlzr3SxYlhbC0RE/aqBZM/PlDbrGBo=;
        b=QVR09sToRDlnOci6b563ZumOdWrKSsz1MJfRY+1ZMhFZRJe85Z0FrdQp+yJzxM5vNm
         kAup97ww5xYQCAWdgVQlTnqK0E+thkp8Y8EI/5pcGdxy3eCXiKb/FBywYGCJWZdcJDxa
         jxZ2FkhTMtKFWVd4eAPLRwKD6pt12/tBXrpYmVVq+fnq5hsLFvhqf1wj7ZW0Z3uT0wq4
         car0l4YamO74SD4g/D7w3sxSbd3dHdl4oGrdSv7QXJQNyHt+l/d01+DofT6OPhJ66x0o
         Hsz0ZrEGfdvWnU7sfUTlsThCTxmuIP1RuWXwStOa2lzKBt9lOVtjsjvVhsBiC90/H8i0
         cLYw==
X-Forwarded-Encrypted: i=1; AL+hErEqvXHfm/fN7A6K2+B98bqeV0N1r19zTK1vvRK4c0MNNeH8iwsc3jWE24sVtOm7egQeYdIRLcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGo8nQEvGvOtLXdCRezv6UUHzkM5CFZrDnCkAh1RQIMK5knbkq
	o9LCxXdtGTC2T+RfQnuUCRF7pWeX5N6RdL2X8V+lSqKR9TwLI4GVqbMy
X-Gm-Gg: AZFdTZd2+/3T0WnHpWDZam6xXbOsgu7y169BDMzWEzbvCCJpPLV6hT1jhsyH0GVOWxi
	QPezsILZbCLx+Kac4jB+JPa/8JxocsrFPBxtoSIshZs0FgqvGKY7v2TwNKCz2ZTxkaXME9qoooO
	33ulVlAsJmOgLldNLLhsQ6ikPc3rZ+doiw4gh+GAJUnV/jmxcvLfTxhssE0cIPpIZfCK44SJ/PU
	J0SyD2+JzoMAEnq7+mE5VfUwr6sZ7TmN7bg6naa1f+kYFSXDI4BAFcU7DM372J1rwX2UxMwU98o
	Q4G/EXZXMRhYU3jvgQY/0aj1l4Vef/lqUeJY0I2KtIE8NoGxe3ShtIDas3DpqnBIfJe76+dh+2z
	qq9josDAFkSy13zLyhyx4IO23JSiEJUnzybn9J+J/rWYA73P8MSmeNAURp6h1FHP9+AiYJAex+K
	y4KO+cd0m03lDYC39XF9X6JTyovHB50gm6JI4pDBu90fNgIWksKrAcMfFevizSYkOiHxRVKMeEh
	xjoBzyNQZ+Fs0fLxNRkQKsTm/crCuJecliyKsySTEMkcBgfFVSsASq4pSpzYSkDH9spgiaZK/Ks
	6+rP6p2StOQDrLDj8V0tTdXdxQGWerhWXAmqQYxUURRRYBuu0e4PB9ZcOpByLRHkBHvjnHVN9JX
	C3LWvvYFZU3EB4xMI+JGw6EcvKMQdAS9/5Q==
X-Received: by 2002:a05:6a00:3d54:b0:8df:75ac:24d7 with SMTP id d2e1a72fcca58-8f274dad175mr7575511b3a.48.1798096171827;
        Wed, 23 Dec 2026 23:09:31 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12520087b3a.25.2026.12.23.23.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:09:31 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] most: cdev: fix use-after-free when closing a removed device
Date: Thu, 24 Dec 2026 12:39:20 +0530
Message-ID: <20261224070922.153945-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224070922.153945-1-danishkhateeb03@gmail.com>
References: <20261224070922.153945-1-danishkhateeb03@gmail.com>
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

When a MOST interface is removed while its character device is still
open, comp_disconnect_channel() leaves struct comp_channel around and
comp_close() frees it on the last close. The cdev is embedded in that
struct, and __fput() still calls cdev_put() on it after ->release() has
returned:

  BUG: KASAN: slab-use-after-free in cdev_put+0x17/0x30
  Read of size 8 at addr ffff888008b8e4d0 by task all/79
   cdev_put+0x17/0x30
   __fput+0x278/0x390
   fput_close_sync+0x107/0x120
   __do_sys_close+0x39/0x70
  Allocated by task 78:
   comp_probe+0x89/0x400 [most_cdev]
   most_add_link+0xc7/0x100 [most_core]
  Freed by task 79:
   comp_close+0x8e/0xa0 [most_cdev]
   __fput+0x23e/0x390

Embed the struct device in struct comp_channel and register it together
with the cdev using cdev_device_add(). The cdev then holds a reference
to the device, and the channel is freed from the device's release
function once the last user is gone. This also covers an open() that
races with the removal, which could find the channel already freed.

As cdev_device_add() makes the device visible to user space, call it
last in comp_probe(), after the channel has been set up. Free the minor
number when the cdev is removed, so that the release function only
touches the channel itself.

Fixes: 9bc79bbcd0c5 ("Staging: most: add MOST driver's aim-cdev module")
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in a VM with KASAN and lockdep, using a test-only module that
    registers a fake MOST interface, since I don't have the hardware.
    Opening the device, removing the interface and closing the device hits
    the report above without this patch, and is clean with it.
    
    With the series applied, unloading most_cdev right after removing a link
    is also clean with CONFIG_DEBUG_KOBJECT_RELEASE=y, and so are the error
    paths in comp_probe(), which I tested by forcing failures.
    
    An LLM was used to help with this patch.

 drivers/most/most_cdev.c | 80 +++++++++++++++++++++-------------------
 1 file changed, 42 insertions(+), 38 deletions(-)

diff --git a/drivers/most/most_cdev.c b/drivers/most/most_cdev.c
index 5df508d8d60a..7177eb53f60e 100644
--- a/drivers/most/most_cdev.c
+++ b/drivers/most/most_cdev.c
@@ -34,12 +34,12 @@ struct comp_channel {
 	wait_queue_head_t wq;
 	spinlock_t unlink;	/* synchronization lock to unlink channels */
 	struct cdev cdev;
-	struct device *dev;
+	struct device class_dev;	/* parent of cdev, its release frees us */
+	struct device *dev;		/* &class_dev, NULL once disconnected */
 	struct mutex io_mutex;
 	struct most_interface *iface;
 	struct most_channel_config *cfg;
 	unsigned int channel_id;
-	dev_t devno;
 	size_t mbo_offs;
 	DECLARE_KFIFO_PTR(fifo, typeof(struct mbo *));
 	int access_ref;
@@ -94,16 +94,18 @@ static void destroy_cdev(struct comp_channel *c)
 {
 	unsigned long flags;
 
-	device_destroy(&most_cdev_class, c->devno);
-	cdev_del(&c->cdev);
+	cdev_device_del(&c->cdev, &c->class_dev);
+	ida_free(&comp.minor_id, MINOR(c->class_dev.devt));
 	spin_lock_irqsave(&ch_list_lock, flags);
 	list_del(&c->list);
 	spin_unlock_irqrestore(&ch_list_lock, flags);
 }
 
-static void destroy_channel(struct comp_channel *c)
+static void comp_channel_release(struct device *dev)
 {
-	ida_free(&comp.minor_id, MINOR(c->devno));
+	struct comp_channel *c = container_of(dev, struct comp_channel,
+					      class_dev);
+
 	kfifo_free(&c->fifo);
 	kfree(c);
 }
@@ -165,13 +167,9 @@ static int comp_close(struct inode *inode, struct file *filp)
 	spin_lock(&c->unlink);
 	c->access_ref = 0;
 	spin_unlock(&c->unlink);
-	if (c->dev) {
+	if (c->dev)
 		stop_channel(c);
-		mutex_unlock(&c->io_mutex);
-	} else {
-		mutex_unlock(&c->io_mutex);
-		destroy_channel(c);
-	}
+	mutex_unlock(&c->io_mutex);
 	return 0;
 }
 
@@ -317,8 +315,8 @@ static const struct file_operations channel_fops = {
  * @iface: pointer to interface instance
  * @channel_id: channel index
  *
- * This frees allocated memory and removes the cdev that represents this
- * channel in user space.
+ * This removes the cdev that represents this channel in user space. The channel
+ * object is freed once the last file is closed.
  */
 static int comp_disconnect_channel(struct most_interface *iface, int channel_id)
 {
@@ -336,11 +334,9 @@ static int comp_disconnect_channel(struct most_interface *iface, int channel_id)
 	if (c->access_ref) {
 		stop_channel(c);
 		wake_up_interruptible(&c->wq);
-		mutex_unlock(&c->io_mutex);
-	} else {
-		mutex_unlock(&c->io_mutex);
-		destroy_channel(c);
 	}
+	mutex_unlock(&c->io_mutex);
+	put_device(&c->class_dev);
 	return 0;
 }
 
@@ -438,40 +434,48 @@ static int comp_probe(struct most_interface *iface, int channel_id,
 		goto err_remove_ida;
 	}
 
-	c->devno = MKDEV(comp.major, current_minor);
-	cdev_init(&c->cdev, &channel_fops);
-	c->cdev.owner = THIS_MODULE;
-	retval = cdev_add(&c->cdev, c->devno, 1);
-	if (retval < 0)
-		goto err_free_c;
 	c->iface = iface;
 	c->cfg = cfg;
 	c->channel_id = channel_id;
 	c->access_ref = 0;
 	spin_lock_init(&c->unlink);
+	init_waitqueue_head(&c->wq);
+	mutex_init(&c->io_mutex);
 	INIT_KFIFO(c->fifo);
 	retval = kfifo_alloc(&c->fifo, cfg->num_buffers, GFP_KERNEL);
 	if (retval)
-		goto err_del_cdev_and_free_channel;
-	init_waitqueue_head(&c->wq);
-	mutex_init(&c->io_mutex);
+		goto err_free_c;
+
+	/* From here on, comp_channel_release() frees the channel */
+	device_initialize(&c->class_dev);
+	c->class_dev.class = &most_cdev_class;
+	c->class_dev.devt = MKDEV(comp.major, current_minor);
+	c->class_dev.release = comp_channel_release;
+	cdev_init(&c->cdev, &channel_fops);
+	c->cdev.owner = THIS_MODULE;
+	retval = dev_set_name(&c->class_dev, "%s", name);
+	if (retval)
+		goto err_put_device;
+
+	c->dev = &c->class_dev;
 	spin_lock_irqsave(&ch_list_lock, cl_flags);
 	list_add_tail(&c->list, &channel_list);
 	spin_unlock_irqrestore(&ch_list_lock, cl_flags);
-	c->dev = device_create(&most_cdev_class, NULL, c->devno, NULL, "%s", name);
 
-	if (IS_ERR(c->dev)) {
-		retval = PTR_ERR(c->dev);
-		goto err_free_kfifo_and_del_list;
-	}
-	kobject_uevent(&c->dev->kobj, KOBJ_ADD);
+	/* The cdev holds a device reference until the last file is closed */
+	retval = cdev_device_add(&c->cdev, &c->class_dev);
+	if (retval)
+		goto err_del_list;
+	kobject_uevent(&c->class_dev.kobj, KOBJ_ADD);
 	return 0;
 
-err_free_kfifo_and_del_list:
-	kfifo_free(&c->fifo);
+err_del_list:
+	spin_lock_irqsave(&ch_list_lock, cl_flags);
 	list_del(&c->list);
-err_del_cdev_and_free_channel:
-	cdev_del(&c->cdev);
+	spin_unlock_irqrestore(&ch_list_lock, cl_flags);
+err_put_device:
+	put_device(&c->class_dev);
+	goto err_remove_ida;
 err_free_c:
 	kfree(c);
 err_remove_ida:
@@ -532,7 +536,7 @@ static void __exit most_cdev_exit(void)
 
 	list_for_each_entry_safe(c, tmp, &channel_list, list) {
 		destroy_cdev(c);
-		destroy_channel(c);
+		put_device(&c->class_dev);
 	}
 	unregister_chrdev_region(comp.devno, CHRDEV_REGION_SIZE);
 	ida_destroy(&comp.minor_id);
-- 
2.98.0

