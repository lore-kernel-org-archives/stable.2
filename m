Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036585;
	b=5X3AoX3ZOInPA28Hq1Wj1XIyR0tpp+AaSXyY2n72+zhSaqFG5l5KbVEXYsBuKvXT6g19
	 Z7nHDWRVKJsTs02QscvVL4trtBa0MREvhqgSVkI/vfaro0iyYQ2HcpRq1trPHjQZrUzGO
	 kyrDFWcPh9GNkwq03HTeLzIsTIGtqeeD6RBf3yDEmqe8uHUW8tSeEVb4gPCp/U1BGEoAG
	 lsS5D2iBGS738pDZh/vX40SZo2EGSiZfBxDDZ9HKujydk9nJKgU8HUK1CGrJ7W75rHcPK
	 fM9fp2N19+j+MQeaEHQTqVyS53pSobAekQZaZlRGY056uHyCv6CISjgj3w/C1G6KCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3FT/yml8ck0nlEIOp4r3aHjGQMiWyj2AjTdD6NJ9zV0=;
	b=Fgqz50XwCfnjPlUPiq3kMlJG4sTheVRJlKHrlqmc0qg0i/7O8R4KuiupHdKyI7epgbN1
	 w8oBQEKOT/NmItA2XK3m/r5IyiG6lmDcCHvb0WFOYjnrOPVjJLV8Wk/PUxLc1r86N4HX2
	 QveVEtKiaIGSRwPgPgo5G2rcLUZAKyYD7iu3H7+xtvFwv6o3HkuUeTT5lEelZBdxKzYbR
	 a/L/O69T0BtNuyCClPV9K/qSLfGqtBFWudvT+9IsTx7ZGPgj5Ox0+alSLusRmDCIrHf3C
	 IcQ0Ab6m8hpJp3blUDLWKXJIsGYKY7mob2C/mCZ+Jtrd7g1yFHozxJAP85Iuk7HR0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XErcFgU3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41CF606A31A;
	Wed, 23 Dec 2026 14:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XErcFgU3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16E8B1F000D9;
	Wed, 23 Dec 2026 14:36:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036584;
	bh=3FT/yml8ck0nlEIOp4r3aHjGQMiWyj2AjTdD6NJ9zV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XErcFgU3wK9XSCKVjCr2U4ncMA82PTATolKEUBIX9j03u40YZU2EW+IIcayKpblRP
	 6r52G9vJJ5kYl0/X3stI0/7YNCm4xMjnUE9prxoWAwooSC42jKExdol6hBWnFePvzT
	 b+c/cFKp266VzXO5MwG9zLFOuHrgTTGgeFWp2QgwpGbqY3TMl1LaOL4GE9eci4EjqV
	 LVT/kmNlJGhiXv1OxPURoHYvZmn/oqMjhL1SSGPcSNxidZPdyoOgtQSZbWoVnQDevz
	 xs5MMRrm0rYIgDXyroRAwUNkml42XlBkSW4fdRHc+uAZnDKJfo/rvuiu7SvdxblVHp
	 9zFAyYDKZvKkw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Sebastian Haas <haas@ems-wuensche.com>,
	Pavel Skripkin <paskripkin@gmail.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 09/10] can: ems_usb: Prevent double-free of RX DMA buffers in unlink_all_urbs()
Date: Wed, 23 Dec 2026 14:33:54 +0000
Message-ID: <20261223143500.2034586-10-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223143500.2034586-1-lee@kernel.org>
References: <20261223143500.2034586-1-lee@kernel.org>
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

unlink_all_urbs() frees every dev->rxbuf[i] via usb_free_coherent()
without clearing the pointer.  This causes a double-free whenever
ems_usb_disconnect() calls unlink_all_urbs() after ems_usb_close() has
already run (either because the interface was up during disconnect or
after any earlier up/down cycle), as well as when a subsequent
ems_usb_start() fails partway through allocating RX buffers and leaves
stale pointers in the remaining slots.

Check dev->rxbuf[i] before calling usb_free_coherent() and clear it to
NULL afterwards.

Fixes: 9969e3c5f40c ("can: ems_usb: fix memory leak")
Closes: https://sashiko.dev/#/bug/linux-35ae4a6a-479c-4f7d-973a-6522202db4b4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Clarify commit message to cover both disconnect-after-close and
   partial-restart double-free paths (no code change)
 - Rebase onto latest linux-next

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/usb/ems_usb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
index 2d31f0b86859..cd68d7e8e785 100644
--- a/drivers/net/can/usb/ems_usb.c
+++ b/drivers/net/can/usb/ems_usb.c
@@ -752,9 +752,13 @@ static void unlink_all_urbs(struct ems_usb *dev)
 
 	usb_kill_anchored_urbs(&dev->rx_submitted);
 
-	for (i = 0; i < MAX_RX_URBS; ++i)
-		usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
-				  dev->rxbuf[i], dev->rxbuf_dma[i]);
+	for (i = 0; i < MAX_RX_URBS; ++i) {
+		if (dev->rxbuf[i]) {
+			usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
+					  dev->rxbuf[i], dev->rxbuf_dma[i]);
+			dev->rxbuf[i] = NULL;
+		}
+	}
 
 	usb_kill_anchored_urbs(&dev->tx_submitted);
 	atomic_set(&dev->active_tx_urbs, 0);
-- 
2.98.0.rc2.307.g244b56dba8-goog

