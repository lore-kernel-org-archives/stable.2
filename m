Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281526;
	b=n68XNSJwqiQza9n+KjX5Lz/Ce5mNQF93R4MD3yPrJUmcbWxWutVOqtK0hORWnRtgWB1X
	 h/3ag2H7KR4ZKPKQpHW5qqmxBuYSz9fwrMY/Zbsml5nn+ob5P+ULf7gCbKZ8l96GQa5aG
	 2o2xF8ILDOCfjqiqdrxVa0x3mjLeT/op8lBpgwvufqyurTiaOVxzB7G03G6rIz4RRDBsm
	 E3WIUr+avDpYPLsxDCVC/V9QYOxBZrCSLPuCeO4ToW3Wn8SVBTDXP9npktyy56NK/Z442
	 B6xdncBEP8CjQlaEQN+T5xxiZCXv6OIebeirg3XmehDpx9HUAKjhGECSi0ywUaALf2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
	b=N6KFSyRqy67mIfjlhwiWwKth5w+XQq230op/qndqReJWk8CyDlLZRME9eUekKDLH2Yqj
	 6wb7NEoa/EZhFx8d4kPSbiN8BHCY+ghQt63vUmZZ4gtaJNX4As+utearaeGBj3/KyWSNh
	 sb1nPgrtBDm15VPKs3ULQchaOk+9iPizvmrsgEHt8FiHnzJjaAajlPstUC7xjeM1195S/
	 GQvaNEYUqwixnc1ZTrZfBWpmIW28Sb5xEerxNyF6N/KThS6MEGg7QDaH04e7ySAaMJ+ku
	 D1/nVkJb+g20UXS15NsA0d+HtHrw3x4s88y/iF+jEjJh8gSCU/Tz7adj1YD77YCVlLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Helt1ETY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850CE606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Helt1ETY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so494825e9.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281525; x=1797886325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
        b=Helt1ETY/SVg6jPc32yuWWdibP72YArzBjW1ULBXbmKd9cuczfWkBJzY7s1KxQQZ5p
         hw6NRR2FEucDPiPNjbxABRN/bbnJC+WbAKVHzp6T8tnypB2TSARiT2sX8nsn4aamf9sf
         XDKATRqXhEsHiED/S+ymYcpA3JbbD1WVXoRN455Z9OW6dU5Zr7iO1VQZrA7QcBPDt4Z7
         zBbJN86psuNaoXMiozwTyXLGv8RNrVw453+aylh62N21/UCyOkwSQknG2soRSIdksh4u
         XTYnqacFCt3NbpeqSU+edK9VU7Gyj/pH9a1sPWSIk+Dgpe8DKZ5IE/F/dQV6SCZ4n8YI
         +Kpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281525; x=1797886325;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
        b=r5a31m2hMNvwuT3pTb+/ej7GTA47vNhG5nFgl/azUG9FFvaVOkt8UxOGJHe6QeVnIA
         VAkg+SuKxvQxJ+LBUx7j4A8NYc++CIMmoNyxREyZXEGMpepl8Q3h2tztR1Cgpykj5gZL
         Y6R9XYQIJQFJhr6wxTx7ffpHfXwv4CV9tyvE92wWWAO1GGCYGeAx4OY4zC+NTbOe4vN0
         +iOgjnCdXstcR01mbaaobYmQvLFNy+ecoV3GwjI0DUC1VPcDixRI44Zd3P//Na/C2B/M
         mIPg/WCy8UES2gV7N5cBKQd+7JEfqdFq8wjoWvj2wjSrW1hpI/ZBmcaLvKqt6QmcgtwU
         Bu3w==
X-Forwarded-Encrypted: i=1; AL+hErGTwlsceEtoJi3+XJcH1edrgsGsNTXiddmeMjbWn3v/blwNvNrjKy6IA7i58JzR5/eve3JdYD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4Vfd4Vqa0lSqwE9Y8ly7e4XcP1aDTno13WFjucWLlBxvwHLxT
	kW3L1voGAzxrRcSb9WPmtiWG9z4c3LV6Q3x700gxWmVjFvuYUGMFjjK/
X-Gm-Gg: AZFdTZcqnwrUFNROo3gSmQ+NVVL9XGlmO2wG+zuDuUgw/c+Z3H1DqywwT+rOJUzYx0e
	vufz2AYBsCPGJhhUTY1Vdi98KK3rTpObi4H93W9jUnR8xZJIq5HD9ef1h/I7FO4OqDzs4k61z5I
	Kt13ZwODuVWovIBHbTiHOyj3tJesyC0Hjp5x+SqAu9qSXJeRPhPYLzeVkAVprfPaH/eLCCM8I0t
	X/sLOAbE8WSQXZBb62JLVe/JRGkotEfOiakj0rB8jDCtjYRJLmXPKCRZnxWj/QcPoFQcd2Ekcp6
	1uNKjWnO+z5fzXoWk2sRixf3x5D3mg0VWrQXuSi/LIruBVav/NzjM6mtyEhCBPJ2mHHltUMM87l
	TDHd/xYpOjo04pF7TPZxlp0uL0xOinnVI9xyEa4YTXKmk/ZkGFo1xiH31r+MZtF5J3fdeb/yucW
	TIRj8fB20xiI5jj4uKMqI+Yma3yld//9rfVXsnTYhRNMxBTe+1ax9IWJp2Ed+yB+/B5slw+SL/J
	rpkC3BNSv54o5xeGCZ1WRl6f2z4OG23mCVAYra/vLJ9+E1iPazD7NCXJcNecUo1SqHjfclzdo/A
	xYAffPnvT5JBCh8y9OIcLjOSQfjqJv3U0e5ziiPjrwQTMJ8cO6SiMuQM5G34iVM0a1c=
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc34d6468amr157131905e9.25.1797281524613;
        Mon, 14 Dec 2026 12:52:04 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1817sm17608125e9.9.2026.12.14.12.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:52:04 -0800 (PST)
Date: Mon, 14 Dec 2026 20:52:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Hans Lin <tsehanlin@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
Message-ID: <20261214205203.5c6a6896@pumpkin>
In-Reply-To: <CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
	<20261211035632.2181390-2-tsehanlin@google.com>
	<20261211170344.192f0297@pumpkin>
	<CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Sun, 13 Dec 2026 21:55:05 -0500
Hans Lin <tsehanlin@google.com> wrote:

> On Fri, 11 Dec 2026 17:03:44 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > >  	if (watermark)
> > > -		rb->watermark = min(max_size, watermark);
> > > +		rb->watermark = min3(max_size, watermark,
> > > +				     (unsigned long)LONG_MAX);  
> >
> > I don't think you need the cast.  
> 
> Good catch, thanks. Indeed, min3() already handles the non-negative
> signed constant, so the cast is unnecessary.
> 
> In v2 I will also tighten the upper bound to LONG_MAX / 2 (so strict
> signed '>' checks never break even on a 32-bit 2 GiB ring buffer):

I doubt you can have one of those - there isn't enough kernel VA.
I'm not entirely sure it makes sense to allocate 2GB to any structure
even in 64bit - but others will disagree.

David

> 
>   if (watermark)
>           rb->watermark = min3(max_size, watermark, LONG_MAX / 2);
> 
> I'll wait a day or two for any further feedback before sending v2.
> 
> Thanks,
> Hans

