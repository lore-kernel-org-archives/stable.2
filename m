Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516068;
	b=bbLpqwOj5hWH9JmYxtN58lHOC7Z1Zs5iuL8wCdOM/8JBiEgqzT/hDufuQBsZ2ycUVAUh
	 OyM6KNycJrR4DlGO6WyecHgUHthfo9BXgquiGvUJMy7wiRywRFT+DKHs6Z/hmNHs28QmO
	 +YpFhMk9eASFccXETaxQj9LkZFwJK/ZR+gvVpKxv9OMlyRLPxCEBNmCZUYNqKCBbojsvX
	 a0X0/JWQgZNoRCVwaMAJOQRX+bKLopw0UHBqGDd8C2UFIbbLD5NJGu44f1MPCAFRKRFqE
	 yLu0fUYDi7SB6SK8WawAgq+Urpnbq2nFrsz2xN+LqH88Tx4UriPYbUM9EUofANb5EYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516068;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XoRTNc/yuhUYHBS8ChfGaP6mQMwv/cZP9kFONP9IHKk=;
	b=ND1FnauGXTOOgME1/QVY3cv6QENfz8cBmDBdEDdXpbUcp3MkIpWWw1hQ5O3SxNr96CSi
	 QXOiBIUEdAi2roblfgvQDYSpt8M0JRAwnFhldWDQOX3xAueIoNZm9QZtkMA5Y62XoVwpI
	 Q0y98r9mQlsimnARbJ+IGh61Qcnfte3radWzqPLUNUmysTfzK0glcHHy1wzHqogGOYciU
	 jMFyEwTXaew3r9WOuM7D94qY2vVTuz74YQ7Dn00F8GM9gkg0n8AGsmESN5HunDTczkrXb
	 csHsVnd9l2dyBCv2WE3k9ETgQnpeRr8YDm/QfNQpIqGP6pW9o6vGwNTcQ/516s9GMZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvVq2Gr6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C294606A33B;
	Thu, 17 Dec 2026 14:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvVq2Gr6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516068;
	b=ueuHghn/JyUWvy+93x7a1UAt43ktXlhaZafjq1LCt8NwgzwQV3NH2hukUwuHRc6nYHD4
	 pkPcEytFgYzXAnYw55NJGvBywUFfLJTe7ae0yz7RA8yQzYH0NLnL+AIwIa4SMjoOqgj/8
	 mB1jumLv21nABQE1SV5agZVz3MchEwbADvCj9g6+8zVHcDP0uji0TxQTtgpkFFt1JisGG
	 LOEPu0nrixlhpMJ2h/jN3hFinAwTc6Q/dv6ZnK7T2rnOvuLU/LFmq9wT1zQsEKrilU+XZ
	 n0ALeiWjnoJfU4+6o8w1qruAxOhvnaMtVGSgiPNDy2Die6xD+ayXmRDwKYst422NRQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XoRTNc/yuhUYHBS8ChfGaP6mQMwv/cZP9kFONP9IHKk=;
	b=m36vjkhytW7DaUX6eRX+6lB9DTEx2timuJRZPTRTd0HrT+9NBIzg/xKmo6D9twpoQqGP
	 E9M4145v41LP6IuR57/tAYQkV72qqO9k5EdeKrW+O2TML96uVQTspxvA5mByz/5qQljT2
	 lMwNtDq1qkEtTzN2PTZiQn6GZ4P9Iy4NVfhSFnov0gNSdr+cnir5vXidhubciDsxFsOFo
	 RscS4Ob0tJjZtTajiFNvA+ADIE/bjPZ+u/Rl2merGxdu4/DSvg9SsHauxjqBptWArpIXR
	 fcHOf7PTuy9chQLcqIMPFmkB3iH0TEtTyZ0w3FngO4SMhm2QTLl1GzW9IvOXSE+SFWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 555791F01567;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516068;
	bh=XoRTNc/yuhUYHBS8ChfGaP6mQMwv/cZP9kFONP9IHKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CvVq2Gr6al8c+Y/kFBu/jFvk3T4EX2F/ub8TRSucZpgjJ9SI6bF8iNsmGd/jtemTp
	 hS6pd2igS4PzSQXTnOKKlFAvdhf6y8yWGNLIi7qSgdO7v+jjqqAMQSKOMo19MxOOhN
	 B6K/ItkREFj9oSktKXQ4qPiAPlF2PQCOlegLjM4RSpXXKkr+jMSUX6QxC3ghIVqATJ
	 L/IuXp9qLNtTd88T6Uwaw9UwuNfu6Uzri5RO9lD/QE9ooqikicB+rytN8wZ/1wVwCh
	 DlKWTfI8mQFDJG/6sp59b4cA3sePQHhLj0kBPgCXzlKM88BQJzKxBZBqz2mFPShLJU
	 EMnhdvRYpF5Hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C6F954D22;
	Thu, 17 Dec 2026 14:01:04 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:53 +0100
Subject: [PATCH v12 07/15] can: peak_usb: reject records for unset channels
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
Message-Id: <20261217-canfd_check_channel_idx-v12-7-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=4779;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=gI9E/kqu9Hya5kxCeKNM7Jk9xZiuJ22raEZ9VV51enY=;
 b=G/FAnPhAPV/3COXijFZdWC+D5u+T4v42tzvo0ZPdTVJijkLJrtRTCwJAIfwAo3XYDnsGkEfis
 W0CPhRrpmRRCMLdHP++SWyRdENhnV7gZnep4EevCOC0QziT5/SbvzGH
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
This patch applies on its own, without the rest of the series.
Backported alone, it leaves one narrow window: clearing the slot does
not wait for a decoder that has already read it. unregister_candev(),
called right after dev_free(), waits for it with synchronize_net() when
the host controller gives back URBs in interrupt or softirq context, as
hardware controllers do, but not with vhci_hcd (USB/IP), which gives
them back from a kernel thread. "harden channel handling in PCAN-USB
FD", later in this series, closes it by stopping the RX URBs of all the
channels before dev_free().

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
Link: https://lore.kernel.org/r/179748354507.3144.3195060162573549284@kernel.org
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


