Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359808;
	b=Nd5QrJhRLyGPbKVs9kzJxlhcfe0/k8sPjKOM31aI6d8N53V/Mddwpw0njkLBHLiJLHYg
	 nQJnrisFZ/fDVoDLi6TNjsZ89ulIJkRUNV3z+zeqHDPm/gLC3gViW6noWRUR9I+mpbhfz
	 6K3Y04Y4HxbtekVvPzu1uwWeqVZIv6OgKQTwF0KEcNxtqGW7B18LkGV2Kr80/KVWEFEXy
	 yKTGms/nTW84Fu0j7TnPQFIGSeP4ukNi/wn2G+pJcfJjeYh0BsbWN1Xpb9QP53Mau6dEH
	 BiSVtKmXJkGRzFtnorVjARxmCjVqTbHGR1l2OAZbejt5Wh2Vuz45pBxMY2LxKs8sGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6VUn5KDnJqsZfKgDc8TBDIqIE6URJ75QHNeGTVoG5us=;
	b=Yyl2JbqXLM4sH1Z/WGalqgzEdBO0YFqNedtOOwARuQ9Vnj3U6EHMNgMaLWnotuiTFbVE
	 J7L7RHrhY8/jZ9GZNsh7i3TtwS1gk0Iy6Q+OsFi0MEHFETMXANhRmcrS6wcVh32X364WB
	 wp101THbdiQVB8B11fcaGfUycm7L9KeEbqL/7jf1cX29YBG35RYoMSq+1IGZRp4UikCr3
	 ct8TZRNlW0ivM6p4tkrZnGoN6gsgXbuHrwDSxe3BsWgcvyt/aWlXqgdArLasLuyn/OjG6
	 3IyRAMZEpl2WF2qxSNOQj+QTagkUKpygImNhQ19pBBSuffvwyKC+YKuyX7aXpopJk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdrhI4SJ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5C7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdrhI4SJ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so8599265e9.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359807; x=1797964607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VUn5KDnJqsZfKgDc8TBDIqIE6URJ75QHNeGTVoG5us=;
        b=GdrhI4SJJgutFuNTzYgWKY38N2vkVdRkNCHIeFA/HBU3j2HrxOSIj8tz696/Y8k06n
         Z+NUzFpRdDsNYujYzum64dbqUkwWFmCnHcVP+OWw2L+wb2F7iEmn+6BrzhKbc0Y1NyG8
         WCaKHZ0FlpsECny4kaDJNbDl/kfb5wFcZ/U15rbx8tLqpeAYCgtKtOy33LzefgM4ikav
         EAAZYDIkJHDaBYrqSJON54Fz2foSy6Wx1AOUJZTnIJtpe/sj2bY5nehRmjWvkxyFyhIa
         XbCzAhNJ7azExgXybEW8QRC1a2Wy2TWaZ9oiBJPU8I1YVUiqI5UaUT6ZM84XWlUz6z5z
         4ISQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359807; x=1797964607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VUn5KDnJqsZfKgDc8TBDIqIE6URJ75QHNeGTVoG5us=;
        b=FYkiJFavS8MiHm1TyMbO2gtZaTvPYl8epLFJ98tjG8v/M+0qniMWFf4FmddLg1ryA0
         CJP42uzL/xZzeL1feQHy5h8gFIb11DHc+L43CmZJUgSDo03pbjZUETXAo6yFKWTKDbGR
         yC5RPomuP+CYOZuJxT8FtezFnAnxopm7oRpBXIoiE1xs2F7mg/P1krfXn9dncIAKMZ6I
         VQGSMzx7bzMSz5ljfQgyvFV8xXQPL13eUD6L/AkjwujdyMqxdZMJIvhAv657vXfxm1th
         XFkUziUlVqyLhh2M6hS+BWFAIrOlJgcMy9tsg9HG8FCQZRIIVmrt5zpMUX+BzmHkDbrb
         3x+A==
X-Gm-Message-State: AB4q+uHLHF8/V0njimFwq0mAq6HcqqsFPgyr/PfZzqANSxF4w/M+lZFS
	eXuHNa65Pu7srkgJw7BmWJdyeHrYyAsHvYSPAdAsZcHMvTXdD3BAAdVE+KMEphhrg8VqWg==
X-Gm-Gg: AZFdTZfZ695/byT3VcuybpR3zFANZITaRvvjvSxQv+19fXjvxejwCWL9NLHFT2Q/16X
	ZZjP8vQZniLkUCirhZtoGVpr9hYxuwHQkvKmalyHHYd+W7BAOMpPbR73CZ5+114aL66axCtnuH3
	VpQi7pyfGFyU8b2TmcxjxdzJWf3kDwhIs0zJQE7fBlKeLZyYOYVa4cNhUJkpMfys7vrUaUEv/gr
	LD64ndPH8sikwoed/vjdU7k+q5Hjw/zJJGZ+PYsoBUxMDOI1xEOtCFTPQ1FbOASnt8BStPQJHxF
	qinyr8VeAfLd+lt2sJEswTeMPHSTJjUwnLCGyW2ZZuk4NgcgoPJsN67nGQ/PXGXnXnyDcdriHhb
	P66vHdVgbq7/OAGGQ9ltZHm7PUiZYUU7c4kNw+S2IlJab+Ve6sH/Y0StrfqXtzhtLHy/OmqYA3F
	gq/AwnmpaGRVaLMVP2CzQf0wo85K9G5rSgFyZqSnhxEMZllz8W5rWZ4+n3anWRVyYGYw/N/vjPD
	QHY7ZvMDMSP5MX7L2MinFwIpmiNJUVce9CG/zycQ+6wVZhjFt8u/4j9M2Kl0avqwUD1CjG9U3ga
	4lk6Ym33/5xhp6kOXbc7+D+QW4KtyQFAPFxeg8CUUfPi/OGC
X-Received: by 2002:a05:600c:3e08:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd92e60986mr1479105e9.33.1797359806624;
        Tue, 15 Dec 2026 10:36:46 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm67634025e9.3.2026.12.15.10.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:36:46 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Tue, 15 Dec 2026 22:06:43 +0330
Message-ID: <20261215183644.1390250-1-m.yary16@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121559-citation-impromptu-20a8@gregkh>
References: <2026121559-citation-impromptu-20a8@gregkh>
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
index 065cdc86c..70a06b720 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1155,6 +1155,10 @@ void usbnet_set_rx_mode(struct net_device *net)
 {
 	struct usbnet		*dev = netdev_priv(net);
 
+	/* order the rx mode change before the bit, pairs with
+	 * test_and_clear_bit() in usbnet_deferred_kevent()
+	 */
+	smp_mb__before_atomic();
 	usbnet_defer_kevent(dev, EVENT_SET_RX_MODE);
 }
 EXPORT_SYMBOL_GPL(usbnet_set_rx_mode);
@@ -1163,8 +1167,6 @@ static void __handle_set_rx_mode(struct usbnet *dev)
 {
 	if (dev->driver_info->set_rx_mode)
 		(dev->driver_info->set_rx_mode)(dev);
-
-	clear_bit(EVENT_SET_RX_MODE, &dev->flags);
 }
 
 /* work that cannot be done in interrupt context uses keventd.
@@ -1274,7 +1276,7 @@ usbnet_deferred_kevent (struct work_struct *work)
 	if (test_bit (EVENT_LINK_CHANGE, &dev->flags))
 		__handle_link_change(dev);
 
-	if (test_bit (EVENT_SET_RX_MODE, &dev->flags))
+	if (test_and_clear_bit(EVENT_SET_RX_MODE, &dev->flags))
 		__handle_set_rx_mode(dev);
 
 
-- 
2.56.1

