Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359505;
	b=LM1bKgUU7Z/kcmYkMUl7xGXkG901VwLTE1ub4yiWY5htK1TkEXEB+KevOFrwBNzF1JLn
	 pxvF0uzGSGl5Aubiw9xjhZkP4omU7AZJa6CPyAuzjl9uDIIMN/pG0hjwLLv16AhP+9XWk
	 mrPuhm632heA96aZ+LJnyG+jOSHYF8M0l1xYcukbQUwx0TbXvs0/yhBFP4n4ONpXDqyf6
	 1luDY0QB7TObjw+0CmmtsmYlxrFSCUe26PI3sMzUaxr9nrNG+KRbvliRIz2PyPqJOyaVf
	 lzxcY2utSxju2mTKanGDpcxv0xJrPWzMzMK3hs0Lf0snSilN2lxzwpVHAH5cniyvM+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VSLw1LHrt8p/mtOjHKSAKwJToPo5oH693VnYMK0H6bI=;
	b=NPssSs4RRuV1XJbI4zcxb57wE06rANTjCbHiQxlQ9sMeWZ02IAbnWxhRlZdkkdpr81za
	 Fp5jZLBop4FK2liTKevjcdVfl3TQrnQRLG4XCmYN9kdxzpO0OfnT+4+AIAdSYUhbWt4uX
	 4rDTHXmqVqG9+w5olzQ1yC5P6jCzhUnV73RcUCOYeUE7FhoCwa/K7wnnG8RZ4m0EUiAph
	 YBtPeGtwT0RGuZq7ES50bAF0ukltW7Rvz+hiSGxqVWe6svMSExahG4eVIrStBaNlx6350
	 GhH8xwSyajTtjcYUh0CiduUrWorrItQtN1DVzMzaO0tB6s+w/K7YNUygeN/+vI3K7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekphXHXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40948606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekphXHXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733E61F01564;
	Tue, 15 Dec 2026 18:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359504;
	bh=VSLw1LHrt8p/mtOjHKSAKwJToPo5oH693VnYMK0H6bI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ekphXHXmhMW3uqJGP4E0kRFHx6m94cqzQG48PReesXhqGinXg3nB+UJxvGH6QL65H
	 VpMI8O4rSMxwEDqkpEtNgbxoP/myg2KbWc9XOjWXtxga29JL831d9xNrMFiCM7LFuM
	 AaCT9k4fbe9lPQjIqaYamniGnGwouFQ2ciMgXMcB0553ugR0cqFJkoRUOu1mhpdcpM
	 NahuldJ0Frz7HPfRq9H/hGMueCaK+QTKhJ+DAWwDxmOvsopjEVxWSkV19xr50KLy0L
	 cST8ExIFiqcJ5UVrzPOx86JrpdPCjpctoTn5Zcm4mxh8titeDqYEBPdB14ZCeVqCD6
	 bmTHwhBzwutTQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] can: gs_usb: gs_can_start_xmit(), gs_can_open(): clean up printouts in error path
Date: Tue, 15 Dec 2026 13:31:42 -0500
Message-ID: <20261215183134.1353224-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-wound-bauble-bf85@gregkh>
References: <2026121510-wound-bauble-bf85@gregkh>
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

From: Marc Kleine-Budde <mkl@pengutronix.de>

[ Upstream commit 1494ffe4cbe0f97af9c57a4cc37131c8efbe79fc ]

Remove unnecessary "out of memory" message from the error path of
gs_can_start_xmit() and gs_can_open().

Convert the printout in case of a failing usb_submit_urb() in
gs_can_open() from numbers to human readable error codes.

Link: https://lore.kernel.org/all/20230718-gs_usb-cleanups-v1-8-c3b9154ec605@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Stable-dep-of: 4dfaa1160683 ("can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/can/usb/gs_usb.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 1f021366afab5..936eb00dc3a88 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -823,10 +823,8 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 		goto nomem_urb;
 
 	hf = kmalloc(dev->hf_size_tx, GFP_ATOMIC);
-	if (!hf) {
-		netdev_err(netdev, "No memory left for USB buffer\n");
+	if (!hf)
 		goto nomem_hf;
-	}
 
 	idx = txc->echo_id;
 
@@ -961,8 +959,6 @@ static int gs_can_open(struct net_device *netdev)
 			buf = kmalloc(dev->parent->hf_size_rx,
 				      GFP_KERNEL);
 			if (!buf) {
-				netdev_err(netdev,
-					   "No memory left for USB buffer\n");
 				rc = -ENOMEM;
 				goto out_usb_free_urb;
 			}
@@ -984,7 +980,8 @@ static int gs_can_open(struct net_device *netdev)
 					netif_device_detach(dev->netdev);
 
 				netdev_err(netdev,
-					   "usb_submit failed (err=%d)\n", rc);
+					   "usb_submit_urb() failed, error %pe\n",
+					   ERR_PTR(rc));
 
 				goto out_usb_unanchor_urb;
 			}
-- 
2.53.0

