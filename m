Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797216907;
	b=H2uoDhZ5MmKwHrBjfU6ZmmEExEunrKZkTUdwOt0xRTbJoOX80Zj+ZxLYs1OmBhpxaP7w
	 IRSIcGaayLqNf3quTHp7LflLyfcRg+dIPA0aLAw69RIAW0IaGHNV3rK947vlvPC7TXIyU
	 4YK3M5RHI+LIjbNxV5aLHo7kAdqU/Qm7iIH9ZqlhmZAE8lLbfCn4UynHQhv9vU4zhCrF+
	 VTLjRRoHpEJJFgQjVzvYcYwiIpzqLBNwsqoFVBw9vobTdXNxt9RAbnIW5uLOUSsXgGW4M
	 9PrScP5PfcqNG+t1nbqdI9Cx8TE59MWwMOilV3uhUPopEXJ8nkRlKzXH+3VeoItxJBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
	b=fG9WDMtpP/5lViByjllzlxAYdePYVxv1FLBdZ0qOUVTobXJ0rs4tVVHc1PHyweH4CLW8
	 18J5dApLLl0/DA6mFhWq5NSQ+fDgTg31K0mPCkY2JeMhhREhafGm7QESa+addUtR9ihm0
	 kOpxv4a0iGGYMDfdrTlA0iQdZTvs6liXl9jcYxUBJfWn3S0NLoun7JlevGhpI15WVJoUU
	 GoUAx9WFmO/FTUStxbnQ7kw5wZKkf5FXFdN5nTQHHH496HVpnPH7cGoUhq+CQzq7rYHlS
	 nKqjsgwNM3PHVgp3gChQPuM1BGSAHkS4CAES9bEMAF1sgHxXLNFs8OK+qD4t3jxZgog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L61kCyIC;
	arc=fail smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EF5606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EF5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L61kCyIC
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4d198f1a591so3488619b6e.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797216906; cv=none;
        d=google.com; s=arc-20260327;
        b=WxFKgh0WeV5sQ5FcGgUqLYzbYJ88tkBzupHSz2SPqI29uA/hiCeovSkXzQ+eZqKx54
         MOJ2LFV053CvHbhawzZWn9BHXYsMJ3Q4a4QMyLtxryU6uOoDlbpa207sR10XrtdanmyT
         DJYPt7IrgcLhUhF0Qorjy6uYWwqmYxI5dLAEL2qcO68INba0c8YjuGvow2F8baj4FMfi
         SFhoLPDhLcJRkmtUNTXWYjUy8MFb0R9N6IsNssx+aXXCfIjn+0Zp9SDbiIBwX77DnTBA
         AXUwsN5iST1aJ+06u3ZclALe9J0GXS4w6gZj84ah1CGL7yxPav0hnJEuZ2ByT/X4cNP+
         eH9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        fh=8QqZUZZp0LDWFK1UobWohTaBdFui5NsAyEnqIQZsVEs=;
        b=jzR4pky+0AZN73nDky+Y3lD/I1+8i1zdTUPeajdrwEFNdCBKxCXZcTXtAIBuvwiXsj
         ixGIIDGdhm4arfzsI1QQxYzQUdqNWJP7e53ag2Wi3fmRsqjphW6qaNt6IiBPibHdb5Lm
         MveMSfgRgmfsfPpjHc3U0yBo6VNGh9+P2nAQV3BEnNk6gfYMKejVLJtMPy1btoYLyMKd
         y5cDSVfnE9p6kOgvPP+H6H/lnuwzNtxn66K5xlFzI6IGB5BBd8I13JkLAKFxGP0GPiz1
         lrQACi1o8M4gSs8gl0C85AQtg1b06CqZh2O2hoBwxQWA1+QPIVbV9zODsCxS56vHGvH8
         yfwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797216906; x=1797821706; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        b=L61kCyIC+QGqreBIbnvTsdimfd7DL98vVAY96l9bQPdQtuxuKAxdc9tS832kiu9yiH
         R7gFqwe6UoxQv23KzzNR+q9D7UooFiy8Saw7RiLOu4CwUxqKFINPJPuUWuAeI+jPrbAP
         tHPy057sgA377b3qAuC15+UoLRB4UIgd/LgG9g4hms4EwLMYIPVryZQB7OpWZ01VbLIV
         zCMNc5ZLAhfTyUAHS1FtLyDyfAC+f2THSgLd9e0fFYYds6Kc3TwLygglkSziR75fZH2X
         uEjXnXZoiccHS36Gb2Lj0iBfN9WOYZxdvUKkZOHxp7Vbt4aB+R9Glh6HCOZPsAmn6VN/
         6oEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216906; x=1797821706;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        b=vtZ0FlHTsORKV9aY0zR0WSljoty6c0QC9UJSYiH93PbCzfrLkYtpvKHUMPw0RMTEHf
         pUexaG/L6ZBgvLQB6jr9HaEhNP0dJUhQre+vRZ59Pg3BNBj9HJuyDZu1lNmqeTP//HJu
         7KgQJxjbjOpsI7jvyDyOv1m9Zf3+0GIZ2XGMq9rSazSrvFITniUxn35reAVNnzrfbXHr
         7LZHjCKv5qRFjQrYu3N6CQJDfxQsecEGzyWyenYAvkl70OjvCRcw8eCkBSaCECTJ11kN
         bZxLwDCEKT4IjCdATH4zCs2QSvUPn7KPQWsjLkHlhiDH506jE34HnN/eyU3iNkjLetCs
         qUrg==
X-Forwarded-Encrypted: i=1; AL+hErFea7Wwr1rDC5gZGEBAjmUG6EyBYG4O5VCvHaOGdrwleROtnspW4I1WtXndAuyFeTbVHBJg5VY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hoRsefZsBHiwAKXdoZnWAj5BSoPA9DoGjjkBGusEI4o9zs/Ih
	zcWmAUWhgcdXfRB/PMlfplYD+6EsKD9uFCZBneIfYRmoZm9W6POTeUL/4YZkFrURV1PqJCx1/sH
	x9ryuvvqf1Kha6u0D32zT1EzbMjbtHNrwQTyw3ch3
X-Gm-Gg: AZFdTZdn56sSqE9cJXhhDERV056XsJn6QqjC0T2FHkPp5EXVTQqCvIOgm3sTuCxPo+v
	ksjp0dXaAhTnQgZn5FJM/7k1tP1t1NEBnky7tyulL5cdRwtMGWp2mU7PHY7Im0nk+1FuWggLGkr
	n2KSK55OMMO3G0Rjs6aWZO4w0Ezv4YfcSl5ttltVjN4QxrAduy4UOmIFt8sGEFO2AXqYSYnyROw
	4/yhef5pe2hhBJdIaIE+hzWaUc2TU5Npd2+l3umvL2AQ/g25XTHo8vLGBsF4skfEP6mmelRHWdh
	nHtsXrweh9maUtkoCTgSz4MQhW+//UmPyYlV23NDo2PtqNUKZ3Y/QbGlixJMFk8w2983jcPKodX
	o2lcNJalGX955FUlmnUFWql3GQ0gM6IYr/g4CydjxsJQG6deXKSQiU1GrH8OzYJB8alqxypzUgV
	66O8C6lSxgKQ==
X-Received: by 2002:a05:6808:6612:b0:571:c073:748a with SMTP id
 5614622812f47-57fe97ce4c6mr6958209b6e.4.1797216905692; Sun, 13 Dec 2026
 18:55:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:55:05 -0500
In-Reply-To: <20261211170344.192f0297@pumpkin>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com> <20261211170344.192f0297@pumpkin>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hans Lin <tsehanlin@google.com>
Date: Sun, 13 Dec 2026 21:55:05 -0500
X-Gm-Features: Aa3M54qiNqyBEt-30C-xU8mFcfrcoL2DJk7A0N1kOhSdJvK55DU-MHBmFJ8fY3w
Message-ID: <CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: David Laight <david.laight.linux@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 17:03:44 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> >  	if (watermark)
> > -		rb->watermark = min(max_size, watermark);
> > +		rb->watermark = min3(max_size, watermark,
> > +				     (unsigned long)LONG_MAX);
>
> I don't think you need the cast.

Good catch, thanks. Indeed, min3() already handles the non-negative
signed constant, so the cast is unnecessary.

In v2 I will also tighten the upper bound to LONG_MAX / 2 (so strict
signed '>' checks never break even on a 32-bit 2 GiB ring buffer):

  if (watermark)
          rb->watermark = min3(max_size, watermark, LONG_MAX / 2);

I'll wait a day or two for any further feedback before sending v2.

Thanks,
Hans
