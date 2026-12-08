Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=71.18.227.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743068;
	b=A4VMub23qLXygYtanIezpnR4UG7iD/7aw9+3PIGmVaprOoOEizgiSdNkmpYR9MILnQj5
	 XiRuRMOMAapQej2HxrxcFHNvGCHrHwS762xqNgPg33GG4H7StJ9Kpz4GAH2YlKYtfHGZn
	 rbo+q4hQwk2F/xJUfrJQG3wnX8zGP8by+iSQo1kv/bGB2IwcFqQOxDSNu9nBnPEa5ttlY
	 Rob8kM/B5oZZ6CEur1PzV5qGRb6KmRD7aVJgLImo1ii/i21ES3+ciqgDKx+a0nHwgkLkL
	 D53pb/Y1wCjasEY9xkn+BnD/FFfqPZ+6rUAFNSwe0sMGqgYfWoCkm6IWkyMhy221KwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743068;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:Mime-Version:Cc:Subject:
	 X-Lms-Return-Path:Content-Type:X-Original-From:
	 Content-Transfer-Encoding:X-Mailer:To:Date:Received;
	bh=jQcAl1kAoqNh68P3l+5+U+BFDJrdWeMcaR3b3/gzfeQ=;
	b=3z5xlLy9Y0EHWPbLpJiDiOQDnr0xYa17VMXNXImrvFgqsimGB2hAdXRGqyQ83kfMBwkV
	 vrtWb82TY9AmrsTHYQTWF4/sOF1WKMuFmJrZkBTjTjioJVe1EldkeTZOnnFYe8/qIFTVS
	 syeWIcGRobPx8XJbM+pPmJEIB4NFbbD+Sl9rBndUrgpi0AZymoTUEhYdbQxH0qArjYkBg
	 KhnN5lHGp9GEcttnmIBkrn8TAOIhpbOHMTX5Xny7xL/0NEb7+Bjg+dyL+dv0V+4q4g9hc
	 eiKVvQSUyBlG48xoLvCzcU0ozIUP4z0fT6QfytST/1cQTGAbd0vkeTxAmLK1+3Am2mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=maredevi.moe;
	spf=pass smtp.mailfrom=maredevi.moe;
	dkim=pass header.d=maredevi-moe.20200927.dkim.feishu.cn header.i=@maredevi-moe.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=dZTEw9BB;
	arc=none smtp.remote-ip=71.18.227.4
Received: from sg-2-4.ptr.blmpb.com (sg-2-4.ptr.blmpb.com [71.18.227.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0B6606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=maredevi.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maredevi.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=maredevi-moe.20200927.dkim.feishu.cn header.i=@maredevi-moe.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=dZTEw9BB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=maredevi-moe.20200927.dkim.feishu.cn; t=1796743056;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=jQcAl1kAoqNh68P3l+5+U+BFDJrdWeMcaR3b3/gzfeQ=;
 b=dZTEw9BBkd57+hH6ebFezfBG/hMbMuonK68GWjxTiivhlBANzOvWj3YwN4aAqaZsPbLPg0
 YEP12QeE8zZFb1cEAC2F1mVGAlHdzUypW5uklLMOrtDmbGMldgL2v/Llxd5feXwvOu4V/d
 JAtAv2F8f3Ges3stSLfYX4NDDE6FlT0/KV96Eg6Hkm25+MboSo9KgqqIBkgLuLJ2klhoNI
 AjPYFF2DXZWlD72CXXgbrqmRw3WKmiPwXi/77x77cPSaIhBm+Sk3x+iSPYkoaQp/xD8G+b
 pRKmmEmH6yN88BFxVIgJHdfjfZ7l60IpJitHIuvGINfqIaLwjoMA/8y7CKBEgg==
From: "MareDevi" <me@maredevi.moe>
Message-Id: <20261208151726.146069-1-me@maredevi.moe>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"MareDevi" <me@maredevi.moe>, <stable@vger.kernel.org>
Subject: [PATCH] HID: quirks: add ALWAYS_POLL quirk for Beiying 8K Wireless Receiver
X-Lms-Return-Path: <lba+26b181f8f+aff24c+vger.kernel.org+me@maredevi.moe>
Content-Type: text/plain; charset=UTF-8
X-Original-From: MareDevi <me@maredevi.moe>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.56.1
To: "Jiri Kosina" <jikos@kernel.org>, 
	"Benjamin Tissoires" <bentiss@kernel.org>
Date: Tue,  8 Dec 2026 23:17:26 +0800
Received: from Zephyrus ([36.112.29.10]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 23:17:34 +0800

The Beiying Tech 8K Wireless Receiver (372e:106c, used by the AULA
HERO 68 XS and related wireless keyboards) exposes a vendor-defined HID
configuration interface (interface 2, usage page 0xff60, EP 0x83 IN,
wMaxPacketSize=20).

Without HID_QUIRK_ALWAYS_POLL, usbhid stops polling EP 0x83 while the
hidraw node is closed. Unsolicited receiver events accumulate in the
endpoint FIFO and subsequent configuration requests fail with repeated
"input irq status -75 received" (-EOVERFLOW) errors, causing hidraw /
WebHID clients to time out without receiving ACKs.

Adding HID_QUIRK_ALWAYS_POLL keeps EP 0x83 continuously polled,
eliminating the -EOVERFLOW errors and restoring reliable hidraw
communication.

Cc: stable@vger.kernel.org
Signed-off-by: MareDevi <me@maredevi.moe>
---
 drivers/hid/hid-ids.h    | 3 +++
 drivers/hid/hid-quirks.c | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 85902527f..93f691b2b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -275,6 +275,9 @@
 #define USB_VENDOR_ID_BEITONG		0x20dd
 #define USB_DEVICE_ID_BEITONG_KP20D	0x5159
 
+#define USB_VENDOR_ID_BEIYING		0x372e
+#define USB_DEVICE_ID_BEIYING_8K_RECEIVER	0x106c
+
 #define USB_VENDOR_ID_BELKIN		0x050d
 #define USB_DEVICE_ID_FLIP_KVM		0x3201
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index dbc40bb9c..ebd95a337 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -47,6 +47,8 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATEN, USB_DEVICE_ID_ATEN_CS692), HID_QUIRK_NOGET },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATEN, USB_DEVICE_ID_ATEN_UC100KM), HID_QUIRK_NOGET },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_BEITONG, USB_DEVICE_ID_BEITONG_KP20D), HID_QUIRK_ALWAYS_POLL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_BEIYING, USB_DEVICE_ID_BEIYING_8K_RECEIVER),
+		HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CHICONY, USB_DEVICE_ID_CHICONY_MULTI_TOUCH), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CHICONY, USB_DEVICE_ID_CHICONY_PIXART_USB_OPTICAL_MOUSE), HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CHICONY, USB_DEVICE_ID_CHICONY_PIXART_USB_OPTICAL_MOUSE2), HID_QUIRK_ALWAYS_POLL },
-- 
2.56.1
