Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296447;
	b=nQpjBE0L8bhsI8TaGYxOSwZYaPD6bujXjCY6mo5FUvv1k+mc69kQuo5X2W7fs84gc9cT
	 H+1/gnntAmnPznu563BszanqhZS6TZaFAHg0ilEEYcu2da6TLznJhasg/Nm9HRxHhsIxY
	 72R1RmyXbMKn8tS329pvJWNPmXGp0MoTyDcUDaDAWvjyNiF4x8XiUVad90m9fPZckMUxD
	 npFoq7xH8iZ8ptk24bTczComge4nj626MbVNwbV7pteM2pVMDG8dv37WxolPyu2ftNk0v
	 Bf3Rs7RXQdi1AItPvcQiM8JTIWM+TrwE1hKo+dh+2yREMn4ApGw8AF/RoJFTajMgbZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zAeJQX2iEw5f7h2uf7/VwhuTDh2Ya624vYMM+fgp/zM=;
	b=k5MqVepd2fnI1BhLl8xB5XpVHrTGjPe++V5kFDSfhX+tWaMe8o821wyf+qpEetHjShvr
	 bo4/f6undEwYLxnN6lAe4i1LFTWPN7APbpPsFZZEp702awVPSMwL4+6mzQQh4YUkdxQQ8
	 u8BWp8HHZwOT3pcgKbSywAwpucXApqLq7tUlktI9NzvC4y8gbhDQV+7xmdvzIXggy+nxQ
	 tObqZtwHTGkN5ZlK58lcxOXYtxc9JVT5JkI+3JKTZiFSQTi2unN0hlGqmv9FI8r564FpH
	 MWn1wVJvrEgFYU94rDt4dNrMShPr/0bL8FROB0JjOkQsdzqAUFaFKN4mF3CjnHh60AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOq5DqCo;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709FA606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 11:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709FA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOq5DqCo
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492690dd5daso10998384f8f.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 03:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296446; x=1796901246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zAeJQX2iEw5f7h2uf7/VwhuTDh2Ya624vYMM+fgp/zM=;
        b=TOq5DqCo4ws1RaDunLC65QHgjnOKtqBUOa3IqrDg9VeEvJCI5f4qtsVFcUp95cWJIr
         de/y230Srbbq6df1zHHT+uUAAG1j997NG1/fwJ9nTv/EWv5Q8HphbeT4cdwh9W7PWOdg
         xmI61Hn1flxIdcPKcukcYPu68+thECd5DRZM2V4CQF2Z7ixz7s41JHSjoNPHBWTxY3U4
         ONPxyOSXH4AcQBS6J298z8w2YgsNqa+yy3lnL9XmyMTbCJA3ZFV1ciMqv2aivBj+ucTs
         c5zH3uL2tF6deJgIEoSRYdBPQeVb6DUbj1qtnt/24BbX3Q4L8kCiJKeqz0Il8QazG+Yj
         Myzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296446; x=1796901246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAeJQX2iEw5f7h2uf7/VwhuTDh2Ya624vYMM+fgp/zM=;
        b=Ae5VK2HhRCFdk+IK9t7eNJP3GQkOoNKkcBojph552xqi9FMHLMpPq/rTvy15bvIKyx
         wj09feHWCthqAtOHkYezhuq6ExyBkUCIJRAdBTlr6KyWI66YLK5naJhjeaG7eWsV6ggo
         mhrabrH3qlLP2SIHT2gBkZFAwT1x+I59hvdgO8eyFMFJpBmlX9e89fSP1Rgc3PcWBcLc
         bcCZBy3g2ss6e7d0Cd4i5bHtyaz+eFfZr+AcRTKScIkbB0YvjCjJLg/YQ8q2cLMruX6B
         ItQmqwizqbUnzHEsMSR1gAXBeRjzjgdDJJbDJsvrRmfDPAsHQTxsAMuf/bdFGTzwEptG
         agLQ==
X-Forwarded-Encrypted: i=1; AL+hErFZmSFxO+3wANTmhR2+/mS++Cv58nNdV78wHn6b9UnG56wTPYrnvwwdK9/fYZDfoqfsCEWrdC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z96f9LWnxR15RSQ8nj+/cvizqL+yeGDLDtiH7T+hltQzqywZ9Ts
	mHXCuJi3yVpNi8N+f9dYIosPRYcovpZft0znt8mp7DHTfGXL8lFM1xmi
X-Gm-Gg: AZFdTZeMAe3bYz7YpgTyl40zruKVBeuU0Hhv6f3YxmojipF8FHcdZwiWHjs23FLISNJ
	SCP7ESnwDRv+nwdgHAtNn27Dyr3NJxby3MBEtNukz+52zjW/JJUBivAyATzC6BjZ9PXhsK5ZeGJ
	ZIxAgm18Hf3/3GSAhzuA0am0MyvM6TCdo9UcHabGHzSBS41DrPQXK8RNrmbVJtbUabSz6wAniyL
	tvdzE7O4U7P0qDsftx4OQ5xG2M71KQafFrSa3pshT3Hu/jmQlEpIuH/gvpAOespI9DfFNER/AcV
	ho+kjpqyw1g7NzJ+29/dP9eDcwZlv9teMZ/3fpmQeub0BE4gqM3FFG4eUglKp777eKmi/l0yWTA
	3vJ8RKVBwK9ojAj+xXn55Au5+HgsSWiYvkLfg5iBKajXZEvyy2TP3Tmh8ceimyCOqETwbv9Pc9Q
	vlld8d3X/h/bYcm4M0Uejz2AHhfQySe9xX9VaCp/GF8J/eLqF9RgqrqTYvsV/tNJn5dFY2EDKlX
	Y6pq24P3tcPa8W/YWHW9Z/+ovja0k6ly+RriYkoyAHWvEgOT+jsaUKgP2O+yJubVC0gDGn+WGj6
	hKFa6Pm/qBvTj1qHF7wjJwxFQA0=
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4abb3678d71mr78665861f8f.33.1796296445791;
        Thu, 03 Dec 2026 03:14:05 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm80591955f8f.36.2026.12.03.03.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:05 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: oneukum@suse.com,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahdi Yari <m.yary16@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Thu,  3 Dec 2026 14:43:59 +0330
Message-ID: <20261203111359.36444-1-m.yary16@gmail.com>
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
---
v2:
- Add smp_mb__before_atomic() in usbnet_set_rx_mode() so the fix also
  holds on weakly ordered CPUs (Sashiko review). herd7 with the LKMM
  allows the lost update without the barrier and forbids it with it.
- Dropped Oliver's Acked-by because of that code change.
v1: https://lore.kernel.org/netdev/20261202060513.660741-1-m.yary16@gmail.com/

Note: in net-next, commit 7d573278f9a5 ("ax88179_178a: Add HW support
for AX179A-based chips") moves the AX88179A off cdc_ncm. The race
still affects every usbnet minidriver using set_rx_mode: cdc_ether,
cdc_ncm and int51x1.

 drivers/net/usb/usbnet.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 97a30dd22..5f39e54cc 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1176,6 +1176,10 @@ void usbnet_set_rx_mode(struct net_device *net)
 {
 	struct usbnet		*dev = netdev_priv(net);
 
+	/* order the rx mode change before the bit, pairs with
+	 * test_and_clear_bit() in usbnet_deferred_kevent()
+	 */
+	smp_mb__before_atomic();
 	usbnet_defer_kevent(dev, EVENT_SET_RX_MODE);
 }
 EXPORT_SYMBOL_GPL(usbnet_set_rx_mode);
@@ -1184,8 +1188,6 @@ static void __handle_set_rx_mode(struct usbnet *dev)
 {
 	if (dev->driver_info->set_rx_mode)
 		(dev->driver_info->set_rx_mode)(dev);
-
-	clear_bit(EVENT_SET_RX_MODE, &dev->flags);
 }
 
 /* work that cannot be done in interrupt context uses keventd.
@@ -1295,7 +1297,7 @@ usbnet_deferred_kevent(struct work_struct *work)
 	if (test_bit(EVENT_LINK_CHANGE, &dev->flags))
 		__handle_link_change(dev);
 
-	if (test_bit(EVENT_SET_RX_MODE, &dev->flags))
+	if (test_and_clear_bit(EVENT_SET_RX_MODE, &dev->flags))
 		__handle_set_rx_mode(dev);
 
 
