Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381980;
	b=lm49e4cTlshwIrCH+sQ55PoRaA/lqSvWxKiGpy+Dzzna13OEMyHz0tm2jXUBzgclHwVB
	 5Hr7UvblkB3cXOqJDUh1rDS2dxvPENFSq0o5O9WcRqXZaD21bu+WzBZHUMQL4iUSQTSqp
	 xnRfv9U/FS2N69SMphqWmEeFJVYA7dbzQ1UOqisbwKLMwPvdP10+kqJqqyjpJzXRkI+Jr
	 Y/hG9bVuP2SeCdKrHYdAX1nG1qfoo7pmsjsYRqpaGDorNtUF2vPjBmubzN76YMc0tFxBS
	 PgRQcvNUYq1TVk4QHtoduNTvLKRqLNnmWrytEug4/v7xrv9KrLvS5qBbqkkjZmJ++fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gl22Wk5HTGeRQk1nFbuAAgd0YXW2fR1XQUHGHYasqBU=;
	b=EK6D1A1dWVTnT5N3h012/crAJxwG9B/pGO+L7WqXYS5Qk2Z547F1SZxrSKU9NU/UFrqH
	 JT5P3lp1WAIoDRm9tcPC1GKOB+UV22ryyPNh5Xj9YS0i2cpJ03cFBq+J94Wep0ZFnDaDo
	 gfQF2TsXoWHW9J7xwH/F4CnNSILsui6THuQvD48vWe6Rt+LCRgffY0JzKnxG01bfimueD
	 Iwn7gEEeOTHkVkLQxI52Je+EiUXLHQPc1Yvz7pdGAUQ9YBQxNBZm5e8+h+d8iZxXvN/Rx
	 PqwaoqeAX14sDgdr40SAJnJ8J4X1IZ95ykyIb0fDAo1UYCfYZR4JfaNLi1GiLXBNcFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTeqVZ7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D51606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTeqVZ7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E451F01565;
	Wed, 16 Dec 2026 00:46:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381980;
	bh=gl22Wk5HTGeRQk1nFbuAAgd0YXW2fR1XQUHGHYasqBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eTeqVZ7pOjK3FR1zFfmn9d8D6LKYY2eLvQHMpbL61qie0Wrg5GxX+hgGsdawKWFdC
	 KsvqlNcdlF1UR8jYym4uGkZ1gklg1z4iDgtrmisrjZGvdckQUUCEbCrozSgJtkMMzp
	 ALOUN0DJmueW1e+vmwKHwD+h6WFVZlty7qvHfxWf1b76yQgyaUNqIcdayhjHL8mzm/
	 kLv8hREBafEMj8D7EbDpg/hOrob/QKAwDj8TovUkhWU+dKE+2xpHIPXfddDn3n8bR9
	 vfjMFduv7/B8r4xXGKrEtLTWxcLpqYoCp0YDdmaZqxT0I2pn6Bw9qfcZN8bGBqYId6
	 7tkF3fJ7Zt8DQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Xu Rao <raoxu@uniontech.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/8] xhci: prevent endpoint recovery after roothub disconnect
Date: Tue, 15 Dec 2026 19:46:12 -0500
Message-ID: <20261216004342.1174380-2-sashal@kernel.org>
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

[ Upstream commit 042aad8d0db6607ac9789fc43b6221909bd6a3bc ]

Prevent transfer retry and endpoint recovery if the device or its parent
disconnected from the roothub. Just like link error case.

There is a suspicion some xHC controllers may stop processing endpoint
related commands after the last USB device disconnects from the host.

Disconnect often causes transaction errors, xhci driver tries to (soft)
reset and restart the endpoint to recover it.
Hub driver again will cancel all pending URBs once disconnect is detected,
stopping the endpoint right after (soft) reset restarted it.
xHC controller sometimes fail to complete the stop endpoint command,
leading to driver timing out, and tearing down xhci

Prevent extra endpoint (soft) reset after xhci driver is aware of the
parent roothub port disconnect.

Tested-by: Xu Rao <raoxu@uniontech.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20260806142113.2436238-5-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3a8ea89f0189 ("xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci-ring.c | 12 ++++++++----
 drivers/usb/host/xhci.h      |  1 +
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 12acae8cb5577..b0e6187925da4 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -1001,14 +1001,16 @@ static int xhci_handle_halted_endpoint(struct xhci_hcd *xhci,
 				struct xhci_td *td,
 				enum xhci_ep_reset_type reset_type)
 {
+	struct xhci_port *rhub_port = ep->vdev->rhub_port;
 	unsigned int slot_id = ep->vdev->slot_id;
 	int err;
 
 	/*
-	 * Avoid resetting endpoint if link is inactive. Can cause host hang.
-	 * Device will be reset soon to recover the link so don't do anything
+	 * Avoid resetting endpoint if link is inactive or device disonnected.
+	 * Can cause host hang.
+	 * Device will be reset to recover an inactive link, so don't do anything
 	 */
-	if (ep->vdev->rhub_port->link_inactive)
+	if (rhub_port->link_inactive || !rhub_port->connected)
 		return -ENODEV;
 
 	/* add td to cancelled list and let reset ep handler take care of it */
@@ -2068,8 +2070,10 @@ static void handle_port_status(struct xhci_hcd *xhci, union xhci_trb *event)
 	 * Tag broken links to avoid retries while hub driver sorts it out.
 	 * Link status is not relible while port is in reset.
 	 */
-	if (!(portsc & PORT_RESET))
+	if (!(portsc & PORT_RESET)) {
 		port->link_inactive = (pls == XDEV_INACTIVE);
+		port->connected = !!(portsc & PORT_CONNECT);
+	}
 
 	if ((portsc & PORT_PLC) && (portsc & PORT_PLS_MASK) == XDEV_RESUME) {
 		xhci_dbg(xhci, "port resume event for port %d\n", port_id);
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index c92e8f73862e9..c73b62c7ca877 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1463,6 +1463,7 @@ struct xhci_port {
 	struct xhci_hub		*rhub;
 	struct xhci_port_cap	*port_cap;
 	unsigned int		link_inactive:1;
+	unsigned int		connected:1;
 	unsigned int		lpm_incapable:1;
 	unsigned long		resume_timestamp;
 	bool			rexit_active;
-- 
2.53.0

