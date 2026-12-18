Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797622632;
	b=slWXNkGpopg81huPl8GBlVblJmLEEWxQF5shohAZkhluDaFdmuG1mYv2RkbhO30+EDvZ
	 MU91S8NF6bzbyZsaKMCPEFXDqA2fVEE7bzINsJ1mIyKOcwFHyqN/pKjde/pprfkL5SKx+
	 g9jMR0ngh6xE+ABjsjY9rxoduuzS/s09HnLDwgtkhnPZ3HIaKajjttgwoDAmhBXctUxA8
	 Mm+DmVcW/MVHNpNDFWOGv4uy13f7baCvnFTBWK9bwgC13FWPf/Y2dTXYJDm5pQjaUMvTF
	 7gICz0GLpkdijoQUlVTH7LtvrxK4m2xsIK/2aAnTzkYRWyu0SwkxJHROqoed8eNFuIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
	b=jie4Dr/FUSgrppUfynAhUbPe4e2OYj/loTbxhe/P8+Ky9jpjGKDeCFM7vtbk3SJNdZSV
	 9CPamH0w3o5krbsv8Qszu69iXqaXRTCDZc+W+4YidmYSyfSfHxpppT3GvKxEXmJBF3hcE
	 lbN0O350FSRs+CBNexFaT8BLnDeDBkCFQuwD0Ycq1FMqYyH6MI6meF8ZKN+UQS+0Ybftr
	 +O8x7GFBd/b5uaGQio9h8kX/IkQ2C/JJ68uk1qkulTOSVsL1ZTe4VE7nMH7zXum3PTU3P
	 KfQvTSfqnlkC2H98XKLX21qSeRsnCdCQXZtiKFEfL7RmQiTSPJ6jw1jBRyQx6mXY0xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB;
	arc=fail smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4607A606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4607A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04e3bf46dso16233255ad.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622632; cv=none;
        d=google.com; s=arc-20260327;
        b=rOL5HRCSs2H2hdEDf0BGZivOYszTsLKhtq5Y03AaNeSV7iB6VzjNDXYkMqUiE4PPjr
         yxxwJqLTNU0KCh7BgOkZ3XvLkrioUFxnJVga8NVJDtw4BKn/CIB2bRjh98+RrN1sYlKr
         RuJYNxm4JmzY6QkIRCJW5UUHXbkCCEQeMA8L2V63Z7eR0mznjgpfXuLJpKhoGtKQyPEF
         qVa/XIA7EY++UCeyLk1SE3AX669c7pNUrAuXV9H6PuwJoBnlRsbKWZ0puVHA+xfCys+w
         sRDnyaOG3XEhGo6iYJHp11BCURiOph9dys0xT/94EZUU8ZUSMx9kk29YneJYpXE5xfFv
         j8Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        fh=S4oz8IJMMYitl9QtrkvuRxc0hrpqOEiwwO5CXKJzkrk=;
        b=SmlUwaw9Gun3ckNb8p6iKnX/aMrrA8oDK706zyQ3Bbj8QnksyfO/SfRHj1L7XSb1b/
         t1+Ourc7r+Cn4pnUdlYEtFtu8Thu2qVpVMmzzlGocuyRnJk3yIKQbQLwbYu5OQ0MH1yj
         zzFMNNIjl5mXiEvFbIvGY/ExR6Ux7U/1/wLf4K2NSNtO77bvi9+BZtoIDef1pFXoZr4l
         1BHvOev18XlrVSjI8tf7dY7QffMNGEoE8KJkisTCQPAThZab451avzB7nJOuIRYWOkcL
         WWBRq8CRfemTCGZAKLYspP529C3IsnP4vqlK4FrKB5ua0cdA9rpypGoOHtfSYfST94Ch
         +t0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622632; x=1798227432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=Vb1HqdzBj/vDc1hL5G/sBy0Mw1mF/T5Chbcy6PKizBh7DaikavFzJxyvbNbyxMeoRI
         txhxWYDViIU8lAJpjf5jS9ValZoGv8GfOaCeO4A+H2kfxP+fZIfHbadstbf0N3UaEQhZ
         Q6wPIEiHbzYD2iWStLGab8KquqgEx8o3DiLQ37tNEu/crGv+H4UP40MW9TAd7Lm9vGDm
         vS8QKKR5alkeKThgKcAbjpVool/1grecB4Vnu5S/EtHbOo/Tzjf7ql7YoVmMnFtauXNn
         TzsLTShgJIzcWkLz76gUkwT1KG4Z8EImUWmTXDSMoZ4RluchPsbTW4jpfiXQAbo65xx7
         l5Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622632; x=1798227432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=lwGs05gl3flMRLx0RX1XP/KVt7qDjRjYw3DEPjEaRbstKmx87EDktGT1zHUtUSGcoU
         Oi24McF7S7a7orS9Fuo+22Zcbkq3A1g3jNTpmWPzPZHNnOCiZ43mViNQIMRGNN9KiRo/
         Xqr+JIHUgDYvGyDj12qXjEF80Aij5BjmMQeSXmcTcBY3M19gYlwg4Jmwpp23b0pONL0F
         zy3/hd7kbInDox+IGiXYMI3l5CnlsW8a/lu9YDHk1WPqsiukHk9rZewYr1ZpMKsIe3gz
         yDAZxpm5cvY2R8DMRUqeQmKII1QS2Dvfg1E5H6BkHblg9J4gk5VCzYL2PQu+IfWvIUve
         LMPA==
X-Forwarded-Encrypted: i=1; AL+hErE58LVQWvY8LcCTRTcZxqYULlQuT4U0e6pnxQiilW1kbc42qBJH71SWDd6+icvd5R5MU3Qe01k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2uWdmW0DvitOJVv0zkoYDmdnXg2SyV6KKL7Sm2A82nfOpntwR
	mlX9xW+REnpz3uS5h0RtzjPkk51DsL2l4Hf2q4qb4RebgpX7TqPKWKXz9WzfS0jpXWES6oz83Ui
	D6MYcnuv9VyqjoLGXJeMfiLWSMlOfpqqU+S/CXZrH
X-Gm-Gg: AZFdTZeIXkUTFYaZdDxOJBbsn6AXLNacaBvqQgUlHuTMRgrQ3TlXOGlgQ51O5sxE2Rx
	YYd6mAgHay9WT8PnSVb9P43WTsEPcRB3F9uk+2sBNLoG+dyn/5SbAxmuXC3Jx66z/TZK+4TSE6/
	ZFvGBv7fvxEeWihYj1t0KvHi89c+WjOm6cDUyh3/43p70NYRSr4JUiJos0wI9kaNrs0bwtukrnv
	LowHqx9UQFF6s4SSRQD0BFWY1YLuyDv+cPLChQ6+PTH+vQYt6Vzfc5KCZsbGFAcyQ/2vwpPTUZv
	H1CZdEYwAe/JZUvmXETUFMjFYl0PrrkayB5SMLMvBGs2+axR82P/Npn3WBaIydr5A0AIkXyjvh5
	0qz6NwSJnfGCaceecst3Tj2pGhxdxaSV4q26qLRBMdNIglhZfPGWcxr3ydHXnCYXA+xvdMq3DMO
	jBd8ilp7S5hyiV
X-Received: by 2002:a17:903:3245:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f548b6ea15mr61250205ad.17.1797622631697; Fri, 18 Dec 2026
 11:37:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218071613.496639-1-xmei5@asu.edu> <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
In-Reply-To: <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
From: Xiang Mei <xmei5@asu.edu>
Date: Fri, 18 Dec 2026 12:36:59 -0700
X-Gm-Features: Aa3M54p8LvGvwefeFlNf-ThNmuyBz8q06VMrXokvwySvXFn24K7qLK5EHClMuAw
Message-ID: <CAPpSM+SdY5BQTN+08PDN_6_YgpCo5KcnAeU9eVD477asa4tZNg@mail.gmail.com>
Subject: Re: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an
 ethernet header
To: Andrew Lunn <andrew@lunn.ch>
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, co+aeef9ea503bbb0ee@bugs.sh, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:44=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000=
 Ethernet device driver")
>
> How did you decide on this commit?
>
>         Andrew

Thanks so much for your review.

Sorry for the wrong fixes tag.  I blamed the touched line, got
7f247f5a2c18, discarded it as only a partial check, and fell back to the
initial commit.

At 55d7de9de6c3 the frame is skb_clone'd into the URB buffer, so the
over-read hits device bytes so no uninitialised slab.  The leak needs the
fresh allocation from ec4c7e12396b.

v2 was sent at:

https://lore.kernel.org/netdev/20261218193514.1371508-1-xmei5@asu.edu/T/#u

with only the fix tag change.

Thanks again,
Xiang
