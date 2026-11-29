Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.235.125.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958877;
	b=oqyk1nIWTl7RpzNFZph4fI7TcY7W1vFEfGIG47kftrdO8yhHCrLmJ5h2wzpmNO/KPtew
	 vW0Lf72p6wXwmlZvxG8nBuTr44sghZdTBNDpCRiZTtweK45x4ts6SYoAwG+n88iYfbKNv
	 R51tmgk+gYcj/cy4tqJq4Vh8vc0PI7WYjxFNt85NmaEiZvWKSLIpxAKI39FFx7Wi4Hy9t
	 2Cav37bAbeohw0Y83gLp+AGPJgH0id1dF8YA9UzjzB9uZCwRetMeFR9Hk51OnDRKwXnlA
	 OtoxcdSmNCxb0zbdGPyghxv5weAZsAGOhsAaSl+scyTTuQuZIloKw0KO1zt26rQo/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958877;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=uBpHL9zhLDyLO6Y11GuIJFZnUSdGFbN3CKifW07WXQo=;
	b=uVoh51X2pzYIoBCN5srqLaEgHIzrZJ+tNYZw/E3JoVXDSH5TpS54LXCLIBY48xiHLNi3
	 7eiv1bTN/3fUsfCKA9y2vhHeDTR4BJf4RGdu99QjhWJQv3T/GbOxUc37oCfSCJ9eSOLOh
	 1P2E9r+FuZRxebrGhTzKSBIGQmJ+HPBPkIgaMs9IVDUXHBXANW7QGV0ekhgNvh7efyMXj
	 fmRi7FKy9tu18bRQg3yWZfrdPFaCsWZssvJLU/suqqncPaerCbLtcXFfCM7BaOEqEIRqt
	 dGhzP0N6aZLJ5IsJHOR48w3KFyIBjWE2vI2iA65OYyevGNuQq45noSMjsBJD7vb05kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kittner.dev;
	spf=pass smtp.mailfrom=kittner.dev;
	dkim=pass header.d=kittner.dev header.i=@kittner.dev header.a=rsa-sha256 header.s=default2610 header.b=aNsDuYjE;
	arc=none smtp.remote-ip=167.235.125.219
Received: from www807.your-server.de (www807.your-server.de [167.235.125.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X448 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30387606A31C;
	Sun, 29 Nov 2026 13:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30387606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kittner.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kittner.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kittner.dev header.i=@kittner.dev header.a=rsa-sha256 header.s=default2610 header.b=aNsDuYjE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kittner.dev
	; s=default2610; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=uBpHL9zhLDyLO6Y11GuIJFZnUSdGFbN3CKifW07WXQo=; b=aNsDuYjE4ObH3rB0CKtvz+5aMw
	gkZNKFfYbxrnLMgJvgTdiZKMy4EVsM5e2x4Lwxx32+cED5RGvgjqUf95MqovGI+t34U6QMey+eUNq
	DmVSKUhsJ09ebEMsQ0hYSxquskn1Yo+7Ejdo3ZjqM5PmQnbvinMoj0o0ySIuyzxMlypYLsBFRPabt
	hhcH/Y026TIOMtQfH21jnXzo+j0dhajtoxJMczVKbpEA1ec0VY4FW4lDWQMgR6PHfp4S4I6yDYSqt
	4Ka2QwSh0MvM/xKX/G8iN21ZvuR1KOM3JswqNZLoH07RQ1gW+383uLA9XX5Y71yAOBTYfKBfRNJxw
	eR4mXaRw==;
Received: from localhost ([127.0.0.1])
	by www807.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <lennard@kittner.dev>)
	id 1xXewX-000000000pT-10CD;
	Sun, 29 Nov 2026 14:27:49 +0100
From: Lennard Kittner <lennard@kittner.dev>
To: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org
Cc: Lennard Kittner <lennard@kittner.dev>,
	stable@vger.kernel.org
Subject: [PATCH] usb: core: Add quirk for HyperX Cloud III S Wireless dongle
Date: Sun, 29 Nov 2026 14:26:59 +0100
Message-ID: <20261129132659.1193398-1-lennard@kittner.dev>
X-Mailer: git-send-email 2.56.1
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
X-Virus-Scanned: Clear (ClamAV 1.4.6/28196/Sun Nov 29 07:25:42 2026)

Add USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE for the HyperX Cloud III S
Wireless dongle (03f0:02cc, 03f0:06be). The quirk was introduced in
commit 152f174a1361 ("usb: core: Add quirk for 255-bytes initial
config read"). It makes the dongle see the same initial request as
on Windows.

The dongle changes its firmware mode depending on the wLength of
the first GET_DESCRIPTOR(CONFIGURATION) request after power-up.
Windows requests 255 bytes, while Linux requests 9 bytes.

With 9 bytes, everything coming from the headset (replies to state
queries and state change notifications) is dropped until the next
power cycle. Audio and commands to the headset still work, but
userspace tools are unable to query information such as the battery
level.

A Windows ETW/xHCI trace shows the 255-byte request. USBPcap starts
recording too late to see it.

Tested with 03f0:02cc on 7.2.9, using a kernel built with this
patch: after power-cycling the dongle (unplug, wait 5 s, replug),
and when the dongle is already plugged in at boot, the headset
reports battery state and link notifications.

Tested with 03f0:06be by a user on 7.3 using the equivalent
usbcore.quirks=03f0:06be:r parameter: without it the headset did
not respond to queries, with it the headset responds. A second user
with 03f0:06be confirmed that it works with the quirk on 7.3.

Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lennard Kittner <lennard@kittner.dev>
---
 drivers/usb/core/quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 98544785e462..bd7f6f4f99b7 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -206,6 +206,12 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x0218, 0x0401), .driver_info =
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
+	/* HyperX Cloud III S Wireless dongle */
+	{ USB_DEVICE(0x03f0, 0x02cc), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x03f0, 0x06be), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+
 	/* HP 5300/5370C scanner */
 	{ USB_DEVICE(0x03f0, 0x0701), .driver_info =
 			USB_QUIRK_STRING_FETCH_255 },

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.56.1

