Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182642;
	b=MK628R5XGhduZ0sRO6yFUyEq4EpImN6CQw0HUC27RomtzJkqYXklArSVb2aXhRCzybbx
	 si2HiHZ9T98lpyMRFv2Uui79QucD8DUz5HpApKXr9TpiQ4kVtYwDnTwgquicvAsXTO8/X
	 9aYrJSzsfF8cLaNDO+uR5ZsBTZslW7pGh6xnho1/FYtRBq2FitRb9IgcvcNokVUTaLtSd
	 2cF2cPI+tfSc9IrrDxP9wb88f2Cg2H/P2yk4uI5StuXVJkR0bAEKCohZjLvSD9oUoTGF+
	 qy2UUxBEpLDb0cxtXr0qqyojMEN3IAAYXZuzcHbjjeeQbvEpKfsMqFgXkr9f1vc3vzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7lQvrg7cc+twloJj43vsk54jqVNAMi52CL+ELGi5dEk=;
	b=AOfm0Sk6ytoNpzz5osrE7XUA2QGdKEDJTV9UI2EUbPncDYkkcocSraGHLjsYRitmZZR5
	 5edYEVd/ki6clq4c9U/kb7lZ32lDT+m8BDDIpNG9bg8uiM/NBXks/bUMFz74zTujQvcy/
	 uSErhx3Rwz7Jc7QSYq4vvc8fFnqTHdNNBQB7mDZpEqW4susI2XuKr4LQT69oKyGjbV9gK
	 wA3eMIP3i6b+cGI1TCLginMAei+VanuA+obPsPSrPGCHjdfLMfGs724XE16oS4OH1sBEa
	 ev6iSgE4RPXhnqVXsaDI/BFnql4Li+1L8URLAGZLQ/RzZFfl5pmNNY/9+Y/f+lJitTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxduZrdK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACE7606A327;
	Sun, 13 Dec 2026 17:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxduZrdK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21C71F01565;
	Sun, 13 Dec 2026 17:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182642;
	bh=7lQvrg7cc+twloJj43vsk54jqVNAMi52CL+ELGi5dEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CxduZrdKWGKFULiu9xBFO9U5wKULVZUVg6dooL6lXz3xFj0sr1MHC7m3GRrS9jKcj
	 /5iYSf94NfEB9sdu673Y/Q5f3rul6Vg5dzONcN0lgL/jMcFhWeSO8/mFDBxu2JZYPi
	 B3O6Kqg3HgRSVx7GXWJJRGIj+bw6vJUh65Bg0669pMKwmUlvVqSH8QuAkZpkQRO/Ar
	 b8AT4xjZf8ShZ8pyMf7oIMtmUN+rf8UPq4GWvyF3DTprSawaowFMzFgDo2QgIPWchq
	 s6DidUFRJEw1FgE1sBnnhy6aRSgBXQBbdtOg1mqIpJhx0mSnxToP4Lh620qRTvlcQW
	 tlOmWHhRTBnJA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Sebastian Haas <haas@ems-wuensche.com>,
	"David S. Miller" <davem@davemloft.net>,
	Wolfgang Grandegger <wg@grandegger.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 10/10] can: ems_usb: Call close_candev() before ems_usb_write_mode() on close
Date: Sun, 13 Dec 2026 17:21:27 +0000
Message-ID: <20261213172231.3533738-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213172231.3533738-1-lee@kernel.org>
References: <20261213172231.3533738-1-lee@kernel.org>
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

ems_usb_close() calls ems_usb_write_mode() before close_candev() cancels
the CAN restart work.  A concurrent bus-off restart can invoke
ems_usb_set_mode() -> ems_usb_write_mode() at the same time, racing on
dev->tx_msg_buffer while a synchronous bulk URB is in flight and
re-waking the netdev TX queue.

Move close_candev() before netif_stop_queue() and ems_usb_write_mode()
so restart work is cancelled synchronously first.

Fixes: 702171adeed3 ("ems_usb: Added support for EMS CPC-USB/ARM7 CAN/USB interface")
Closes: https://sashiko.dev/#/bug/linux-4a4b564c-5831-4ca4-ab7b-5bebfad960f4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/usb/ems_usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
index fedec4efd645..ad09f75b9c89 100644
--- a/drivers/net/can/usb/ems_usb.c
+++ b/drivers/net/can/usb/ems_usb.c
@@ -928,14 +928,14 @@ static int ems_usb_close(struct net_device *netdev)
 	/* Stop polling */
 	unlink_all_urbs(dev);
 
+	close_candev(netdev);
+
 	netif_stop_queue(netdev);
 
 	/* Set CAN controller to reset mode */
 	if (ems_usb_write_mode(dev, SJA1000_MOD_RM))
 		netdev_warn(netdev, "couldn't stop device");
 
-	close_candev(netdev);
-
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

