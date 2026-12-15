Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348220;
	b=5hVX64mQQQmcO60Ve9pk6QtlTurCY3IXMSLo2guDGyExY49S55VcmdyRGd7DzL4A3E8f
	 CWSKuOnIj+aHI5F8HMdq9cmmMoncfL+BoyAdAXkwZtAC6vx3Z5oo3M3v5elj+SPEz3Iu8
	 0lPJRLOJv06xRVHUwvZzyvSV6VE77snsQwV8Uz7bugFN79EgdDVHjuu9zJNdvDia3Oy2t
	 2B1uaFc2MiEFEI295VqHyxf1YmyiO5zzHCWx29mwbaRBEh6Bh99SG8c0KJzzpWsGxLng5
	 Tg418clU5BAB5yLjDHdxqIUkW9LVQ82CntgQSrEF1xMFNS5334s485Qbza1yVgSRvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348220;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J6+8hPcn8iGLjiYdOQmr7jzTawzwjUqlCC73ssr1/vI=;
	b=VEPONF82vcBomm97Tskx0G3S8WYuCvlHOx9yWp5LrZGE24dH+Z7UqFGNdhuakJua/hn1
	 9aFTFm6gEFHYyH+Li30OzfhCqVZVDqikhfuIrxpKx7usOjJTBygMIg50axZwPXD3DpFj9
	 nxhX+IYuhfkL6aB/cuAtzQwsUEcMeZQCe7o97yxCq5kKAd9tzzjeIk411+2aC2JBCYZtr
	 F3iwloB1WCVSsoArWsqPuPFTDMEZRDXnF/DhxwbN8FcyXWO04ChEmS3i8G6QqQePdQwtm
	 GoUbiBQJSDaKIKtTPxu9tfGBdRRaPw2V2J2ehYQEXGgmzrf2WNBJ3Kj1wYsWEk2E8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K6mpTaqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA6A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K6mpTaqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9921F00936;
	Tue, 15 Dec 2026 15:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348220;
	bh=J6+8hPcn8iGLjiYdOQmr7jzTawzwjUqlCC73ssr1/vI=;
	h=Subject:To:Cc:From:Date;
	b=K6mpTaqL6GR4u7penkyySq/SnMf6yUeVktMwyuF2kQkciPo/58Akdriuv4onOTx+L
	 7bo7F85o1XsyLyWtt9r8CpS2j5B6BFfjBaCt22kawwD7oLIXLQX7toVdF8A6Ki1xA1
	 GLD5ufipIq1lIZBmK8LF2vQig5TapTzKs16NNAKE=
Subject: FAILED: patch "[PATCH] usb: gadget: uvc: fix dwFrameInterval array leak on frame" failed to apply to 6.12-stable tree
To: priyankamani2100@gmail.com,gregkh@linuxfoundation.org,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:13:31 +0100
Message-ID: <2026121531-boaster-poise-8c75@gregkh>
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
git cherry-pick -x 8709574b038995b47a473dd4073ee62baf02f87c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121531-boaster-poise-8c75@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8709574b038995b47a473dd4073ee62baf02f87c Mon Sep 17 00:00:00 2001
From: Priyanka Mani <priyankamani2100@gmail.com>
Date: Tue, 3 Nov 2026 06:29:25 +0000
Subject: [PATCH] usb: gadget: uvc: fix dwFrameInterval array leak on frame
 removal

uvcg_frame_dw_frame_interval_store() allocates the frame interval array
and stores it in uvcg_frame::dw_frame_interval. The array is only freed
when it is replaced by a later write to the dwFrameInterval attribute.

Frame items use the generic uvcg_config_item_release(), which frees the
frame itself but not the interval array, so the array is leaked every
time a frame directory is removed after dwFrameInterval was written.
This happens on every normal teardown of a configfs UVC gadget, and
kmemleak reports it as:

  unreferenced object 0xffff8881027f5040 (size 8):
    comm "uvc-frame-inter", pid 281, jiffies 4294827366
    hex dump (first 8 bytes):
      15 16 05 00 00 00 00 00                          ........
    backtrace (crc 60980708):
      __kmalloc_noprof+0x4ca/0x7a0
      uvcg_frame_dw_frame_interval_store+0x299/0x440 [usb_f_uvc]
      configfs_write_iter+0x2ac/0x490
      vfs_write+0x60f/0x1100
      ksys_write+0xf9/0x1d0
      do_syscall_64+0xfa/0x5e0

Give frames their own release callback that frees the interval array
together with the frame.

The leak was found with kmemleak while exercising configfs gadget
functions in a VM.

Fixes: 46919a23ee87 ("usb: gadget: uvc: configfs support in uvc function")
Cc: stable <stable@kernel.org>
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
Link: https://patch.msgid.link/7f7db2bcb2c5d248cf72a270bd18afc71cf01559.1793687064.git.priyankamani2100@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 88d78edec4b2..a8717c95e5ed 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2143,14 +2143,26 @@ static struct configfs_attribute *uvcg_frame_attrs2[] = {
 	NULL,
 };
 
+static void uvcg_frame_release(struct config_item *item)
+{
+	struct uvcg_frame *frm = to_uvcg_frame(item);
+
+	kfree(frm->dw_frame_interval);
+	kfree(frm);
+}
+
+static const struct configfs_item_operations uvcg_frame_item_ops = {
+	.release	= uvcg_frame_release,
+};
+
 static const struct config_item_type uvcg_frame_type1 = {
-	.ct_item_ops	= &uvcg_config_item_ops,
+	.ct_item_ops	= &uvcg_frame_item_ops,
 	.ct_attrs	= uvcg_frame_attrs1,
 	.ct_owner	= THIS_MODULE,
 };
 
 static const struct config_item_type uvcg_frame_type2 = {
-	.ct_item_ops    = &uvcg_config_item_ops,
+	.ct_item_ops    = &uvcg_frame_item_ops,
 	.ct_attrs       = uvcg_frame_attrs2,
 	.ct_owner       = THIS_MODULE,
 };

