Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417522;
	b=2y15n8fz8KL83UYkviJQO5E9t2DKaT5lGZpSL925j6xa0dMgJpa4OWCHL3Tw01X/Ov6b
	 EdCVlEsLd7V0c+VayCRk8zDqZyFQgQ7eN2KeXERchiFKaQjGBkqk3D5QiK6PqCmw1whxq
	 Vc/zLPokt3R/yviX74ZXzqqtbSeASjsuYOTiWpx1cWyOGfgMojbS2E5e7bOCLXJw8dx4D
	 LeBfRcGAmIQWCwqUQXMBz7gWQVS65a5AFlvc2N0DuPMyuHH5L46FjHvW9AUZ0Gn4bEuDU
	 j4GNn8zTbcJiGOhUJml30486gUJ17SfzcChIMYhs3fOQ51NYfOUvqQznc7sSmpzFBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
	b=SYSPVYJ9wrgdhe81zAJtQc/r0VfrbJK/yBVpGDaLsbrkulZSB3+QfhXqK4N/LuahtSkm
	 tMLMTpEAJvu7wrgSfqVtEurZQHDG1BjFGUCZGP1Z5r8dfhrYBz7bIDc5Ze79y/z28Q1D6
	 zxrHfnlwdx042POpX8hTgkAUgJ20EGTKdwoSTdA0IW74CMptuyF2n1oSjwQ8qNcDrEaFh
	 opk6JC9hmZ4bjOmMnE7GKZCd37Z5pZqqrEsf3VcptxxjsI9gQ0X9vl5iRWii+Z9X+B4NG
	 LPfA6NDCaLCd6Ftn0KVnJUToHJpD0ndmydzPeLwHFItuzsC2ErES8ICyU5LHpc9pyew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3rZbbby;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2111D606A691
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2111D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3rZbbby
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so2353336eec.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 12:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417521; x=1797022321; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=G3rZbbbyoEc29JHbNSLsmPdrgGFzGRExRbLKNopTIFL7KT7UEB0kzN0mDdCGzltayN
         /v5hGOzwbcrIXOKGgqVqVE5n1tvE9UvTrDB0WWM7NIHL7s00YbbkxsynWmRpGFglTbDc
         eG2xW/6A/krBxlYkKq1Yb3JS7ojRiTlTm9LWroyL+dqSqFM7dpTXW+YFNQSnz8CFZMUQ
         faZewudtyD3yoHKG/A7imAkVou7oiatCfRwJQlFvcvxFm4BaQvFtjbOcrVj2eUJJRthu
         IG4Q3vLq80fAqytgN5ZRn8e1dYIDWL2rBEEAD++/Ij4YcOrOG5bwwvEfTDPIQO93N0ek
         cBmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417521; x=1797022321;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=x8FbtNi7OiaBHTbp8VG+f428P5XtiNOTob0u640qKbgnSz/VfCCJlbOVVBDmZCOBZN
         DScy44VhC1AtWQ876/wV7gQ4kWYRyQJacAzn+1SE8yszPPvp5gJ6/xRUZo8nLBOqC5tA
         9sTZKrAISI9yq3T0bbVBmgmhlTfR1WTGfNvMS2/cUP4IrMuL57wT8oaQy9xTb98KT6I/
         ca9T/FpVY/Ox/Vq4iiq9WSk7k2RnlXf3N+b0kf4a19ZlsmREdsV6nJViyLCEUnRMIsC0
         1aH92VsbVDAiiHyE5oFzUYwf3+ART/CReTkERUtns6P7r13Q9qgXeZWAa6EJ9yqsgbPg
         PrFA==
X-Forwarded-Encrypted: i=1; AL+hErH3Dqra0XLL3dNT7M3l6vrYHt0M2uE+rpu88WY+GtnkSHAfI+kWDSn/iR1AuJ1pYAxgqqLpCr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGfjhO3vbEL1nO7tIpdSE3jAAnqafe5cgADKk82MY6Gp5S+qKF
	sQJaNki59aK23vECUw82nbHvYggD+IcK2hgvzM97NeDYG3Lf2Cu8ddDgf+qeoBEk04EWIb/g2y8
	5LQ==
X-Received: from dybnj2.prod.google.com ([2002:a05:7300:d082:b0:386:a9a2:8073])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f797:b0:386:636f:c25e
 with SMTP id 5a478bee46e88-3875215507bmr2909874eec.12.1796417520791; Fri, 04
 Dec 2026 12:52:00 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:38 +0000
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
Message-ID: <20261204205138.874599-3-elkin@google.com>
Subject: [PATCH v2 2/2] usb: misc: usbio: validate endpoint maxpacket sizes in usbio_probe()
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_probe() allocates ctrlbuf, txbuf, and rxbuf directly from the
USB descriptor maxpacket sizes without verifying that each buffer can
hold its packet header. A malformed USB descriptor with a smaller
maxpacket size causes unsigned underflow in length checks and buffer
overflows in usbio_ctrl_msg() and usbio_bulk_msg().

Reject devices with -EIO when control or bulk endpoint maxpacket sizes
are smaller than sizeof(struct usbio_ctrl_packet) or
sizeof(struct usbio_bulk_packet), respectively.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 6142a32c18a9..0d08d75139de 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -591,6 +591,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 
 	usbio->ctrl_pipe = usb_endpoint_num(&udev->ep0.desc);
 	usbio->ctrlbuf_len = usb_maxpacket(udev, usbio->ctrl_pipe);
+	if (usbio->ctrlbuf_len < sizeof(struct usbio_ctrl_packet))
+		return -EIO;
 	usbio->ctrlbuf = devm_kzalloc(dev, usbio->ctrlbuf_len, GFP_KERNEL);
 	if (!usbio->ctrlbuf)
 		return -ENOMEM;
@@ -609,6 +611,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->txbuf_len = 63;
 	else
 		usbio->txbuf_len = usb_endpoint_maxp(ep_out);
+	if (usbio->txbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->txbuf = devm_kzalloc(dev, usbio->txbuf_len, GFP_KERNEL);
 	if (!usbio->txbuf)
@@ -620,6 +624,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->rxbuf_len = 63;
 	else
 		usbio->rxbuf_len = usb_endpoint_maxp(ep_in);
+	if (usbio->rxbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->rxbuf = devm_kzalloc(dev, usbio->rxbuf_len, GFP_KERNEL);
 	if (!usbio->rxbuf)
-- 
2.56.1.987.g2ec0ab4260-goog

