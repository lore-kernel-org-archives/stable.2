Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520020;
	b=IqijfSl0nyQnijOj4cPwG3nvu7fBeyktj+Qrs7wmwV82s8ZrPkvSsWxGLlwarhXE1lV7
	 GEIVNbeS5F6zzzaDFT1vk1QXmfkswMme6eMusd9v5ixi7cCGUjlTwyEz8Tvitm4XkLsn+
	 CHbVjrNHxeSdTFNpq4yf/Hn/7iITCt7aSTgWSAtFYCAejcadLu/OQ34F2Xg7PnjsWxxB+
	 a8hCFfGPoWiOd6ln+frCK03FIjPm+jyqr10EBRWYDgTQFKMnPwqXk/I5aCYcMxP9uzuEV
	 Yfktaf+OnHp5smBfVcndmJPIqQzutZZXZbSR1UdSHtTu3ygLRBAzaGxLDh4s/M2xLJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UjkZUc35gjT2Ul7YoladtVXP2hmip6c3I7zmSJsh+O8=;
	b=YLLPkD4pb+HIyEleAj0wBrsqKPSYGP1ayilH5WuRqwfxLj10UoNlyxnkve7b6ctKAsZX
	 GHjmdCAJMEpSajFJKA02PcxM6te2XgdTOzWNUzwIB63pqW3UMycsz0FDFoYMh0gt/1hlw
	 4BOuppxbQdU+MQpllAc9hitewNNjBucKrHe4Bucw6x3xVFXlGDzOk2qdH+N7JoRuir+m/
	 nED20xt4g6cLc7qHfRi+3PpK3PR7Y8fh3nlptZHCv2D9Irq+kBgAFNrvJOcZXMTCqj8c8
	 GaFiAw+yLoMZ5tsyWIw7of6i7qRp7yfHma5cnbMzeh4bXp7LtyeW5u/+PCwIk7HRtrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfJcZiaO;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B359E606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B359E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfJcZiaO
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so344373a12.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520019; x=1798124819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UjkZUc35gjT2Ul7YoladtVXP2hmip6c3I7zmSJsh+O8=;
        b=RfJcZiaOjc7l0UIxb3+85H5s5qaQyIbQIm4M0BiZ9rJYi5Y/IyM2WKREzZwT6IVAgS
         CoebFHMFZYR3Yqa5w5M/xkDotLJ8VLBNS0Jrg63O1sc0lV4UhtQ+NfdGLLyTqZYzWuv/
         RLAy25+JQcJj6N/x64MYvh2xNWRSjBtWnOrMwq4kd34HrayHEptTFOzEWNWVMOI4qe1Q
         CmiMaz3tuO52G/f5y6ncFZz7TOgynHin+J9tKxB8uXUj7bMwSjim6h34YE9O8BLZ04B3
         VJSQLyw8i9BfqH0CTqy2bSXePWbpk9p89y+RHJBJWkSnXumQYWPGClE/JPjSwP9/e0QR
         h8/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520019; x=1798124819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjkZUc35gjT2Ul7YoladtVXP2hmip6c3I7zmSJsh+O8=;
        b=NDYLgUHRnMuwRb/GCfAsFR6WHcx0KV3ai+TE1jUAMgFjxAAhxGheVIosac58TKEF9b
         M5clZX2EkJ2o4vzxFWAHbEmiARYfS3JGB+VvalAliOxRESbgcQPfTIozWg+Uc/Ra7u+c
         D/oS3d34oMuhfiQmwsJMgPBY627QVk6r3tq9ix3WBp4NIppoV9skOIlf4jB191GE6ERU
         BFZyA/irwH4W9HQLb+UaKTW/ozM7E4emjydHQYPs44XKlCmqb5ood3KF5+6pU+Do56vk
         AESdxHd3peWXWoDiPGP/ysAUd3VQ0dlqBdQi5PJSeo6Qr7NjKXvZ1ErebcUYlAQldHL1
         PKOA==
X-Forwarded-Encrypted: i=1; AL+hErFPpBNF3C3xFdYhUoG7lyrpGjxtBj5g11sZNdpkjCPK/kTqhuzreuLy6om6idqFjcz5i127BOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoXxgzPg73gooi6lLGCGu2kPpF2jUxPuqlMdAl2eUgkLZJ5qKI
	HYraqpJZzNMeTGi2Z+xqmMVCzZPhmCJBJ9GQGgkRGCqthp8MX8fwv1pw
X-Gm-Gg: AZFdTZf6OIfXg9ZLICkjDiYt+8j30gK/Hxjmpp1I0Q85QaeJGYjRy1sqJIQdrEUz10h
	7I3Y/5h6yYyPRPxIzpyLTiPUfUb3DlwFELjO2e/uN1Mzufqe2BRnMvagPyPLdkdmX9Hu1vGbzi5
	EqgdrhbvfNc2s1gPjmWBBfq5EXGU/o+sM6zKnc/S5tHU05ABzuGcq+w8LWum7nq1xW+NOIChk+Q
	q+oyRJB2dOC5pgSWoSASxgMQ9ZvABbvIoB5IrH08z7ocnVxnR63r3fceLtVWngG7tnO6niXGE9k
	z8DuUwUsN5mcVXYb39mEKl4fp4XN/L3REYQh2T6VmOEeZB54XdtR4+b0fLp3q0jSiSVVLICUI/y
	HrlLwJw7IGbwhQBSPbkKs4nfkm7Hnx7I97RUEv6hRwhuE/Dsmy4JtbZc1OW2djimUowcnNWDJK2
	Meq/+pOjCvL6X0F5f/U+CzR1jft3Kre43a/F0oq2pShad0FNZyeXuIySLx55chtS0M7c3Kwee8p
	PvAyABd/a1EhBYTIPV27dhiPuxmH+aVU/ZxMEliH6PHDkSaFDQwCo/HWG1L3U6/Hhq5QS0Kyw0h
	AvJVl+xY6Ok9oaHwfMmDLmfSZhnJnScqJUpPU7gBflIA7zjRd5/TIq5ohD/OhZo2
X-Received: by 2002:a17:903:2a8e:b0:2d6:f6ba:263d with SMTP id d9443c01a7336-2f548881d13mr18362275ad.7.1797520018761;
        Thu, 17 Dec 2026 07:06:58 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm76601025ad.12.2026.12.17.07.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:06:58 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before using them
Date: Thu, 17 Dec 2026 15:06:27 +0000
Message-ID: <20261217150627.220364-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121711-reseller-clever-ee29@gregkh>
References: <20261213105451.241517-1-vineet789thakran@gmail.com> <2026121437-giddy-blinked-79c9@gregkh> <20261217140423.171408-1-vineet789thakran@gmail.com> <2026121711-reseller-clever-ee29@gregkh>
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

On Thu, Dec 17, 2026 at 03:08:53PM +0100, Greg KH wrote:
> I have no patch context here, sorry :(

Sorry, I trimmed too much. This is the code in question, from
port0_show(). temp, button and port1 do the same:

	buffer = kmalloc(8, GFP_KERNEL);
	if (!buffer)
		return 0;

	retval = vendor_command(cytherm->udev, READ_PORT, 0, 0, buffer, 8);
	if (retval)
		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);

	retval = buffer[1];

> If you don't have hardware for this, then why make this patch at all?

I found the bug by reading the code, and it does not depend on what the
real device does: if the transfer fails or is too short, buffer[1] is
printed without ever being written. I could reproduce that in QEMU with
an emulated device.

> Worst case, you read a 0 value, right?

No, the buffer comes from kmalloc(), so unless init_on_alloc is enabled,
it is a byte of old heap memory. With empty replies, port0 read 229 in
one run and 25 in another.

But you are right that I can't test the new error paths on a real
device. How about a much smaller v2 that only changes the four kmalloc()
calls to kzalloc()? The worst case is then really 0, and nothing changes
for a working device. I tried that in QEMU too: empty replies read as 0,
and 2-byte and 8-byte replies still work.

Thanks,
Vineet
