Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359710;
	b=dh+0t6N/Qg5kAN6VIqWgK1RniWC+qpRU7CqYn7L6en5pSTvSWDLy9WxPaYMuU0B55To9
	 2sd7i9mkFoa+fgslxJY096A0MgJMTUhPWDwSPpu7M09koUEiJW+xBft0NOrDnTV0X1Dti
	 JCVCJG3q0ErWa9f6NCCcyDIOLWYE7xSLApuj702Opyf+5Vu8lJWGltHpjTilimFmV0r9W
	 A9WI7cv3ItDPxwuvVSTZUl5p+JAsVSqq6mMwYxAuCxQNkCqZcrCoiZdo+1HnxZ7qBIH7g
	 YLyBhf26VYe4RpRIegKnqIHs7YyNbhOYqFBVRd2KMGO2bxPesRh7LgAKbKxehWSWKmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/2xkJgju5zPwVBPi6ZTuFFZsrlOQ9TXSRj+/7GlcWq8=;
	b=ZpcnRW/GAE4YgxRRnZGPrUrxtTaoAXF4SgJTI+9W93arnGXLsTfufuK3CWpdRx2JjnN4
	 nfYuqfQ+sKBHcJtIRJfByBcycSDTYFFytH9fhskM3CwzuYP92uFWc/2k9f7Cmc6GhPKt4
	 8FTgznT9hVA5SwTY9lfiRYTk0W5GqumADukUlsQT3aGVut9fLqW8+orvPY2mr1H2t7Kk8
	 EXz9EfvRhld40JXahXfJRmo5c8CBwz1ySaSBPGlGpNijycUBoYKrhM21BSkIXLVVJS7E7
	 D9TeceO0L8LVz1tsJv2r8eJwkQm7OL/u5AbFeO1R89aI8pwr9awG+Ij496ogVLQMyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BG7mbvUn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D5A606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D5A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BG7mbvUn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso10090545e9.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359708; x=1797964508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2xkJgju5zPwVBPi6ZTuFFZsrlOQ9TXSRj+/7GlcWq8=;
        b=BG7mbvUni1CnKqI5KXf+wcCWB6UjhR7hhj7wjxjQAHaopFt+ft79meKx3SkFOnReBM
         jQBMtnfpUnxm2Ho8StzeevKXaPFr4AAlG0AJPC+HsitC0hY62UYMUsaGuF0UPrO25LW8
         MP1cXmfacQu9ZrQvnQAo9qsDyJFyWgagerd//Dshul50GredfGE166RMEC6UX1wcit9u
         u5/1D6u2wj7eDR4NThoMJ/h6niqDKvq8l/UcxK93L7feDwfp8P5bxqWH2PRBniJSBaAb
         Zeld2oQXR5zlXN5H5NOaOWFl6ilP4BpbF9K/TthE8alxmdaW/8ZO2Pky9UURQ87YyHu3
         R/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359708; x=1797964508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/2xkJgju5zPwVBPi6ZTuFFZsrlOQ9TXSRj+/7GlcWq8=;
        b=D9gkUwiDRr14r9b9XnqMM6KDgX/s25KKf0cRLe6Wj3P2J/NmI1Li/TtrNn7SlShKqS
         5N8ictxdncGqwGDs7RKyTmkCEwzjiq0b5Geo82iaRl5d5TvvPyCpqupPxm6/461m1HAZ
         mWTUfO8Dlws5LgxT41IGUjri4TVA8eCukT6hToBtLlXuKi1+DJ7bQBsGnVD5OxbT/zzA
         VFU+BC1rE6gchrcY7bkIsEPA+DhEw54C83eIC49vMAewpP/4s7eq7lzP6zubzv0F8Q4f
         7prtDlpjEAZ/+WWMAUqaMGO7GqRKz1P/6c3a3BydndBHC5mUdI16c6z2gqYAJSzvCJ7Q
         znzQ==
X-Gm-Message-State: AB4q+uHLTymutUfHxvLWlANIDWgyQjD6HvjBYR+Qu89l6am9++RF6MVa
	rLpyZtvW71DzCZUAH9FePL6hvpHreh4eMVNtlzNsd4RdgmQKanpcwLlGUMVbQPSc/mER3g==
X-Gm-Gg: AZFdTZePBgUaYNbHA9unYC80lqtpyepDtUkQtFVMsvajHuyTh7aXlkrJ+NH6pAE7bHB
	7fs2lVB/lgs4JN4+jQ9yKJI8t4KijClAhMhZGmIlEfQwgsR9trhDxClAa3qsQVrRpS7dnKAhhir
	1TttwrxCu5qNAvIVvd1u60fPEhTueMQVVeRlwMcKHDFH+FK/7xcijEyUOT8tDVVUBvHBiKKJD2Q
	Hqka4oUscrYm9FEOhvTPXaNImavrkw/hro+h42+T5iPn/Nb0iCoHXct0cGv8oW4yG2mhnWe6+iN
	mM9ICLaVFqyUXtLwRQGgU7apFs0sY8dH28gjt2TgF6HGLX9WzjAups1vam70QusbvWtTWQhGeIW
	f2CjifUawOA2L11v8HZN6aL77Q95CaJ3gq4OE33SMyEmje2RGY2wB8aCxh2kXHxK3ZUxkksitA6
	x3Nl7bvCJwtslICK8rNhYNsVjMViim5eBldrP7RrnA8uYy/Zl2rnr8A46f6Jrg30o2S26cuUl8+
	ADYOKSIyQ5i5H9nddECflwh00ZAp4B0bf0KRdJoT4ykit9twr31/qb59Su0/siBErzHKf6o2arh
	Kq0+S96ftjGTvx8tRkuc9pFXAHS7Ce72DD7vnwVtidPyGZfY
X-Received: by 2002:a05:600c:64c7:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bd92e4f383mr1821075e9.34.1797359707885;
        Tue, 15 Dec 2026 10:35:07 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm60251535e9.5.2026.12.15.10.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:35:07 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Tue, 15 Dec 2026 22:05:03 +0330
Message-ID: <20261215183503.1388823-1-m.yary16@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121556-punk-impound-8918@gregkh>
References: <2026121556-punk-impound-8918@gregkh>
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
index e50b5cd42..d12c4ee69 100644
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

