Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275891;
	b=0pjnK9qjbr56QHN4+7cjV8GBcWkLBSj2yXVgepO5s85+HjCyKEsTiuNnPuOuYuM52g2R
	 H1Ctd0ogBfUheqxNvNq7fuaMdnfCs6mQPXmUamgM5sZCDJI/FDFq++Nj75njcw0J449wK
	 1hw8l3u4PFURtXcUZRnUaN/7kb4Z7jcvh24ojpMoKUMwc/dlsSgwbjf2Gvr/NdnTCU6We
	 iQCLL2lRg/XM6ERbj/88zZQr/CR6sNrHvtc4njjDA/Wu2uU5tvRVM8X3iZHRQK1Zik2Jf
	 XpBgh82xBo6Av5H967qosehiIZKwoQoBU2K/bHPtj2VV04eT+WWlPA34nrTiTLtsuRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
	b=SJqBHKg4KY5J5HPKBiceFvzSx+6sDKMLwubhtGKNuZWx37EPiT3CzZwOHRlcExB/4cwO
	 CSLm1HdvsU6ZzY0s2zlj5XOGMz/6HSIWBMe+LFpJ9DF45tlLY5c/2SDZU8PrWIfKkFFIa
	 u/1EkP3EkxA/sMFq/FTHUU5Y28y6FWZFjl5jBh9ccJ4CCtOBzf58brSxdcPTdKwejmGsc
	 3SL3uxy2Wvw988AgKywmQF05QHHcO+9XXKLwVvHPeoXD6Xu2C5ZPe9cmkimMj7+2bUlGz
	 eko9vfzv39d1oQwCMWmBmaYqeC+y3psAldsydJmJKBwT94rDrQAs7wzEuxY/npTaQvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T3u0RGON;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B76606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B76606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T3u0RGON
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc758830601so2635813a12.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797275891; x=1797880691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
        b=T3u0RGONowIvrOKtJe1xZ7FTM3b+z/QPdBE41wC6hawdomYA8x0W+fDzjP9RRqJSVN
         PsOQhfcx9NJ8rEeihxrTr+k6v7L3JAfR+9CiM9eE1KMWpm2jfXoFb+sO/DTy71dcfw9t
         tZDk+LYRISypezkgBz2ZWzIUDXBT2Ge/3tNL5U+OpjQ3mMkvg3OCNrhFci0msQmOrwQb
         D5bZt7ECG9NBYBHmCKcIOofe1Bm9QbeiROzKQVlCRow7lfD+5NgTWMLJR9rzJQ+tX5Ny
         e1jQSW/HbfUtGf93LeKOKNx1li9dC6X2KoCvKEVmG12U8a+MJpSmI+MOhnqqHS/t143i
         Ef0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275891; x=1797880691;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
        b=HdClkXjxooXxVn1ZJhBXDBRLv84qswCMWf6EWCBm9FxHyur9y4wPKhX1YfCF6wGF55
         Rbh2sMBNzUZxN2XKb7bWc0G/hWENnKM/yoLYhPpLVNNOc92FoEsaAiQv6FKgOgKkuwYt
         hM3zxTUPdteONUey0RClA9qnddMlmw3lf4/8wQrRhR/E7Eq43KcJsGV3v/+YJvt9m3q6
         n76DGa0r7duqI1SdUQQgevui5KJQ9hi4tc4oqPN7r44vIRj6u+Y0ybauIt7UaJH8CnUh
         /VvmpSyj6oejvKnz6fdqIow2/I+XkLOyf2hMAtzyTStHEs5P8/psuxzB+vuyUwKnvY93
         jSpw==
X-Forwarded-Encrypted: i=1; AL+hErEpM3IDCTGkr+0suY8ks34fqqez2G020MEwHx9RPMXXFAntXKX/H+6BYZHLm6QZ8wToOK+ypic=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WeYusStj5y2MtYkTOMY+48/WhB5WVXi+jg4i8/u3lluakvuY+
	WjJ6hWpcJa3/5u0kynX/CjjLlqqPgXAdTOZ8fOeaJJOGP3ioAuYjSoPRnljgsB1AxjU=
X-Gm-Gg: AZFdTZc1HEdqLHZaT4F4ufyUR/8vzq96vF7mc7Q4OE0RDKHY+KkQqHiCTV3JBYBq/U8
	1JTvFOIoBSXofVCDUlXR/p7Sz6j1j4t83Sj9vuhFjzW3omppjuSuC6blBdj7FKRLyEpeoGlpH8k
	QP3pJbNKjYoWVUr5orcs/uI/UtLaAS9/rKDLBZduLkxy/X2MZqsXcA5YgbUQ1RUXVPqPqQgD8AU
	LsdnXe0cOKWPhKRfurOFJ7TJTQ1K43oEjRafBVkI/PLG/tmUhOy/T4QUQZT23ARs96R6eEdqjje
	q0A3VO3aqTy7hp8G06i1ZjXtAH8h/KPXfCHEOOc51QgNFYNN35mxKZURNWcXOFPTLmSFPp0wDpl
	f3P2ubkEPRDJqQ3lgxSia+jGOXjKXRLO3hhet8kgg+ufFuiZuibgnkiB/F7pG1kTx4TsIezJhFk
	FjYOMUP4/xXmRhu9TBZSLfIbrbO/FjpFxghMrMWEXEm+GErN2lOakudlyt3aWjFy5SE+fuXqxIY
	vVCjgYZaj/vfLVgAEkNoyTlgINCzDS1vtZBgHAHUuzjYPCx8dZ8iTIXSFFb+FGaIz0qBow8xxpK
	fjER4+27erEDcBqgS+Nbkpzz1GogK+NgBNRgV14WpYEjCBhdDHYaNaiMSIQMxcwcfNg3q2SfNi+
	Asuu0npWJPCdwnTh8YywRCoEl8jbzIBh3VadS2iQr19CLfZFG
X-Received: by 2002:a05:6a20:a124:b0:41c:cb0:9fca with SMTP id adf61e73a8af0-4233e93a2c4mr6822231637.7.1797275890725;
        Mon, 14 Dec 2026 11:18:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm4588456a12.28.2026.12.14.11.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Colton Pawielski <colton.pawielski@gmail.com>
Cc: io-uring@vger.kernel.org, Helge Deller <deller@gmx.de>, 
 linux-sh@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com>
References: <20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com>
Subject: Re: [PATCH] io_uring/memmap: give ring mappings the kernel's cache
 colour
Message-Id: <179727588989.139669.4956008099322509446.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:18:09 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sun, 13 Dec 2026 23:25:05 +0000, Colton Pawielski wrote:
> io_uring_get_unmapped_area() gives the architecture a NULL file and
> MAP_SHARED so that, on CPUs with aliasing data caches, the user
> mapping of the rings gets the same cache colour as the kernel's
> mapping of the same pages. The colour comes from pgoff, but pgoff is
> only set to the kernel address on parisc (SHM_COLOUR). Everywhere else
> it is 0, so architectures that colour shared mappings by pgoff (sh,
> mips, sparc64, arm with a VIPT aliasing cache, ...) always place the
> mapping at colour 0, whatever the colour of the kernel address. This
> affects every region mapped through this path: the SQ/CQ rings, the
> SQ entries, provided buffer rings and zcrx regions.
> 
> [...]

Applied, thanks!

[1/1] io_uring/memmap: give ring mappings the kernel's cache colour
      commit: d89a4cc5885dfeb0ebe6d27c3981080d88c95422

Best regards,
-- 
Jens Axboe



