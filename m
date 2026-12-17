Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516371;
	b=XKrfpgLtE5eIO1nf/IFMBj5QGd1grzBUpULnKrngY5U8ZIKe8UBWnMWmuHqy18YBmTJh
	 6B6pevoKFsgKBzUrgZz1nwlLn0YZt2LwKH7mChqZ5n1RroJP7eA9k0elFoBZ/Pgz7BnXN
	 s0cdWy3Nj6166qf0lYg3jFRfnpWlHjhngQ6YyhEXVpUS1gdXQRoGvrSrfh9+c4B5l/YVf
	 iDGAp4dhJgq0QmJydz/oLyCHOaIVEVitm1Wc8jdfGYr3Su/i7UcEKQ6kz57JXB7KpmnsY
	 jpZyDtLr1FGvDvD6Q3USowRQl//sQm5foLmxLRxJOA/g1cBtOpaYzdzbPjjggFkD38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iZNJ4vpWz11TRhnx3maTPdR71Yg2jWkkNy6V5TnbikE=;
	b=MbBcHYS9dUFvO9Rh+LtPJY/TF7C5ySa8/408nLpo3gCPzY4EEDNdHgFlgBN6A8ws+uEE
	 E2rTLiE+B7SIXYNNKRACir+8gtxffEWiExrY9b0Fg+VUwm3AcSypSxJeUwAAO62eV7qFv
	 ZCvvMAmctKoq/4LZR6rQR0oOhpM6yJTj8nuDgSMJPL8h8D8h70gEpXKvW3ptCn9xJV78T
	 Zx/YZyLIGhGlqQkYCbJwnpkJMiD9ukYsPPiCjN3VYbdo/82uqxdTcdEn0K+C4T6cgnxIT
	 nX8mleDbpccPsL5zefEh204d43FMn1+sSmBFe21JWA9QITSyAVeCpJBiT17osIo8/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fk6PAoJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B92E606A31D;
	Thu, 17 Dec 2026 14:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fk6PAoJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57EBF1F01565;
	Thu, 17 Dec 2026 14:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516371;
	bh=iZNJ4vpWz11TRhnx3maTPdR71Yg2jWkkNy6V5TnbikE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fk6PAoJkW8btvJ+lnFl8st0S7aL592wpStl+74cVbacWJ9Ph6fHyS/XxRW30vO41k
	 xKYZ9G0SqhCwPJbfgxi4T/vjlb4Br4km0Y7iBBJCvlSfiFUfVgEVOvPfTePYicg7Ab
	 MSc0GCG5MCskGSl7LzIEhPTfiA07lbHvp8+eDOsO1z7syFzBwY0bd6mtmijwwSteKK
	 i+vs2rnBDDOlTFxf7NPpFBN9TMfheFo50neLE4iwYVw2YN5yBHPIBIrSuvcygCeNmh
	 d3OEX8wPMj0za+3rh5XWRbe2R0wedHx4eIYRWJHhLSCv83k7rQBQ2Tdrk1udVNgITj
	 DuUZA0SMzF7uQ==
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
Subject: [PATCH v3 10/10] can: ems_usb: Call close_candev() before ems_usb_write_mode() on close
Date: Thu, 17 Dec 2026 14:03:34 +0000
Message-ID: <20261217140440.2825660-11-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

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
2.98.0.rc1.278.g4ba0cf19fe-goog

