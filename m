Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342194;
	b=PjMxyUf8tPoEmbTdOnvjydDwzazk/Y9Uinys7Xi8qhjAjFVMEycC6X0Si9QAleLEKF01
	 aloznOf47GE/rmrGxvTtV6f3f2mxEW9rqdhGnSQMF2KxpB+JmoLZO2xT6PxTtE02ihovh
	 pUp4unpNrLNlLewvN8eKzOvvPbjX23sgs4+7eOnWl4+51XCoqjA3PBBHhje/WMwwzfR1I
	 P4PDx4xM0KbGs3K5I2CboajcfKKhGg6Mk9IV5dI3f3Ntiahf8Ar1uc0LfLBhVPpQVTSiA
	 X2WLiuzyJUYm/2vSBNCydzJ4Ek8pIC5lZScOAdeCxYPKogU6d+WkKn81fJnnc21Ju/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342194;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FixFIVXoOQhQ3HpKSUJPkPKbelb9Q/Lz5TFB3FyoPD4=;
	b=0QgM+9FB49tXdy01pwJXTTVmaHVR+fcUOap1ZPanUDxoRpksKTx0j9k1HEreAQKEvfBr
	 lpp17/nibl+Rtdxvs7hnMT7bm65edT52+5rLqZU34MLdzu9spmMBrI+LT102XDMi0CLbb
	 FQysFs0cchH9YpxeeHqMQAG+s6/gJe2CGk13AgYoxACRiDSnUWYKSEq6hSXIb+wnw6mR9
	 h2rR9XXKVAO039J5MNEHcCjT50EuHStF5MKvYCXgizWTzVhwLJx0nPfyac8D3lf1RH9sg
	 C2KDsqPeLKWo3eWnVnstHafUaQprkrF+T2LE6YPdTDUXbFeIMDh7c2tAvdQdttW351w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TmZlCLcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC62606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TmZlCLcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EE31F00936;
	Tue, 15 Dec 2026 13:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342194;
	bh=FixFIVXoOQhQ3HpKSUJPkPKbelb9Q/Lz5TFB3FyoPD4=;
	h=Subject:To:Cc:From:Date;
	b=TmZlCLcLJHWNt9vbNLBuW1LWBxBG/7sOyCClRoz92z1bAuduls8EdeOWqSdUMWp7C
	 tBSSpdWerHCgzKDXXlPp6iHtAqptEj8F9PJjvCgIZvejF1Zlnif7W6rPAgC7gMD6Gi
	 BoLzheWYypR5oXHZgVntKI9RqYaDkGUrq5WErsgE=
Subject: FAILED: patch "[PATCH] scsi: rpmb: core: Guard frame requests and teardown with" failed to apply to 6.12-stable tree
To: stanleyjhu@google.com,alchark@flipper.net,mkp@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:36:12 +0100
Message-ID: <2026121512-earflap-presume-6bd7@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x e0696bf65006d888c713ff54269c7fd32bbe62a7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121512-earflap-presume-6bd7@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e0696bf65006d888c713ff54269c7fd32bbe62a7 Mon Sep 17 00:00:00 2001
From: Stanley Jhu <stanleyjhu@google.com>
Date: Thu, 12 Nov 2026 08:41:10 +0800
Subject: [PATCH] scsi: rpmb: core: Guard frame requests and teardown with
 mutex

rpmb_route_frames() invokes the provider callback without serialization,
which causes two races:

 1. Concurrent callers on the same rpmb_dev interleave multi-frame
    authenticated sequences on the region's single result register and
    receive each other's responses without error.

 2. rpmb_dev_unregister() calls device_del() and allows the parent provider
    device to be freed while an in-flight rpmb_route_frames() call still
    dereferences rdev->dev.parent, causing a use-after-free.

Serialize rpmb_route_frames() and rpmb_dev_unregister() with a mutex in
struct rpmb_dev and clear descr.route_frames on unregistration so new
requests fail with -ENODEV. Also update the stale kerneldoc note advising
providers to unregister from their parent release callback, which cannot
run while the child rpmb_dev still holds a parent reference.

Fixes: 1e9046e3a154 ("rpmb: add Replay Protected Memory Block (RPMB) subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Tested-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261112004112.3059801-2-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>

diff --git a/drivers/misc/rpmb-core.c b/drivers/misc/rpmb-core.c
index ecf14acf230a..0fda893dd74d 100644
--- a/drivers/misc/rpmb-core.c
+++ b/drivers/misc/rpmb-core.c
@@ -45,6 +45,8 @@ EXPORT_SYMBOL_GPL(rpmb_dev_put);
  * @rsp:	rpmb response frames
  * @rsp_len:	length of rpmb response frames in bytes
  *
+ * Context: Might sleep.
+ *
  * Returns: < 0 on failure
  */
 int rpmb_route_frames(struct rpmb_dev *rdev, u8 *req,
@@ -53,6 +55,10 @@ int rpmb_route_frames(struct rpmb_dev *rdev, u8 *req,
 	if (!req || !req_len || !rsp || !rsp_len)
 		return -EINVAL;
 
+	guard(mutex)(&rdev->lock);
+	if (!rdev->descr.route_frames)
+		return -ENODEV;
+
 	return rdev->descr.route_frames(rdev->dev.parent, req, req_len,
 					rsp, rsp_len);
 }
@@ -62,6 +68,7 @@ static void rpmb_dev_release(struct device *dev)
 {
 	struct rpmb_dev *rdev = to_rpmb_dev(dev);
 
+	mutex_destroy(&rdev->lock);
 	ida_free(&rpmb_ida, rdev->id);
 	kfree(rdev->descr.dev_id);
 	kfree(rdev);
@@ -123,8 +130,9 @@ EXPORT_SYMBOL_GPL(rpmb_interface_unregister);
  * rpmb_dev_unregister() - unregister RPMB partition from the RPMB subsystem
  * @rdev: the rpmb device to unregister
  *
- * This function should be called from the release function of the
- * underlying device used when the RPMB device was registered.
+ * This function should be called from the remove or unbind callback of the
+ * underlying device used when the RPMB device was registered, never from
+ * a device release callback.
  *
  * Returns: < 0 on failure
  */
@@ -133,6 +141,12 @@ int rpmb_dev_unregister(struct rpmb_dev *rdev)
 	if (!rdev)
 		return -EINVAL;
 
+	scoped_guard(mutex, &rdev->lock) {
+		if (!rdev->descr.route_frames)
+			return 0;
+		rdev->descr.route_frames = NULL;
+	}
+
 	device_del(&rdev->dev);
 
 	rpmb_dev_put(rdev);
@@ -164,6 +178,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 	rdev = kzalloc_obj(*rdev);
 	if (!rdev)
 		return ERR_PTR(-ENOMEM);
+	mutex_init(&rdev->lock);
 	rdev->descr = *descr;
 	rdev->descr.dev_id = kmemdup(descr->dev_id, descr->dev_id_len,
 				     GFP_KERNEL);
@@ -194,6 +209,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 err_free_dev_id:
 	kfree(rdev->descr.dev_id);
 err_free_rdev:
+	mutex_destroy(&rdev->lock);
 	kfree(rdev);
 	return ERR_PTR(ret);
 }
diff --git a/include/linux/rpmb.h b/include/linux/rpmb.h
index ed3f8e431eff..11a5d2646e38 100644
--- a/include/linux/rpmb.h
+++ b/include/linux/rpmb.h
@@ -7,6 +7,7 @@
 #define __RPMB_H__
 
 #include <linux/device.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 
 /**
@@ -48,12 +49,14 @@ struct rpmb_descr {
  * struct rpmb_dev - device which can support RPMB partition
  *
  * @dev              : device
+ * @lock             : serialises requests and protects them against teardown
  * @id               : device_id
  * @list_node        : linked list node
  * @descr            : RPMB description
  */
 struct rpmb_dev {
 	struct device dev;
+	struct mutex lock;
 	int id;
 	struct list_head list_node;
 	struct rpmb_descr descr;

