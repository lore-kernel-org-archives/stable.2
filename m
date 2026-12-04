Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417520;
	b=m1JnfIcWZ+HwKhn3Ob+JNbAonGIX5o9n7awbwkqMWs2ntAc0SlwzEe7fFU6IfpxscEqX
	 0Y6YHM5+pRFirexTwlPX1EwM7nuarUeUp0YhmNhQDrsnIaa4aGKbmBnIsb/M6G2Z6osjf
	 EwGR+Pa6HPRA5g2QyzAkb2XWoT8jUKZadOSWzSeooBOUW5cm2aJ+CZOp376A3qfDU+bhL
	 34KCQsaCurYg2NBsZNRbyDbVYRJ+R4LkK+Y8xsIrq5jKvWeFHsykihPYCQt/ach0JhxTF
	 cIOIc0bxgOlyrdwg4rKAbGrQB4c1kLldmv0d4YtaZqGU4FmWySFfqv6RQ00Si13PnGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
	b=E0vnkbf5RjQS3Lt8rLTsabaP7IYxFDXZVqPjGrr3CN6blvvPNDIlJ7diQjn6mXBJc4iu
	 5QValEh3MQb730YuYdzwBzDBRAsExeggq6UXsNC9/YS3Xn3SbCZIICYeWTcHWsScDuCdp
	 ImcsEMwyIEHy8RelE3kEe6A6atM260dlJizfM1uDWsrZGFoyfkd3HSPp3ngM5uLsS89R4
	 xPm9qnKN3iHHdTTV9PyP6bOsk9onrnqZzk4E/IPuKEabbSGoBfiafjRoq9PAbvVU9BGNw
	 TaSUcHKulLIA8kPA/EJkPeQNOMtz2rAO+rVLTK8UsBz8Uq+KBLpkYCCKOVJ+VDfKlBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qIyfdq7K;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC144606A339
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC144606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qIyfdq7K
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1772688c88.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417519; x=1797022319; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=qIyfdq7KtPcn6tcpup1LPcDc9uYl5dppSKDM9CPopW353Ax/sLbxSDknAWcJeZ+Mja
         w361IznW9ZpKvJrsv9aEgQ9NwQoWD+VaulEZf/35RUPI0xBPpSFF/Sl0jyZzUrwdyzO4
         3W0c0PYNL62BDIQFK33Ja7tFCXz8yamy1KhSsGLpr0yBkJ7tt3yi9KhrI0QWvYfRFjDV
         02cP+QlYyMPamL1+PTdg2gAkC/6kUHNGOznb10TN2A4BNzj0qaiDDjPLYdvylG9wDAEO
         Mn029J1BQ6e+WCh78/uaWH9/ekE8A+Iuvh25ib4fJcTiK4ivrFc/Ieu2wgZqs2XxLV0z
         c0KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417519; x=1797022319;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=cCSaQD8Fua37GY0hlQvlvY8ktVYlixC6h438OEW+Y+a9jogHwByXA9joe70cWGmvW3
         P0Ej5+aq329eNSb/UClshFS42q+JJ8CYvEUqJvgqbphphwAwH4ZrMRk1IqsKcTa+2NCQ
         8fyBwM4g59KFP5JIw1rgF8YtwVMDO4rSGkZiFx9ot7Q+0QsIfQRJ6IGRdotzeB4QBj32
         mIaU10bpFEIp50eQjUwbhe9p7tV3KQ1pP/WN2GrCW5r0ZjJcnSqvXeH+U41B2qAMvKrR
         km3ePmBDFb0jyRJdGsHKwBrE5eqiHo52PDKtOl+8PVlztC8R5QDvCXI7U5ovyRpxoh1L
         M48g==
X-Forwarded-Encrypted: i=1; AL+hErEQM5UwhEZC+COYxj1bQs6phvtAb9vc0CuaT1VuW40hJMiXkR+iJaMCnAfTy+RXMOScxeltMjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WB6JqDdBb+HxdcNTgTN0gwfhhxxfe1agnefMSn8Jtlv88+wIB
	roQrbwC2mydEtRVhP7lpN7KbaHasZff+OtvAcCwE59yB44uvKGZZvIVMV5EG61w2dSv5YzmTLy0
	c+A==
X-Received: from dlboy11.prod.google.com ([2002:a05:7022:128b:b0:1b5:9bda:4c97])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b
 with SMTP id a92af1059eb24-1b5d71035b9mr2631603c88.10.1796417518769; Fri, 04
 Dec 2026 12:51:58 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:37 +0000
In-Reply-To: <20261204205138.874599-1-elkin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204205138.874599-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204205138.874599-2-elkin@google.com>
Subject: [PATCH v2 1/2] usb: misc: usbio: stop resubmitting bulk IN URB on
 fatal status
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_bulk_recv() unconditionally resubmits usbio->urb in softirq
completion context regardless of urb->status. When the bulk IN endpoint
encounters a terminal status such as -EPIPE, -ESHUTDOWN, -ENODEV,
-ECONNRESET, or -ENOENT (for example on endpoint stall, disconnect, or
usb_kill_urb()), resubmitting the URB causes either a tight softirq
resubmission loop on persistent errors or a wasted submission against a
terminating URB, and zero-length completions also inspect stale
bpkt->header.flags bytes.

Return without resubmitting on -ENOENT, -ECONNRESET, -ENODEV, -ESHUTDOWN,
and -EPIPE (matching usb-ljca), verify urb->actual_length covers the
packet header before checking USBIO_PKTFLAG_RSP, and log unexpected
usb_submit_urb() errors.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee3..6142a32c18a9 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -239,17 +239,31 @@ static void usbio_bulk_recv(struct urb *urb)
 {
 	struct usbio_bulk_packet *bpkt = urb->transfer_buffer;
 	struct usbio_device *usbio = urb->context;
+	int ret;
 
-	if (!urb->status) {
-		if (bpkt->header.flags & USBIO_PKTFLAG_RSP) {
+	switch (urb->status) {
+	case 0:
+		if (urb->actual_length >= sizeof(bpkt->header) &&
+		    (bpkt->header.flags & USBIO_PKTFLAG_RSP)) {
 			usbio->rxdat_len = urb->actual_length;
 			complete(&usbio->done);
 		}
-	} else if (urb->status != -ENOENT) {
+		break;
+	case -ENOENT:
+	case -ECONNRESET:
+	case -ENODEV:
+	case -ESHUTDOWN:
+	case -EPIPE:
+		dev_dbg(usbio->dev, "Bulk in urb terminated: %d\n", urb->status);
+		return;
+	default:
 		dev_err(usbio->dev, "Bulk in error %d\n", urb->status);
+		break;
 	}
 
-	usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	ret = usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	if (ret && ret != -EPERM)
+		dev_err(usbio->dev, "Submit bulk in urb error %d\n", ret);
 }
 
 int usbio_bulk_msg(struct auxiliary_device *adev, u8 type, u8 cmd, bool last,
-- 
2.56.1.987.g2ec0ab4260-goog

