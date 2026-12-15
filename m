Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348251;
	b=340e4mPsbqdXV24DFo6r67wPzcrxPSknF7RnqqT9zylmuVrzZAIec9U3oubfLIMjIYs8
	 a8fJ0xA8JIekUMeEH87Rw2QTUCqXCfsZGMk+dFfknx2Di0mw55pWcRfbdTNBeC+uhGpv7
	 Adb52v34DFJrvA61hSQ8T7l27ckmqjuiqgA1GNNRgchuHEOnc5z99VQypE0cT/pOyuHhM
	 HN8ObGezeFjG8ObKPq1ltNgLKlNRFqccUXC/9YjwX+92NXkUh1M00YWSA7Wy+XWSors9T
	 MnJN5q9jclp0XGWhEAMkL+X00QlmUIRA28iaqw9fPqwzVpuBEw3Kq/j7paKm7HNwRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348251;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MoiF9r0lUGPZWxIXLBIOWYrmqWXTl8PIKVUk92CP9/o=;
	b=z564lQGG1GtpOOJ2ojPjc6d+ylGdTJdteaM42CDqevec7nRGi32iJN4SjIW8wRWGFBK5
	 /cBcojfddP7uu75hMpi5NM3gqO/Dvk/3eys8yzqIuRxezh0Tn03vudJR77Vhic7ZT9kK7
	 nrsfObosiXNx4nSV1thov8vne0RvsXCgwovaPuClKKTMyJS7ud16u7E0U+YH/hCpsnE+4
	 fuSLjz21AwZAGDUiiTvtgRVstTUJrKg4SF13IXW/EWd6qVsnCoXmueneopGqccotPDWmF
	 s757rDq9Ow9EYq6lYvNfMHIgk6NcT3ECx3Up+N2d9vhYhiJck9cjJcjdJ1flCWHw9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ijmV1VgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6AD606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ijmV1VgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16981F00936;
	Tue, 15 Dec 2026 15:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348251;
	bh=MoiF9r0lUGPZWxIXLBIOWYrmqWXTl8PIKVUk92CP9/o=;
	h=Subject:To:Cc:From:Date;
	b=ijmV1VgVVCN8cuJLNLbhauwP/+XbFlqfkS1uIFzkER1uV5RqbwSDYUnyQF1HGYNEr
	 940vqoASObRt2kO+qDq69p0sDscldxFLP+g30R1cA+VvcIfoucUk5/J5GRYcBXfR4Q
	 zCLHbjCnA4pYY2eXyaQN2oxgaPpZM0nuRr/KyF1w=
Subject: FAILED: patch "[PATCH] xhci: fix NULL pointer dereference of rhub_port in" failed to apply to 6.18-stable tree
To: mathias.nyman@linux.intel.com,gregkh@linuxfoundation.org,michal.pecio@gmail.com,opsalenius@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:19:25 +0100
Message-ID: <2026121525-thermos-catalog-3a92@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 3a8ea89f018971d8b595ebf61022871d991a0299
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121525-thermos-catalog-3a92@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3a8ea89f018971d8b595ebf61022871d991a0299 Mon Sep 17 00:00:00 2001
From: Mathias Nyman <mathias.nyman@linux.intel.com>
Date: Fri, 27 Nov 2026 14:17:55 +0200
Subject: [PATCH] xhci: fix NULL pointer dereference of rhub_port in
 xhci_urb_enqueue()

xhci_urb_enqueue() checks vdev->rhub_port->link_inactive before queueing
a URB, but rhub_port is only set in xhci_setup_addressable_virt_dev()
when the device is enabled or addressed.

If the virt device is freed and reallocated for an existing usb device,
the new virt device has no rhub_port until usb core enables or addresses
the device again. This happens for example when the xHC is reset during
resume, and xhci_discover_or_reset_device() reallocates the virt device
during reset-resume.

usb core does not send URBs to the device in this window, but a driver
that keeps submitting I/O across system suspend does. This was reported
with hid-steelseries-arctis, whose status polling work sends a control
request during reset-resume after the xHC failed to restore its state:

 BUG: kernel NULL pointer dereference, address: 0000000000000020
 Workqueue: events steelseries_status_timer_work_handler [hid_steelseries_arctis]
 RIP: 0010:xhci_urb_enqueue+0x1c8/0x350
 Call Trace:
  usb_hcd_submit_urb+0x91/0x190
  usb_start_wait_urb+0x8f/0x1d0
  usb_control_msg+0xdd/0x150
  usbhid_raw_request+0x11e/0x140
  steelseries_arctis_9_request_status+0x63/0xb0 [hid_steelseries_arctis]

Refuse to queue URBs to a device that has no root hub port yet. This
also ensures no TDs are queued for a device without rhub_port, which the
transfer event and halted endpoint handling code dereference as well.

Reported-by: Olli Salenius <opsalenius@gmail.com>
Closes: https://lore.kernel.org/all/CACQx0bG4bvt4bHa+WG4u2UGmUc_YMUnhpWovz5+rzp76Jpb9ZA@mail.gmail.com/
Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Fixes: e3d757dc9257 ("xhci: include all root port children in recovery prevention on link error")
Cc: stable@vger.kernel.org
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-11-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index fa6f8b879a18..7f0d34c465f8 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1631,6 +1631,7 @@ static int xhci_check_ep0_maxpacket(struct xhci_hcd *xhci, struct xhci_virt_devi
 static int xhci_urb_enqueue(struct usb_hcd *hcd, struct urb *urb, gfp_t mem_flags)
 {
 	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
+	struct xhci_virt_device *vdev;
 	unsigned long flags;
 	int ret = 0;
 	unsigned int slot_id, ep_index;
@@ -1683,9 +1684,11 @@ static int xhci_urb_enqueue(struct usb_hcd *hcd, struct urb *urb, gfp_t mem_flag
 		goto free_priv;
 	}
 
-	ep_state = &xhci->devs[slot_id]->eps[ep_index].ep_state;
+	vdev = xhci->devs[slot_id];
+	ep_state = &vdev->eps[ep_index].ep_state;
 
-	if (xhci->devs[slot_id]->rhub_port->link_inactive ||
+	/* rhub_port is only set once the device is enabled or addressed */
+	if (!vdev->rhub_port || vdev->rhub_port->link_inactive ||
 	    *ep_state & EP_DROP_PENDING) {
 		xhci_dbg(xhci, "Can't queue urb, port disconnect or link inactive\n");
 		ret = -ENODEV;

