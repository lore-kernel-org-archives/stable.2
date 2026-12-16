Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381982;
	b=SZWhLIQ20Ad5QkPczKR6fbO0AktbUSJxZTQMK8TWJs3kHw4PUk726AG2eZAbbnYy0Chb
	 aKoiX/7KxVNFEXpej3AIV92JCTeWlcVWC3B630C8LCG14aOCsjZ7bkgzu6KfAxls+iZr5
	 HaREE2G8cq8Udx2KHuWRfwtO3u+3r0lziS4CNs63vZglddCiT9rzY14bN/lzKFt0MLRGt
	 VVyjKCm+N9q29PBqTQhVkJgz8r8/bj3/Cc4Gg+L4hSENBCoaGX0PUBVaDOqIWbxwhXNnu
	 t4G4ldzlHcSsSyvvB/M6141yI4f+jCaJRyB7TPqvUuEPOvcS7oivJz5mNfYXQ9je1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Fja/2BIIpWXvRU8fITSrj2o6LOo1Jf3eEpJvpKRILB4=;
	b=boc42bjzE9UuwV/we7dKUelm5cr8zr7uQmaY1Mm6D2NLU8XUte15JvcsrvfPMS2axWgZ
	 Lluh9cmjlu07ZflwCkikM8pxPYt1kAm/C7wgmhiVv4f/+mkwHVkCwFV7K351q3/6EeJG4
	 QXxyyJ6L1gvCziMEUcjam0qNGMGaBYTCiYFWmd2tYzFetTc150cOlWAMi0H0iTV686xJ9
	 e3plfjyDLsQyP08ni6S7Ih6D6yp3+9Q7w1aOknFc8err59hHHspyxaNMGfMRQkkfhStKC
	 FdniqW6LF5HTEfMhMUm2eAvGJwGTr/xWoq8N4LsXk5Ur2d/3qS7xXMdWgAHa7wI27+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sg00kHp9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C517F606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sg00kHp9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89B01F01565;
	Wed, 16 Dec 2026 00:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381982;
	bh=Fja/2BIIpWXvRU8fITSrj2o6LOo1Jf3eEpJvpKRILB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sg00kHp9WHQzDQTjv4GgbdrV4eY4o3ib1f6i2WdQ+yozDLgudXvXC1YdKTB2iM8x4
	 p24KHqZf0sy/S4P+fE8a4Yk3HxUV4Q979JMJ/i4IHQ0siAMDncpk8XXDEhw4hCbNaj
	 gkJGt+n/1spMfbiv5IjOtOCmMdThIpyGpR50ua/Yt8KjnF3vSfeaSjY7AIZDITtgmr
	 2Wv6fAeVY6PzIC3GlpbSqgYHaNAYybfFBNzb8orTE7B5U2/P1sCgBYIx4Bck2E1xG1
	 9v0+odEZXioRNCtelxo48uaBcKOT2aiR6IBHaGEGYNeIyNY2mFi3UBRgGwWmVAgBI+
	 nzpoiW8NLa4fQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Niklas Neronin <niklas.neronin@linux.intel.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 4/8] usb: xhci: remove redundant function wrapper
Date: Tue, 15 Dec 2026 19:46:14 -0500
Message-ID: <20261216004342.1174380-4-sashal@kernel.org>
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

From: Niklas Neronin <niklas.neronin@linux.intel.com>

[ Upstream commit 77f60a6e8e83526fe8c17167349b87d6291fc1d2 ]

The function ring_doorbell_for_active_rings() rings the doorbell
for any rings with pending URBs. It has a trivial wrapper,
xhci_ring_doorbell_for_active_rings(), which takes the same
arguments and simply calls the former.

Since the wrapper adds no functionality, remove it and rename
ring_doorbell_for_active_rings() to xhci_ring_doorbell_for_active_rings().

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20260806142113.2436238-14-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3a8ea89f0189 ("xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci-ring.c | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 3ebc2c6300bec..de23dcaabc67a 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -572,9 +572,8 @@ void xhci_ring_ep_doorbell(struct xhci_hcd *xhci,
 }
 
 /* Ring the doorbell for any rings with pending URBs */
-static void ring_doorbell_for_active_rings(struct xhci_hcd *xhci,
-		unsigned int slot_id,
-		unsigned int ep_index)
+void xhci_ring_doorbell_for_active_rings(struct xhci_hcd *xhci, unsigned int slot_id,
+					 unsigned int ep_index)
 {
 	unsigned int stream_id;
 	struct xhci_virt_ep *ep;
@@ -597,13 +596,6 @@ static void ring_doorbell_for_active_rings(struct xhci_hcd *xhci,
 	}
 }
 
-void xhci_ring_doorbell_for_active_rings(struct xhci_hcd *xhci,
-		unsigned int slot_id,
-		unsigned int ep_index)
-{
-	ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
-}
-
 static struct xhci_virt_ep *xhci_get_virt_ep(struct xhci_hcd *xhci,
 					     unsigned int slot_id,
 					     unsigned int ep_index)
@@ -1330,7 +1322,7 @@ static void xhci_handle_cmd_stop_ep(struct xhci_hcd *xhci, int slot_id,
 
 	/* Otherwise ring the doorbell(s) to restart queued transfers */
 	xhci_giveback_invalidated_tds(ep);
-	ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+	xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 }
 
 static void xhci_kill_ring_urbs(struct xhci_hcd *xhci, struct xhci_ring *ring)
@@ -1573,13 +1565,13 @@ static void xhci_handle_cmd_set_deq(struct xhci_hcd *xhci, int slot_id,
 			 __func__);
 		xhci_invalidate_cancelled_tds(ep);
 		/* Try to restart the endpoint if all is done */
-		ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+		xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 		/* Start giving back any TDs invalidated above */
 		xhci_giveback_invalidated_tds(ep);
 	} else {
 		/* Restart any rings with pending URBs */
 		xhci_dbg(ep->xhci, "%s: All TDs cleared, ring doorbell\n", __func__);
-		ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+		xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 	}
 }
 
@@ -1614,7 +1606,7 @@ static void xhci_handle_cmd_reset_ep(struct xhci_hcd *xhci, int slot_id,
 
 	/* if this was a soft reset, then restart */
 	if ((le32_to_cpu(trb->generic.field[3])) & TRB_TSP)
-		ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+		xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 }
 
 static void xhci_handle_cmd_enable_slot(int slot_id, struct xhci_command *command,
-- 
2.53.0

