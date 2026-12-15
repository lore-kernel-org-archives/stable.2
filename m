Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348246;
	b=zH0VD8MapDuY3e52lYak5z2bQX01YFlV9KuUbvS4Be/aJfSRtjb2Y6o4C9pP4ZcY7Jfj
	 IMqu992i3bqMXJ3v20UQFtWBZyHJ117No/6OihQDxSVN6MsCIqiqCa61HEIu5JAlXOkiK
	 cYof1bHHI3QtEdtjcFLNbYsVV0YYmq2ha2jIrPXDzlhuTjcSC3StnAZGDu8j7ymuLRb9v
	 hJSHsMgESi/jBaksTEKSTdrOoC1qGqSrWPEFSipL8eG3iFANxQ+XBN749GPAryWxMnn4B
	 rHVUxE1KNW6x+QfT5shA9K9efxIUL0jlGqY1rfVfVaf+9E0NgxPUuCsL76+6mVJmxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348246;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bNPjzluf3QqkOC/zjDZ7vLnVbqImHFDTN8O/xNTYKZQ=;
	b=J3d07Wz9kkhiHKtwDeiQKJkG/zN+IgqwD1Ay336XahQqIIkWxM9BGe8mEFaucROzhQC/
	 Int0xN1KK3tqOjtibdnFy8nFXdkYWO6rXlKiFsBeaGqnHovx0BGV/9vR47taZbyy5wBl0
	 B0nt8vEfj+zno1Mj0TGAsxPExQ8qIMiycfBlA0xWuP26E3bXwAXZQ7kRS4v0239u1eZhP
	 Rpvt58wCmzak883LMZLacNUGjQFBjiOiNAkhuBrXKpr54mL0+nK+dH4mAcgT3le+919hD
	 GCwbQa9mdo0lFsfvvple69zsGEg4r6/Nxw9MalGYOPDZp8WaaOrlAAhAwZ6iw5jn/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AdDHG1sw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA631606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AdDHG1sw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA201F00936;
	Tue, 15 Dec 2026 15:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348245;
	bh=bNPjzluf3QqkOC/zjDZ7vLnVbqImHFDTN8O/xNTYKZQ=;
	h=Subject:To:Cc:From:Date;
	b=AdDHG1sw/ghcYlL5A+HpBQ+nHDDGUNlm23IC7HeqjkcoatXhdadH0eKcV1pnMJxoo
	 GbLhsszwd+XCYQ0LHr75leerVWIpCAUVJJI1wRcr8ZB2TcKP3qYCH3OCSpzhMR4Am9
	 DHUS4P43VGhX7sdpqR2SNjyFgDrqLw+lWsRuIV54=
Subject: FAILED: patch "[PATCH] usb: xhci: Fix ep0 maxpacket update on enabled slots" failed to apply to 6.1-stable tree
To: michal.pecio@gmail.com,gregkh@linuxfoundation.org,mathias.nyman@linux.intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:19:07 +0100
Message-ID: <2026121507-brush-styling-394e@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x e214556a001aa4c5b4e6597acb20a3007e6a763d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121507-brush-styling-394e@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e214556a001aa4c5b4e6597acb20a3007e6a763d Mon Sep 17 00:00:00 2001
From: Michal Pecio <michal.pecio@gmail.com>
Date: Fri, 27 Nov 2026 14:17:46 +0200
Subject: [PATCH] usb: xhci: Fix ep0 maxpacket update on enabled slots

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

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index fc1b0a6b0429..6e0729a07e5f 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1554,6 +1554,11 @@ static int xhci_check_ep0_maxpacket(struct xhci_hcd *xhci, struct xhci_virt_devi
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

