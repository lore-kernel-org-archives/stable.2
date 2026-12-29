Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585847;
	b=EXi00+PuEpOZ1efJVIi0Wxlx2MOOf/mZWjfWseueVvHZRnUULD2IxnUd8lAzAwkq4IC+
	 C5nehgRr1fiBTntEW59trVlens5rvhKvYH6LkMWG/uBZHA/tU1Z/RSqyihIm1VZq8Wpam
	 gCzzLjpDYtIJ8RFI9hJpkrOdRtHQ//VT2lfyMQa060Ncxcwx/e0U1B5j2mNFitJV52OhX
	 hmQPcuMrOQ4FtPZAo3GrCEfwytd+crKFvTezVxp1XyBT49SuF26PttMNVhOLFmMbruDQo
	 IC9eWBI6k2pmLKuyWzRkwKGkl5fV+OALUg0EA/M5b8he/NR7Lmwd+2/TYXb3eSRzGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+VO9tAscP7jiu/vZcaj4SuFG29VA1jd6464I1wDkOcw=;
	b=svMAzCH0AFHL9VsFNFa0ZLjzTBzaklcJVJoOgpoK7orlibm/XLBQyOU3ft0YlzKWn5EJ
	 vjMVuGVyThacNEZH6ZAffRqF/8K8hJaqBNIR1LYzv5/DvYpd9XJPcVrc4Mivp18O3eT9P
	 18V8N4yNNH3F7myZ4G5hQH6jMpM9J0oUfOtvH4ZZ97rS5+fMlHmomIUUj5nYfE7KBsHJa
	 hZQoujU2YElnELD/YFxrl7Dt7N6UpdUqeafnYCFnmlv8IUbC6EahsPqXT9d0MZNXqglyt
	 CByL4ROaOlxiKvhNWq8tmjvREdB3155POmySZf77HNIq/FeFwdykjkITM8V6SGMfzdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qZn+BRLo;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75E3606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qZn+BRLo
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15816764eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 15:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798585846; x=1799190646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+VO9tAscP7jiu/vZcaj4SuFG29VA1jd6464I1wDkOcw=;
        b=qZn+BRLo8ZcB+5rQrRhV95rQI501B2XzmgNKaxS/FeYSwen9JQ1EEeewO1pSw2fTWj
         Ox4GNdIHnxowlNxy2adLDUuvVlg/YLhLGdDtHPm0isyAqC/j7/SatSj1CLIOe0b6Cpja
         JoycFLA0z2P9Yv1jgoGakSfVw7XeA03m9HLUBcL7XBINKBeZWS1LQoyuxAz4+LN1KjVm
         NppWWVgCuKZdZEPN5AnNW7j2vf81lRo+absyvpw9arSXZWmuX4bSQ22OmxRkciLrRv4r
         hBQrPJ9JPUe8nyYGiKDYmD6vjav9Z4kDLpu+xb9pZKzjVM7V/kY/TDJt1huG97L1dB+m
         QsAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585846; x=1799190646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VO9tAscP7jiu/vZcaj4SuFG29VA1jd6464I1wDkOcw=;
        b=Rviurq83IYSuRKQtW/aUpDSywhuRRiejVEQ5GwOzUZIvP27WVM3NesthVSuEnOWX3U
         JXWTbbndU6jUvcS199JTJixrX/MhZChiLZRweJIZbZC4wkq+7hdrmVYjR9thT7zKx2lh
         2QLsZ+LBHEweZt8kEZEKkfWoD7sHbaAwPJxhqDDYU/Yihrwx78zVsCP9eH2oQSSSdUAd
         N/Qc5rdSNclsJh1BvKO/h21Ns1JFHNxigWxlAaZZuVlOGDhF07wxRu7CTCGcv7CSFaod
         nTDi2bz0Xd+kByYII9eyMJaiFB0CvGzT9VkcpEu7gORveLuboqZBqzxUlomlMF6W1Hjz
         TXVw==
X-Forwarded-Encrypted: i=1; AL+hErGZUj8D4qt0fTeUqXea+TrJvSnDrF+dPFSWSBcJ9ZsFL2RJfIVFB9lRhrKgGGd1wbq304itD5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtVmRnExRIz7w79IYs/94JhLL3goOwGdQCOjODx4LFwWG9pdZc
	ljP/dlA59i9vGoKsaHOE0PICY9Pkaw5BHg2xaQXFpN/YKBI+65LucDS6pT9IVXhwQNMvWSe9yCm
	kHDVIQ+g=
X-Gm-Gg: AZFdTZdtXOjLnFQ91UObkj8NrDhgr6EyVqjyA8cEt3fAnqGlatIYvKSww/nstI20HBG
	9qsIFxxaj0ogm8+tT3IHm7u4AcoCXQ5EXlXacLaEw0/EtSA5Vc0NEdX/Y0pO/Zmu10SPusJbwiS
	RGSUohvisuYajwmHF/vuWIQOHgOaWRyaSKChl7ql4cV9CPs48kjnFe5pDykHOwELKdd/FoRl1hC
	mdfg/S+p5tIEPECtlr5tsux9pteahoezRVf/pu2PmCnV2CDsQ8+YuXD0Hz7LyOv0krpJaI/nPR7
	pwxqUSPAyMB5FS3c/b7jENFicPw+U/r+piyg6mCksoSZkl4LdJN5gGD3PLCSGphuzGYIZeQ/9iM
	ItzR+eppoNfj4iYyZI5FNv82WvnOO1vW5zpv+ZNCFj3SsC4Lg8QQUzbYGi287kX/rg12Y3o2/4p
	FIBvQRP1rx0yrvHtWOUWPiMFv3r2Nh4b4Otxf2zlyvh9hg7KBdRn2PfLMPfJGcAc/QyaeyZpOrm
	E9IU1tXWdR1GBcHzj/E9BV8TYJ3utyIUMYUUOkIVIe4boseHYS+x6iT1MrCnlJjdpQfCkgzoFtK
	auLvgxUi7zdMZKn+LQEMz9CH6bVoNZms10b+90DB5lWBZzvctY5430xwZmEfTcZ7739UhwqBlkY
	VLNA0nRQK9A3KWimJhsI+mPI8Wxk2VGT+zUDemvZamnt1etotV3X5Ws6LRsZd9dMfhJL/tOIk
X-Received: by 2002:a05:7301:9e44:b0:38d:48fa:be6f with SMTP id 5a478bee46e88-38d48fac1ddmr15194471eec.20.1798585845970;
        Tue, 29 Dec 2026 15:10:45 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm47880758eec.13.2026.12.29.15.10.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 15:10:45 -0800 (PST)
Message-ID: <8b81d526-e94e-4358-aa69-cab85cc3f0f6@kernel.dk>
Date: Tue, 29 Dec 2026 16:10:44 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] io_uring/net: fix MSG_WAITALL receives with MSG_PEEK
 or MSG_TRUNC
To: David Zhuang <i@dz.ax>
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org
References: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
 <77c0739f-8cd5-45ea-ae88-65b778966f18@kernel.dk>
 <CAKK0itdMW6M3976e5bvyu+rW=J3hisBdiBfRSJXGDNtEhnuOkA@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAKK0itdMW6M3976e5bvyu+rW=J3hisBdiBfRSJXGDNtEhnuOkA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 4:00 PM, David Zhuang wrote:
> Hi Jens et al, 
> 
> Thanks for taking a look. That Sashiko page is currently showing "Embargoed"  for me so I have to take educated guesses.

Ah right, it'll be out tomorrow, there's a 24h embargo on it.
Basically just to discourage quick respins when the review is out.

> Since sending v1 I already caught a couple of issues in patch 1 that I
> have queued for v2:
> 
>   * Keeping the retry when SO_PEEK_OFF >= 0 still loops inline and still duplicates data on paths that ignore sk_peek_off (kTLS, BPF sockmap ingress, TCP MSG_OOB), so v2 drops the SO_PEEK_OFF exception.
>   * AF_ALG ignores MSG_PEEK, so skipping the retry there truncated multi-part reads; v2 preserves the retry for AF_ALG.
>   * Mentioning SMC alongside TCP/MPTCP in patch 2 (no code change).
> 
> LMK this is what Sashiko is unhappy about - and happy to wait until
> embargo released if that's easier.

Jut wait for the embargo to end, and then you can do a v2 with your
fixes and the sashiko ones too, if they make sense.

-- 
Jens Axboe
