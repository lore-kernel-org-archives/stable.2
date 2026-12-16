Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381986;
	b=CBSp6iHOWGsjTuH6wLv4XnhSJ8K0pPDH1KkRK6wghFI3Jm+jdo62NrGhDbcpDY7Sq1zh
	 GhReQ0WyXJAHtUU78X5f4cKuvdWGD0GQmfsRK3bBBM9C6eRi+3M+Jm6l+/z+M1P5Y1yHU
	 xnX65G6u3pNRQMaFi0aGqMnR+0SQpXiU8TQdpcH1gaJsJIJi8yjknQk0WC+WQDe10KT9S
	 X9oPw3ypJu1BJmMPjBKlka/tpPMSaG/z3jWT8jvUqpbuJR+4TZeKdm2EZbsZLY7B6+PVx
	 0pICo0FQ6J6jdBZgaDo6AoypWiPzm4CvrSuuuLnyDs7SOZ0i5WdKij6vTKIYpoH4bkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/nbXT7dbbb0AFJDkKbe11Ulkdxug+Gy3z3iBZMLiw/E=;
	b=jJSkX5lpNhZS5rNHjjhxQg5wZm2Vfy0BB+QH/AzFIeEjh81O5BtokGtlwKSsCBIEjRif
	 HQ/VXvUrybAK8BoKcFe/Gnb8OmpvagA33X7iIOCJPUH1S5yzq1Lf/WHCO7sfXe2os8Lpa
	 PD9eu2fFKHFjpAZNCgeGn35hLsDIllB2GoEfUVa1fcnyTgX+eUyMiebyaShnVEB/wZ5Ks
	 qAhySiBUy91S9LFBZNVd303c/xKcXo4vPP6fH/Evrg/6bdcJbiS8JUsK79kgOVp+TOjG7
	 1QOwM5XUU4711NgUdxWw9jSDCiDIiS5pKVbRtLdpKNAwsdHHnMEMfDxit/eoyrxRBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNG9m4vo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1D1606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNG9m4vo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80FD91F01562;
	Wed, 16 Dec 2026 00:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381986;
	bh=/nbXT7dbbb0AFJDkKbe11Ulkdxug+Gy3z3iBZMLiw/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HNG9m4vo9FlBIkBGOmPVCh5epBzIkFYU2HBSVuuyHHVJovaS9DCiKc8Fj4G/JwREg
	 omp+W046Om67+RJkmkdA0QWr7+0q3lfXIqKdcWDPgreSDtCICv/gW7ILYpUGu/MVHE
	 aBVbp0bq70XmsbZtJpvBkP3jZJ592aQsPSnaIjAbMcEHKkV0RditGAtJK8N+N9KTGv
	 ka1eW0wrDhvEwfnIdRjEDNNO30mqzhGZFRiP7vOihb7cRtV9b4g8+maYMbOnM0Z8W0
	 ohdEBlMg+jWHTA/Mq/0EkA4crplPC1CN5Ek0hV57uMVUvXv8xm4To/kf5j7G+ki1ju
	 0QrUCPvoBgf2w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Olli Salenius <opsalenius@gmail.com>,
	Michal Pecio <michal.pecio@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 8/8] xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()
Date: Tue, 15 Dec 2026 19:46:18 -0500
Message-ID: <20261216004342.1174380-8-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216004342.1174380-1-sashal@kernel.org>
References: <2026121525-thermos-catalog-3a92@gregkh>
 <20261216004342.1174380-1-sashal@kernel.org>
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

From: Mathias Nyman <mathias.nyman@linux.intel.com>

[ Upstream commit 3a8ea89f018971d8b595ebf61022871d991a0299 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 36925faef6ef9..341939a92b241 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1639,6 +1639,7 @@ static int xhci_check_ep0_maxpacket(struct xhci_hcd *xhci, struct xhci_virt_devi
 static int xhci_urb_enqueue(struct usb_hcd *hcd, struct urb *urb, gfp_t mem_flags)
 {
 	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
+	struct xhci_virt_device *vdev;
 	unsigned long flags;
 	int ret = 0;
 	unsigned int slot_id, ep_index;
@@ -1691,9 +1692,11 @@ static int xhci_urb_enqueue(struct usb_hcd *hcd, struct urb *urb, gfp_t mem_flag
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
-- 
2.53.0

