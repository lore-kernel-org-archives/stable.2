Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782507;
	b=CEIMM8mywufEdmVj5jT83hAymE5lFva6V31ZoIMTbsrV2gzgGONtb/PbIUiM/w/42Mw8
	 1addhb4icLIt9R1SfovtfcKbaZ7A1Fe+8m1bKktCz6w/ZkhzXUUSA2v095xNnqcOPE0Zk
	 2JdyB3VSDbSCgYCcNVImkHGhZM5Ar4Cg2v0JXJVBpgERVslfExqIqrVRrBW2cXhK9nZR0
	 8EZn2JRsjl26yRkS7zKbSV30jQKNQWgBfKyv8aF6s7GY3+bbkGzG4PRGr9AKB+f7PoUS1
	 SPfzfzeiJWYUKLG+wf/OOzb9Bm5WAkAqxE51dFvZ3Xr7R+7uJauAZSGCsG72MYuw1ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dEioqc/Yo7BC2cySFpW8qdKnWHOttnM8Vzq0BHNPZC4=;
	b=4pi1OBKuG6ukCcJCD61UWi6B8W74EnqYSXTshpir0kSIRx6w1gF+0aC30KWpRdcaSEKk
	 iubCn/Tz6v+e2+Eo3iXIwcTA1L9g4uqykO0zEUzhPgC4UHbnaqyGHmEKEN4TqSbQK0Ldz
	 HfIUiH92GBhT0BRhB5xOOZendonKcAVbobcSljcvpaDBpaELIx1HCpWpZ4K7yPFad+GW7
	 wWbL1SJeb3WPIpA2OIMpKOLlDMaG6qSr+utUrTvdemnriQrVk1ri7ZPg6sUbjUK7/c/yH
	 t2FrbUwu0pkFlbG6VwfEf87V7IgbSHHR5krsyl7ZyCNfXamBbGYygD5UVkQa6gtITJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2c3qqhv;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E86F606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E86F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2c3qqhv
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so618369c88.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782506; x=1797387306; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEioqc/Yo7BC2cySFpW8qdKnWHOttnM8Vzq0BHNPZC4=;
        b=A2c3qqhv7YcKi2UvcaWe0drjVfu+RIt40/DcsRknmVyOWuFskYIpPr1argNA4TLPmW
         FkEmpkw8/zuHBqkZ/hRSp2CyXvCkuU8RJU7ZZfizwO9k22hxHMPG3U3fpOAI71051585
         zDulPGbkCXB5GWHil/T0m9F6TWt1vfOQUcd060/x0qBAEMy28/n7Nl9yKdYHAB6tbi45
         FiYrjDOsHBJmh1H6xe+bzctxz0JfRGDsWSXgAgftAuNvcpttF1lpYf/PUzVHQY2knsvz
         XmKo9AupNaFlzI9NowKRl8seFFQF+poemmxmIb7ip1SfgoNQAh4MWVXhZiMXd+PiUyT5
         t07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782506; x=1797387306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEioqc/Yo7BC2cySFpW8qdKnWHOttnM8Vzq0BHNPZC4=;
        b=KYS8GZOlX2bZm4OUcYXQwUgnOqgs0s2i3y2XFouHO5RZNTcLKMzsZVABYjWkwphSg7
         6eJ/A2FP2YWKw8GlRMyZ4KuOIEjkDnFPPk7xrVIbnV0dQ6xZhFG3EZT+pAtirEYdwtXF
         jE3UBvZyeBQzdANssqZ8NcJezTjh/8CBgHrRYPz/pZGwPObk+4JBMmdQD6ViOsrfiSmp
         wA1/NE37vn4o/rkh1q8me+BMH/D4OUUQmwTgpAz9H7loC3gUfwb8YWavWqkOnv932H2y
         yYSSFKVV9NaK0F93IY/Yl5Zb7p81h7BNpcfUh6ow3EG/D2deUVhBHjNkMSuJ52UkL409
         PvFA==
X-Forwarded-Encrypted: i=1; AL+hErEJtQJwTu30gLBFwVEuwWXju5zBANgMb/DdoIP2aZqeGZbQGA8vBwJ2ApkM7wGRn7xiTVzxyio=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zHiN37GPdPZ4e1X4uopQoU5apUAYgoIwURlrP9GVapcFgziSz
	LWcUZQNsAD+iC5VV2u22M4TfcxujCZVHouDccqWqt+yihqVyGaBWgBaRX2Qe/w==
X-Gm-Gg: AZFdTZeEcSpK/q5ma/Qo3R/D/qneDgsyEJmEgRutNLq2AQnX/v1TeyfFoJi9+ZiCkpk
	ONNlZIHGWxroUgOa2HxJz9g9ozBkOd0Qq4sLfHMG7n2c34AOrA0qIHBWZXZdpegd7RxQLGa3j1d
	N5yf3AUpjnmDYyCxsn09E/U7uOAwh7dmko/Z25hOk6loqODbEUs/LAW2n/Kq4Ss6pCgwR65oBdk
	MKjPQk1sqxO2co83Nn5C3xqkJ05smpqIqeXzqI1fWSaMypZ0IdgJTjc8sObXt4HPcZ4sZHE/2JB
	H5Iwyq3X2ukdecJ4QJP27ToNeYHU5u9NmWzz+LE1s5MXBQeUw435uaIlwtRDo6otY/dVMpUOz9N
	wwcSBuFjYDcIiAACHWs+Yfwzv/xlFU0kkIPmZRtTjeXG+nVa32HqZOd4PInfXSoJGArDfp1h3KC
	7ys64k/Cv+GXner3dycQ4TdOVsrBuYJv9TgGWItKHlYLEmWfQiz8nIEKa0v29lKAOun3bsuzi/w
	UlslNGXatPAsUv32a651hIxs1mLelykz4s44ZKGcrjI/f6NKIKqq87/huSC3mIK2mlgJDCoZM3z
	kRkz8Fi7BLQj1myU+EbKlV2KbNtSIII=
X-Received: by 2002:a05:701b:4292:10b0:1b5:1ee6:b6a1 with SMTP id a92af1059eb24-1b5fe89e74fmr941854c88.38.1796782506244;
        Tue, 08 Dec 2026 18:15:06 -0800 (PST)
Received: from kernel ([45.251.35.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm2822976c88.11.2026.12.08.18.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:15:05 -0800 (PST)
Date: Wed, 9 Dec 2026 07:45:00 +0530
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: herbert@gondor.apana.org.au, davem@davemloft.net,
	linux-crypto@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: cryptd - fix cryptd_aead_queued() return value
Message-ID: <axi5pAW4A8eJufja@kernel>
References: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>
 <20261207200822.GC1010416@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207200822.GC1010416@google.com>

On Mon, Dec 07, 2026 at 08:08:22PM +0000, Eric Biggers wrote:
> On Mon, Dec 07, 2026 at 12:25:40PM +0530, Mohamad Raizudeen wrote:
> > cryptd_aead_queued() subtracts 1 from the refcount to account for the
> > caller's reference. If the refcount is zero, this causes an underflow
> > and the function incorrectly returns true.
> > 
> > Fix this by removing subtraction and checking whether the refcount is
> > greater than 1. This make sure the function returns the correct result,
> > even when the refcount is zero.
> > 
> > Fixes: 81760ea6a95a ("crypto: cryptd - Add helpers to check whether a tfm is queued")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
> > ---
> >  crypto/cryptd.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/crypto/cryptd.c b/crypto/cryptd.c
> > index d8dbf07ab426..fe03376916ac 100644
> > --- a/crypto/cryptd.c
> > +++ b/crypto/cryptd.c
> > @@ -974,7 +974,7 @@ bool cryptd_aead_queued(struct cryptd_aead *tfm)
> >  {
> >  	struct cryptd_aead_ctx *ctx = crypto_aead_ctx(&tfm->base);
> >  
> > -	return refcount_read(&ctx->refcnt) - 1;
> > +	return refcount_read(&ctx->refcnt) > 1;
> >  }
> >  EXPORT_SYMBOL_GPL(cryptd_aead_queued);
> 
> This is no longer used and is being deleted:
> https://lore.kernel.org/linux-crypto/20261203080333.145409-3-ebiggers@kernel.org/
> 
> Also as pointed out by Sashiko, even if this were still used, this
> didn't really fix anything.
>
> - Eric

Yes, now I understood. Thanks for the pointer. Since these functions are
being removed by your series, I am withdrawing this patch and I
apologise for sending this patch without checking the changes in this
file.

Thanks,
Mohamad Raizudeen
