Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328433;
	b=MTR1KDr/p/9x4za/80Y6HoElsBeEEWWQp3vry8oxHI2wP08RLiX4MlOUsGteSVbTZpGj
	 uHRbGF2ta1AL1No3TtPyDRdnBZd437NYKY/W5eb12bxUv9m1wh92woxOI9dBY1y9wrs33
	 +cRaI3ttyFSVVs0uDCL1KqN3xRNzZF6vWehniTGuMsQ2a5SEUIhXBfTyu72f4rvsG2rc4
	 oowPwkr315mCaRraTSvk2vljbx5BSxWtjfh8PNSGBDRFdiD5ceoPos5/J1/Ud3xr03jBh
	 9Ddk9TlZxc1FfcvUZUvbD8BE+n2ifJEQ2qq0s3p1k+kDchAQKhqK0hP1p4QS8bghoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cvnmeLbcFwlgqlF6HhjmerWJ/LkCcdElh81gsrh6jVc=;
	b=A77QpoTB5cSi1I+EUsTwC3WDs8eaa1trv1OwWJ0cklmPiFjhQi+qNYyKd02s74DFVIEM
	 QoRaDfr100qs3712ck2JBEPEOmQZHh/ILvX4/mFuo9fvlayQ5UNqZMG3TilmCAwyw1xvo
	 Fye2TH6++QTVe0b9pWQPci7iysfNkpKVIliOjsS821P/mXcqlL9Zg9BSsaA3qQgYp7TYy
	 Dm2NDXKcMvQagLcplkva6KQfiIjJLj2IoO6Xa0WMI0yaeUwF5NYhSZSI1h5ou9b9XX80s
	 69uUHRb3x0h9QAeVpySf2Qp9m5c2NdFgz95f7lEinJsDpz0WzHyraS5QulT5fFZ2YKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HTNHz/YW";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108B5606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 23:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTNHz/YW
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1144568f8f.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 15:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798328431; x=1798933231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvnmeLbcFwlgqlF6HhjmerWJ/LkCcdElh81gsrh6jVc=;
        b=HTNHz/YWYps5VezMqiKLIkxri15/WJfm3Pp2ZI4srJQx0JPKgXFl8qwLVwDDmfGt09
         HsjPhF8/BsOu2gzUogT2Wkn8mb2UhW11KEuncQz7gVz+pz4nU9T7595Hb0svfzWqc3TJ
         iRCTY64/08tK0qs6zLjkZIWjl7mUA5MNKSeSGd3C3Exu9BmhAGy2acvfgKC+vaCXe/V5
         UPVbxhjLfCWCBWrDbZPhBGPSo0KJTe/MIEe9s82TvDwrwq04QkUVMwxt2DVFCZP19mxY
         S6yABxtCb7uy127d3p0wN0ljJfwDjyF++sX2dn2DtOW8xpvUL2YC1r+4xIIUFyCVxv05
         dt7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798328431; x=1798933231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvnmeLbcFwlgqlF6HhjmerWJ/LkCcdElh81gsrh6jVc=;
        b=a0mhZsGB2sc9lepSHfLOXm9Fl9f+DRjC5u5fn8HZkPXzpVW6uIbYzF5CvB2PYi/j8N
         XN923U+2EWycWns5UdFqI+WzirhcPnfOXmYLoXAtty7cjHoRELs3BjgWaY8IloQ7VZVD
         DXvO+32pLAyYXMH5SNTLEL4UdgAGq0nooO8G/qy7Q1jc2tL8Jnfd2Exo/hDH+uvkvH5L
         WoCuZ8j1PnQ9tJF8mUlPWTVvZ+J3ys8Nn3THiP9911bw7OsCXtbkX0LturDE09w+0VKW
         qulANHwqsQpyeyQ3uQbFjJ5xHMdVbeM6fsm9DSNddCXQTgG8QZZ/y2jM0/8K2r3LKHsP
         LE9w==
X-Forwarded-Encrypted: i=1; AL+hErHhnYPnTnroGhW52QyNvMsLrly8niE8O/BzBErMav0r2t1M8nV7iWELPx6aWpGp2xDLWm/cr78=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvfcsp6FNXV+HSrFNi0bVcpZNPqQ6Cn1gM721FjMdpqC/xWgnC
	2+Qi7SjeHoJX1Q/e8FtUAjdxpJjTkyueEXoc+mxhxu0BLOrGcwPyBTSz
X-Gm-Gg: AZFdTZfq622wAkQega5ArW3gBWn2mCCeJPw9H4xcV0LFI0uu3E8rh9cs5nDMBwPLKcB
	JbPxdKHveSl7nmyg2PcU5US64bwQwOnJ3+NdxDHL2tLs0ubGpg4/yq55sZmLdVT2uDhI9/OiPtm
	HYnJ325J/HbhdkpnlNX8bMMiIem3ACZszUzU5AOfZRSLisiyNGzsukztgZmlZgM1akosR3RPj4M
	Sk2tJa0XMgU68/73EwyngwWwy+qy4fWkhzgz3/0EsHPjKIX861yY57MZbnkyzKZKcgcdOeBuT5l
	hO656vjowg2wQ42+V9j1F6yeMW0EMO2xjLGdm59li9zEQ8p5GZHQ7JWGGCwEKPmhD2V6pa7GHyH
	31qw/UZeOjTMuTrNAVw9rb5BJav+rbz8vV8PKwf7EvNqKkEwSubHAL/8hD0waw4pgkUKf+xmZYE
	8of2gwq+jyL7lhkw5d6iT3sxrwJXwoYxTOktEmsYj2Tw+sdxFy46UkYKuAlAVxa7/H6lho2MYOl
	kuZE0lpCIkXma1bXKqFkfbwgvqj/Va8nWZFlRgYq18Ri/nYUwxG9K4drtTRAFRjdG61wp/jrU+K
	e355+SYv4xdLU7sS8nCsjthYych50/AyOWlWlZRXjFJIFhx+MCyvDi98DOTsbMGcDxiqO/JIOro
	83iFdFRzSWw==
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr24552902f8f.39.1798328431204;
        Sat, 26 Dec 2026 15:40:31 -0800 (PST)
Received: from ubuntu (adsl-210.109.242.92.tellas.gr. [109.242.92.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm25652263f8f.36.2026.12.26.15.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:40:29 -0800 (PST)
From: Christos Komis <ckkomis@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	1971701189a@gmail.com,
	johncarlo.b.austria@gmail.com,
	doublej472@gmail.com,
	Christos Komis <ckkomis@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] Input: xpad - detect protocol for GameSir 3537:1004
Date: Sun, 27 Dec 2026 00:40:13 +0100
Message-ID: <20261226234013.11002-1-ckkomis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The GameSir T4 Kaleid and the 2.4 GHz receiver of the GameSir G7 Pro
share the USB ID 3537:1004. The T4 Kaleid is an Xbox 360 type pad
(interface ff/5d/01), while the receiver uses GIP (ff/47/d0). The table
entry for this ID hard-codes XTYPE_XBOX360, so xpad drops the input
reports of the receiver and sends it rumble commands in the Xbox 360
format.

Check the interface protocol in xpad_probe() and treat the receiver as
an Xbox One pad. The T4 Kaleid is still handled by its table entry.

Fixes: 854d2233de0a ("Input: xpad - add GameSir T4 Kaleid Controller support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Christos Komis <ckkomis@gmail.com>
---
v2:
 - Check the interface protocol for this ID only, instead of using
   XTYPE_UNKNOWN, which also applied the unknown-pad module parameters
   (Sashiko, John Carlo, Edward)
 - Mention in the commit message that input is dropped too, not only
   rumble
 - Add Fixes and stable tags

Tested with a G7 Pro receiver (bcdDevice 1.47) passed through to a VM,
with this patch applied to xpad.c from v7.0. Without the patch, the
receiver's GIP input reports arrive (0x20, 36 bytes), but xpad generates
no events. With it, button and axis events are reported and rumble works
with fftest.

I do not have a T4 Kaleid. With both devices emulated through dummy_hcd,
the T4 Kaleid works as before and each device gets rumble commands in its
own format. The unknown-pad module parameters (dpad_to_buttons,
triggers_to_buttons, sticks_to_null) no longer affect either device, as
they did with v1.

v1: https://lore.kernel.org/r/20261209003950.23093-1-ckkomis@gmail.com

 drivers/input/joystick/xpad.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 86f4e756a7fc..db11dd5d6ef5 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -2106,6 +2106,17 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
 
+	/*
+	 * The GameSir G7 Pro receiver shares its USB ID with the T4 Kaleid,
+	 * an Xbox 360 type pad, but uses the Xbox One protocol.
+	 */
+	if (le16_to_cpu(udev->descriptor.idVendor) == 0x3537 &&
+	    le16_to_cpu(udev->descriptor.idProduct) == 0x1004 &&
+	    intf->cur_altsetting->desc.bInterfaceProtocol == 208) {
+		xpad->xtype = XTYPE_XBOXONE;
+		xpad->name = "GameSir G7 Pro";
+	}
+
 	if (xpad->xtype == XTYPE_UNKNOWN) {
 		if (intf->cur_altsetting->desc.bInterfaceClass == USB_CLASS_VENDOR_SPEC) {
 			if (intf->cur_altsetting->desc.bInterfaceProtocol == 129)

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.1

