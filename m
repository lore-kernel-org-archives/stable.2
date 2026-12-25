Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798196631;
	b=xlTHxpqZhbQitFbMndzoqU1uZbvSud4QUgiSGiu9GW9s5ILu153VPbwEGoVEn7XyQEZf
	 Gh5Ai603EcWhEQGPvl7GdKMJ2ignvjHpkt6o0HppMUPP8QxXCBG1TPP++2FXTic4l8RHI
	 5X+gVXX8aiWifwmtzyOX2S1IfMKIuE3OOsTxnb0C8LeBhE2hYmSbANC3eayVJ1rk2YAGN
	 5LuNLddJCJtIxZZb0o71ShNbGNst8dCUAG+b7hxfgUuGgRTyY7nyyWhwda3lJ8a1sMMok
	 LD/b0IqAQ7qQDMAOjY91LaSMu1jay7sfdN/qPnWCuBKHhepdL5Wnn1jpgUaYCm02wRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196631;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4ydkoeuSkmRIcSx15ujc0ayNjRovIc/M97QWyUmvNmo=;
	b=ifdm77SdHBQxqf0bIOVm+OfvHly2MofOEtTVo8yUNg43aIvQdntaDbHj3Gumu2lCzWsJ
	 zj7TRC5eExFTHrDvx4Si96O4Kj3jpP2yCOVpgOdjoKq+9iyxEbMAJa/lfq59S4qlX8MIa
	 E+vY37qoc/FnUHs6qlJSM3b0Fhhd6LPTUzz1HavUhiMY5oYGZk+PpZ7w5b/53vzTlZMI2
	 kBZgMTL25+0ndS890vWyBrrl1gOPJnH1H0kJoxe2/1CdhFIWG4Bhb35mleiriSJZ6dXTD
	 aACCbcri/ijxf1hoktjseXSFN5FHdH4r9pnAj+vLnJHK/6bVm00uD2rQ0iXLDdX0i5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXU4UGoM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDE3606A31A;
	Fri, 25 Dec 2026 11:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXU4UGoM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798196630;
	b=LjVY7GA3AkNRoBypRV7jyI03yG12+xl19Mm57MuKDVRkiD172G2UGSLRqmhZHtRR/8Qa
	 a4ZulWIEqyt2gU0YFhxBZPxSR4yACSDKxHuCXta7tK0/wNmcjAFB83akDxMyG1s+WF8rd
	 XGFvDd3alwirhwSAvSrG5SbdJR8yQG/UElIwpdc/lUcmtMNr5zKjftj2+Z85CiL+ivHTT
	 6eh5jjJM04IRgiKqEHEF0e/PDPXUQjC9sX0BdT50EtV4cr4oJeWGrb0aIBgl2z6qPSSGX
	 aObgy70VmnZvgV6AG7dwQBS4H8FqW/DnSp1uManqfiK7jcZfG0OFXc+zGFEMGsfBS+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798196630;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4ydkoeuSkmRIcSx15ujc0ayNjRovIc/M97QWyUmvNmo=;
	b=TzPWfr9FQNnmANOFFxuGQMZgNgHgWfohmppgZb0dyzeKW2uZREXYvbmncs7XJTjtc20v
	 kpEkfQEOiLsiMahRU3bHozCkuhrWIO8I+UIN73kUPTtmjE6Ld02V987gcddiLcPCTSled
	 NZNSmmsiIN+gw7buRehvH4eAUVw0Ls3tJFx3XT0IPkf4Edir7EllmsuohLgF/9qSgRTlJ
	 cyzdjLe18wrlcpqkt7NClOufP0Pnsb5ug1a7dnvxmaxBfvpmVNWL0z20SiQz50GylCb7N
	 G/N2ojM8ZCElj69+8nuarxV50yIOoAbzk1OwxxpL6Wo7OlVqAi08V0XSGj4vg59AQRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0AEDF1F000D9;
	Fri, 25 Dec 2026 11:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196630;
	bh=4ydkoeuSkmRIcSx15ujc0ayNjRovIc/M97QWyUmvNmo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JXU4UGoM0vyVK+1WsUUL2M1e6k1jnh0Rgm+77/w3BT+1uQ77jhySFVYq/09Vhbo7E
	 33i2ZCt3LjEfAy5nsrNH1tOBXVtNoJ/jWePcYVu57UgSlis/HLPyBJ54UHLy0kAb6s
	 mKr2HnmGeG57KnL/xNpzncxzWXnnWk+CDQ5HJD8kQdRN5Ed05haOwqpFfOcQ8IWLUY
	 sarjUJj8JIn1YZWmi+xPfR9aOip860V1mjA6i0Nm+E0MMsg2sAYKAFwpThZN+UEWno
	 +d5PWwquigcHYpaxIdV2EPAayUuVZOoH11dqHAEkQWa4KyKsgSkMZdR1uG8N2ThLTe
	 mC/Hw41fKhfTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64FBE57924;
	Fri, 25 Dec 2026 11:03:49 +0000 (UTC)
From: Malcolm Macdonald via B4 Relay <devnull+malcmacd.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 22:02:43 +1100
Subject: [PATCH v2] usb: gadget: u_ether: Clear stale is_suspend flag on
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
Message-Id: <20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RhapBhX3sMQ09IBaoCSTiEaw
 t0FPIDLl7z//gJMwRHDLVkg0OzY+WEDeUqgavXQEDq7MchUKiHTK05Pii0F5Kg7Qp54pMFiRnT
 RmcozqgvYtmOg2r2P7qP8MU/mRVXcY7vROo4+fI7jWezev49ZoEBTKGGNMrXV+b3ptevOle+hX
 Nf1C7t7l4LMAAAA
X-Change-ID: 20261208-u_ether-stale-suspend-3ee4a3653ef7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, Elson Roy Serrao <quic_eserrao@quicinc.com>, 
 stable@vger.kernel.org, Malcolm Macdonald <malcmacd@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798196628; l=4716;
 i=malcmacd@gmail.com; s=b4-relay; h=from:subject:message-id;
 bh=txQ+4XeU9PVotgap4Rpa4oMhdSQ4lee2fWDUkAW28sE=;
 b=wAfbnBo82zBQZKcw+3wzXD4lsQ7LMxDfaPAt/qmA33l0n+YrUBGrmbvEdPMVj3ljIf7TWw55O
 sB87bv+50wgDF/nCYE29B4L4tO1HJF9IS77MJUxwhuaIwXa1vRonm+k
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
bus is active whenever gether_connect() runs. Clear the flag there,
unless the function is in USB 3 function suspend: a SuperSpeed host can
suspend just this function (SetFeature(FUNCTION_SUSPEND)) with the link
in U0 and still select an alternate setting, and then is_suspend belongs
to that function suspend and is cleared by its resume. USB 2 bus suspend
never sets func_suspended, so it does not change the case above.

Tested on an out-of-tree board (Apple A5, dwc2 at high speed, ECM + ACM
composite gadget) running 6.12, whose u_ether code is the same in this
area: with the reproduction above, the network stayed dead (0 of 10
pings answered) until a bus suspend and resume; with this patch it
answered at once (10 of 10).

Also tested on a Raspberry Pi Zero 2 W (dwc2, ECM + ACM configfs gadget)
with the Raspberry Pi OS 6.18.60 kernel and the same reproduction: the
network stayed dead 5 out of 5 times without this patch (the kernel's own
module and a rebuild of the same source), and answered 6 out of 6 times
with it (v1 and v2). The USB 3 function suspend case was not tested: both
boards are USB 2 only.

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
Changes in v2:
- Keep is_suspend when the function is in USB 3 function suspend
  (func_suspended): a SuperSpeed host can select an alternate setting
  while only the function is suspended, and its function resume clears
  the flag (Sashiko).
- Retested on the Pi Zero 2 W (5 of 5 stuck without, 6 of 6 fine with
  v1 and v2); the changelog says the USB 3 case is untested.
- Link to v1: https://patch.msgid.link/20261208-u_ether-stale-suspend-v1-1-b761db6bfda5@gmail.com
---
 drivers/usb/gadget/function/u_ether.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/gadget/function/u_ether.c b/drivers/usb/gadget/function/u_ether.c
index 1e93cbdfa..9b63661fb 100644
--- a/drivers/usb/gadget/function/u_ether.c
+++ b/drivers/usb/gadget/function/u_ether.c
@@ -1179,6 +1179,14 @@ struct net_device *gether_connect(struct gether *link)
 
 		spin_lock(&dev->lock);
 		dev->port_usb = link;
+		/*
+		 * The host has just selected this link, so the bus is active:
+		 * drop an is_suspend left by a bus suspend that came while the
+		 * link was down and was followed by a reset, not a resume. A
+		 * USB 3 function suspend keeps it: its resume will clear it.
+		 */
+		if (!link->func.func_suspended)
+			link->is_suspend = false;
 		if (netif_running(dev->net)) {
 			if (link->open)
 				link->open(link);

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261208-u_ether-stale-suspend-3ee4a3653ef7

Best regards,
--  
Malcolm Macdonald <malcmacd@gmail.com>


