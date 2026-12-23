Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797995315;
	b=GAGEN8a9Il3Z5Nw0V0YfqfVLd2mK6RoxP8pQtksrVSk+Ezupne04VKvZXZ9IWG44liY/
	 Drrj1nf4W3XFRT4+auvjMaPm7/uE3YKDWabtiYym9Y4mWVcI2KdY1gWsQQS93s38lUMeh
	 N9aBU3FoGvXYXVt2UjJJUYjEbf1rOl3u4ZpFjonTKtyVcwcoUqfHhyS8j9amvO1WKaGv6
	 GM7wTgo5NvaJTLdiorJxNC76mFurWY2g0C5Gefwue3RQb3KbXCB5LxH2mi0JOtC6d2nPh
	 Y2se7bvNLToQwvKqDTXtlPf9bcuwEbhGKZVfYIWxrq5oF6cDWcr5Sn/e0H1A1AFPt9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995315;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mW4rxTHiK541QjMbAl/ylB6zxkRMewvAFyelVify4QE=;
	b=g6q7h56O6P88v24tDTytMIkscH5wcx2HSUcrvnmzdR60ip2khyzcPpVmIJeFm/zQvaO/
	 vGzFBZpncgZvMeMcGPD4vSgVKISbAh4KM/Pndx6mO2K8dLkt8FlqlYIziKkY2rBVxkWkz
	 dGOW5GjfaynjS6t7BMWb7mMi9U1d10bcD6L5fcQPZe2ecegPrJbFp9xPMxa/2ZgBRUNQh
	 wCUctAaAssFr8PZK6jmDRBLsUXSpo/iMexz5qO3/zcDVLMQCVWbLVzAW6q5M+/PgUBVoR
	 XnysiyQ+rTsV35yUh1sP4Ax5lcJ595MQluYOe9dfGGXIRoVoZCAfwThFqqvZEZlKbtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5xxRqlr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E715606A31A;
	Wed, 23 Dec 2026 03:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5xxRqlr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797995314;
	b=ADC9GEXZ4BAzN42gYFNNZg6pViSh13R1czgsnPY4zYzVURbsJPnwmeiK2+epJWG5ZRW7
	 vodHAn/iLKGWumOS2yev19VSyqz1q/JlmPAoCqbsakzyHI5cDrYqXtZRKaDd1n2lQCQCN
	 i8+y9rJePv0XTkVUkfdN2qJZNT7lC0b/fEb9Q3Q68Jkxwin0RFvyv9j1N+scYkj2MbBTs
	 qJlLpM0BKjKmOue4aaa9Y5En1S88EhxncW50qB62au+FSvnAWntiB1g4hikn4t0DqMhUm
	 yvy1JM10nZgziHXfHukvhJnr2bwwqNSkzqRSHjC3c58HGKaMeOx2zr+mRcikWisEeKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797995314;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mW4rxTHiK541QjMbAl/ylB6zxkRMewvAFyelVify4QE=;
	b=oEmArnnmDoIFIOrRSejutCJqH7sreFR1thHnbTE9fEspgkGIopKHi26arO1j+m5WrzhD
	 GOKCOMmdTYiCQTT8uuS0UF+p9LckM6dDGlDotJSp8wX8G3in1NcBDZbLPL1qtX92+4aOu
	 i3hdU9yEZlKFYAarUOvyiGWK9hLUncTHBHizGmtKeGktqSpNUFpS06SnEJgCnys1N3z3o
	 mmQLgqktIWesngVlTYbeNS7O+aoXKq6dBPk9RCPr2rWDi89eFj9dEeutfVZeefkZyS3Nx
	 DIeu3bdwpTbznCstRPJq+n19+cmEg2HyE9ifUZKRUE7HGXJOc0xkTQrzxZULv+hnzkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03F731F000D9;
	Wed, 23 Dec 2026 03:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797995314;
	bh=mW4rxTHiK541QjMbAl/ylB6zxkRMewvAFyelVify4QE=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=J5xxRqlrJn3ZNqjqefVc613fGXHr3ZuZdqBaQ1q6ggI7J5h3d73742RtKZSav+gfJ
	 Yfz/MehK5jgQJDFr5pldgK3pKyJfqxMGO8uKgQu8JYYlZZmgYWNvkW7IUk8vPD0jmv
	 KookrZzLbYMEMRHAYqXy7/Pzmy81HCJJjkIeDUwFKKNMt2TwXDCB5+D90mWVbSJS4v
	 w3wWB3PU58EwP9j8sZlKR/4+wCTtuHRjWihr8hwc+gkBZSgdSTMe3OEf4jnMmVujPt
	 QWMrJztCeWKN9AuPT/D7SoVFIILXrBiZHyZOlXpUya0FNdgsOa9KqEWVpy9WOdkFSb
	 TzA9sCsniODSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 588E856D5E;
	Wed, 23 Dec 2026 03:08:33 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: f_printer: fix cdev lifetime and rebind
 use-after-free
Date: Wed, 23 Dec 2026 11:08:32 +0800
Message-ID: <20261223030832.361-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797995312; l=7477;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=NpWlcHyUsUB6vU2S4336lDKzogj13QJHgiH39Mg0mxM=;
 b=PwRBfalniLz0drojBlyrmr1xqjnqCoNBk5DhHbV6tB3vY9jqTuU2/CovvYbjFUrKOM06wHele
 QiclYAgxNbUClQYKENNFpffxsCIIT8+/Gz9fnvezslsJFaPyvxDBkdB
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

struct printer_dev embeds struct cdev directly and frees itself through
an independent dev->kref dropped in printer_close() and gprinter_free().
This breaks character device lifetime rules in two ways:

1. If userspace keeps /dev/g_printerN open across gadget unbind and
   removal, closing the fd runs printer_close() before __fput() calls
   cdev_put(). printer_close() drops the last dev->kref and frees dev
   together with the embedded cdev, causing a slab-use-after-free in
   cdev_put().

2. If the gadget is unbound and bound again while an old fd is still
   open, printer_func_bind() calls cdev_init() on the in-use embedded
   cdev, corrupting its kobject refcount and triggering a refcount
   underflow / use-after-free when the old fd is closed.

Replace dev->kref with an embedded struct kobject and allocate a fresh
struct cdev via cdev_alloc() on each bind with cdev_set_parent() pointed
at &dev->kobj. That keeps struct printer_dev alive until the last cdev
reference is released after cdev_put(), and avoids reinitializing a live
cdev on rebind.

Also clear dev->current_rx_req, dev->current_rx_bytes, and
dev->current_rx_buf under dev->lock when freeing dev->current_rx_req in
printer_func_unbind() so a partial read before unbind does not leave
stale RX state across rebind or in printer_poll().

Fixes: e8d5f92b8d30 ("usb: gadget: function: printer: fix use-after-free in __lock_acquire")
Fixes: b26394bd567e ("usb: gadget: f_printer: convert to new function interface with backward compatibility")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Also reset dev->current_rx_bytes and dev->current_rx_buf under dev->lock
  when freeing dev->current_rx_req in printer_func_unbind() so partial reads
  before unbind cannot leave dangling RX state after rebind.
- Replace Fixes: 30adce93d5c4 with Fixes: b26394bd567e.
- Tested on dummy_hcd KVM including a partial-read -> unbind -> rebind ->
  poll/read regression test in addition to close-after-removal and rebind
  cycles.
 drivers/usb/gadget/function/f_printer.c | 54 +++++++++++++++++--------
 1 file changed, 37 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..b8afeae 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -31,7 +31,7 @@
 #include <linux/types.h>
 #include <linux/ctype.h>
 #include <linux/cdev.h>
-#include <linux/kref.h>
+#include <linux/kobject.h>
 
 #include <asm/byteorder.h>
 #include <linux/io.h>
@@ -70,7 +70,7 @@ struct printer_dev {
 	struct usb_gadget	*gadget;
 	s8			interface;
 	struct usb_ep		*in_ep, *out_ep;
-	struct kref             kref;
+	struct kobject		kobj;
 	struct list_head	rx_reqs;	/* List of free RX structs */
 	struct list_head	rx_reqs_active;	/* List of Active RX xfers */
 	struct list_head	rx_buffers;	/* List of completed xfers */
@@ -88,7 +88,7 @@ struct printer_dev {
 	u8			printer_status;
 	u8			reset_printer;
 	int			minor;
-	struct cdev		printer_cdev;
+	struct cdev		*printer_cdev;
 	u8			printer_cdev_open;
 	wait_queue_head_t	wait;
 	unsigned		q_len;
@@ -225,13 +225,17 @@ static inline struct usb_endpoint_descriptor *ep_desc(struct usb_gadget *gadget,
 
 /*-------------------------------------------------------------------------*/
 
-static void printer_dev_free(struct kref *kref)
+static void printer_dev_release(struct kobject *kobj)
 {
-	struct printer_dev *dev = container_of(kref, struct printer_dev, kref);
+	struct printer_dev *dev = container_of(kobj, struct printer_dev, kobj);
 
 	kfree(dev);
 }
 
+static const struct kobj_type printer_dev_ktype = {
+	.release = printer_dev_release,
+};
+
 static struct usb_request *
 printer_req_alloc(struct usb_ep *ep, unsigned len, gfp_t gfp_flags)
 {
@@ -348,7 +352,7 @@ printer_open(struct inode *inode, struct file *fd)
 	unsigned long		flags;
 	int			ret = -EBUSY;
 
-	dev = container_of(inode->i_cdev, struct printer_dev, printer_cdev);
+	dev = container_of(inode->i_cdev->kobj.parent, struct printer_dev, kobj);
 
 	spin_lock_irqsave(&dev->lock, flags);
 
@@ -363,7 +367,6 @@ printer_open(struct inode *inode, struct file *fd)
 		ret = 0;
 		/* Change the printer status to show that it's on-line. */
 		dev->printer_status |= PRINTER_SELECTED;
-		kref_get(&dev->kref);
 	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
@@ -384,8 +387,6 @@ printer_close(struct inode *inode, struct file *fd)
 	dev->printer_status &= ~PRINTER_SELECTED;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
-	kref_put(&dev->kref, printer_dev_free);
-
 	return 0;
 }
 
@@ -1168,9 +1169,16 @@ autoconf_fail:
 	 * Register a character device as an interface to a user mode
 	 * program that handles the printer specific functionality.
 	 */
-	cdev_init(&dev->printer_cdev, &printer_io_operations);
-	dev->printer_cdev.owner = THIS_MODULE;
-	ret = cdev_add(&dev->printer_cdev, devt, 1);
+	dev->printer_cdev = cdev_alloc();
+	if (!dev->printer_cdev) {
+		ERROR(dev, "Failed to allocate char device\n");
+		ret = -ENOMEM;
+		goto fail_cdev_alloc;
+	}
+	dev->printer_cdev->ops = &printer_io_operations;
+	dev->printer_cdev->owner = THIS_MODULE;
+	cdev_set_parent(dev->printer_cdev, &dev->kobj);
+	ret = cdev_add(dev->printer_cdev, devt, 1);
 	if (ret) {
 		ERROR(dev, "Failed to open char device\n");
 		goto fail_cdev_add;
@@ -1179,6 +1187,10 @@ autoconf_fail:
 	return 0;
 
 fail_cdev_add:
+	dev->printer_cdev->kobj.parent = NULL;
+	kobject_put(&dev->printer_cdev->kobj);
+	dev->printer_cdev = NULL;
+fail_cdev_alloc:
 	device_destroy(&usb_gadget_class, devt);
 
 fail_rx_reqs:
@@ -1437,7 +1449,7 @@ static void gprinter_free(struct usb_function *f)
 
 	opts = container_of(f->fi, struct f_printer_opts, func_inst);
 
-	kref_put(&dev->kref, printer_dev_free);
+	kobject_put(&dev->kobj);
 	mutex_lock(&opts->lock);
 	--opts->refcnt;
 	mutex_unlock(&opts->lock);
@@ -1448,13 +1460,15 @@ static void printer_func_unbind(struct usb_configuration *c,
 {
 	struct printer_dev	*dev;
 	struct usb_request	*req;
+	unsigned long		flags;
 
 	dev = func_to_printer(f);
 
 	device_destroy(&usb_gadget_class, MKDEV(major, dev->minor));
 
 	/* Remove Character Device */
-	cdev_del(&dev->printer_cdev);
+	cdev_del(dev->printer_cdev);
+	dev->printer_cdev = NULL;
 
 	/* we must already have been disconnected ... no i/o may be active */
 	WARN_ON(!list_empty(&dev->tx_reqs_active));
@@ -1468,8 +1482,14 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
-		printer_req_free(dev->out_ep, dev->current_rx_req);
+	spin_lock_irqsave(&dev->lock, flags);
+	req = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
+	spin_unlock_irqrestore(&dev->lock, flags);
+	if (req)
+		printer_req_free(dev->out_ep, req);
 
 	while (!list_empty(&dev->rx_reqs)) {
 		req = container_of(dev->rx_reqs.next,
@@ -1506,7 +1526,7 @@ static struct usb_function *gprinter_alloc(struct usb_function_instance *fi)
 		return ERR_PTR(-ENOMEM);
 	}
 
-	kref_init(&dev->kref);
+	kobject_init(&dev->kobj, &printer_dev_ktype);
 	++opts->refcnt;
 	dev->minor = opts->minor;
 	dev->pnp_string = &opts->pnp_string;
-- 
2.43.0



