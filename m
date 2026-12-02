Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191680;
	b=pjzx6u4pO0T+gYRiIUGWCvT+Pg0hJaDOCi88GdOdeJg1ch9xYfX8J/DNSroEHk8Mifmx
	 Lwe9tttF0rMrxs/JuLs8AWmPvMLY3l/TCyKiWFvDwT3G5M6PHGm00oZAQqaXzrBjp/pC4
	 4cNAthxv0IY5FFXjCpgQuJos7peifPE1dmX9ysjbqPkE5tIP9NpiZTj7i9Zm5+qsz1P2j
	 1+Kb7SLnQsJYT5BTRCgONic/k7I7/v71sSkTEq1hsUJuxnwwvQoiZtmfAimAXE1+25JzP
	 IhCnpQpxuACsK9Fn5d8+AzM9/yKI7d87v2M9NNDfbWOGJm3kMKPg9ayDS9bYFzJ9g2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0cZaVhzHE157HwI02HB5SAotteDxM6C2ULM3SD6T7E=;
	b=u0HhRTwmVdLGMj2hTZHgOu7OQ95UXnSD3YUyC/apWXd0ImSsOpFrTel2foV5EIBv/PmP
	 lHHmfyb6x0cu/krvYTboUglLGbBgL/zEF5qq5GTf5HEugKhnz2P1G5OMbrjUxLSDYryE5
	 wGK+ZdUfnFq1vZCShtPi6AbvQEBoRumHFjqx5vvvfPeWHoN3DDXH2+/F/DwZ7XXn+ykqV
	 nPjTqGcxkiJkbE8SVfZwcxHhmOQoHsj9VgxFDr0q4htfNFkbJIoDkGUUZeeKmP7UCx42y
	 8qwcskOtbh7Jkytnupfz6XFuSuJ1If+2FRFkrFzl90A3VROirJPHzr1+1gb5nQAt1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJNi5Eot;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF69606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 06:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJNi5Eot
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so116789195e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 22:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191678; x=1796796478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0cZaVhzHE157HwI02HB5SAotteDxM6C2ULM3SD6T7E=;
        b=qJNi5EotbYLqiTscihChQwXSNTzfYSKt5pH2oq2DFdbcWPr9P46lfUG6M182ix2xBM
         vqAoC8Z/a49lEuhGo9TfZnYKgpqQLSaWPaZGybHUks8oVsroK1x5JjvlChDdYCnYCdi3
         oikn4PCm/KYR1Ry8NB8m6bWqfyvAvRtc/fBZ4A+fQea6tGjwsZw2a7nJQERVkuoahf7M
         DuK+67a5Zs6/Fn8DomNtsoNem5gFaF3iPbRXEGTtTiyU5fVH2w7bnJNWAZP+iNNww64p
         3Hub/YdLk+8uPM4eHqmAwKkv7oglF6+t1YWJWJ6U3qwvK+ve1RTZZuAi5lXASDKLb9lY
         miQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191678; x=1796796478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0cZaVhzHE157HwI02HB5SAotteDxM6C2ULM3SD6T7E=;
        b=rsPqE4qzqZUAo8eH2eRUGEwxfH6Q5dhdQG1mhwx/nuyNRyWANO7ZDFRp+JPqXad7Qy
         3tj0N7WuCqvwtciAw4pE21q9R2apauQcuMFExqnGK/RskdlabDArCXWopCAB/9knaERg
         yUWjKzJXU3FKYLYv3siQRQIR6UQUhdQw3xF2njPBJPUaKA6ITG0ZOVGAGze8G3stE088
         RPupd02zB4ROfK2He9bZZlcVtJWIavxPV1M88qw4E9xwXLW/bn4Sf0uWBcGmxLgw3tA0
         aBWggY4TrWlsTeVH43ml2UZaxACeyCdddvmUodrFgRfRIPseAKa9vakDQ3Dti0/82eit
         tbiw==
X-Forwarded-Encrypted: i=1; AL+hErGUmQwHSPC4gO6Z3svGII1uRh/6yGF7DWrjft6xeSz4avkC0dRyXwnc1NvDH9nlwIHID0XH+yI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d1AWzlIyp93YqgxR5EMHbYxXXJUvQp8r+uZy1Uhiw/NkqeSQg
	mpLZxe1pCi9e8Drp/qFUrl85yvsdVpxuaqi2Ma9C7S/W+Snw3qXxZ7GN
X-Gm-Gg: AZFdTZdp73aAKjd6nIJzx7HngspGIZlQOesriBDbIdlNbb0IwG+igjGuNxXUQ2QTJ2s
	NjjHXQsMR18lDrKQ4do/cjt/3m2J6r7usuayW7nsl6fzEQBRzuPyd/RoEnVD77WPquky12Gcnfj
	F4EUNF3GSgZcyRNjNaKAgN/0fNiiHW4/Be0mgLrMsn9dOVBLd6bxWPPJTM8EL2bWkcBnBR13YAt
	RTyhgz2hLT4+2NOKMfpYs59ND4XAJxC8qdFEMKsBZtNMWKMCTpykHQMBtZVWLOb3OtsDjzTaW0X
	X2oxgljLIONHuDoDjacevCTL0x+fd9UGOWKI5Xm+E5X7o4bzk6lsGa137Yr0Bps0WdgLUpw0gQh
	tQPhpA/TxHqTFjeXcZXw9pXFItNLDEb9nYI2C5JOCE0M37KcrM7r13jq/XLCkBMFgusbW7zZ5IN
	SQ1i1SXrcAkmIRdU5nK4OKBHTs77BTGAle0kBoyrsPDRyr1CDghrUhVGO1oyeskWcT79nM8BDx7
	GY4SrVTkU5a/vOXo/BG6PPCIbBbYKBRgLepd7GBa5xnrsFs3tNhRnT8W+dS7Szhx8i/UzN1yB9P
	DU+SLptKuthzTqVwx1w4RmN6Wi8=
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id 5b1f17b1804b1-4bb88824a5bmr752355365e9.13.1796191678147;
        Tue, 01 Dec 2026 22:07:58 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm688956195e9.5.2026.12.01.22.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:07:57 -0800 (PST)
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
Subject: [PATCH net] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Wed,  2 Dec 2026 09:35:13 +0330
Message-ID: <20261202060513.660741-1-m.yary16@gmail.com>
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
test_and_clear_bit() is fully ordered, so set_rx_mode() reads the
netdev flags only after the bit is cleared. No retry is lost: the bit
was already cleared whether or not set_rx_mode() succeeded.

Tested with that reproducer on the same hardware (Intel Atom x5-Z8350,
AX88179A on cdc_ncm) running OpenWrt 25.12.5, kernel 6.12.94, with
this change backported. In runs where the race hit, the unpatched
kernel never sent promisc (4 of 4 module reloads) and bridged traffic
failed. With the fix the requeued kevent sent it (3 of 3 reloads, 2 of
2 replugs) and bridged traffic worked. Not run-tested on net and not
tested with kernel selftests. On net, usbnet.o builds with W=1 for
allmodconfig and allyesconfig without new warnings.

Fixes: 1efed2d06c70 ("usbnet: add a callback for set_rx_mode")
Cc: stable@vger.kernel.org
Signed-off-by: Mahdi Yari <m.yary16@gmail.com>
---
Note: in net-next, commit 7d573278f9a5 ("ax88179_178a: Add HW support
for AX179A-based chips") moves the AX88179A off cdc_ncm. The race
still affects every usbnet minidriver using set_rx_mode: cdc_ether,
cdc_ncm and int51x1.

 drivers/net/usb/usbnet.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 97a30dd..74c100c 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1184,8 +1184,6 @@ static void __handle_set_rx_mode(struct usbnet *dev)
 {
 	if (dev->driver_info->set_rx_mode)
 		(dev->driver_info->set_rx_mode)(dev);
-
-	clear_bit(EVENT_SET_RX_MODE, &dev->flags);
 }
 
 /* work that cannot be done in interrupt context uses keventd.
@@ -1295,7 +1293,7 @@ skip_reset:
 	if (test_bit(EVENT_LINK_CHANGE, &dev->flags))
 		__handle_link_change(dev);
 
-	if (test_bit(EVENT_SET_RX_MODE, &dev->flags))
+	if (test_and_clear_bit(EVENT_SET_RX_MODE, &dev->flags))
 		__handle_set_rx_mode(dev);
 
 
