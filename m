Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636700;
	b=DCG8+2w/N40pxRAmEN5+1I5QnIGPopSpN8FeueQpy4Ryawjat5XVsFOaoD9Qv6LB/DS5
	 N2xjK/WHzTPugKH2N5+fDYXscdOpWKayHfrjQamfjKFaxK301gcgMN2z9suNMszHryiYg
	 6fSmBTcLBbPpC4S6igAKIWhrixJWgYg4UIbI9EL+51RAf0YLl8tho2cSwxWblPu3tA9O3
	 PdkVE5gMJzoVGZksA8IB6RnqlI1ALl9oomRQiKLD9RekQ20b7TdODSBYoQ0FMxUrglRKq
	 Nne3/M86O6rgI5tGiUVOCRxFXeKSWFsT9yTfMlseq34vOy+sLg4AP7F4Z0kIj4cgYBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 In-Reply-To:References;
	bh=Z23+T0KUHWjv0js8a4PZ1x7YY15SvsutmPGOqXcaJk4=;
	b=KB86RBenMQda1eEXBFkl3xFy9Ifrs8D0WArlmDAv33TCBZlktRgYn6IM/LLWh4twNaZn
	 7iIpzoVQmofOzOAXZOShsOLpb2ND6wHLgUpGjuOgsQWvyub4A9rRLFhhAqcvkfyWxxK7z
	 VnJyRqzGHpI7qhT5OuanSNTUmRylvInWEjJ4/y0yT7l67vmYNKWYbAT8i3devL1QuHwyA
	 RsNNQYAlh3vx0VtNP018jv9WbZtlY8Kr9mAZuN+TZ4DhN/op3VYzLBuljOAxifDGGVYo+
	 Vvtzx1v/ChvYddTIQ/VrzgIxMZactdKe3/MVV/emk2Otn3PD3PoNTs/k3GflnBA8HuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSG2lOrJ;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A02A606A324
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 09:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A02A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSG2lOrJ
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03eeda984so17695275ad.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 01:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636699; x=1797241499; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z23+T0KUHWjv0js8a4PZ1x7YY15SvsutmPGOqXcaJk4=;
        b=GSG2lOrJpA41ds6Em/UojQaiGppyZhH0k4DCnVDwq8Qi7qsltzn7Hcqv+TQg2mf5B/
         NdVk0v4Pho1ScUlV8DktKlcn9rx8XQrZ1DCfT8rVNneMdHF9aGc6spmeKMwuvvdiLETf
         t18OE/OG4TJ0lFu1/uVh77bIEPEgQa1bstBmE+12qgTXRyN8r6RbNbut67zZ2oJy9GqZ
         9yhlWMOHb5CRvsHJfNhgaQ/zyTx0B+nIQZTREegjg8phxY/PRLeZzRfueB+09mRA2dsQ
         MjI7ypaWJk2eP4cBM0GDeBroTMGGN3HOp64aNNnIqfLWTvkJihlmBO9QFy3FSgFt28/Y
         ZzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636699; x=1797241499;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z23+T0KUHWjv0js8a4PZ1x7YY15SvsutmPGOqXcaJk4=;
        b=cq1u8v3xk5NXxikxjlUw3u+KhZt0m9w+i2JVfHvmVmZOAwuNxmlyXMDPzfK7fJ6kfj
         VJEZFIaAxI+ONQo4pK8rrLenoVJ9GBrWDH0a2XmKJWXajDirpiMN0LGH28SJYdldRnky
         VZd/9lYy7VjCPdawQVKQshzHOgfiBoENp1oQ/7iMTqInA53YYQGGy+5hheMbniHKzCaN
         r7Lg64EZvFE/3lp/iR5qiM2bxpY/umTB1IwA0Qo4WMynXFQVdBHxvStlkyYeANgXYXqL
         zbmfFLRgeknt9hkaKXmg9s9Fvlbnkl908iJnm85KZ6HQJAxUBUgpwUuKMKOYgrGC8lxS
         yABw==
X-Gm-Message-State: AB4q+uHjzUHg6hMjmuPQNHpY3DwWFNZBxo9+PfdYineL03OG2frU9zCf
	lEUlFlosSi0Uah8/UpuItp9EUqJ7IwFxU4evNHMe4nqadHZGMhOEEsktD2s8YE403DUeA/w=
X-Gm-Gg: AZFdTZetvXJ3H4cDMBQGo3xSnYdNO0JrpFs/3Cu5TopFGODMc6lLVC4wtUptJsEmHsC
	2KA5Dx+x7ggOofGeXg9MVYXLnKYAOpnI1to18JGooSoiFkrthU5Ci6yLm816PMy4YpS/ASadt6a
	JhsgMI90Mgc0sRWTjTT3eEUY2j27VYEWcl/UElq3NicxlruVtYFSnYIEx6JG8AhCTrEDMlBdkuM
	/mK2aFeipHgCZbJpzqZ7KLCyXLVdVt92/ysduqEOllxAAgy7h6HBriimfuV1N/Pi1tSTqZGMpx5
	au5CuN5XqWpUNkbYg/qY4Pc+GXkENQhUh8uautIYnwXO1qlhYCNquInXdmmmRUa/gKq7+XMg5Ec
	WDK5h/NLbrW9VvShs3pIocMlcaL9QRyAXYtJ/hP7PLMvB1hnW0f2iI5UzsWpQPdFw9MMvHuY5qP
	IWy2lpy2Lidfhk0+e9LVrbvYDK5pkEQPNsj7gILZ/sJT+AL/Iyr2TxKi9xgeAN0hJjuwfmzZ0v9
	Aqg5iy5HB7d7KcQ+A9pc0xlqhVnKlzp+JIqJKpzkpDSHGdOIwrjRFHC6UUjN8mlRqtfEwKM2W8W
	6TBsCQ/pszpgYb0c413QZVYUbUGE3Xhw3ueRo0g4rj9fyhWNw9ueZL6/onPk5+3ZDa7+01aWGYq
	/OrV4kNe9
X-Received: by 2002:a17:902:e5c2:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f1b9eb5361mr102668495ad.2.1796636699526;
        Mon, 07 Dec 2026 01:44:59 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-246-252-45.us-west-2.compute.amazonaws.com. [44.246.252.45])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79625e1sm45188895ad.57.2026.12.07.01.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:44:59 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,sashal@kernel.org,linux-usb@vger.kernel.org
Subject: Re: [PATCH 6.12.y] Backport request:
 de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track BOT
 command kref")
Date: Mon, 07 Dec 2026 11:44:58 +0200
Message-ID: <179663669876.947.5258262240228279531@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179663633694.1167.1315164612529986188@gmail.com>
References:
 <CAH+LAqQKAp2sex4F2CBb2S00Cwgkkhp+PPLknv2Aj-+5LL5gTw@mail.gmail.com>
 <179663633694.1167.1315164612529986188@gmail.com>

Confirming on linux-6.6.y as well: vanilla linux-6.6.y at 5988c32aec6c (6.6.164-g5988c32aec6c), KASAN build with dummy_hcd, a host that binds usb-storage to the BOT interface and sends a plain INQUIRY during enumeration produces the same slab-use-after-free in dummy_timer, freed in usbg_release_cmd, with refcount_warn_saturate, first report 32.58s after boot. Same stack as the 6.12.y report, fuzz=0.

Ibrahim Zain <zeroxjacks@gmail.com>
