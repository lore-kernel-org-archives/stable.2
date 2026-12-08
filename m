Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=71.18.227.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742981;
	b=NopUF514Ar3sMFlaNBRdsVUP2eCQ3jkskr1L1WA7cgCK3bN/hX20bvaw6m21ylsvhMOE
	 5liL5I+bpkQzxVd3tCQthkuS3ycV4ykw5YDGyZ2orseHB2MCTEnT5YUPkKqFpxE1A9vym
	 +yoIZ3itOBn4xcpaUyukaXLQpqUL9eej1IsDf9xOQpupuMEE3vMeFMZz+EVm/Gkkturbf
	 nyf3EKOVXtPRJ74HF7bn4tQhP/inaTxaB4pwalO9sjxmemEWPWvNgeJQmuzXpZfyUB+dJ
	 9WxUWF88z+y98k734DC0gQ0GWyWNhmip1eUjeN/YOLX5FlXN6bPXyPjBXmHgCculVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742981;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Content-Type:To:
	 Mime-Version:Content-Transfer-Encoding:Subject:Date:X-Mailer:Cc:From:
	 Message-Id:Received:X-Lms-Return-Path;
	bh=jQcAl1kAoqNh68P3l+5+U+BFDJrdWeMcaR3b3/gzfeQ=;
	b=Eea1PgI2DHIG5sLvif/5XwGwFj+uNJ9AaUj64j4htfTeCVtkzpFUO3W6bXPZPpFVlX/v
	 WT2jYo9bvAKa60Jewr8qEtI8hqe35Y6qCIP9OdEHCKrYVNk4FMBtHs06Md7Ly3OLlCbeT
	 A58RdEPX0F1Mme/6unA8hAbxKzV8VfW/FW0ttXUEDrPf6ImD4wkKbGTUEsBjFzo9u6DGX
	 btTZ+HbVl9GDdmYNKPP1WOaFDdUb3es2qQ3/Xww4cd+L39jnnxOhOg7mzmpvwv7loSKRx
	 PeX0Bjwk8A2k6CDg45SBGdxUIJqjYf28RULza+IgaylBt0eeu6QSiM/2h3hsH4mNmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=maredevi.moe;
	spf=pass smtp.mailfrom=maredevi.moe;
	dkim=pass header.d=maredevi-moe.20200927.dkim.feishu.cn header.i=@maredevi-moe.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=vf9P21cj;
	arc=none smtp.remote-ip=71.18.227.5
Received: from sg-2-5.ptr.blmpb.com (sg-2-5.ptr.blmpb.com [71.18.227.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD1D606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=maredevi.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maredevi.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maredevi-moe.20200927.dkim.feishu.cn header.i=@maredevi-moe.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=vf9P21cj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=maredevi-moe.20200927.dkim.feishu.cn; t=1796742968;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=jQcAl1kAoqNh68P3l+5+U+BFDJrdWeMcaR3b3/gzfeQ=;
 b=vf9P21cjsO0H/kfKn5FnVPsyUVExhLBAFFsrXhhabdOxtlmeNXBVjuSLJv+nCTGlMrp7EJ
 oljKcfe+CHMrh3ZrDxein+mePQn3nekDzFuxUWaU0kdyvisrYiR+HgwEwdWjiKlRbjC3CW
 Ue4hQy7CEE6sTzw+6nddmeZbSLUILGgZY0S8xecr1lbAno3rFgA9bneFrmEpt2rNeUF7zL
 UtGioqj8b7UjaajjLPxbPYb9lWvR3uCG+W3jBudqqtjans/veJoX11bhsIDv06o6ZtjZAM
 bekl3db3K62w7ezIbZXpFNeeM6Kyu3FRFFWq1nyNF4NlFflgR+OTT0hL8E6zVQ==
X-Original-From: MareDevi <me@maredevi.moe>
Content-Type: text/plain; charset=UTF-8
To: <me@maredevi.moe>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [PATCH] HID: quirks: add ALWAYS_POLL quirk for Beiying 8K Wireless Receiver
Date: Tue,  8 Dec 2026 23:15:43 +0800
X-Mailer: git-send-email 2.56.1
Cc: <stable@vger.kernel.org>
From: "MareDevi" <me@maredevi.moe>
Message-Id: <20261208151543.138174-1-me@maredevi.moe>
Received: from Zephyrus ([36.112.29.10]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 23:16:05 +0800
X-Lms-Return-Path: <lba+26b181f36+ae1960+vger.kernel.org+me@maredevi.moe>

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
