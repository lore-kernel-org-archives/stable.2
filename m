Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929744;
	b=L1QoxcBr1C9EpCiomx8sE1di3nvMvSoJwB1ovAeps/VI39sjJLdKquZDTRtn/JPwKjXk
	 0sTK74qrdV9DIsNFDdZLRrtY7iQU3z6SQGUbBzbrBVlZeApuSBZIX5h1XRhjE696j/U3c
	 Ts6KR8wGC+ga+h6XO1V1TZrbZbkbLqQGW+R4jMn1bGEVtiKEehO4e0tO4su3cSv4f1cPK
	 C8/wHwsYLKuDn2GMNX3LTluoMaSxJRBHdY0U3kQ/2u7kLCh9FpULwiENfPX4G85BXl5CD
	 ktdrmSP5JJHDP8AXKutw/XE8mrg2mfEypv3MCL+LFR5zGEgto7+HqeOmlcC66YROGWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929744;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=a/WE4wbDAaFXiZD/bLWOi1aHvdERYTHNJCdbGca278U=;
	b=uCGwW6BpVm4J4mNe9dMFEd5Dr5xT5NOUYRlqS5FUI4UFLbVDxOiDpO/VqwjyuYZw4JUV
	 5UcEjV8+/4Iff1CJhvAmMpCsg08N2KBF8ICbGhEFZXHXgyjZVrI/KPDHuxfwY8CwM3eru
	 8/LSJJ1Oe5u0QBS98DSnzdUaMx/AQfkORmdeYfliBfMG97NH2GARszSRWcuMVIb2PvgBG
	 QZNgT6AJtIleIQfUKHgWu7YJnv+k1/9F+0qLQV9d2kWPX34XXINFiij9V3g1fEtALG+Jo
	 QAm/EUlbyPWLzv0L0GEmVn4ZC8ZK7TSkZh+wmB8XZiyqqxtNVbta1lELd03rNT94Y+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqhJOiG9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB30E606A31A;
	Tue, 22 Dec 2026 08:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqhJOiG9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797929744;
	b=HcvsaWhlqbowaKl/GjbpAPtivZ4EwWdhf3IITR3bVN7dniHoXxBEy8w5XaRTEfz+yK5m
	 ooQusCmR6TGobw3My3jOdkuc2beqwHTpNA64IBUq1QVYitEsSo8ZDgc7/7qEvEE6daItk
	 Z6ryVxuxVYpu3cTOPSDyvA7Clf4BF0+O4n1gGzb7PzvrXT7YO3XyG/PD5QbOB95cIvcGS
	 1gvE359bfrbE415brSi5zw/ODfbR51ALwpDnK8D9HWTwTlSP9SUU94eMR4CNWGhdREvle
	 q2/fR9nBzCPyG9oR3gbhgApm84DfF/kMbe+ZUm0+boPGpJmSJLt/1fIrZIxhHUFz7Hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929744;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=a/WE4wbDAaFXiZD/bLWOi1aHvdERYTHNJCdbGca278U=;
	b=LswlQbjv7SYLPc0/c4EZVg2R2HJUHI92AnB1r941cPOY/Kx+89EcxAKdBpFxGc5oa4dP
	 TMMhcB9LiqK2Ix1pBwC4W5FoxdwSqTXwCXVHUlyLGTIVqgHzoxRUrRbmXH8UQc6yutwx1
	 hI+CZwVSeZ7dYAOjDLB7ZXd5txgrmufWMcctm8/GLYEzzun9ThSKyhbvWQNmfirzKGhMy
	 7Y9tMe9xcW0yQbXfabfRNYW7mtvZ1mGvE+Ov9No5crFTGbkx+ykMaT0AM3BnV6m22gsvQ
	 y33nnW12bk+R/D8aUZnwrhEV5kdZoZnEkI40WqlWv2L7AC0n1ib/DTDS34U/BEZ0M2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6E961F000D9;
	Tue, 22 Dec 2026 08:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929744;
	bh=a/WE4wbDAaFXiZD/bLWOi1aHvdERYTHNJCdbGca278U=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=TqhJOiG9zaWm4ahBQ7VpnpRVXWUOFxfDye6l6/kjl4PUXN4kFZ/S0Rmep+OqXRDgh
	 NKlJuD2u5CCfseNMbvrXV142unQJojZ0E909ZQmy8mthqGsnu7znfwEyBIVkhfhfBo
	 N4HTam+BhQ+Z3pxrr1FGIvRDTOrr45EGj7R/bSXJkmQ88oWc+wBPKna2vu2aw86r48
	 bwIyAl3I6Vbo9Z/Jx9bUhIKM6chhv6mrW72VF92Y3D6nZxAOp07A6vrZEvtdzBaGsU
	 Oiwp9MAMoEL7CFG2y0JWaTyONdpbbYOmjPOAr0jj9W2L7D/vFZFkRi3FgrNNjnHY5i
	 Cvba2vlCGFn4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48B9E566C5;
	Tue, 22 Dec 2026 08:55:43 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_printer: fix cdev lifetime and rebind
 use-after-free
Date: Tue, 22 Dec 2026 16:55:38 +0800
Message-ID: <20261222085538.494-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929738; l=7927;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=bba/VRWyvOchMbXAMkzm0aH1KrDWLnpFypKXAKtmtnw=;
 b=adySGFBUcj9Bku9KNbn08ftLWrCbdIFSMyDlBS2nm/RVIy+r2bLSKolmeUlZNOf0di1O5D9Ua
 6/2pCjMD/m7Bm56TS6gnNjYJZC7dgy2Eh0aXDkeizOk+igE1GP3n7g8
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

struct printer_dev embeds struct cdev printer_cdev directly and manages its
lifetime via an independent dev->kref that is dropped in printer_close()
(f_op->release) and gprinter_free().

This violates two VFS/cdev lifetime invariants and causes deterministic
use-after-free bugs:

1. Close after gadget removal (slab-use-after-free in cdev_put()):
   When userspace holds /dev/g_printerN open while the gadget is unbound
   and removed, gprinter_free() drops dev->kref from 2 to 1. On the final
   close(fd), __fput() invokes printer_close() first, which drops
   dev->kref to 0 and calls kfree(dev) -- freeing the embedded
   dev->printer_cdev -- before __fput() subsequently calls cdev_put() on
   that embedded cdev:

     BUG: KASAN: slab-use-after-free in cdev_put+0x49/0x50
     Read of size 8 at addr ffff88800f3ca290 by task fprinter_qa_tes/100
     Call Trace:
      cdev_put+0x49/0x50
      __fput+0x718/0xa80
      fput_close_sync+0xe2/0x190
      __x64_sys_close+0x78/0xd0
     Allocated by task 100:
      gprinter_alloc+0x8f/0x850
     Freed by task 100:
      kfree+0x303/0x530
      printer_close+0xff/0x170
      __fput+0x35e/0xa80
      __x64_sys_close+0x78/0xd0

   Similarly, a concurrent chrdev_open() holds a reference on
   printer_cdev.kobj without pinning dev->kref before printer_open() runs.

2. Rebinding while /dev/g_printerN is still open (live cdev_init()):
   If the gadget is unbound and bound again while an existing file
   descriptor still holds a reference to printer_cdev, printer_func_bind()
   calls cdev_init(&dev->printer_cdev, ...) on the live cdev, resetting
   its kobject refcount and list head and causing a refcount underflow /
   use-after-free when the original fd is closed:

     refcount_t: underflow; use-after-free.
     WARNING: lib/refcount.c:37 at refcount_warn_saturate+0xad/0xe0

Fix this by tying struct printer_dev lifetime to an embedded struct kobject
set as the parent of a dynamically allocated struct cdev (via cdev_alloc()
and cdev_set_parent() per bind):

- cdev_add() pins &dev->kobj until cdev_dynamic_release() frees the cdev
  after all open file descriptors have completed cdev_put(), guaranteeing
  struct printer_dev outlives printer_close(), cdev_put(), and concurrent
  chrdev_open() calls.
- Each bind allocates a fresh struct cdev, so rebinding while an old file
  descriptor remains open never reinitializes an in-use cdev.
- Clear dev->current_rx_req to NULL after freeing it in
  printer_func_unbind() to avoid a stale pointer on rebind.

Fixes: e8d5f92b8d30 ("usb: gadget: function: printer: fix use-after-free in __lock_acquire")
Fixes: 30adce93d5c4 ("usb: gadget: f_printer: take kref only for successful open")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c |   47 ++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..9efe8ff 100644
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
@@ -1454,7 +1466,8 @@ static void printer_func_unbind(struct usb_configuration *c,
 	device_destroy(&usb_gadget_class, MKDEV(major, dev->minor));
 
 	/* Remove Character Device */
-	cdev_del(&dev->printer_cdev);
+	cdev_del(dev->printer_cdev);
+	dev->printer_cdev = NULL;
 
 	/* we must already have been disconnected ... no i/o may be active */
 	WARN_ON(!list_empty(&dev->tx_reqs_active));
@@ -1468,8 +1481,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
+	if (dev->current_rx_req) {
 		printer_req_free(dev->out_ep, dev->current_rx_req);
+		dev->current_rx_req = NULL;
+	}
 
 	while (!list_empty(&dev->rx_reqs)) {
 		req = container_of(dev->rx_reqs.next,
@@ -1506,7 +1521,7 @@ static struct usb_function *gprinter_alloc(struct usb_function_instance *fi)
 		return ERR_PTR(-ENOMEM);
 	}
 
-	kref_init(&dev->kref);
+	kobject_init(&dev->kobj, &printer_dev_ktype);
 	++opts->refcnt;
 	dev->minor = opts->minor;
 	dev->pnp_string = &opts->pnp_string;
-- 
2.43.0


