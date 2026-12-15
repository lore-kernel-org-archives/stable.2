Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347906;
	b=sf/zBAdLroIWMHrF0Uq5ApUQQE89wMbWrV761FskKCF8RgS9isWBPdXorEd8G+QtFa7X
	 fFE7G5XxCesB3tqZT69Mp4g5uy+v67s4eJ/wzy2L7VRckYpRGDSUCo3v6rewDxrNISafk
	 zY5DH2r4vg8tgajGFcSPzq3d2fzmOaC6AkYnLYpcnzveeOISfqpLxv+0NLay3NNsqH8K3
	 I1JTn58QsNwmioj71nWw3VBLXkzcxLA1nJ/M9TJgov4MCYckHmZheGlUQaNqZMlnVY+oi
	 q8VW+j1oe0eYd7PtIkqxrcsILlaMIWG/SvhmWXh0DMcQISA13j7wXfykc8u1faJw8hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347906;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qEn5bAi+TFGvhSloZLSmIlIqrDZNRRDQCZvggpsmT7A=;
	b=GIMO3fecelffzv6mTx9S49Y2QhrhLvnirYYk1fONi9NY0dOhg5d31DE9OpGOfWnyG6J9
	 XiZ97PEPFfA680CmKgz1N1jLig3mVu+a3z3CGxkUzg+V+Vz9vVZwHwmG4SixCgJVudpFQ
	 dvLR9jX+eR9LUK7i3lRXBRvncTvoUPMWeKmbxxWh3zgeqlD2nUAwgme5BWf9AJCJwAdRn
	 2x5lrLxyx5oZWwXtwno6Jow+jzM0LyvoHwRuoo/5n8vPQHjlEPZGisA6Ld04hJrHxfxVS
	 vfQlM3aFcYil1Izx5d124e+lSNBzMBNxUbbFbl6TMeZHM4gFdz9p42VSsMmZvkMjaDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guGlKpEn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A41606A332;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guGlKpEn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347906;
	b=gkb+0y4wTBwzKkd+o9up8tzay7Jm24hoijIYJFn/zBJYL6VSq3yjbvruEy6zZjnlOlKw
	 JiJjoKPSTSPof8Lyqd2LaJZlE2+/8bq7U6wcusISQqd6dQZf/uzLLjvZTOPMyhB/GcbkG
	 ke+hE2xLdwhJ9R9oYhvD+qPZzbYEOXFzmxh2+P7kB1EJsOfcIkHmUQkehAH3r4pLR5qSJ
	 OTEmGH2kSnXEmx57EHoo6zkxZiE1vkJ0nBtek7Agu3c7xvj24Jw74BzPbB0H9NioTIC9I
	 M8cfnGEvQYQbBq5mlCjLJFAmUmlucHiZ6UdH01weejRfmkj8jtHl7uImnNqzKTyIhGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qEn5bAi+TFGvhSloZLSmIlIqrDZNRRDQCZvggpsmT7A=;
	b=x7it48zAQSCfrr4ZkhyKPJz/o0Egt1fN0/bmAFJbGep/mEJ+iLkN9pVmdjdjSjD6YXwd
	 /C0w6KspaDe2yrdPIOTqpAkLvigyhaLjLOWkfocfACjT3Yk+pbRnPxfAjYQ2MwgwGtda1
	 FacivS2U9zyjawpBFdxWzZettoyBcAjBDVhymsH2hFa519wICtqYcPWfOucu6Pd1lN9FM
	 C72YFCj8EScUjoWO2UsVQms5w5ihYbaCVg7GvhUC5PK+CSqEFHUJSL5EorB+xpQ94F8C3
	 FqkWZmbQy6h2OyYCbLSzw1L1sg1wFkC9vZIiYUQ2phP9NLTH0ywLMgRbtpyQhZGNaQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 57C7A1F01566;
	Tue, 15 Dec 2026 15:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347906;
	bh=qEn5bAi+TFGvhSloZLSmIlIqrDZNRRDQCZvggpsmT7A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=guGlKpEnofXI6SPXjoCcNa4wvULQu2TuGuCxiHyr3gBxv6DcGsxo3DCyu1qrxubRf
	 OanY/Dip+R3G2BIpxVTptcXxNFA5BwK1YIb3JrZoJM1Z1MewHcILOzKPCFOo8bV48q
	 K7gU8UGo98lezKNb9VAazxGDQ/E+IXywh3LMoP621kmKcUhqxd+Om1cKUl5zg5xE0K
	 4kwa3UXbCebiqcKHTYKVEtnqH52XYLOp3sWxrutjtunEM2M3RpU1pSnh7aijtabjrU
	 3pcal48La2c1Wj9UNF0k+UMwTaeEBOc6HYDfyr5TAkgn9w1P5VPXDJGuZqALPab8Gv
	 zW/QA3+u37Y9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85B9854211;
	Tue, 15 Dec 2026 15:18:24 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:08 +0100
Subject: [PATCH v11 07/15] can: peak_usb: reject records for unset channels
 in PCAN-USB Pro
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-canfd_check_channel_idx-v11-7-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=4195;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=TD7bwH33sxqd0XpPexoFiYhiptWeNfB19hLMvuTX6wU=;
 b=ad0c7RYEtWG7d5jMWc7ZpxjT4SrbI3j4toRGHRHD1OeAgYMKy76iL+8MnNUy53akQoqz1xz7E
 J/Q49Rxkvg9CohC7rLLfDnCGxApsKQO0OJ9jg5cTPheaWSnrxMkyApu
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

Records received from a PCAN-USB Pro device carry a CAN channel number
used to index the CAN device table usb_if->dev[]. The decoders only
check this number against the size of the table.

The slot of channel 1 stays NULL until that channel has been
initialized, while the RX URBs of channel 0, which share the same
bulk-in endpoint, may already be running. A record for channel 1
received in that window leads to a NULL pointer dereference in URB
completion context. Moreover, when probing channel 1 fails after its
slot has been filled, the slot keeps pointing to the freed channel.

Reject records for a channel whose slot is empty, and clear the slot
of a channel in pcan_usb_pro_free(). Slots are published with
smp_store_release() and read with READ_ONCE().

Both cases exist in every kernel since the PCAN-USB Pro support was
added: peak_usb_create_dev() registers the netdev of a channel before
calling dev_init(), so channel 0 can be opened, which submits its RX
URBs, while channel 1 is being initialized or after its probe has
failed. They need a device that sends a record for a channel that is not
set up (a misbehaving or malicious device), but then crash the kernel.
This patch does not depend on the rest of the series, so that it can be
backported alone.

"register the netdevs only once all channels are set up", later in this
series, closes the probe window itself: the netdevs are then registered
(and so can be opened) only after every channel has been set up, and
peak_usb_disconnect() poisons the RX URBs of all the channels before
dev_free() clears any slot. A record for an empty slot can then only
come from a misbehaving device, and dropping the rest of such a buffer
is what the decoders already do for any other invalid record. The
PCAN-USB FD decoders handle an empty slot the same way since "harden
channel handling in PCAN-USB FD".

Link: https://lore.kernel.org/r/179713761751.3133.331873182762176585@kernel.org
Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index e38aee7834ce..9e2f48683a9d 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -543,7 +543,12 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
 		return -EINVAL;
 
-	dev = usb_if->dev[ctrl_idx];
+	dev = READ_ONCE(usb_if->dev[ctrl_idx]);
+
+	/* reject records for a channel that is not (or no longer) set up */
+	if (!dev)
+		return -EINVAL;
+
 	netdev = dev->netdev;
 
 	skb = alloc_can_skb(netdev, &can_frame);
@@ -590,7 +595,12 @@ static int pcan_usb_pro_handle_error(struct pcan_usb_pro_interface *usb_if,
 	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
 		return -EINVAL;
 
-	dev = usb_if->dev[ctrl_idx];
+	dev = READ_ONCE(usb_if->dev[ctrl_idx]);
+
+	/* reject records for a channel that is not (or no longer) set up */
+	if (!dev)
+		return -EINVAL;
+
 	netdev = dev->netdev;
 
 	/* nothing should be sent while in BUS_OFF state */
@@ -933,7 +943,8 @@ static int pcan_usb_pro_init(struct peak_usb_device *dev)
 	}
 
 	pdev->usb_if = usb_if;
-	usb_if->dev[dev->ctrl_idx] = dev;
+	/* publish dev to the decoders */
+	smp_store_release(&usb_if->dev[dev->ctrl_idx], dev);
 
 	/* set LED in default state (end of init phase) */
 	pcan_usb_pro_set_led(dev, PCAN_USBPRO_LED_DEVICE, 1);
@@ -981,6 +992,9 @@ static void pcan_usb_pro_exit(struct peak_usb_device *dev)
  */
 static void pcan_usb_pro_free(struct peak_usb_device *dev)
 {
+	/* clear this channel's slot: dev is going to be freed */
+	WRITE_ONCE(pcan_usb_pro_dev_if(dev)->dev[dev->ctrl_idx], NULL);
+
 	/* last device: can free pcan_usb_pro_interface object now */
 	if (!dev->prev_siblings && !dev->next_siblings)
 		kfree(pcan_usb_pro_dev_if(dev));

-- 
2.53.0


