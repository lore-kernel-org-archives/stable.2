Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359754;
	b=ccMhB+iEB+IQnsbXa803QXWFZbZtWH4Fs9Bcjj0BxXO94HGCwJqDTq+LZAHkYTn4yvKS
	 VfzmcEVT3FqM46UQIuHQFEkmqgcBW/uW6y3D+oBreIsfa6uAdTop9M6B/MAQn+76dFqvr
	 BVXVnm6bvsTf1b94fBs4Ims01DqrIiyzHTky5CEDbUr5eEqnOaODlRHcQBuJiFfge3GYG
	 R1nfdr4C5G91noYRZSjBiKdYm4APVo1EJc9S5d3OOuNqEv9EloWq4/C056T2xFCx74eRF
	 GzqYvmRy28TmvM3/MchOWGP6gICMbq+baIE+hxek8EAuV12sCof4/atKSI6vfORwOZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=joPg9H9ZhoZJHPjnb/FRBb9EvBtNkZ6uUln3YpofBs0=;
	b=dnOk9v6ScU4+veE2/rCiHzYdMrpuFDr0xXRFfYMl5H85wH5pkf5oR2LGAR7VyDWzducI
	 93OGtXu27Q0OLWs7JZf1HMILCw101K3tVN/i2N0vPeh+GvvtjygWeR8aVNMO3LZ6Ux5mg
	 Fyh41bQfHdHeED+wRrFrNdVkhjAGHWyHeCbvUekubmyiYuYMAGNyIqrBxOSjYtgcLwrWD
	 PA5avNYGifxVe7IIjim1qFGgexDkwxYCQbIMe1qFgi3o8x9eHM+GLE/JS/y7vIaBMCYFj
	 JHG9tUYMYfnNCPWY6BQJwJ5UCDlCXYuzM70F4UDxqKq5R918Cu9sCEI7qaUfw7UqcCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9ecYFR2;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4693B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4693B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9ecYFR2
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491846221ffso804188f8f.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359753; x=1797964553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=joPg9H9ZhoZJHPjnb/FRBb9EvBtNkZ6uUln3YpofBs0=;
        b=n9ecYFR2/+9nF+EiC5+4Bc1PyPQhfXF5l1hD1iXemT9YeecJt4cJ37DA3UwU+l4MgQ
         csu5iWqETD5oOQopRUVf7FCprnNu9LgQe6G22xgM3/mYH8NMNrlxhG069kaIYZAAX7L2
         TRtMoVvcmhLGKop8I0qM1e4mbuh6b6v5YYLM1rgeX0EXbj3zwl115fWR5B8EkBG3uSjr
         HYyzyeKUwgxl4oSGdFUVWahts8Zv76P64g79zxlT9xrV8tOCA2FCOMzitDOnPLS11zrb
         WZSs2Mcydw1OgtbA6UD5Yaaqp6UiP+YxmQ/I9aVJOJpTfKpIwPuB3vlJ6Iw0AafxSMiJ
         Gn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359753; x=1797964553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=joPg9H9ZhoZJHPjnb/FRBb9EvBtNkZ6uUln3YpofBs0=;
        b=Ep6ve0e0clCv2RZ/IBjbrk1YyeCfPtq/ttn6KwLjibZrdCA+0iRnh40tEw2JkGI4G2
         688AgEA1Tbuv6rcVlwawN/xUkJ2E+a2izKspDdpiydE4no27XmWBTpAhRhCnnNaQnmOi
         gDubZ+hhuoqxdyZOnd/ITajQZEK8mqtebJ5NJClQAtdNK5SCMG8Q90REGNAdurIHL7f7
         h7DKOOu2Yomf1/ZIEnLB/ty338iM/gSfELm+hUVyYxmI5284D7vxB3MQwqjL3FPP6rLF
         i5GrFa7fe6rruX8Omj86b4Z7SDw9RZpqbSyS4/rk3W/F+wqbigk4bO0ZZP++U3nw/JBs
         dE2w==
X-Gm-Message-State: AB4q+uEBTv6StLqNs+/XPf9gjJ4QkolS2YF/J+vYpce1gMahm0jxPZQA
	C1+IF1ZawDzpWHKvwYgILjWPmU0nB3uZgPG39RNOBgIWCAt9FQw3F2Zdf97oQEoFGjMLvw==
X-Gm-Gg: AZFdTZcWbhO9G/uh1/8L+2C8ux7q3bQk1dGl5JY6y9DejxJAtAZT72sYM8ZHG2EerMW
	UMJgyqLsZdMHYmungaTlD/17vsAUuOxyHQgpM5f965rMlCPWc1qQQXhR0Ukbed8GQVeRRaXUSKp
	AXLeTC9V1V4XsX/idv0jm/x9aTYhOELVyOlBMZpTXcXbZXRIemEjEaMQ4KksjJ8tYYzNDazk62T
	PuhxVHrDNy7lwFjJgIJDbmk/nndZSE4rwKF4VwC9h91y3NN5UCYYaeuCjk/Y6PldBsDuUFKCTTl
	JDYcVcdM+mQWWmuQj9/G9bu14Pnnlr1zL0+mQYOej68O2ybbfeCJ2PyY1zsBRZMvdMR0wTZPlce
	4NS1jy1wUoGQlJ4vE1lR4MNNQU9VxAZrBpJcRlOAC9B5603t5RztOU+ML+4IQ+Sfi95uc6q2Ere
	3Staw77IENXKFk/1f0Ci0sNIpW08CqLp0S37hFK/R1VhtX0UrkYYeyaLRfaAx1g07IehiJxtiQ8
	1IZfmQysqQDzdP+iZypNMgQHmL60DY4d/ZVnF0A8gBYiwEYbSVqmJRwIgx7svzyQGL/ihrtsco9
	qnOWqEuKLSfxCYshqN5UVVc5ZQoXy64Mvc9qVPgNPSwYilu2
X-Received: by 2002:a5d:5955:0:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4ea5bc73454mr144564f8f.19.1797359752449;
        Tue, 15 Dec 2026 10:35:52 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e78cbsm153158f8f.55.2026.12.15.10.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:35:52 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Tue, 15 Dec 2026 22:05:49 +0330
Message-ID: <20261215183549.1389501-1-m.yary16@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121502-esquire-crafter-7f8b@gregkh>
References: <2026121502-esquire-crafter-7f8b@gregkh>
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

commit 90184cf628a974db485023fa033338c56cfb51c7 upstream.

usbnet_deferred_kevent() tests EVENT_SET_RX_MODE, calls the
minidriver's set_rx_mode() and only then clears the bit. set_rx_mode()
may sleep in a control transfer. If the rx mode changes meanwhile,
usbnet_set_rx_mode() sets the bit and requeues the kevent, but the
trailing clear_bit() wipes that request, so the rerun finds the bit
clear and the new filter is never sent.

This was observed on a machine in real use: an OpenWrt router whose LAN
port, an ASIX AX88179A (0b95:1790) on cdc_ncm, is bridged with a WiFi
AP. After boot or a USB replug, WiFi clients could not reach hosts
behind the USB port. The bridge enables allmulti and promisc while the
first SET_ETHERNET_PACKET_FILTER is in flight, and usbmon shows that
request as the only one, without promisc:

  S Co:1:009:0 s 21 43 000e 0000 0000 0

so the adapter keeps dropping unicast for other MACs. Setting promisc
by hand afterwards (ip link set eth1 promisc on) sends 000f and fixes
it. The cause was found by reading usbmon traces and the code, with
the help of an AI coding assistant (Claude), which also helped write
and test this patch.

Reproducing it needs no kernel changes: add the cdc_ncm port to a
bridge, replug the adapter (or reload the usbnet modules) and watch
usbmon for "s 21 43" requests. The race does not hit every time.

Clear the bit with test_and_clear_bit() before calling set_rx_mode(),
so a request made while it runs is handled by the requeued kevent.
No retry is lost: the bit was already cleared whether or not
set_rx_mode() succeeded.

test_and_clear_bit() is fully ordered, but the set_bit() in
usbnet_defer_kevent() is not. On weakly ordered CPUs a kevent that is
already running could see the bit before the rx mode change behind it,
such as a new multicast address, clear the bit and send the old
filter, and the requeued kevent would then skip the update. Add
smp_mb__before_atomic() in usbnet_set_rx_mode() to pair with
test_and_clear_bit(). It goes there rather than in
usbnet_defer_kevent() so the other events are unchanged.
usbnet_defer_kevent() starts with the set_bit(), so no access sits
between the barrier and the atomic.

Tested with that reproducer on the same hardware (Intel Atom x5-Z8350,
AX88179A on cdc_ncm) running OpenWrt 25.12.5, kernel 6.12.94, with
this change backported. In runs where the race hit, the unpatched
kernel never sent promisc (4 of 4 module reloads) and bridged traffic
failed. With the fix the requeued kevent sent it (3 of 3 reloads, 2 of
2 replugs) and bridged traffic worked. Those runs were without the
barrier, which compiles to nothing on x86. Not tested on a
weakly ordered CPU, not run-tested on net and not tested with kernel
selftests. On net, usbnet.o builds with W=1 for allmodconfig and
allyesconfig without new warnings.

Fixes: 1efed2d06c70 ("usbnet: add a callback for set_rx_mode")
Cc: stable@vger.kernel.org
Signed-off-by: Mahdi Yari <m.yary16@gmail.com>
Link: https://patch.msgid.link/20261203111359.36444-1-m.yary16@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ This tree writes "test_bit (" with a space, so the old lines of the
  last hunk differ from upstream. The added lines are identical. ]
Signed-off-by: Mahdi Yari <m.yary16@gmail.com>
---
 drivers/net/usb/usbnet.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 04fd30061..c3fa5744b 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1157,6 +1157,10 @@ void usbnet_set_rx_mode(struct net_device *net)
 {
 	struct usbnet		*dev = netdev_priv(net);
 
+	/* order the rx mode change before the bit, pairs with
+	 * test_and_clear_bit() in usbnet_deferred_kevent()
+	 */
+	smp_mb__before_atomic();
 	usbnet_defer_kevent(dev, EVENT_SET_RX_MODE);
 }
 EXPORT_SYMBOL_GPL(usbnet_set_rx_mode);
@@ -1165,8 +1169,6 @@ static void __handle_set_rx_mode(struct usbnet *dev)
 {
 	if (dev->driver_info->set_rx_mode)
 		(dev->driver_info->set_rx_mode)(dev);
-
-	clear_bit(EVENT_SET_RX_MODE, &dev->flags);
 }
 
 /* work that cannot be done in interrupt context uses keventd.
@@ -1276,7 +1278,7 @@ usbnet_deferred_kevent (struct work_struct *work)
 	if (test_bit (EVENT_LINK_CHANGE, &dev->flags))
 		__handle_link_change(dev);
 
-	if (test_bit (EVENT_SET_RX_MODE, &dev->flags))
+	if (test_and_clear_bit(EVENT_SET_RX_MODE, &dev->flags))
 		__handle_set_rx_mode(dev);
 
 
-- 
2.56.1

