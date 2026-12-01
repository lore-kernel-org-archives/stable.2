Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102484;
	b=w/gdWtfvRTn6VrSZ9XG9WH5AbEa30Gdubxba7El0PQ9njiFVmyD2YOcrW8nu0WFxFicH
	 ZV2ZiDx86Avm2hybSshCblQLLO85NFu9vYGAOAoA8LRZ3/7eaFVKaOCOpM/beUfn/q1ca
	 q82KXpGlIvM94Te7YLHhP8vt0LHZ1H+rxCh7wF3AzFCoRdAesEsspjrqfnw0AdRFARxZ7
	 oGnFWHAAN8MGHq2S6vtKGr4eytBfjnFLjqrdWUf7PP7x8aQtIfrcbPB7rQibkL3ENhypr
	 31IdhpbaXqCAI/5Dt0ZZmHWS7lCXpzwXb9f3/D6iHVbLQEKwigITknyvvD46e+ynOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=D8R5UPxA8MudPA9hPW8czJamgbG179+8XjrO+dj4pCI=;
	b=Sy594j/jGOJgRNFUJ512tKTqGyu2rstyYbHsOaMaSGSsG9BuCD+iy1zLEsAn7+f+RHIx
	 azqfroAjH8biLMkWaiyd1MEYRd6TeBQBOe1E/XFZ7Fce54Oz0vKxPOqZJAV/UVPgcyD9N
	 KaEwIaVzbmPgIgFqzv4NdRyHsGRpsLH8NqVga3IGTAb+HyDJy5Xdg3B8PpM6hshcg0iA/
	 hOp7dP/JV4PCuSiBZpXkyF3yfKeFWnSME16/AQLya8zuPxpMPOhm8ymBfyl6FI5B6ZwBg
	 igWkW7k6gWCHq6BLMkcwnSklqdCr4kMbwY9iW2foeHW1/URHBJ75PphHQ8CSnE8uFmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AivlYMXc;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88485606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 05:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88485606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AivlYMXc
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6693751f8f.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102483; x=1796707283; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D8R5UPxA8MudPA9hPW8czJamgbG179+8XjrO+dj4pCI=;
        b=AivlYMXcASlnSng0YUpaantuZI7d1WvS1KNkTILkoD/tUC86D1vRO5j3bxTk7riivJ
         xmCJkgGV779OWNyKsesHY2kEzv0d5WrDsTw/kZxmJAYHp8v/L9eYtl/z8qtjuin277pP
         X1ctcKh8k7vHLD3fQGStoo7PvzEa8CAAPLu5nwhtgjJcobGV22Ve96y1L1JuXHf5dhsL
         qbuvVnRL7IyeOlnB0ogBt3gd2MRC5/bhVXFQ3ALzCCrpZOmO0noWeY22JrNj4+Rf0EzN
         ZjwtkmD/0sEAQ+DGKZy0LkpmcSWtXQ5I87Jwyo9EwDE6QVXwVytYRhEMRCcw32FNV3kd
         nFpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102483; x=1796707283;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D8R5UPxA8MudPA9hPW8czJamgbG179+8XjrO+dj4pCI=;
        b=OY5RPswPGvwKF97ZWyHjiz1oftSj3TGEAcdOj5c4iHTp2t3JsMoXGkOm9tY/U+++Yg
         gmx4Yj2JCBnhgeXUIiCFMewQPYJ66p5JWJDEPeHX48AVsTA3lR1TZ/gRu0InbdbyaLrR
         k6lGKuFM9RDpVDdo5wfglk0XcEAu+TnTDtxsB/W4bv9tXIJ/nqO2u9SAzPQ+FQK7wisf
         TZ6M4j4Vhxcr4+m5iaPnlIzS01PUZ4BuxG3hxZtEzGxXJpE8cDI0W/OV6HNFfAsUOPG4
         asm6RjR35GeHt5eL26xd/sEBDlkvtxPH7maeLQl9nLfEJosYHBbGQHkCY/3yu9VCeIqw
         yyFw==
X-Forwarded-Encrypted: i=1; AL+hErExcwWoAIb6aBOYqw8nCGoiB9u6VGB3YRYIBjFDPzaQmzZDdmYmCMCMbnXxPjbd9aUzsMhTNI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1svwmcL3QyuIFaim9hxAwc3+UuqNppJwOic4W9IpQXR0FbfFa
	/PyIAuCtbehkIhoOoklh180wi3ralRO9egGQkniz81BVHZH3E2Ipzeb3
X-Gm-Gg: AZFdTZf2ZtIijavgbYwNEDmA5nX8HXYNsowMevMYaoMmE39m2fhyNGCmXViCHj98F/L
	EPbq/yq84BbPxTnR+DENFW7NWFttUrHuo0Yxn93jadURX5DUg+oYVwHqmdcKa/UWbUny5IcpJZK
	71uyKk9HJZvdzuZ/yrS2TNh8OO9yx+ehL6dfMUcR5+DEy8lMHlqFJ2H80HciDIDmdaMzZRz2vzg
	CZEg91hGl9K7lJQbpwMXalnkUhRypO3sYU3kli88YIStjkyxkzYJ0nGacHQgSekVZBYsXsGh1py
	ugxwnYrg/1B6qwOewOGzsaapA5lYVETgiImeFskOhZtPjs2HD5bzhkb/zYD0W4Zay/Uq+eURuXH
	OhrCB9fBZ6mi/wJEIen0RWUVTapyIGbBfxfHMI5AapGids4HbvTm8xKrPsqVTF22Rf/kHq+7oIM
	EOIMis/GPmeAM2LHyqW+gYT1O6EBgVHVQfhtaZ6Mgh1eA1Pluc2Y5VTNr9i7FkffnFAFP9nXz2K
	icS0aXb38YylNFBk3hQABp49AQEstTNAr4KSkIDWpUZ9YAAnm2DmKqXiuHtTzZ1mg39owr5p7Oq
	PdmNDO2cW7zdKCfGZfZFg4d1yokXNtMSC6lljhYfBqrH/Mm4YkcCfYss8Zs6Bvqimy/uMgF/2Uv
	5raNPDQCzFbtggvVCKUZiiTb5ijbJ+KVCnioHdqq6DqVX/ZuSOroVIX7bl4TVx1kcz7vFwf95Pn
	7ovW/b+IddFZE=
X-Received: by 2002:a05:6000:111:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4abb4c7aab0mr54406945f8f.45.1796102482712;
        Mon, 30 Nov 2026 21:21:22 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm63642036f8f.25.2026.11.30.21.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:21:22 -0800 (PST)
Date: Tue, 1 Dec 2026 08:21:18 +0300
From: Dan Carpenter <error27@gmail.com>
To: Chuck Lever <cel@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>, Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>, Hyunsol Mun <muumthf@gmail.com>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org, stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] SUNRPC: make XDR_QUADLEN() overflow-safe
Message-ID: <aw5ZTv-bq-2uV1VK@stanley.mountain>
References: <20261130083340.226981-1-muumthf@gmail.com>
 <179606512378.2626950.14565901368079658376.b4-ty@b4>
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
In-Reply-To: <179606512378.2626950.14565901368079658376.b4-ty@b4>

On Mon, Nov 30, 2026 at 01:58:51PM -0500, Chuck Lever wrote:
> On Mon, 30 Nov 2026 17:33:39 +0900, Hyunsol Mun wrote:
> > XDR_QUADLEN() rounds a byte count up by adding three before dividing
> > by four. On 32-bit systems, a length near UINT_MAX wraps the addition
> > and can produce a zero word count. __xdr_inline_decode() then accepts
> > the length without advancing the stream because its bounds checks
> > operate on the wrapped result.
> > 
> > A malformed NFSv4 SETATTR request can supply UINT_MAX as the
> > FATTR4_OWNER length. The zero word count bypasses the XDR bounds check,
> > after which NFSD passes the original length to its name-to-ID mapper
> > and attempts an oversized copy into a fixed-size stack buffer.
> > 
> > [...]
> 
> Applied to nfsd-testing, thanks!
> 
> [1/1] SUNRPC: make XDR_QUADLEN() overflow-safe
>       commit: f61d4acd903a15bff7302f4aaa056f4c43d74858

Hooray!

regards,
dan carpenter

