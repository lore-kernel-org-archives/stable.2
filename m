Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133645;
	b=VIaIaLDVfXw0jvYGoqAZM9Nq7cvOjwJNTT270O3Ol1W+5HUBBHm4M6Q6BoUlTfKr3reP
	 5ixcOfdEgxSQaBOetcnktGgQdAERU82mVG5Rx9sj0+yI1kD3wDUg3zwouRIAuDXX76cQK
	 FBANOVmvHrrh5hkZHhPU9bi43YXNgEFvTuOw9EmSh2aRifNiqqX8omf+1H2LH9xb6wVMc
	 PGzBHlJ3mfwo4KxzVqFVA3EfRlgCb81bqYRWcljS9ooRyrGrPS9W4xEyKdZqSAomaaE0b
	 MOipJ5V3U3NHvF71jzq4EUt0XCmGhawb49jS8SeVi7ed0Cucm6l3UEKNSSY8zqEkpeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133645;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hpNb806O7w4ZiyAiFal9EO0zUdh/YZZc2Mq7+frRmw=;
	b=Hl/HVPCxwjpEb8jtMM9hzXAEUjousbcr1qS9cr06KCgGg2jVViSH7G24Uz59jL2S42eX
	 6vCRdIVTIb3z0nSTXQoxzDvtWSvn90ItxP8vLlg9PnZ95yHY88+flBe6lYncu0vUVdkaw
	 Kf58L+cSdrB5oGAsY9f4dcqnNHIYstMhQS6jwQ6pDzGeAeugos93GXtMOlroIJ1nIugin
	 zWParsXuafUyDjg60R8Nut/hdOUD0zPvzLNhPjxrXR5SfKUId39cauFMCXW3JqzELeSR9
	 V6J8W/USdp5j1Z4GWe4vDeO59lb+KAwOT6LXxW9f6a05ctdKl6/nZDY2D8rXp3ydCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="vF20S3/x";
	arc=none smtp.remote-ip=95.215.58.4
Received: from out-4.mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C8A606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vF20S3/x
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rfvrJVvVTB6T57QjYHvj4xseqf09a2ntG01YCIwViYI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798133642; v=1; x=1798738442;
 b=vF20S3/xVV9JvGMt4YkpYx2xFZqBqKgCWtrjjcRinWw2bwozrtEztQla1hf46uyOThIHfYXX
 C+aLBY/KngOwi0DK+lO23swbXajXFcMisdmOYyq1xTRM5TlEiSlzoiAZUuBUErgsPzWpkINTOBy
 n0XwMcwW79/jk2ctxQzQfcAc=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d524125699ef9f96;
	Thu, 24 Dec 2026 17:34:02 +0000
X-Mizu-Trace-ID: d524125699ef9f96
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] USB: quirks: Reset SanDisk U3 Cruzer on resume
Date: Fri, 25 Dec 2026 01:33:28 +0800
Message-ID: <20261224173342.14067-2-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
References: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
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

A SanDisk U3 Cruzer Micro (0781:5406) stops answering bulk transfers
after a system resume, and the first READ times out after 30 seconds.
Today the resume fails before that, because usb_get_status() rejects
the 1-byte Device Status reply of the stick.

A reset gets the stick working again, so reset it on resume.

Cc: stable@vger.kernel.org
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 90a79126874c..354162298592 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -400,6 +400,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Midiman M-Audio Keystation 88es */
 	{ USB_DEVICE(0x0763, 0x0192), .driver_info = USB_QUIRK_RESET_RESUME },
 
+	/* SanDisk U3 Cruzer Micro */
+	{ USB_DEVICE(0x0781, 0x5406), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* SanDisk Ultra Fit and Ultra Flair */
 	{ USB_DEVICE(0x0781, 0x5583), .driver_info = USB_QUIRK_NO_LPM },
 	{ USB_DEVICE(0x0781, 0x5591), .driver_info = USB_QUIRK_NO_LPM },
-- 
2.56.1

