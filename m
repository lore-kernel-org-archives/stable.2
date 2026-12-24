Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111979;
	b=gk3KpwqC8AkpnvFp2I3HxcFxX5/JCgM8AffAPMA6izgD4YCC1vkKtoH63su0FqReL5SK
	 jrWM/Vlnm6nnP9B3yNob0K4P3uGrJ0XEkf1J2DxCy6LnDGS9fxRfKMputrukeVp/qunFU
	 bD6kvsoHBqTXceBRuho1TS9/YipgImXJ9RqmrlFb2wnF0jAiBCq451663bd8yf2nmf++/
	 oGyuhQmScnHd2cTmemJZqqglO/YauVV0gU0W90wuAm7oaafU3I3mU8/SRqyNppfeulxXa
	 7l/mSauHhOQ3YHcyJQqZcZ7wldYhZC1A/tTGP1nuMRiabyJ+9aJK78vsiHUyBbcOlGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
	b=z9vsKNIEXtjH9EmPyfEZ065p3ptMMQI5i7SwENC2uzBmfizBiE3SCPqjc5nWRhimCNOo
	 RFvULWtue0ZTri2R8VFzxcB819VwJs+fOiD4wvuqoqhVV4AWIkOfZnnny9/OBduCVH2i5
	 gFNUbt6DJVWT3pg1j4HU1R28sZUXBoGzFxZr/ono5nt0GtkPFncfqbBDXaXCRyawj6iqM
	 E9v0kEpMfP3r1I9fQNFP5gCe7WMv6R+AVv55KVzJ15iMAoxx/V3QlmxjTSb5SIpc2kkjh
	 D8wAOxhXg78S++/sUuFfSGVfWj0ZRmKaqvMuGdQnht4cdTg37+Vo2xiznIqS3+hHSgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtJaIVq;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EBC606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 11:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EBC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtJaIVq
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso3066106a12.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111977; x=1798716777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=YQtJaIVq1lt+ajdV/F9fZwNlpBrasOqhFEtUKrXJ5woPyrGk7idBtNrVxJBMJVQd6z
         rT6p/PyCgNclSjtOBxm4mmeQIsMV8q7NWdyOvfICAo4kvEzjC4+9wEl2baD+K/EuvsDA
         80flyIYHutX8WASfOjiOhZdscfj+k32mLGpOm9hyCz5XFAzklkyGS9ZEVk8nF2HIJKim
         TogJxDKOPR496Krs4WVSweMccF0QQPTo3XmavotShNY8OyL/k6IQ8d7YxZz6jSa3mPxX
         lVirTOqqXTmXGE0sqOYcVp3ieYCvhNGvCTOmQ1rnFgQUwox8D0AqD35FQyf4bZQooAtk
         Ia2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111977; x=1798716777;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=Cpv3fLW7FGTxGLM3pf0H/vZAdQL9MpG+IJmnq5qUn83qaFM7ypOhCPxWlxDpz48nqE
         y+WKuZZExMXtMb/kUXJ6VNsPenXQMJfLWwi1ZO49Rrq1TsbLz1uMszhRmyUTPpICzyrV
         ZFHKp3e7uK+qS8X3j3qB/iZAOGN2if5w0hgbyVJrCJ/ODYmdLBrt3nennB/SDXDsoXo9
         xJKf9OTAjBsPQFuXLrbtcQSUQPl+UGIjw5nD57IM/wdaOjAIb1KEJWmmb5AoMvrl8mov
         C1UCrGMl0yubO1bURc+oH7YtmkKmTqOWozjUcvL9jRRcCKOKkrCg7ilGX95HztvCC/Yz
         M18w==
X-Forwarded-Encrypted: i=1; AL+hErFLTw3MO44hZs13MeFE6qrYNBoWth6oAeOXmibfGjd5+w1WisnT6aaRu8sB6KgcOhzdzmyD8nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6R/kB5pfQrKSPObXfTALUdwPF52C2xJH+WNaEbCfZPR0YUJJK
	pkPUo0U2y0SAbhqp8kvhEiJ3PjosITlDr8hfrRQ0okhXAdeJ0GG93i7t
X-Gm-Gg: AZFdTZd+uvdK5G2Go+00AmzhasEGhmPbEbt6wYa4HbOtjYHV+J3ZAK3Yt3H5bxXw18Y
	ovYAe/Wy2Km2qsWEHz3+tMVlUjcR3rA3O0l8pQuh2TED7Wn4MHQCh7BQmsoyi87q0D3wLV3Bx4N
	oPZpJlWmBGsJ8zSQcehHAaAE01dY/CMsjuXtr15grCDbSCP8ZdXiiZr+u+6QV5Y888QevdqVBJl
	0d/BJyQs8bqGipMVNjUTxydLz/3G9kq0KmQN6uSfYgvf8gomPOxiNNC7E2XlK7N4zCAdMWmZX7Z
	LzUKKnJuBEQcHU2jtfd6g1J9yhqKysHKfG4UHNQt4ljByaqJFx+g+hj+40IHuOiF8uIEPruZvIp
	zlXM2iSBMNhtXGtN8Klp/vb099h8NUWC43v7gjZi7jiOQyphyWn2KxMvXvGUDuYhGgTGL3abh1+
	4oj2jDkEND6/3b/ijnCVY6ORMttv1vQezzbVUWpFU/tPO5upQCR1OiXfcslHgCHv2+GEM8Nn4yP
	AVSxNGpD4N+DvEZrFx/RQnZo0SIFPqMDVAENylRiEPOmpAjIlC69DdFhsu1XbJFFQCVGCyhagMq
	hyeLDI/aMW+UUplMkUACzgKwCtEXQsUbaZq1Z3TX6csaU37bq39uujxCAvZ5oA==
X-Received: by 2002:a05:6402:2809:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6d2ff30023bmr4785422a12.9.1798111977014;
        Thu, 24 Dec 2026 03:32:57 -0800 (PST)
Received: from [192.168.0.193] ([194.183.54.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e686sm2580624a12.9.2026.12.24.03.32.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:32:55 -0800 (PST)
Message-ID: <d7552450-b92f-4cc1-b16e-bc91a879d7da@gmail.com>
Date: Thu, 24 Dec 2026 12:32:54 +0100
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
Subject: Re: [PATCH] media: s5p-jpeg: Do not read past the source buffer when
 parsing tables
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>,
 Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Language: en-US
From: Jacek Anaszewski <jacek.anaszewski@gmail.com>
In-Reply-To: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Hyeonjun,

On 12/21/26 6:49 AM, Hyeonjun Hong wrote:
> On Exynos5433 the decoder reads the Huffman and quantisation tables and
> the SOF0 and SOS headers from the source buffer again in device_run(),
> at the positions that s5p_jpeg_parse_hdr() stored when the buffer was
> queued. Nothing limits these reads to the buffer:
> 
> - s5p_jpeg_parse_hdr() stops as soon as it has seen the SOS marker. If
>    the marker is in the last two bytes of the buffer,
>    exynos4_jpeg_parse_decode_h_tbl() reads the SOS header length, and
>    then up to that many bytes, from behind the buffer.
> - The SOF0 length is stored without checking that the segment fits in
>    the buffer, and exynos4_jpeg_parse_decode_q_tbl() takes the number of
>    components from the buffer again. The buffer is shared with
>    userspace, so that number can differ from the one that was checked
>    in s5p_jpeg_parse_hdr().
> 
> Add a helper that sets up the reader for a part of the source buffer
> and limits it to the payload, and use it in the four functions.
> 
> Fixes: 6c96dbbc2aa9 ("[media] s5p-jpeg: add support for 5433")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
> I do not have an Exynos5433 board, so this is not tested on a device.
> 
> What I did check:
> - A userspace model built from the unchanged function bodies with ASan.
>    With the SOS marker in the last two bytes of a 4096 byte buffer, and
>    with an SOF0 segment at the end of the buffer whose component count
>    is changed after s5p_jpeg_parse_hdr(), it reports a read behind the
>    buffer before this patch and none with it. A well-formed header gives
>    the same register writes before and after.
> - Compile-tested on arm64 with COMPILE_TEST and W=1.
> 
> Found and fixed with the help of an LLM (Claude) while reading how media
> drivers use the OUTPUT buffers they get from userspace. I went through
> the code and the results myself before sending.

I assume that this change wasn't tested on the target device.
I'd rather not merge this change until it is tested.
I will be able to test it no sooner than in a few weeks, though.

-- 
Best regards,
Jacek Anaszewski
