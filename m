Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381952;
	b=orMtfd4E+Hz8EW63MYdKOnLMIEiFkdic8sAoPQ0Gd5L0UgZcPnhhT6G6Sf6gPPCtERYt
	 wxVYJ2AXjsC9bEnmuQHFSmOYB1MwuKi1/OaQz4I7X7cVdRn/etypfuSovQW02X+aWIM5l
	 S/A0Rh0Q+yopJHtCTmzXs8ZSVN2uAJ16V2i85csr/Xa2PfSkm+I0sKSl44lqVltLiYV0q
	 Gny5y4PIr1PmAWlpL+bF2mJFzZeoMdN/WFq81ag5nAUAHCZ5bt5YQEN728gp7Of16XhzD
	 1WNowQ3woQFP2qYY5DuVhYXvQQpMmvUZ78hpbRRPuE1qZssng7c21AWNwYfCzMDirmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EDUF2aJ0868TAijlSO+0XTDmAZiwvxitAtahgvuNIa0=;
	b=Xg9snNkbV0z3DLzXJL1GCRQhzj8mh7bHWeE+XxBu/3NssvGPO5d2p+FL1seqzofp50+Z
	 /gmssrzXdXJxDDbNbfnEuPC7y6VRHRVaCPdooj3IrSADaOcrhMVkW50CArZrxOebMM7az
	 dUigH2+gUUGuWmTM3qdWNtdNcwnuFhxn43OVyQoAihTPfyNUoS4x6kf1sAlsn4N47945V
	 3gFe7l4xpfa7RCjInis+vqppF8n/ZrIg1L317XZAeHHfUuBKTwB5d1zX++lni3coNlHVY
	 YWPtpt3uqC2IkxWrugyXxTwsp4srO9ELABdhHIGUVtuiIdVed+RHEPYNfbgOor9oeYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHkFpZTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572C3606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHkFpZTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584CA1F00936;
	Wed, 16 Dec 2026 00:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381951;
	bh=EDUF2aJ0868TAijlSO+0XTDmAZiwvxitAtahgvuNIa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JHkFpZTvmCvCzpgD/iOn1A9Ya/06jBIVAOkP8Pa4O7dIiAM4lZ1sqQ/Iw6YxPcRUO
	 biD1Js1rX9Mv/ASBOWqu+IpiaXQBmvHXwWsbCIM7NW7KTh6SCb++G73J4PfHbYViSD
	 4lVPOPVPCc+5taMQpsc4F5PyjG2EEe1EjhLHxlartdf+6bzvF8zxUS+KQmX/CnNOlX
	 C2tzTbauXV+uX9KOrMmRRzgMEFE5wM2NBcFh1/p6C3sf6GVgFAGmqMJRMAwmKDimTo
	 ahoNsijBZXv3LgEnLLO+/SLxkR0RGa3SdycjPwyvHoQJXoK6P9SYkrT4DTVyaCplH4
	 FRVMB2MaJUVXA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] usb: xhci: Fix ep0 maxpacket update on enabled slots
Date: Tue, 15 Dec 2026 19:45:49 -0500
Message-ID: <20261216004440.1182557-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216004440.1182557-1-sashal@kernel.org>
References: <2026121507-brush-styling-394e@gregkh>
 <20261216004440.1182557-1-sashal@kernel.org>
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

From: Michal Pecio <michal.pecio@gmail.com>

[ Upstream commit e214556a001aa4c5b4e6597acb20a3007e6a763d ]

A slot in Enabled state has uninitialized output contexts;
it doesn't need and cannot accept Evaluate Context command.
Attempting the command only results in a (harmless) warning,
observed when core uses "old scheme" on a full-speed device:

  WARN: invalid context state for evaluate context command.

This problem doesn't seem to have existed before ep0 update
was moved from urb_enqueue() to endpoint_reset(). USB core
doesn't use URBs before enable_device() or address_device(),
but it may call endpoint_reset() on ep0.

A more serious bug has been identified by Sashiko review bot.
Transaction Error of Address Device may cause the slot to be
reallocated and left in Enabled state, but the input context
is (needlessly) regenerated before actually being needed by
the next Address Device. xhci_check_ep0_maxpacket() corrupts
this context by copying uninitialized ep0 output context.

This matters when core resets a device and doesn't reallocate
udev after address_device() errors. Some HCs reject the next
Address Device with Parameter Error, some break. ASMedia HCs
write a Setup Stage TRB to the event ring and stop working:

  ERROR unknown event type 2
  INFO: task usbreset:4071 blocked for more than 122 seconds.

This exact case is a relatively recent regression, but even
if xhci_setup_device() didn't regenerate the input context
on Transaction Error, next iteration could regenerate it and
keep it there when command timeout leaves the slot Enabled.

We can kill both bugs with one stone by checking slot state.
If it's Enabled, do nothing and let next xhci_setup_device()
configure ep0 later. It will actually ignore the packet size
requested by core, but its defaults match core expectations
at the time of address_device() and enable_device() calls.

Fixes: e34900f46cd6 ("xhci: Reconfigure endpoint 0 max packet size only during endpoint reset")
Fixes: af8e119f52e9 ("xhci: Fix Panther point NULL pointer deref at full-speed re-enumeration")
Cc: stable@vger.kernel.org
Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-2-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index e03212069d2a1..45dbf88864299 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1612,6 +1612,11 @@ static int xhci_check_ep0_maxpacket(struct xhci_hcd *xhci, struct xhci_virt_devi
 	int hw_max_packet_size;
 	int ret = 0;
 
+	/* Only slots initialized by successful Address Device command need updating */
+	if (GET_SLOT_STATE(le32_to_cpu(xhci_get_slot_ctx(xhci, vdev->out_ctx)->dev_state))
+	    == SLOT_STATE_ENABLED)
+		return 0;
+
 	ep_ctx = xhci_get_ep_ctx(xhci, vdev->out_ctx, 0);
 	hw_max_packet_size = MAX_PACKET_DECODED(le32_to_cpu(ep_ctx->ep_info2));
 	max_packet_size = usb_endpoint_maxp(&vdev->udev->ep0.desc);
-- 
2.53.0

