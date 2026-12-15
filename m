Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359852;
	b=HSJ52Rlo27eCAKhG0BhW/+m/L+TVXTJG/YPl8XytVDWWji2eOzRgiFOZzelU/FDwLXvv
	 lr+9/635teZzOW5FPWtWPP6NIzbA3+Wq1jEL/U3nRsBth8FFVZjf7ofvVH9mKBrKO4xjV
	 DGzFvB7/SSLV0Z3Y66gXy6s98nq4hKzX7YnVnaJuQ1DNMY4HRfDaeo009mfjSTfQ/JH4L
	 f5WyK2Wfnuy+hfOEtLfd1phIV/OHjlR2d4T6WxYJEvvsozeyWwSQLtPWQW+oOA20Pj+ih
	 gVoEyQwz74jjbKSN4eXeuaE2WEzINrKaEj4QPcvLnczgQWLkp73BF66idGBSNXCvXNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X6bIiJGhPLQID6Rf4bGJt3TUnrz8lxmQnRkioIbRG6Y=;
	b=JRGpI624N4Jdz3FtWivk9ZZXXSOKvith2RJXWCPTmMKTqaOGjpofQUposa2QqcUc3LpC
	 WbE/lBHAmaVMUIdNRnrWLgTEHNrHdg5nxKAsyMLeYk8FSt0cJiRcWB7JLvRJuKw3EhkN3
	 DGns2A+Q4AzRDiOT8fITjPg3VyYP4jd028BhqLY5zvCy8dsANKlPUOjsxczfJlbOZ9+Z9
	 i8Tth7oHMWTJTDfXOPlGrrnnC5761VL8Ob2spA/iP03sWFRPi33M9kTvCaJhJvRsj1DON
	 koWS03RzevkukhS8ioQr8ZGs0Z8Ti3a155AsZZy8UmqMwVQk0eaFl1hBeCKp/6m3qDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIs0kl6Q;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDDA606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIs0kl6Q
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso10212035e9.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359851; x=1797964651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6bIiJGhPLQID6Rf4bGJt3TUnrz8lxmQnRkioIbRG6Y=;
        b=xIs0kl6QecIPv/oNp3IybOFhnLp0GgfsIeGq4gnZN2fEaYaQctqp0S1HtstDKdUXy8
         z6nAWaZPW6tJur2std2NmxMpW2Y9C7Q0X5PjDap/Us9+SAPehOKSxrhBALiISaErlKAk
         xIWyKyN4A1/N5h0KnsChz9yCaEF49NYF2PwxQOUN3qdZwiiMvy7EFxYUCj3G9V9Tqdlr
         /rsY4Dy/F+wvHyPSXHn+NRlR/Hjnlr+0uEHqdW7yztxW8sqUSuU90GtB9TPQB1/MBh9r
         J5eiPYxM0r4mi1EsItGTiBh66bkJBCoDexrTteuOk8AnaGtuoewTTb2UPqQ164hGY/5h
         EJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359851; x=1797964651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6bIiJGhPLQID6Rf4bGJt3TUnrz8lxmQnRkioIbRG6Y=;
        b=d3DRgJTqtPURxrm+SJqoYZyTp+mkv2E+4kwp4RySW9J/zoMZ2PGgMiuaA9b1j9l4rI
         yUMulvLNWXRa8HhxQtTnLlhJ4waFmaZRK6y8TOnHlbLQdb2X4mZPCGuMuV3N4bbtTUiu
         +luVzpz9por9rLifWW0lGKffn+30CUj4whcGxGfSZrBmgJ3a1Lk/Q+6GUJolzZMIdfhK
         uDFz9ouQDmjGaFLPxP47KKyBFqU84K8niX5SRcVd+E0bsjudyz4ZgCX8XxtAanV72q/E
         +HrkwO1XnwVyYEMIHuaKCu0detO7SzlHlV4AHcaHWHsZDExsDdfEGRFSvXyaYb+uAEzy
         H5Vw==
X-Gm-Message-State: AB4q+uH9jwBnsfPETqWhdvFqoK/DNiJ3aMGT17lTH7jFffxXpN0KcTAP
	Z6oAdC4DMk9OTf27b5F+99blLVFNX4Y1zFDlJou4KOOTmco8ijS6k3KPhPOSEezSZMG2bQ==
X-Gm-Gg: AZFdTZdVDplgFS+NIyJGdoKCBAzKEp6AZpzPxkSjC6uOpawX4nDdxURRTJoiU7Hy8b8
	lCscyvyhfykUhrcWygBSrR2x1on6/gtHWnoieAMyB8CpPwUSQXhNPkREuz+vkWxvWPeaNqiiwiK
	lJXn9yG4AU/lIZG94qVasJSgCN1+nKVEboKRuRir78Z5iWpZ7K0k4KdTOVAplfV7BM9hB9nZ8BM
	Pa3C3IXC8o1NJCt8OXV0EtiCv20rXn3FIl17tbjDzWD9cZuLiEHQHYYMnZ2rfokAG+Xj2uH53Ah
	why/2KiSEsjiIAn4xnq31U8TTJvbvJmJsQxWaWohJORZVR074HBzRzQBxXga9OD9BcnGBRpa58W
	DW2xZ480fm0g3E0LaoL2pvu52L8hUmT5+17wpTkakMO+VGslY2KuJOWYtwhyCFkpN/hLafqhCLT
	7YeHnmpesjLlLeRriqNjgiyfPg5wiN3jU50i8942iqdeMLJKBYxRO3p3LaA9FRZZQZvW5KlR8tD
	b9me3TMxSz8AuC0yXhTHtMKYeHrMi0WrdT84k22bcSiNBA6WXdqCouIozR5E2buEjSCp/NP194C
	MiJSbNLipP+VsPaYQGcKPwn9Fhcw9Vs4vte89i0emAJ+ltO7
X-Received: by 2002:a05:600c:3b2a:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd92c7498cmr3039975e9.1.1797359850543;
        Tue, 15 Dec 2026 10:37:30 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c67sm8349545e9.5.2026.12.15.10.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:30 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Tue, 15 Dec 2026 22:07:28 +0330
Message-ID: <20261215183728.1390881-1-m.yary16@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121553-handmade-shortcake-eddf@gregkh>
References: <2026121553-handmade-shortcake-eddf@gregkh>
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
index 1afe43be0..c5ed7705b 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1162,6 +1162,10 @@ void usbnet_set_rx_mode(struct net_device *net)
 {
 	struct usbnet		*dev = netdev_priv(net);
 
+	/* order the rx mode change before the bit, pairs with
+	 * test_and_clear_bit() in usbnet_deferred_kevent()
+	 */
+	smp_mb__before_atomic();
 	usbnet_defer_kevent(dev, EVENT_SET_RX_MODE);
 }
 EXPORT_SYMBOL_GPL(usbnet_set_rx_mode);
@@ -1170,8 +1174,6 @@ static void __handle_set_rx_mode(struct usbnet *dev)
 {
 	if (dev->driver_info->set_rx_mode)
 		(dev->driver_info->set_rx_mode)(dev);
-
-	clear_bit(EVENT_SET_RX_MODE, &dev->flags);
 }
 
 /* work that cannot be done in interrupt context uses keventd.
@@ -1281,7 +1283,7 @@ usbnet_deferred_kevent (struct work_struct *work)
 	if (test_bit (EVENT_LINK_CHANGE, &dev->flags))
 		__handle_link_change(dev);
 
-	if (test_bit (EVENT_SET_RX_MODE, &dev->flags))
+	if (test_and_clear_bit(EVENT_SET_RX_MODE, &dev->flags))
 		__handle_set_rx_mode(dev);
 
 
-- 
2.56.1

