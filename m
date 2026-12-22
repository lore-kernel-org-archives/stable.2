Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928819;
	b=husBp2dhRR02Q8sozBRlKIotiSVXOp2rjtXVEESgDwWW4WS64IwMqdEY0d57tQ+GwWqu
	 zDalNSivbvTg5nLb2uEY3d1PXZ6yL4AXlK9rPJAJP612qYOmKVmJLuxlqqFCVop55/BKK
	 INMSUHgiyzUTkWgmYV2H4+g/IUt35qQiU9q4sO55vpsmTih17sWT9eBuRJtaX6c0gkKGU
	 wtV6O8BDm+ehE938vOgSAlbiHb/ziL4r8IlLqZa5tdRdOjz1vFUsGL40INg8kYBtSHMRI
	 LabzrOutmS/0vYodQW3sso6fKeB7qer5Vi3ye8nc2MdWEeZf4n+B5et5/N3MST7XjKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928819;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JJnAkJLoNO3YYF97l1G3zR42qPuvy4ntHTuSb61kOjM=;
	b=YYe5eczjz+FNrjZXqHjqS3SWqc9u79p7cmyckVZ7p2e7yO9AGczgcAorSVvtzrS9DqBQ
	 eHzk1+cmT5UZmbob1d4csu0tdGsI6f4S/dAqGQ81s0Hit/NFHV20D/fSFYYdAw/NNnuPU
	 QgWU0kNosqLKlOeARyVT8MGNiRBmkANXeucKdqvfXDQ/vNHaC9C0DpMM63+r8C9yOnlGd
	 bsi6cFiCzQZKZtMk9jI1wUXcRQFAI7LbeLgB1zj5tlHlPnDrRh3beXLYDQJxXuB3CcVau
	 IfhuQZLvsYTbMmFnZshCkCmQ1+VaQiiitFTYR6sliIZ5ZozG8vWNQQNV+vv+StrN21g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWlunCga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1F1606A333;
	Tue, 22 Dec 2026 08:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWlunCga
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797928818;
	b=og2W5lUiiNYtwAhUBv85tuDoNHAi+C8uJJ1KMv2vRg4t27n/JqYGRwTLqlArOXii9b7Z
	 73T1UG8RlecA4mtUCR60jA9XT/3HEegIj3TNfbn7j/NlvXtb6IN/ubBCZDdliAqnIbTU3
	 aIOL8Dwl26MjPZXbJoCX9cEsP5CsIWv067AZv5+dNowp2u/q4/Ax6KyalXaqe32YdWp6A
	 MQOrYjPMm4wacRuMJFGgykUKKTv84UohDAB+luFYmDnucT9AjYgupuRp0QgrI+iFdaR1u
	 r7eSSUJ6isWmc1fAKYa0ff0W7VYZTxAbDUJPlKw24rZYZpZN2/wBcAgo5ieZmPioS0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928818;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JJnAkJLoNO3YYF97l1G3zR42qPuvy4ntHTuSb61kOjM=;
	b=cxaG0OTi6+Bgx8dtrNt+qPxQqk4YbA2sOY+q+RxeTJNT3KoBuv2mTmW90py6frmVCcd2
	 AtcI1ex7VaSKWzmiV3fbZQ8tPPQpEsWazz5+otI/+yze/NTP/5CU7g/Ldy7LTZUaBd+1G
	 O+0tImrtNxqJF58CoRweAv7wv8dOxvlAZtUlJNMyZQNRzCkyyxk8cPNPCXvUbiZ1sNdY8
	 wTXUKrYTNF4rI+urBccX96bYVUT4R/N/LtpuVnDOg2C7i8vCj6/7OLxwj4rOPIhu2Kt4m
	 UFSzdCsrVYoKu4fefKf2GIJhCQ+LHL9FO/PEpHPWwC6+oZnt0ge1+uDwUG4xansUQ7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F7021F000D9;
	Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928818;
	bh=JJnAkJLoNO3YYF97l1G3zR42qPuvy4ntHTuSb61kOjM=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=AWlunCgappUh86GdkEMtpfisnIGRuBoiX/dw+KOEbZ7692Ylp9KvhXlhSJ89ABQaY
	 xhkidbnx7yj+wP2okXGB+84vFBCj5/9CTPCTkq782OosPE6qhClooYHNfMQwSzUZm+
	 cHhLWkIoKeCgy/FdYE2XSaG0ce/ahEMx7oUA49cHvrgtojjVyR5P/4GjvazzfEGMID
	 J2+97z7fKKS4p7USuX6B5JKQruEPY6fM5D2icLdVr4EeoUxoo4HFKfzPknPcAPuZw8
	 me5+kqXHVuPd5plIWqtHdzD6ZeF67MxyEdn0CA4mFf7Csvb3sSu2FTx/8D0qelAUTG
	 VOg3Sn5H4ZiBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0C42566C3;
	Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_hid: use hidg->dev instead of
 func.config->cdev in file operations
Date: Tue, 22 Dec 2026 16:40:16 +0800
Message-ID: <20261222084016.399-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797928816; l=3893;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=mqOOmQre6PBe8wwkt4EU/I/gITE6nwPsO6Lod+Ly6nY=;
 b=fKjCgYKtqOqUEtAi8zKU0p2D/dBGNVFbVJFxHv7+Ivso+BFQi9l/qqVpJPOZW0X063LrkFgTj
 ci68Km95B+UCY3AsPAoL/Us2+UBlNFub3eDDYcpunCVfk1tyyASq3yK
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Since commit 89ff3dfac604 ("usb: gadget: f_hid: fix f_hidg lifetime vs
cdev"), struct f_hidg is reference-counted via hidg->dev and intentionally
outlives hidg_unbind() and hidg_free() while userspace holds /dev/hidgN
open.

However, the character device file operations still dereference
hidg->func.config->cdev (and through ERROR(), cdev->gadget->dev):

1. f_hidg_get_report() unconditionally loads
   cdev = hidg->func.config->cdev on entry, and passes it to ERROR() when
   copy_from_user() fails.
2. f_hidg_write() passes hidg->func.config->cdev to ERROR() on its error
   paths (NULL req, copy_from_user() failure, disabled in_ep).

Once the gadget is unbound from the UDC, configfs_composite_unbind() clears
cdev->gadget to NULL, so ERROR(cdev, ...) triggers a NULL pointer
dereference in __dev_printk(). Once the configfs function symlink,
configuration, and gadget are removed while /dev/hidgN remains open,
hidg->func.config points to freed memory, so every
GADGET_HID_WRITE_GET_REPORT ioctl triggers a slab-use-after-free even with
a valid userspace buffer:

  BUG: KASAN: slab-use-after-free in f_hidg_get_report.isra.0+0x3f1/0x460
  Read of size 8 at addr ffff88800d0ce950 by task fhid_qa_test/98
  Call Trace:
   f_hidg_get_report.isra.0+0x3f1/0x460
   f_hidg_ioctl+0xc8/0xf0
   __x64_sys_ioctl+0x134/0x1c0
  Allocated by task 98:
   config_desc_make+0x1c1/0x5c0
   configfs_mkdir+0x485/0xf20
  Freed by task 98:
   kfree+0x303/0x530
   config_item_cleanup+0x115/0x190
   configfs_rmdir+0x7e5/0xa10

Log errors in f_hidg_write() and f_hidg_get_report() with dev_err() using
&hidg->dev, whose lifetime is guaranteed for the duration of open character
device file descriptors, and remove the stale cdev pointer lookup from
f_hidg_get_report().

Fixes: 89ff3dfac604 ("usb: gadget: f_hid: fix f_hidg lifetime vs cdev")
Fixes: a139c98f760e ("USB: gadget: f_hid: Add GET_REPORT via userspace IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/usb/gadget/function/f_hid.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 428635e..48ca9ea 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -495,15 +495,14 @@ try_again:
 	spin_unlock_irqrestore(&hidg->write_spinlock, flags);
 
 	if (!req) {
-		ERROR(hidg->func.config->cdev, "hidg->req is NULL\n");
+		dev_err(&hidg->dev, "hidg->req is NULL\n");
 		status = -ESHUTDOWN;
 		goto release_write_pending;
 	}
 
 	status = copy_from_user(req->buf, buffer, count);
 	if (status != 0) {
-		ERROR(hidg->func.config->cdev,
-			"copy_from_user error\n");
+		dev_err(&hidg->dev, "copy_from_user error\n");
 		status = -EINVAL;
 		goto release_write_pending;
 	}
@@ -529,7 +528,7 @@ try_again:
 	spin_unlock_irqrestore(&hidg->write_spinlock, flags);
 
 	if (!hidg->in_ep->enabled) {
-		ERROR(hidg->func.config->cdev, "in_ep is disabled\n");
+		dev_err(&hidg->dev, "in_ep is disabled\n");
 		status = -ESHUTDOWN;
 		goto release_write_pending;
 	}
@@ -664,7 +663,6 @@ static int f_hidg_get_report_id(struct file *file, __u8 __user *buffer)
 static int f_hidg_get_report(struct file *file, struct usb_hidg_report __user *buffer)
 {
 	struct f_hidg			*hidg = file->private_data;
-	struct usb_composite_dev	*cdev = hidg->func.config->cdev;
 	unsigned long	flags;
 	struct report_entry *entry;
 	struct report_entry *ptr;
@@ -676,7 +674,7 @@ static int f_hidg_get_report(struct file *file, struct usb_hidg_report __user *b
 
 	if (copy_from_user(&entry->report_data, buffer,
 				sizeof(struct usb_hidg_report))) {
-		ERROR(cdev, "copy_from_user error\n");
+		dev_err(&hidg->dev, "copy_from_user error\n");
 		kfree(entry);
 		return -EINVAL;
 	}
-- 
2.43.0


