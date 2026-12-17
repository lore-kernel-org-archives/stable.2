Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516363;
	b=Q0+vIuWtmqigC+VZnSw4GlvsIr2j4ifob+lxUtZyNX8d1AK2fuib1USQmcjSjkCvu/13
	 srJI2h0B+PstquCHAmQKw7DuqmaXMq7pAHylVVTKlU1QPFqOOAKgu4pUuNUzb4lUL+IGv
	 daqKaL1cQZAb0tEtIZXtJCxY59EDQiK9ZgM5HsL/5XEMxNv7dHky4NLG9j0jvUCYnxeq7
	 hJ1guIDHbq/S4wGFydAb9u+nzvT33+MFIKWAZavquoXzHpZFkjBDtRs9HTSVU8ZAxQ6O2
	 g+MN3oNuEXOJXbxzFw1bxmk4BGH4aCWyLLusAU+LZ6YCzj/TcIhJr0gGX3IsPGd/aTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5zbgPBOykwUNVmxT+wgkmADaQLoSYDpKcRm6bmLWoyQ=;
	b=dToEfGDiGlbDQyjVwkQuZUjRfBax2WXSp5ZF2kzaH1C8+wmJnRu5RCDQ2R8O5v/gFYID
	 kzJgS3GIM3FNUBYAcZCExr5bPuMv9mjdwK/ozyuaXHaw/1FQdYM/Qkjj5ugKpsDIm6qC3
	 Ms8RbhHtQQA30qx0Ms7FHY1xZOsnGLblKlWs01IjSKkIcLVOfSs8AEQBxWF7/2ZeXMFc4
	 0TpAyKfJk7O6h2ls+Xs1fxJHZISZ8o3Il6IWhyX6cj/Dhc4VcaIVno3k9Ku+lxZ1ebXwW
	 IspFcEiTJyQjW24aXFF0MmAPiiIWAPrMbsxnBgcWL/6uqQIwS08ARyS21E0FBnyhR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjQznBg2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6999606A31D;
	Thu, 17 Dec 2026 14:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjQznBg2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED601F00936;
	Thu, 17 Dec 2026 14:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516363;
	bh=5zbgPBOykwUNVmxT+wgkmADaQLoSYDpKcRm6bmLWoyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjQznBg2LpnixqdAOJdu3IzVhIO/yEFEQnCwsk9RbRneqO7lbSWSqprfFBWhjX/37
	 F56c1bhHn5vwdzNyv8gJKnNgGICDGIcPAY3X067GNzWlMNkVOEVEsrc9jXCbDS6UdU
	 DbeTEhKGDseC/5Qq3aOocj7LRZy42rKVk+6nqHBg7k/lYI5dqeVGoQpMsjKD+0XHpv
	 v6eEylN6z6mtWvlmnOTzLz/6M3zFFnM7dB7GQYnzbm7dRIeunjMk6S69BtXzhi/Rjk
	 C+m6SAyzkggTszNaTqG2AX5p+JWIQHp0/hZK2bUC5H5A+1pns8qxCV9iLnQly9T8Fa
	 ubQ3pXvJ0q/9g==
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
Subject: [PATCH v3 09/10] can: ems_usb: Prevent double-free of RX DMA buffers in unlink_all_urbs()
Date: Thu, 17 Dec 2026 14:03:33 +0000
Message-ID: <20261217140440.2825660-10-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217140440.2825660-1-lee@kernel.org>
References: <20261217140440.2825660-1-lee@kernel.org>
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

ems_usb_disconnect() calls unregister_netdev(), which invokes
ems_usb_close() and unlink_all_urbs(), and then calls
unlink_all_urbs() a second time.  Because unlink_all_urbs() does not
clear dev->rxbuf[i] after calling usb_free_coherent(), each RX buffer
is freed twice.

Check dev->rxbuf[i] before calling usb_free_coherent() and set it to
NULL afterwards.

Fixes: 9969e3c5f40c ("can: ems_usb: fix memory leak")
Closes: https://sashiko.dev/#/bug/linux-35ae4a6a-479c-4f7d-973a-6522202db4b4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/usb/ems_usb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
index 24cf8f651f8f..fedec4efd645 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

