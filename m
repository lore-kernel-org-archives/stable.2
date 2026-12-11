Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999480;
	b=WX9Uwx9kSypb4SRmY2VX0VNrwHRCD9hCVIQs4gSqiDRhvNajR4QomS5hGsGZSk56Tbuf
	 DJdCuZpLGOEQeCFtA9lYaAMMZT/wONGgFharqN1mxLwoaFTws99qhJVzLAhtl048CXUro
	 xmfQZRfqO9wprRWCUKwJ5cNfWP/gjPDti90S7G7HCUvq//hBg1Siy5iptv7nI2iQHKKXv
	 XC/kb2fJTBOxQKv93JXHtBunh2/k+RlSQPfcLxZvzaJJVmVSNsSTFnofnY4Q1qyd8v1F2
	 hBxj232nd7sc/S2DcGEIBDdU4pe6U36+bgXeTB37nbwr/bzuGfQStop49PSGtVIFhuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
	b=nSFQ9/7yEDfIaF6yTB/ogCf6BF4bbCWSINkOq8F6ezlXdu6DLyZ5bxqMJW2cwfQW4U1k
	 0bxGkw1KhjaHuepX5m9u1FxjEhZN2lDfxrXGRMNBnhVriyLrAazlnS69NQLbIChniWHdC
	 EWXW+Q4CLrIL9V69WU7Kpvu8Alxt1V9bo95/R2FAG6pZbm9IcPSxgh84wlsJHKmRJKJOC
	 8ccFulsnBOiKHdExAuIo1eSnghSUz02LHJscFhmUXsTsF2nCnoMtPrcgof80EigKuufoI
	 XWSprwkSnSzJaRoJuyJ8zIfwyQzhr+rVzdLIFF/P5j53tEZ27P80EfKili0COZp06Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsvUyqW9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39A1606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39A1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsvUyqW9
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5c0d8a835so6875737b3.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999478; cv=none;
        d=google.com; s=arc-20260327;
        b=XMGlIM44XH5BvKmF6ai5Sm2EOpltCps38qYif3LeXi+V5cck6A7xdd6DlrmY04g8Ph
         RhpBcsM832MPsZyoYY1ylzBRn1kGFJBSByta51i6NcwVXNBskU0HAfMhSVUHvv708HtP
         y2Q6UOWTmwhU2flmqxaN/YNcF+W6orOX+kENRhOZI93a1Px/ADXJ+tUzlL5rjae2KCuo
         cnaSjoi218z8dVmsKs6xIQDVpA27E9nQLbKvvDtW/lkJdv+36DZ2Kap5JA7EHYiHYCOF
         hV3f64XQozlnMIO8Q1CFoipZXdy/bYgyc0AtGNho0ZSz/PYSxovrq97srqudsehvlxGV
         WfHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
        fh=oVZd9cKRx1n9jxYRxGHIyYJf6jyk/QGGsxHfd9/eHns=;
        b=RGO5+8E7rSNH+RtQA3mNEankhq5wVk+OQM+G0szYhw3N9/c4VVp91G62hzp7OEq3yv
         sqN5JWtTssuPBWB0P2KI0wNeyTfdsbKJw74cD8I+EBjcbvmPcIduxsjHpkkGwVeTj9B1
         GGcepDYs5jkZi9Ev2OtJgWgPaOCNmZr0BKYCA3ZJjgjzrNqdnmX8t2GR0sfCSyg1GtuI
         cs6b4soBP0lcefNrDUnrXWIuMyePFPOxwxsWb27rOEKo5NTwsn6JzCQylbJ7m1NKDYhp
         vWoWCDCpQx2tMnnAnvg73YmKNlWVlsNoyK25GHc4PncoX82xt2bnHh3kGKYTDRBDmpnx
         kMcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999478; x=1797604278; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
        b=DsvUyqW9g+aygIYDzE/DIArcWYXnkm9wBW9oAm/XvWOQ+6gRUNvYTIm4ieAv2WJdt3
         KgLGQp/Tep0EGc9t0VVXaf61neBuC2FAxfDP52+MKQNfrfgEWElqazwRlYwhvP6Cx1Tg
         dQsoeusjr9OBS7OIENSIzy+AMUOkQYr2HD9N+QNvgateMebgsyiNFvdL9GlEw0ym9Dnb
         va4re+cPmDhk30bg/MfpoSvjpQ2MmCfNABadpY4FsvwmOtq4EcKLvZlWIzYNXUgT6B4X
         oyJ8J3hK8hUNlR5cKxWAy6qiQiZ2NYz2enWZh1MbLnXRFodc3nhry8NxhDfdTutgfXLM
         GhqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999478; x=1797604278;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
        b=RKIFl8s+gtkDxR3Kkt2DLMRiAjNEpR2FOyyLi+4cziUtRyDH2hZNIMjS1ZEWgZNLXp
         v/sJmf+jOC0r7MsxYTDkmMsTZInLIV/s8xqwI33DVINnfpvT2cM++jaDtyhjFs8Bsu/m
         Y1la8X2PLdk0wDXA7EaafC0CvOjL7UVK5225p/RaqSnwX7tmd1XthjZQOO51wdBJYUoT
         Oh+tUbo8KXTlIM6im4eMi2RR3MPdfSNO+2JTup8LzzuYRnOVN0Ihfn/oxOty+Mvrm/o3
         wsVfFsTYrafX9ZgP17WkMpRG7JE8L/xTP48UIxC7lH7Dt2DuGibVVq5TGLUWwBf+z4qW
         gO2w==
X-Forwarded-Encrypted: i=1; AL+hErGJS7xRkt5ZJ6kCucXs1pBT448NDVWQG4huB720gZYfNYC7qAKNGsYB6qXww9s03+rxss2BPmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbR+zT8nNL19SrTaf1jBpNBwTptvTu6/Xi3vw2NWJqonTn0nKH
	b74apiRMnvrBAmJjDLH3JY5meIZJfpKjmyNbSpxkdjEt3eMBOWrgFNwH+auLXJCMFUcUvAmHMr1
	TRS6YbdnvHE2eAI/D6VgCespoQgXksQ4=
X-Gm-Gg: AZFdTZdy/V7HDMejFk6IyjK6yHBhD6kkkLacj+HXJbo0sNI7VNjby83FE48qW33d3Yz
	KyYPbEaDR2x9dk7xliUgBKBIPa6Fa7+04+lJqC0uCpdvhlZlMbqJA3E0qc6OYZ/+dLvq9/7Ro1E
	SnA/M40JUGRNlfjgkWMOvOWRH+Tc/Ak07YFd7hAVNPRcLm80rwptqJ3O8+NbUnVmJX4dpNLdRTP
	ACi6vlKwTP+j9NCYq+yYimZT+ft9x0rOJKX5K9/qLsUMTvsnBoKTk5afVid9WD3daTd1tNkMi5b
	Y16PiYQWHlrRds+oy/4tgffL66kvRLOlbXia4dkKbSa9VFNDxrfYCQWwaALBuXsd8TJKfcTHKMP
	7ytKthhuOvtG2moF313+DrHb6QN/YXHiSHfZuUw==
X-Received: by 2002:a05:690c:39b:b0:8b4:b5e4:e7a4 with SMTP id
 00721157ae682-8b75ea927d8mr18818567b3.21.1796999478487; Fri, 11 Dec 2026
 06:31:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
 <axvppZgAWk_MKeil@ashevche-desk.local>
In-Reply-To: <axvppZgAWk_MKeil@ashevche-desk.local>
From: Timur Mirzoev <timurholcim@gmail.com>
Date: Fri, 11 Dec 2026 18:31:07 +0400
X-Gm-Features: Aa3M54pv1A0yF81xoZixnmWdaUoxDzPv5WlRr-micR2Y3WiGE6XI9zHM-PqA-tc
Message-ID: <CANRTNrM2gzqBQnA4wA8Cmm-X9v+zfGyMJVtSWs4A_DonLUQCkg@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 02:16:37 PM +0200, Andy Shevchenko wrote:
> Can't we simply register an interrupt after the GPIO controller registration?

Yes, that works and it is simpler. Once devm_gpiochip_add_data() returns,
the IRQ domain exists and ->init_hw() has already masked and cleared
all pads, so the stale interrupt from firmware is gone before the
handler can run. I tested it on this machine (warm reboots with and
without prior dGPU load, plus s2idle suspend/resume): no NULL-domain
dispatches and no hangs.

One difference I see: pad interrupts enabled during the registration
itself are enabled before our handler is installed. When the driver is
a module, gpiochip_add_data() requests the ACPI _AEI events right away
(they are only deferred before late_initcall). If the parent line is
not shared, that is harmless, it stays masked until we request it. If
it is shared with another controller that is already up, an asserted
level-triggered pad would be unhandled until we request ours. The
window is short, so I don't think it matters in practice, but please
tell me if you see it differently.

v2 follows.

Thanks,
Timur
