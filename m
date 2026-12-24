Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109069;
	b=QfbVIUGPC+5mJG2uAWKBsp2g3HotH2iIq4Uv9m+awRBYheNsEZJ/DUitOA9KZjVDMNrE
	 ke6UGtoN23wm8R82EjYRWYzmHJqDhe6we7dHWUkGqcHMT9U3fbkovx4FLzUjLK51fCfkP
	 4pCwFkkb4KM6y4O9PdqNVyFNTMtOFDcribG/Ou+9r8ijcvVrT5sCK0vgESt7nEudj9R4A
	 m6znjdpyiqbPibcneVEaJ28my2Ek99fmn3BGamdlmdJWETRCsvBuZ/lMu0AAaOZVILvgt
	 orymtCk7bRN60ftL/HmOsH94D4EK1ExpwZFhxKD5/+K4zl7hkt5vxTBu14Sw81L44ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ly6Hi8xpK1hAD2cTlTHcNmOAEd36H7glfp+F7M+RB7A=;
	b=1HonStYtsSw1nNGoKazTdwz53s+7auC8e2xL71OC+Gh+kDVmQsfrsErQGOpyEfURf34p
	 w/Eawgskn9e0laz3yn3D0F/L4rrcAft5TPL5cEzlKoItI0KhSpWyZTeb2C59567z9kwdH
	 tgpsklZX34CJTZtRvw7J9LkF21jT8vt+nw51ENGXyx0+eyZlgD37JRZcFPNXfn4YDVSBB
	 idtV0Kff/zlmR4Z1bQp44TifA+JVMghNq4XLHjx/raV8kDqzMQh96L4m2dhVy3Pzq9sL9
	 nL4PJ7AdYk+SAEqy6mCE76hRV28KrtEReASSPtCut3YSpYmUPAKwrt+bd/VnODfr5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rt-net.jp;
	spf=pass smtp.mailfrom=rt-net.jp;
	dkim=pass header.d=rt-net.jp header.i=@rt-net.jp header.a=rsa-sha256 header.s=google header.b=WJxgMLJd;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946F9606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rt-net.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rt-net.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rt-net.jp header.i=@rt-net.jp header.a=rsa-sha256 header.s=google header.b=WJxgMLJd
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so4353477eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rt-net.jp; s=google; t=1798109067; x=1798713867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ly6Hi8xpK1hAD2cTlTHcNmOAEd36H7glfp+F7M+RB7A=;
        b=WJxgMLJdQqgz/L7d7lUtXjENvSZrDJ0gZOvVk88UgSvXyzP9ZyFMaQXBqaKXIHXMmy
         aKPew3Oqqs70xvhUj5yu3lofp3JUTtsDOtWakOGFv22ryRt7OxWJ7nCVlzEtIYgO49Sn
         MF/yiy8Qr2fcIbCjRNCu1u5khuhqQLYAefCw8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109067; x=1798713867;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ly6Hi8xpK1hAD2cTlTHcNmOAEd36H7glfp+F7M+RB7A=;
        b=Q29c1Jk0GNcgsyh6WoqiTQxNFCHkIIOmHJBevyA7WVX2LwQn/Kb51G9SU/jgmkcSDG
         wRpdPRMH75sHUo+z1t2EwjRChTrlyrQVtnwioDsWfEGAOz6CTD0UNXWFhoJohMhxwduO
         A6XMmczQSYnbt5UIGqRLLEa0Kac2Tuai21oAM0E5xiCJhosDNIus68yHWdJtrhQH2juH
         C0uVA3Y1TKE9p/0bJofofLCfrH8CBHKvB3XmJpb7jj/VW9sM7WZhxGLIPShgNnJZ3PQi
         FecBMhgxa3A2oSCGOG4H2frTFuzsxzZIS9reHTZtIDbitM5v+u4+4AYwOIq9snOMHKjD
         lQ/A==
X-Forwarded-Encrypted: i=1; AL+hErGHZIxv9QOL9pEjr1muN4HixlTp9gh41a4aOoiyB4vyhqimgHGS02Kypf+G2RLpBq0d9fpKcFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKsrhY3ytUSiG7EcXToJlsU0ZACDmr+a6di3vsvsir83YFXLLY
	+Yvb5/YSRGAxGurxyKq4vMLDEJlXnSeQ8JXWR0RPXvPOc4ZYjs7mUcnSy3KEuFLbpl61ZKBdJq5
	DG4Vr
X-Gm-Gg: AZFdTZc8Wp9TPzW1tkTv8fRxToZWROVNDPTXc25brf9OdiUyM9QheGnTKVik/OImHcI
	CZbIkxnThrJ6H5kSRhbwZmzXHBonpGytn4CEWw+LYV62p9wKNlRQOheE7XO0xcebTVJv3tyjMZk
	Gkwh4nXeCtIHlBnv2biipsJV24NLGJyZaMvYQizXRlvoQ0xJi7im6ZKsDMEKHchw/V8J2AhE+u8
	AhA7DrrlE+MFBWYVfgUISXY2GDlsRD2Rdp3nTFi7vX+rfz+w6mOillPWosFKYHKooLiCWA0jEMk
	EjtLDFMEwMgglGJFUIHkxB/zSfyrOjevbDzqLNrZ4ryzMnzynAdCDJ7FJbh870ul4bJ1sB1WYrQ
	a3z56WR6K8t2yOk1HSdn611pugsgolcd0//HH8VkzwMYcw2/6SGsqo9vMkN2UTN9GJz3nTT65Qk
	zP8IfM/2Bq5rFvAOj7t/WrlCWTZn1g8Gp8v7309b3myK/fXz9uj0njYwd3q7RXbvZdF4KU4wUEJ
	GTBcagdzBip5hptSuihBZ5XvXOr4stda1GRRiBCIpuxZ0MBg0vcaZc8AGYFrdvNW2s2h9h1s3sG
	ogs8h4RTkUJZNkKBwrfITY2rvh+ckyfneb77k/QZbbdgdStIKoacQyErIuh0cgpHqUmUyA/CoEA
	Yx2whD3fx2W9WA/fRO0HLtd/V/A==
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr11186537eec.31.1798109066518;
        Thu, 24 Dec 2026 02:44:26 -0800 (PST)
Received: from raspberrypi.flets-east.jp ([2001:f70:f61:7a00:e65f:1ff:fe91:395c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm52797268eec.26.2026.12.24.02.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:44:26 -0800 (PST)
From: Noriaki Nakagawa <n.nakagawa@rt-net.jp>
To: mkl@pengutronix.de,
	mailhol@kernel.org
Cc: linux-can@vger.kernel.org,
	Noriaki Nakagawa <n.nakagawa@rt-net.jp>,
	stable@vger.kernel.org
Subject: [PATCH] can: gs_usb: add VID/PID for the RT Corporation RT-candleLightFD
Date: Thu, 24 Dec 2026 19:44:04 +0900
Message-ID: <20261224104413.11444-1-n.nakagawa@rt-net.jp>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the USB VID/PID of the RT Corporation RT-candleLightFD, a USB to
CAN FD adapter based on the STM32G0B1 which runs a derivative of the
candleLight firmware.

Tested by applying the same change to the v6.18.34 driver: the adapter
is now probed without registering the ID via new_id, and only the CAN
interface is bound, not the DFU interface. On the current development
tree the change has been compile-tested only.

The patch, this changelog and the test script were prepared with the
help of an AI coding assistant (Claude, claude-opus-5-6).

Cc: stable@vger.kernel.org
Signed-off-by: Noriaki Nakagawa <n.nakagawa@rt-net.jp>
---
 drivers/net/can/usb/gs_usb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 2561bb0fb..f28e8a743 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -46,6 +46,9 @@
 #define USB_CANNECTIVITY_VENDOR_ID 0x1209
 #define USB_CANNECTIVITY_PRODUCT_ID 0xca01
 
+#define USB_RT_CANDLELIGHTFD_VENDOR_ID 0x2b72
+#define USB_RT_CANDLELIGHTFD_PRODUCT_ID 0x0016
+
 /* Timestamp 32 bit timer runs at 1 MHz (1 µs tick). Worker accounts
  * for timer overflow (will be after ~71 minutes)
  */
@@ -1821,6 +1824,8 @@ static const struct usb_device_id gs_usb_table[] = {
 				      USB_XYLANTA_SAINT3_PRODUCT_ID, 0) },
 	{ USB_DEVICE_INTERFACE_NUMBER(USB_CANNECTIVITY_VENDOR_ID,
 				      USB_CANNECTIVITY_PRODUCT_ID, 0) },
+	{ USB_DEVICE_INTERFACE_NUMBER(USB_RT_CANDLELIGHTFD_VENDOR_ID,
+				      USB_RT_CANDLELIGHTFD_PRODUCT_ID, 0) },
 	{} /* Terminating entry */
 };
 

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.47.3

