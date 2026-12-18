Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797608160;
	b=MwoElMA+VHjEJxwA9V7gx4SdAsBAVJHiPNSglNpoXuZpS2uBVmnFEOsZEm1LHztCvug1
	 dzdzJ+teHA8bwzmCdF3bjWI/CRK0ifARhXByleuXsY3BiNuNtvxsGONkzG+KCs+14hxJR
	 wtfINt4PEipNeZFAzO1GmbYwuuxnUX7yJRASUHNVxwJOvmonQpfHnqAsunxUK+fWhkHKw
	 NbGt5VX3XJTqfXOoBuzC+xCVVy9WdSJQkoM77aBRjTL15L5USea7nX52qHAGKKAlbuAVC
	 S6O3kAkKo8H0ZWajSSWTv3+y8t/s23nkesLIX/TokWNwfhaSbVD8pKRNJU86qToO4ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
	b=bNfqbp7cA6hTtQ+97H4tPwf+fmzoMy+1g2OxpQ6vNDNLmEosB8RxucEvcZ4Jv4r4q0Mm
	 pODXEIUAVBPWmQiQe96tndCM4uWgSDcz/vZ7VnCK8EibcE9w1VuA9DZSDnrkl1BZ2yEIG
	 rrs939kI4YTNaAwUqvPQAqMcw3FELbgiha5ya7bRcmT4nhIEHaq/KyVInH5hIoInxf1cA
	 zFeUZXMNJEIUqgg3kq5sheMA7ITe9Pe0ZsOeZ+8YLYjKHZy9KGOHpvNbevwVoPaRHjyq8
	 ApkF9rN+r+wGLV79IEO1ewYyvhoySdtadaOu5mt+od7XKfgnb03IUqmOgMMzGGJCaQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5yAHhlT;
	arc=fail smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AB4606A338
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AB4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5yAHhlT
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2816668a12.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:35:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797608153; cv=none;
        d=google.com; s=arc-20260327;
        b=N+cUn24Po5atHE/hA+IqKLMjqwg+cGbAvT9fmCWbv3eiFaLI5lKhXZgNzl4Gm5a6YG
         fxSYDstAoo/0EZVSIpaGcf1apcfDN4eTJ6yHJFByDnhboLxPNZE6mXULNPw/JCw8obKN
         24B8NweBYOgeJViIdR1QgOYilxobpYgbMz/ZJboQWUwmc9VoyJvXfjk/9eFbp7uZsWIy
         c/wzzRxt32q/PMsVW9/RhyIttU+QV65tbrTh85KoiKaItsjVv17zpFS1Kd7zvGkNmb7w
         JsAV7/t/dYZfdAvzk4h1hldyr6et+2VUINnzOu8f67wU8uUjEDRzlUUomYmXLlrBCpA/
         l22w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        fh=mmWvvFC14MM4pZ6ZSY6ExNHx1Z4Bj9ZOtiyT9QaqJ9M=;
        b=SWj9Ki5APJDoaChJw1mR5UbnolRVW4MuhOGN0IYn/5Sg0p6UUbbbbj6oqD+7Ni1Ynw
         DLA8bQJwONoHKshPTjq0egftz00hXQ/CooH+jXWFh5Ft7qCxDYVfIul2KinXZZJDCCuV
         hHxfkuaylTY2IG5IpB3oGIbRSS+5tDp/529f3/KzoUR/xtv/KQVXjMtFS5irjb7BH2PQ
         DJVTaqjgk6/ekG/vtzwe5nSCRCYgeJCJnYGIWC4Ie4HzlfjZN2Acsl/rRDOWT1n+btW+
         U0O3LS1GC7k43NWJGrbeDesTY2HEU8CMoPhMsRsFLdQSp3HtWf2p5q0lfpmkpNnKyLEn
         nbeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797608153; x=1798212953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=R5yAHhlTjyVr2087Thm8L910vYupfxQGO9ZskNH6TT7HCWl7iDu341O2Tc0BcJzWWx
         8v6PEFKtjSZ/AmIy5wi3doJuZZSyVpVwzkGC/GYeUkNASphrU5yZvENjl8RetPnTJZ1e
         13UX22X8t0GBVzWEnCfZnffk1rRGSa+xMVLeesfEKNGo0+hQ35NjUN4K20brYJ2vpatH
         YlKPp9yn3vvw4DhjR8sgZqKUBCKGiijYUzFmGgmSVn14I0W917n7gQ7eu9vWm6v4UmI3
         fWEgOrIKr+RQoNjjTHZEHLgNYHMUrD6pDYGEz1OSvvYadTLKFc90XgqAIuDNEyHvO0Vf
         wmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608153; x=1798212953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=EN3s+QrMdaq8hfUsmrAShWemysL/w+STtdVv6pxdKnykEQPO4frUfO9KmH+HtIZcej
         4ZncftOjpJGAnuFsxyPvn846kABRkimWbO1BApu0lOLb2uN60G9T4yZp7qEfDW9WQaLB
         c4uZvnvqN4KaHUGh7I14BZvO1BndNYvG2dTdvNgLDRux215S1d/hClv1xscXiflm9wzv
         gXgVmubWCg0dd/sTMi1qGhOZ/FZXMjlTOWsVBcOJDVxpWtghlRuXbhfA2/6VefcBBL6y
         jYXUNPFtxl221haK5PuAhhjKzzTqQXc3fQNg7R7zUiy3genJZpMHv2mUq6pPu36C566/
         paMw==
X-Forwarded-Encrypted: i=1; AL+hErGAM8EPNfH+IF9atBUr1d6o8eCRi/BJNQ3EBAw3J32L7eN9+r0RXXgCO2QfZ4jqX3JHq0aceOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdLYw8zRwR3kHqA/UaDmPG1lSE3Eo2QO27W7zLKe+4fo66BE9p
	omJAoxLhrvqvZGNa5RmcNT6nAzG5LrKuJ1AQx+J9bUvgc6ypOWJsRfS0Il2qhOFkPuoVtsDbkHJ
	ffa1xawLcVnIGge9GCdaaxrlI50j7B3v4eG2m3EPFwg==
X-Gm-Gg: AZFdTZdLmD4Ep/9Y04jQFCcerGogtNx0Md+zhZ6lK/+/ccfaEQRYLcf8pOBDng8HRW2
	jgnc9kIvuYM5S8KLl9XpiQlMecaayfQ5P5/Itmv3AIjyU9dcYCdMT31p6OfTOR1ECd2/3NMFL82
	VqBTUDDdOGld1MO26N7Z60WHnEClG2J3MQ1Zez5js37R20I/kRUDz8ssP4wgGcE81zjO4cPv/WR
	RW/ZFy9BAfrK0WgFH55GFmBlviYlLTBerSieNS5vkAQkA0Pp+PNpvRhmBRLASmyJuCXbHJVr8wB
	8i92+SxSPYeS0cRT5mUVy9Xh/H/N8Z4kXn6YceN47Pg67xBEwohIn0UIZns9d62HUNq6CiXzO85
	oqHWhpMXWNdOf6rj8VySU7AKy1dVYOJEmwBtejrzt1a3dxzQvidqIbWpEO4K5tb792eS/IEwJP7
	mPoLaNsjXyybbZ2Muzz84YfWPtnI6AFDodGWrFvLh7GpN2KFsuQD+yC6mrk5JPrdOkLDCT
X-Received: by 2002:a05:6402:3991:b0:6bc:919d:107c with SMTP id
 4fb4d7f45d1cf-6cb344dc1c2mr3721239a12.14.1797608153481; Fri, 18 Dec 2026
 07:35:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218150519.74965-1-frederic.nass@clyso.com> <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
In-Reply-To: <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:35:25 +0100
X-Gm-Features: Aa3M54oTIBOTyuHvKGWZYXA1RpfhapmFatpBLDr9rBbUeBxP5TwoWIkg0m-vRtQ
Message-ID: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Ming Lei <tom.leiming@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
	Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
> According to Documentation/process/handling-regressions.rst, Closes:
> is preferred over Link: for a regression report that the patch resolves
> completely (though regzbot currently treats both equivalently).

You are right, that one should have been a second Closes:. Thanks for
the review.

Jens, if you take this version, could you change that Link: to Closes:
when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Thanks,
Fr=C3=A9d=C3=A9ric
