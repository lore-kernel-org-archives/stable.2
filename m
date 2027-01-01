Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762679;
	b=oMN3QsUL4OtxmWlwVHmseoTRb1jVbTLICv1N73mcYH+1Wsd7BMV2hcRhK/YYlYxoYOUS
	 CRwNag1+rDReYieyc4I4D19YiwkpcX0OpgBc5XU+M5XDQOoPfkDa1L4eMZRiS6XfNbAAV
	 4skgCfHP6p57R67y4wc8DTAp9qQFUcYNQwMEt7qlHgISE1xHpr9niYkSNsz1V/1Yb+we4
	 b9nU/aLBpX4gQEEMwwYTmYayEaRygEOChk25D0IlAUuOI4LlGYU/hElbEK+icGhS8N0zs
	 PYWrZoPPBMxU2TGGkh8Ygl/d/Av9ifgS+nT2rpcWs6AvqiZwvxpjT9LgzHttQHZwaTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
	b=OsE2eaaFuejlxvjZUqNcUMHvkMOVzYMxApDTr+YxNpKcOh2T8nQSz9SmKLYmyg94CxsB
	 8R6r0XFxTovToi3I6TRYlCggkHwQeaKzGSBJf0vNBR2eP049ukBgFBIbOdxuCc/E9T+B2
	 3QMlIKOWjXzOk4TKy6DBtpWU6D3cw6YzOdxGgEPIwysXZW7tJmYzbl8ZezPX0b/ljkr4o
	 Fp76xGEMBR+0Wxo+/XcQER+7kylsxfEvlmg090o7QhOVsPL3CeJ5SUzJtwaEVAPjK/LAG
	 4Pfb9TnTw5j0xnA8WPNePBo+QOK7dPR9kXD9lIEIgpHreR6tE9vy/YFhhdmmyHsj7Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI41BuEq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3EA606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3EA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI41BuEq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so2336995e9.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762677; x=1799367477; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
        b=zI41BuEqr57awQJzxQPwL65Iw4s1hm1sviTLOFizfNE4Ao3x7J2WFCrYaaJMu9fYPE
         wdg/CRtQW6lEkvGIIULAPy2mUG5ShC2lVMQ7Vi+uVCh22nwBMeX/Zxwh5uJE1S4sCSl6
         2b7HMKAB2qoxghFeAuFr1rnmmUCfQsP9D8bbHlpeeHorpT2/r+cmA7RSMxAFjyF5+Rq7
         Q+Aotl0AXzvCzVe2jTBZh8uQ1ynW/ztXVknP2FEDAMFEwXv0ASIAtJ9bMqfZeFYSTDNB
         4zb/9KKykFaz/OL6zD3FUx6ebrcjXOGZkHUDBHKmWwFJcTUyJGw67N1CJy7nTzkmP+yd
         AXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762677; x=1799367477;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
        b=ZzrwGZ93yYPc3mM5oPWfT0u1urPQaCr7DyNkPvp877Q6PHeBuzUh4Yu6EVDUan2Guk
         NQtxrSg8MZjoydZ76/6+VXPKExdCtrYme6o4hdy24B6SRr/4h7SR6zKwxNd+ebMixoM3
         lz5mb/GxCSEl2QLLyG1QI4a4IYs+F/s7O1Q1tuB+yVDqQuBDIRaECqJlqE95cDG3bC80
         jcIopeNamO04SDl8i8/G32tv8OM5PYWj5fcWrA75p7u60qBJ+Uf1Px0Po3l1xm7WyMtH
         5yoALP97FcgdWtRuCRY+UZ7cUS8ZrRtRtgd3XU6OB7aTSGHNmV93/5iK/o/fb74EcCTB
         ceQA==
X-Forwarded-Encrypted: i=1; AL+hErEkmkqLXYGvsfCqR2D8NxvbKtRv6gg+bPevhopNlyvMJHYyHbrfWpXf07zjp9gWGJ0hbkOLFjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgC+IfrUJEGS4kHmaSeygunz313iPC2Li8IILk7/xd1tiQmlh4
	QDSdDFvQXb93kAT0Q7tKwux+DHYPRVQZvzIvey4u6hA9jwUepysVnpDe
X-Gm-Gg: AZFdTZctrFMl8IpsdMos08v/GEzXjWzUoPppUoH8nmvrJsdX/3wPFUKqvZmIjuAYZnu
	t8cni+hZ2qM72GVDMswugzPnxL9lLpV9zb551o8ruJtZCTklZOSB+rXSyoH86ifleUP22AOdBbG
	oZ5/PlwuBkIH5l6a02oyg8CP3N0BVq7EkZn9d2l7tNexrYrqumLv00u2bojnzB3toHJUr310BLN
	Rm/PRCPD0K+l9Pb04UzXd7kGw4oazTIWHEwt5F9ckaLwwYJFOaCO+MQgs67vq/Ybnk+toXY0tKW
	VK9g2UldtD5VFBfPKgtEYuDWclFrS1Xph5p/KeF6Z66HtjK5KpuD0D5ggurl8dk3IEHQudIWL5x
	i2i5z7IaH79bLMwz7brNt7ryPuiEbk3h9wZfM9ulSKy43M8nDB4ijzfxrG7aS7YJCWxo8IX7QlQ
	GgJJtlD585LxCJ/7dmGIm1M5OUWDj9JQ9AyWdOjAvkkFw9WJ61ENrmooC55I28b05zfifKi/Fqx
	qJgbX8Jo6nHzwQuSjT93+WvoeqUTn0LAaX9mFKRLGbRySJyw+bznLOAhv9/zeL15LkmoRC6wpj/
	YtLQqThfzDZWCsS5p2BrR1lshi7+6KT9H+krBg/RE5NZWbS51u/Zq/0ngA==
X-Received: by 2002:a05:600c:8b6e:b0:4bf:47a0:a121 with SMTP id 5b1f17b1804b1-4bf47a0a3e0mr64151115e9.26.1798762677550;
        Thu, 31 Dec 2026 16:17:57 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm151397605e9.13.2026.12.31.16.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:57 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:51 +0300
Subject: [PATCH] usb: chipidea: udc: check the endpoint number of
 ENDPOINT_HALT requests
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-chipidea-windex-ep-v1-1-a5f7c1229bcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSGEdMfBXjAtsfGBa1aeWSE
 N7dqstvcc5OGcmQ6VbtlLBYtlcoaE4VubELA9h8MUktbSPnmt1o0Tw6Xi14bIzIclUV7VUv2lI
 JY0Jv2296f/yd5+cE9/6e6Dg+Jrpuh3YAAAA=
X-Change-ID: 20261230-chipidea-windex-ep-274424f44546
To: Xu Yang <xu.yang_2@nxp.com>, Peter Chen <peter.chen@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762676; l=2318;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RiB33/GA3fKZRAs1ms1rXQpy9ImKnAy/cXJ4id482mg=;
 b=4nNnO4H5tsI+jutWmj4Lskp0NmNItP2Ezi+SmmBszHtUxinaD0TBNHEnY5YlzRNt4rS58qbwN
 HtKawckOvnrBwioEZzwyfKkWgvkJ2qEQsMKxlyOapX3HpK/7qBwppe9
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The SET_FEATURE and CLEAR_FEATURE(ENDPOINT_HALT) handlers in
isr_setup_packet_handler() take the endpoint number from wIndex and,
for IN endpoints, add hw_ep_max / 2 to index ci_hw_ep[]. Only the first
hw_ep_max entries are set up by init_eps(); the rest of the ENDPT_MAX
array stays zeroed. On a controller with fewer than 16 endpoints per
direction, a CLEAR_FEATURE for an IN endpoint number of hw_ep_max / 2 or
above makes usb_ep_clear_halt() dereference a NULL ep->ops, so a USB
host can crash the gadget with a single control request. An OUT
endpoint number in that range selects an IN endpoint instead.

Ignore requests for endpoint numbers the controller does not have, so
that they are stalled like other invalid requests.

Fixes: 4c5212b76889 ("USB: gadget: Fix bug in endpoint feature request processing in ci13xxx_udc")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Same class as the dwc2 ep_from_windex fix. Affects controllers whose
DCCPARAMS.DEN is below 16 (for example 8 endpoints per direction on
i.MX6-class OTG cores). Based on current mainline (f69035c81d). No
reproducer was run and I have no such hardware. Build-tested with
LLVM=1 W=1 and USB_CHIPIDEA=m, USB_CHIPIDEA_UDC=y.
---
 drivers/usb/chipidea/udc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index c5f553a28d..10299097b5 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -1380,6 +1380,8 @@ __acquires(ci->lock)
 			num  = le16_to_cpu(req.wIndex);
 			dir = (num & USB_ENDPOINT_DIR_MASK) ? TX : RX;
 			num &= USB_ENDPOINT_NUMBER_MASK;
+			if (num >= ci->hw_ep_max / 2)
+				break;
 			if (dir == TX)
 				num += ci->hw_ep_max / 2;
 			if (!ci->ci_hw_ep[num].wedge) {
@@ -1432,6 +1434,8 @@ __acquires(ci->lock)
 			num  = le16_to_cpu(req.wIndex);
 			dir = (num & USB_ENDPOINT_DIR_MASK) ? TX : RX;
 			num &= USB_ENDPOINT_NUMBER_MASK;
+			if (num >= ci->hw_ep_max / 2)
+				break;
 			if (dir == TX)
 				num += ci->hw_ep_max / 2;
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-chipidea-windex-ep-274424f44546

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

