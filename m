Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159234;
	b=0xJkvUlyehTULEIBb1oRGja15M+6IEe0+EzfR+I5J/d0UNY5ViIzFOsRqUzV3MTbyvmB
	 rMa4zs/+n/RaIKIR4f+CGy3/swepp+ITK6n5jOpQ5JNC8KOwHKWRV55joHW5T+X64SfLl
	 sSH+aw8iJ8UZm+7G1yAUN/8MVUcAH6EcwAxIvDyrlqx8q+lpne+zz6NCL6DXC3aeWvmfj
	 8JM3hdO1CO2xq8RyUK6fppPlnu9jh/ODM9R+MQ3u40HToOVV/P/JWrlgIW9+Iu0MzVMrW
	 2sCF+Xmky3lJ6xdwlRq5vDZy/Z8NpzVZReD/arLKpmx0EtKejEjJKBrhjIFqhSJTC2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zlcc51tO774ZZudO0o55OcljcWAWuBHUOnwwm/JZQ7w=;
	b=o3EilnWIM9K8PmryALPPxKAGRCANciIFUWTY9hMsA0RRZPzewtq9DPC/FMXyYpjVm1j8
	 lze/iFBKtY6U1C8G05/YxrvhgEhRBFFXFDCrrD+Q8Z5CFG+RVKcWOfE/N8PB8w7y0AguB
	 /+GOnWNdcoDJOl+OXBNjaiGCECM6PEofrarKFDA5ZkRM0KaE8UgApvy3mTv4zlOwfH+sx
	 H0ECKZGFPLsf9bhOQiuQpk90LiW4d12wMuYIQfbSA2yfltVmv6D7MevGQHisUX6CYNHpP
	 o2fZ9DUZ1SY4eOhg713OKiJJLG1CuC01Pw/0+nE7s/EBQwCtSkKyNsnM8emdzDPco8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+jCGV7u;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A21D606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A21D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+jCGV7u
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so3765904eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159233; x=1797764033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlcc51tO774ZZudO0o55OcljcWAWuBHUOnwwm/JZQ7w=;
        b=e+jCGV7uKN0WdMjMjPlB3mR3zJxjj2v3mwesw0EFjXB+CzrQpr/pVvx7/C5TUlWDvJ
         hvMNmipHR+gzbnGhACHTpKc+EvXc/51xVCATw4qvl2nDsUVhVRe2RXOP/G1zQ84MJEBO
         NYlFTYPMcXQEDZgsbzWdqPq+Q9LchByMvdZXVuJfty9jqWc0Zba5vDJJRzwRKxcqicVP
         7K+D9rXpLjpbLYd3E6tppWOWPST8412od6CMpZdL/6/Qhtyw0/DrUoH+kOTCcDV20TVl
         AAJS6KLITD07lD4jRLUqQMdik07sCzK70YNEq7YjkjxJY0cDmOG1kN33sMDbK6vAXiqx
         2QzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159233; x=1797764033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlcc51tO774ZZudO0o55OcljcWAWuBHUOnwwm/JZQ7w=;
        b=BYq6aK2rDJ/hSGM0w9aKrfqIUkaGqoWPI4dysSpbFV14H3s8A4TNi2oGDWK2yNF9ZX
         myU0nZkgy/JgoZeyxDZC1m2gcz+XIS11XLKjHlRK3k1Srrfq6mKCPQ+aP2yGKxEUyyVb
         JxIVdv8KSJHchxaklHseBHSVo6qCCyjATtEP3mnALQBjeKSA+xAPuVZW2uDe9FNOT8Oi
         qcPylRrG81P05N6UBAoX4iGP/alQ1mfCyzkf0nVLlx6zIEoUF0yMHrnMKIJ9mwtpLRWc
         8ztnwEx0Eb9nMpiyOHcEq8OSuXh7JjLue0sGC55ABeJuY/6LaOYut0uQ7WYLVIYAkXvh
         w4rQ==
X-Forwarded-Encrypted: i=1; AL+hErGXn0Rg5F3T7wK29Z1JF+98ra2VaS1j7d0ERv7UGxdYjrZV3jmwdrQuZnhAq7C5EfH0CshNFpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxtE4aV0LIdHhLorK9ud+gNBvhilRjgbmqVJ/bOVOO1X65rvqC
	6O7JLMponiO+ea21f9LSbLB3nRnCRH4Z8JUgspYox4aHkD0BqNw89mbQ
X-Gm-Gg: AZFdTZepWfNwTcG5XTwJVVHZ+YzBYWF5fSqAbJEt8R7X6zq20QQnHTH9SsTNWBEEfD7
	QNmbzlZ5cTnsFeSCMtydSuZIREZ4mx3W6QCJHPrrdENOdWvtojiXjlW0BUeamVNFKp3EeypQ1xo
	eRt0wlHAVqq4MwQ2CMr2x3v9HRzd5ix4AJz+GOc3zj+NtWbjCE+Shp7Q/eqfpS2rC/YgbuR/LrC
	3PnzkAhrwopLnGoR9dcSAZH7CdrGBK7Zk7/Tw8i4kgiCUVAIfoemMU5RZvptJ9rK6Wr05Yhs5gI
	OTO0zxhQiW45MwqPndpRTQyCLx4IW/zaioBFP7pBFPtvtKSNFRseDX0Nbdnro2E5g2111jHP2pc
	dcPhrmYYmPpnruZGS8QARAzr0uP/d7L7cBNJCiTuC8EFIfM5jG5kD6paoTvC2vaT9NmUltzvXNX
	iYn+q1br/FCKtomloFv0ZXRj3YSuuo/PhafLPwYjdDhzxZNanXIZC0CpRMfq5D/ojVFple7ovVW
	LPVhTXcWyHxAsfVWCTYJp9fzeDlZ575Z0aQnO044mwekOfg8ys30DCFQFdfYvX/6H/zhEEf3gKz
	MD1WIu5m34kVwOtSefo2hpJHsCypcC8WvJBg8UcJqQ==
X-Received: by 2002:a05:7301:9f11:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-389fc968239mr3472654eec.26.1797159233096;
        Sun, 13 Dec 2026 02:53:53 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm28673740eec.6.2026.12.13.02.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:53:52 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_hid: free a pending SET_REPORT buffer on bind
Date: Sun, 13 Dec 2026 10:53:28 +0000
Message-ID: <20261213105328.239092-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When the function has no OUT endpoint, hidg_ssreport_complete() keeps
the data of a SET_REPORT request from the host in set_report_buf until
userspace reads it. hidg_bind() sets set_report_buf to NULL. A function
created through configfs is bound again on the same struct f_hidg after
the gadget is unbound and bound to a UDC again, so a report that was not
read before the unbind is leaked at the next bind.

Free the buffer instead of only dropping the pointer. Take read_spinlock
while doing so, because a reader that still has the old hidg device
open can take the buffer at the same time.

Fixes: d7428bc26fc7 ("usb: gadget: f_hid: optional SETUP/SET_REPORT mode")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, kmemleak) with dummy_hcd and a host-side
    hidraw write (SET_REPORT over ep0, no_out_endpoint=1), unbinding and
    binding the UDC five times without reading /dev/hidg0: kmemleak reports
    the buffer allocated in hidg_ssreport_complete() before this patch and
    nothing with it.

 drivers/usb/gadget/function/f_hid.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 8f8247ac69e9..efc2e024b3fb 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1170,6 +1170,7 @@ static int hidg_bind(struct usb_configuration *c, struct usb_function *f)
 	struct usb_ep		*ep;
 	struct f_hidg		*hidg = func_to_hidg(f);
 	struct usb_string	*us;
+	unsigned long		flags;
 	int			status;
 
 	hidg->get_req = usb_ep_alloc_request(c->cdev->gadget->ep0, GFP_ATOMIC);
@@ -1221,7 +1222,10 @@ static int hidg_bind(struct usb_configuration *c, struct usb_function *f)
 	}
 
 	/* used only if use_out_ep == 1 */
+	spin_lock_irqsave(&hidg->read_spinlock, flags);
+	kfree(hidg->set_report_buf);
 	hidg->set_report_buf = NULL;
+	spin_unlock_irqrestore(&hidg->read_spinlock, flags);
 
 	/* set descriptor dynamic values */
 	hidg_interface_desc.bInterfaceSubClass = hidg->bInterfaceSubClass;

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

