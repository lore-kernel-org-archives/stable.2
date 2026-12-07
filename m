Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677828;
	b=aer0utk/TAGQL5rJeXPgtLctLtdsOAsugNDcSXBv3Am2vsDhz6EPryh6V79+SPxQd7rS
	 tZN9fu2ydIw+k6rBR4/pXJa6R3IZiTDVZfMz+sbh5Np8ib3kN8/MnkkCJ3+PGbFZQ0xNO
	 d1ocGYyzMrAvkVWUUvDVGOjtko4Y7tqydD4thcOLdGpcjE0UtiSg2cGbPkeIpOp+p5dKn
	 BkOo2TYfq8L/9tPI+oBgfaHUkfOcVqE7v8z3RuDPdYB0u5eXGl5naetbraV5J9LV8Y1Vy
	 msLCAY7aK9Otivd2Az2d7uKNsHPVYYcmMqE3A7rkibgletbDmtHBKEv+4RQQ6SQOelw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677828;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nzvcVEAqpu4qX+8zXlPprQUAAgnahrM4fFSq+YJgs9Y=;
	b=d+G4s5b7OJoBcJshSC6xx/JC+C9S5/pztU4fKt/PNqoK52fZJYbuNwQ72E5APj6GWQVS
	 cjTTfsgVkfr1lyTt97f3RNEeSIZBGfuffCdSDbeePQm4YP0hcn+YURdwfJL6IUhnQISlS
	 XhCp2hBmGJA5YuyRcouQu4Ma3XC5S4XXgau/UEZ/+/SfW0+B+/exm5TIrGV61ti57vyBk
	 pGXzKUr7fT6TGX/DXgSlOn3BGhBdlGTabKstyUxQ/1zUr3zAvEvKc/9OTOoSiO9XTqrll
	 Eizyvi8rdwNjFo5KxVIFnTEjyPFVV5IBabjlyu9MtDGbIoQgCElWoje0kHmtfMsD9sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5Ts7U0c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98272606A31C;
	Mon,  7 Dec 2026 21:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5Ts7U0c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796677828;
	b=h4h19qaJ83MQTddotTYcUMXn3gaG98WqRavys+jbGa0TlFM6ol/lnbCZNBN+cFr4uVsR
	 KjuUUXVA47Abu0L9tX+5h8eslxkLgUXQ+UXIY0DKKhB6ValICggHYRJg18VnW/H14B+++
	 yufRysMaA/HE5Jf5Ka43NZJnQnfcJ5aB5UaXTIDRKXgg4rfUqCEOXves5QjXVDbTkrcVB
	 oFFIp0JHHia3H2UZdb7bPUcg8tjOsFyFl+crjhYpy4Ji8rJgokUM2bboGljXrn8YLl+XE
	 QVb5RMFfhu3/zxcu7wMlT1nLkSYKuHYPirmCXhTsdBnKUK2gkQtm5owlCc2Yay8C4Bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nzvcVEAqpu4qX+8zXlPprQUAAgnahrM4fFSq+YJgs9Y=;
	b=IK/T1tfUrIblz+1X0kXhWhkbPmzaYDqDfkKEb4WLEX3bHPGGJ6wAAXSeCvtGYcNHG6Q3
	 A+rEGYYNvO08dAxSt0iUtoZGExrRSD2hFuGVOZ2ZAokvxDMnK9OR7y4N93n7wHSrtDVuu
	 MKr/QSRqz/iEiUEnaTb7vJ2nzgivdiyY8NzeQYkT7848/Kc225iIz1bH7SNmSX2tq+j4K
	 KU0Cprgvos0yznRgJIUMPV5lvvjeEu3bkMA+7oo4dq/Eyqj0Wp4gvYOUQP18yEdxbOC7v
	 vS4SrBioGb3r3C7JSmOSJnAQq3/4TAOf4XWX10yUs56QYpO3V0iGSkqOL2CvCp8jXZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A82351F00936;
	Mon,  7 Dec 2026 21:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677828;
	bh=nzvcVEAqpu4qX+8zXlPprQUAAgnahrM4fFSq+YJgs9Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Q5Ts7U0ctjszaktZGGLCC48j1eqos0d/C5OaU0kEa4jEVo3Z9aZUftkX7zJ4FCAQ2
	 jSBN0pjql4nnJiI73SAA3ZyNL77C3x94BhkCGiI13bSl8varuDDLwgtBpKi9JL5Aoc
	 az8y3iv2pLDRhCTpNlNcuJPeYKqTkLDhZxtc5faCOF6qK2No7sLzBXuAHfo/37tD4x
	 XS0yZyDolGXFPEu7oirO3MMn1hykrUKGG62V6kq146zYZY+XFpiXOVFtMHwtv7VcFK
	 rdL/YhKXdsnB7DjaGy+i61frwiYqJbYOYmO/6nUnVBtV/NYFjWtbNFx3mp5obLqd6K
	 z1dEHo8gDoJlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DC4350EF6;
	Mon,  7 Dec 2026 21:10:27 +0000 (UTC)
From: Malcolm Macdonald via B4 Relay <devnull+malcmacd.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 08:10:24 +1100
Subject: [PATCH] usb: gadget: u_ether: Clear stale is_suspend flag on
 connect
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
Message-Id: <20261208-u_ether-stale-suspend-v1-1-b761db6bfda5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJtIDGqxhjCvzAGFNJpzUmh
 LtbYfkt3ltJEQRK12KlgI+ovH1GdSqon52fwDJkkylNW5nywumBOCOwRvcCa9IFfmAL1M62jcV
 4ptwuAaN89+/tflhT90Qf/zPath8Szvm+eQAAAA==
X-Change-ID: 20261208-u_ether-stale-suspend-3ee4a3653ef7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, Elson Roy Serrao <quic_eserrao@quicinc.com>, 
 stable@vger.kernel.org, Malcolm Macdonald <malcmacd@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796677826; l=3675;
 i=malcmacd@gmail.com; s=b4-relay; h=from:subject:message-id;
 bh=2Scqv89xOLVbxaTNEUgtVFAdl4/iVEeYTMNsK3LZLDA=;
 b=Oi8TK9MNzA4/AYOPmLK1KdPbkB9WiMtHQ29qK5L73Mlz2EDqMXCtgRpluK+5V3qJgYlNPdKJm
 88sMoXuowmeA7RyOO3zN/qVJgIQj1Lr7mOyNkeiqNTGcxeWDCpBnJ+H
X-Developer-Key: i=malcmacd@gmail.com; a=ed25519;
 pk=lNfzs8hyfkJEtisQEVZrLloLvayK2UW73syodewlHPE=
X-Endpoint-Received: by B4 Relay for malcmacd@gmail.com/b4-relay with
 auth_id=1785
X-Original-From: Malcolm Macdonald <malcmacd@gmail.com>
Reply-To: malcmacd@gmail.com
Content-Transfer-Encoding: 7bit

From: Malcolm Macdonald <malcmacd@gmail.com>

gether_suspend() sets link->is_suspend on every bus suspend, also while
the link is down, and only gether_resume() and gether_disconnect() clear
it. f_ecm calls gether_disconnect() from ecm_disable() only when the
data endpoints are enabled, that is, only when the host had selected
alternate setting 1 of the data interface.

So if the bus suspends while the data interface is at alt 0, and the
host then resets the device instead of resuming it, the flag survives
the reset. When the host enumerates the device again and selects alt 1,
gether_connect() starts the link with is_suspend still set.
eth_start_xmit() then stops the queue and returns NETDEV_TX_BUSY for
the first packet, and the wakeup it requests cannot help because the
bus is not suspended: the gadget sends no network traffic until the
host happens to suspend and resume the bus.

This is the normal sequence when the host computer boots with the
gadget attached: the firmware enumerates the device without using the
network, the bus goes idle during the hand-over, and the OS resets the
device. It can also be reproduced on a running Linux host by unbinding
cdc_ether (which selects alt 0), letting the device runtime-suspend and
toggling the port's "disable" attribute.

The host selects the alternate setting with a control request, so the
bus is active whenever gether_connect() runs. Clear the flag there.

Tested on an out-of-tree board (Apple A5, dwc2 at high speed, ECM + ACM
composite gadget) running 6.12, whose u_ether code is the same in this
area: with the reproduction above, the network stayed dead (0 of 10
pings answered) until a bus suspend and resume; with this patch it
answered at once (10 of 10).

Also tested on a Raspberry Pi Zero 2 W (dwc2, ECM + ACM configfs gadget)
with the Raspberry Pi OS 6.18.60 kernel and the same reproduction: the
network stayed dead 4 out of 4 times without this patch (the kernel's own
module and a rebuild of the same source), and answered 3 out of 3 times
with it.

This change was developed with an AI coding assistant (Anthropic's
Claude, run through Hermes Agent): it traced the bug, wrote the fix and
this changelog, and ran the tests described above on the hardware.

Fixes: 0a1af6dfa077 ("usb: gadget: f_ecm: Add suspend/resume and remote wakeup support")
Cc: stable@vger.kernel.org
Signed-off-by: Malcolm Macdonald <malcmacd@gmail.com>
---
Not done: runtime tests were on 6.12 (Apple A5, out of tree) and
6.18.60 (Raspberry Pi OS on a Pi Zero 2 W), not on usb-next. On usb-next
(d6ed2c3c5bb6) the change was only compile-tested: x86_64, W=1, no new
warnings. USB 3 function suspend (func_suspended) is not tested: both
boards are high speed only.
---
 drivers/usb/gadget/function/u_ether.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/gadget/function/u_ether.c b/drivers/usb/gadget/function/u_ether.c
index 1e93cbdfa..648a202ab 100644
--- a/drivers/usb/gadget/function/u_ether.c
+++ b/drivers/usb/gadget/function/u_ether.c
@@ -1179,6 +1179,12 @@ struct net_device *gether_connect(struct gether *link)
 
 		spin_lock(&dev->lock);
 		dev->port_usb = link;
+		/*
+		 * The host has just selected this link, so the bus is active:
+		 * drop an is_suspend left by a bus suspend that came while the
+		 * link was down and was followed by a reset, not a resume.
+		 */
+		link->is_suspend = false;
 		if (netif_running(dev->net)) {
 			if (link->open)
 				link->open(link);

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261208-u_ether-stale-suspend-3ee4a3653ef7

Best regards,
--  
Malcolm Macdonald <malcmacd@gmail.com>


