Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348226;
	b=Um7af4pVHTUtOebCocs6IQsyWDWEzYtQZUvkjV7secG6OF4lOtZ71of0esdi3M5MCeNQ
	 G/D7nA14a5Yv8qOHMgXI8IAl2y5Rt2y/ZaZt78gQK4BSmiiV1Ql3b8NPvwlQ8GNtqFTva
	 mGoOIccBjGaFnVIzG7+ZUqWGDAXPqREXwD6T2Q7nKZhXND0c3lGhyU6Jw7hjJzJwIvBO0
	 sDp4fxrQuGHvZZChT9Qd4tGlc+eQ972VjPPXgLIgNs0xoEV65yv1JCEYdT6TF8aa59E6x
	 rFo0PXa3Isv45nq0BdY4QRNlAg/CX1j07xRuarz/nyASMAwbKfKEGMIlTP2mtrI/H4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348226;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a+lJrVyMYQh2AF7Dw0H3KTjoGn1Y6b8Y5DzlWExc8nk=;
	b=Xz3Z3Bfiz114B6iQymuWXGbDKAbC3/uYyR7vqGll6MiRGRx/HjinSQPFXSVFs/zkvAcG
	 GFZv/YNDVSQg69MNzSisWyYK7OWI3gbLDFiv2mlVpnjVMr9LpcWYBv9D8Jgh6lWx5BJ3d
	 oGKs+cHn85ZZjicElQxsFjIdsl/Fh0Di3CJS7ddq/QelhTvnfyAcNakwOMylV5hM9fV2H
	 sDKgULGZ1OkwpKrik6pNgn7k5B+8cnicxKNP969o0Mx8l4mn+wQ2wVdpIpSwVjJO8YMaJ
	 5Iw7h2gnZMO2OmzwdbS6+vYJfp47xY2QK5EalW6ont49SSi4i5clIQqZDJaCxpISNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fgfcj3kJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F32606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fgfcj3kJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465B11F00936;
	Tue, 15 Dec 2026 15:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348225;
	bh=a+lJrVyMYQh2AF7Dw0H3KTjoGn1Y6b8Y5DzlWExc8nk=;
	h=Subject:To:Cc:From:Date;
	b=fgfcj3kJ8I0NMu/5hLSJpqKmkrkdPx/Wka0GE8Sou0IMOP+LQNr+hSloRokHj/zCU
	 /krq8YwcLnvOT2JEaZYZ8kRA+phWrleUqyX+23u8Ndq2eIC3WojT8ISEoh1yFtrddJ
	 B/AiN1yLgQvEBjVdNCWM+5cUBuGKlwbQMXRogaeg=
Subject: FAILED: patch "[PATCH] usb: gadget: uvc: fix dwFrameInterval array leak on frame" failed to apply to 6.6-stable tree
To: priyankamani2100@gmail.com,gregkh@linuxfoundation.org,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:13:32 +0100
Message-ID: <2026121532-troubling-tipping-cb7c@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 8709574b038995b47a473dd4073ee62baf02f87c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121532-troubling-tipping-cb7c@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

