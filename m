Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381625;
	b=ELRjMXSP7bodGqZ3yzAajGvd//vWXlRgoDMF3NnyeqYGJezbIeOJf9pG1MBi6GcFYr54
	 rvFV5K8+YyG4zyh2QGvOofi1byWc1QXJoqs5WeNgNr6li7FysTj9qEUFHC3BKUsMc+FGY
	 /wJLc64jk3sqCttH68I4UbP2e3gtlWttw/vAY8OhVHsF0+0agcVV6jCOTW6TiOtpcRtA2
	 FTTJqRY0fMHPfOcbxLrenM36ysnKfGmTtdvFge45Sq8N6xQLsBcqwDE/dntNKfTmz7OAs
	 9Ix3X4/KKeuBowwNwENXgc2YUngFvscg6JpUi2o44mCc1020ByvePeNgMsijhacKRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=k9yA/XAe3czDFYOHqHK5AGu7sDjhPzGXAwOxDxc7JqI=;
	b=ExybujcpNrOCc0r8bG8Pi/OK2VORJ6KONZJKZJ6r3pjUUl5Uy6rx4OddaIgtUJuH5iqB
	 DXoZOQzrI8X7zqNS8/3LbcMusrtmHLw/Ac9+Ys6Kik3ITli2yJYO35pgFCjTXmPIZqtqP
	 wf7yuR/l3EzRJagGR7/vyVKpitBLTyDpS+/JUF7yxd1M4ZNsQn15sQKHssXfwnKmP/ZSs
	 Va5qxKvD2eXOBpCKwexW29PU3mq4HyL9QrrG7koc/UXVjZf/umDxul0j+bJJnb2CgGwt2
	 wQ8wD9ZWLgzxGtz0lmFhNjaxHhlicIHWewpZkJ+3iaKyDWjXnhdtNhLX0qHOU0J1XvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPDVyMLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B99606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPDVyMLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E9F1F00936;
	Wed, 16 Dec 2026 00:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381625;
	bh=k9yA/XAe3czDFYOHqHK5AGu7sDjhPzGXAwOxDxc7JqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aPDVyMLpx4OzJ9HHdf4x2okwOt7gakzesklMAjRPR+mwrpOLPWfFJVC2WJwePPfgy
	 QWfu7D+bwOimksgByX9VPLp93CFtF3qvTJaNi1D+Hht5GjWtOy5yysLcJsC6LPzon8
	 KGTT7WCghXM8p+DPzyCIKYn2+ByeUbKkHjmnu8yqUzP75Rs0U0uR4XkaKI1jxENS/r
	 Xn+eQUe3J8eOLHTlBuUYyq83gMmU9CL7yNoCdan6uclPe8irZrG/7OCkcT7vKwx5y1
	 21LLALHnN0G1WLqHhPdqPDfHNUM+OtrPhtU2xs6ERj/3EoBVZBis9qh72vh1Q7OP5K
	 OnfN8A83lpB0w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] usb: xhci: Fix ep0 maxpacket update on enabled slots
Date: Tue, 15 Dec 2026 19:40:23 -0500
Message-ID: <20261216003936.1171340-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216003936.1171340-1-sashal@kernel.org>
References: <2026121507-distinct-dedicate-e36f@gregkh>
 <20261216003936.1171340-1-sashal@kernel.org>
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
index 2b0d3a989fcf3..ee66b47491910 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1485,6 +1485,11 @@ static int xhci_check_ep0_maxpacket(struct xhci_hcd *xhci, struct xhci_virt_devi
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

