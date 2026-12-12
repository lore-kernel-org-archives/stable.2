Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110137;
	b=PHGCkMaJItGGylyv1ywYKKuF3X3lNQmY8PRm1faTGk2xMv9LCguGENnxE6fPO5Ht+ruf
	 aey/wIms+BbBqtkM9x56PA+gsPS7zZE5xqLUdsFB1iYM9e1WBIo+h5jffbin7PrW7iEgi
	 qwDXS9SGWjWbNnWQY6mzTTZfob3wNmNDYUGFJnWmPEi20iGdInubl8apkVMwuW2IlcXAs
	 gZtFcZUSH09eCeRiEwBWrkbjba+jpfjLtlk5ZWlU5nZV3N1k7bn5xHPmMC9G40YP6zbXF
	 KIIjkbKcM5KgRGehESXaXaSCLKungGsnNXtGUV/QO8gUJ6h1n+mEb5+T8dix/g6KeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
	b=264pZDbz75oJUcMVBaV9M1S5PTHdiLPfEWyF/gFg/qO/t5l/B5PxyiJxO8M52dXDl6pE
	 Hlf07PNtLmOCDQAeWqYlpYHEzloPZ7JIjKol5/ZvwTBBGywYwMC7P3Bqx2V2+LoAJr0aL
	 LHOMmJ9N2M+pcHtzVv2qIfZ9BDGjfdwPGqimZTwGhZg1wW8bLTqQeIWTh+SP06LjkQI2E
	 XuL/wATbJTFx/dRoCQvzSNdxJrsqwQ4wghN9QgJHy6jlAboi3pI/Hw5aE3F33VMGR3JLW
	 vO10D8ytUEHz2DxM5ztwF5OOHx6xjeSpkBAyaZNR1SeJYvpiLuKtQVxxJtLkxGb23Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMIS4pqb;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A340606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 21:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A340606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMIS4pqb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so16652605e9.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110135; x=1797714935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=MMIS4pqbatj6MsiHIygdmfrnmngYS6LpMpWFW3A9MAlLuuPR6Mo8vukqhM+EwJuSVp
         uyTnayi1UCJJntYy/b6yD2OPknOdUQLoz0tKXu7zRoIfYj9J2b343+RhknaK63KkKwk1
         pHkNMxfOsPTbvFv16Qoi2dh0xrc/35x5exoCD5Qq23O2GIFX7BSg+YRtW2lIZ/wr/eEe
         RiyRsipefihdpEbDcsuxwcAthIn4HxCOy/tjz0Ym1xmtR5LPIBdU/Lv6FZEXQ98fD8i9
         0VdeINWLw8RLraL4P9S570gpaqWa3l1eM3mXAs0EAHS8LaKbN0wHWbYl3EOF5Zj+N9gm
         lveg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110135; x=1797714935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=GwqREu2V7EVdaHDa3OHF9ZrQRP+0p97HoDiA6nSb/skDCOilxNf8NIFEpGKS9VBSzg
         TxKpdKmumKAjblmspNGWXqH1W0FA+aubdQ3HuPonOkmNBwZs9pWljHvzYn27jMdPk5Q3
         sTLcoM/aDw9AmfZdS405SS0U0G+XN9zmE9kxTstO9zIyYGa4e1ALJTREG9oW2r24vCIs
         JYsxPgzUuOPU0xEn0V86U39H/EQrn1UgBTOFcOtMZ26CHMKpdrHEqNe0xlJ7Y/KzdGiK
         yiN6FMPRDHTe/OuNOopJOk5GhzOhzHSnSj1eoS4mWNfOPio7AJlOyvQ3wrfZl8ishCmT
         vjJw==
X-Forwarded-Encrypted: i=1; AL+hErFhRTTEp3JmySyq5ZJreA1KpMwoR7lgAdQFCC/GxStIcHdnWFCiVp9Kf6uCtAfYrceGochnilE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pfuYHu4RbQ9X3F/obaFAkI6M940j01170lvsfvICft+7+7V9s
	jr+nAR4kT1oT+e15R6w+LZDBZZ2wlHHgfSqrSc2/mTOaj22hJ75/sG9V
X-Gm-Gg: AZFdTZev0PMtPgpOhRzMuf0EqJjR3d8MkMCtkaYRX6qGMFHr20EptItjBunrDsybvwz
	pk658Mwc8KUyOUOSCSwpm6tomR3kGWBRFlrcEr/zYp2/2XrDLK9PFgWt8rHtuVD+AH942pdyg7m
	eAT8pJZoNljTWQ9eTJDATQotoKap+wBoTPXqlBTbD/6vPe7Na6jY51Zdt0sumncs4lKX3DO4lwK
	zfL7VeHBS4OAjsGVf8vc3FfaMOKSfCDVBgb5n5PUhK70kxfgc0rTmlO09dwyQ05P1dke6BW5fwb
	LfVrmXwRgO62IgEHeVqytabrJzgl5foJhIKjIHjFP/umZSsk6+oasXgVsLBQ3ndzUEYY8TVmU/A
	gPq6UiTTibqXbQQBEmGzKrmay+Lc0B4BqyRDE58uP6I8nomEPjqIn97rV0E0lEMswHSIKu01cGM
	Fs0hlKW5XqdhHl8TPDWLHeeabGUR18S2y7qfvL8+xVV8ZZ7w3P/x9GNxPjRmLUA8t1HTLYiH766
	dKMJXnW48ZjWXR+7S6x3LnLxM3dA056QPBwNrOznNp1OiTNRP7BOb1hk7vK7uQ1mixz5AylQBXs
	6zrtN2j+I2pUx3hGRBHhvttKXfwXwEJqGEzRM8Wl
X-Received: by 2002:a05:600c:8b0a:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc368d30ffmr32794615e9.33.1797110135408;
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Received: from foxbook (bfh136.neoplus.adsl.tpnet.pl. [83.28.45.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm139979645e9.5.2026.12.12.13.15.34
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Date: Sat, 12 Dec 2026 22:15:44 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Saad Ahmed <saadahmedcronos@gmail.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, dennis@dsine.de,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Message-ID: <20261212221544.03471703.michal.pecio@gmail.com>
In-Reply-To: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
	<8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
	<2026121226-rifling-princess-ba0b@gregkh>
	<4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 22:03:57 +0500, Saad Ahmed wrote:
> On 12/12/26 9:09 PM, Greg KH wrote:
> > On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:  
> >> Adding linux-usb, the regressions list, and Michal Pecio, who I
> >> missed on the original report. The full report is here:
> >>
> >> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/  
> > 
> > Always properly quote emails, otherwise we know this is just a
> > LLM-generated report :(  
> 
> I am sorry and I'll be transparent about the report being LLM generated
> (this email however, isn't) but not properly quoting the email was my
> mistake as I used the mailto link without knowing that I was supposed
> to quote because this is my first time using this system.

Hi,

Not sure if Greg had an issue with how your original report was posted,
or with the follow-up which only provided a link to the report and no
quote of what the problem is.

Long story short, you have a dveice which worked on 7.3.7 but no longer
works on 7.3.8 and you suspect that

  6895dbdc19d9 ("xhci: give back TDs and clean up ep0 after disconnect")

is to blame. It would help to confirm this by reverting the suspect.

It may also help to post dmesg from good and bad kernel with xhci-hcd
dynamic debug enabled. Just in case, please use the same USB port on
both kernels (doesn't seem to be the case in the original report) and
include log timestamps. Enable dynamic debug before connecting:

  echo 'module xhci_hcd +p' >/proc/dynamic_debug/control
  echo 'module usbcore +p' >/proc/dynamic_debug/control

Regards,
Michal
