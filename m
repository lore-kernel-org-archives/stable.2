Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216913;
	b=X9u9N17iRJGE1PUvCjiBTwLH2m0maxV8sLqcc2pA1vvG93nIXdc7VTXGqF9nJgnqePcy
	 EIdlPwf+gbidPgL94Tcf/ORdXffeP4b1ZAGByRVhNynt20RkGdcoqKP+l2KzPaQPI7rWE
	 DK5lSAV5hNiJOBp5pfXf626VyU0Zyr7HtyTd/fr9O1a97BgGrOYxAnOCnho7qK0KwMoyq
	 nMlx41EKMgzVTO0XJ/y+efVsUKK7SMWBmQY9MewgrnTCBaFqoQhADfqq/gaifKtuoAAXU
	 JmNLvOn7yUAgkESBy3X+STCwFqbLZBYVYuQArXDS74aa6t+iP7izQIgiwVH/CqI6VsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
	b=Sc5bfNry4VgPwrXTC0FOaMfmtbkOnXO2uTioRcjM28XW9hsORFhUB2mxyQ3ismjHiXeY
	 YH3xHz/Ie4wfZkeYgnJ5452Pqu2G+d2YR2d22/Lu+rTSgGMQdG5EfEjr8v8pxSy0Ua+Sz
	 3YlYyxsne0F6CQEz8UDPs8CEBQ8WFq5MiiOQDkgNtGnEvrAeTSjBZ5sQNzjc2Vl/JYbB+
	 j+Y8t3atAmnY0eZKZqSUT0eVAtzyCSyhpjqbt9b/RBF/D7AB38Ky4RW0zv0XTvv5v3RgJ
	 +v3+03h++EFrXqYlVbpE/+3Cvzfa7urquIjOiZdnSeavV/NmWNMqRB78TtMiUph3dOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="O6l0B/ci";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8C0606A331
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8C0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O6l0B/ci
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48ed188ee81so1555120fac.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:55:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797216912; cv=none;
        d=google.com; s=arc-20260327;
        b=O2OvWvZyi5wfmWs58anLysNOTAGBKMoKvVdTOVnhY/biD21OyCkEKMnuiBdN7QOND+
         EXt7NijQbgjvrGD3gtkTyuKf8HZRQTR5+XqmiXzEKW9vA/T9Bg818EStSg7CNsUnntfS
         rwceWatnhUdj8Q0lNITUQr+0pEroOL0NFxcngmr1bNsgvGhLZN+S+A0/oplW6vS4/wFR
         wwyV2SIzdZid7MFVkQZ0XxyzKYsDu+KWnwvpzTYwh+GUv2toY4eAD3gVdPUmkjNu9sFp
         t2TCs6NdfHbbVjNv6COT/iVlDbM6UQC05Y9GhiNdzTZnaG8B1d5MFHn5aH7+udB8yS3W
         A74Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        fh=0+JrYMUL858BjZ032sOnnoZWBYpxXO+NC6ytJpd72iw=;
        b=dK2HK3356zljmWrU4+3bq5xnLa4O/UankjtkCaSa0WQ5NUPUuW8ERramMXA/fISK4D
         pEdBAlIAbrP4dpYtCIOd+nW+EShyrMgTlV/CVVE5lJD//H0KINxRviLCp/MslUDZNagM
         txGLRemQx+D3HV5N+2h5/sriN8h0But2CjseSzzG6nwPhukVmUlZur1zDz9ttV5w/HKW
         NllU/og1nqvYu+fRkiPsNLeyCyKF8LARhoumK6IgO43sZstMbx4X3uY67NpW/twGLkFA
         fPpMjMMe1sVSp8p184NRQFPtHLdGesOBsCpCRa6cAILvwNPERQXirIKgRMsdAacfpLU3
         F6WQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797216912; x=1797821712; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        b=O6l0B/ciYcADHjMDh5j1HhW3TV/T9ITgDA7qTpz0DPA3zLo8jixcC20izHSCPps65B
         qUuGdx3+ViGeRq4hFzmc/eDe0kFzskG63xituVUjv3l+XhwJsOXuoguqiuX70NtabMhW
         4wTig5siE9OKmJh7Mnxpb9cbaGZEt7WUMKSHEW3HHTyGmaEZsPE8lpMm3XizLDCe40IP
         M+lu5g5WxU/mYSJH68gbTpiIKkSnLjuhMlkQyDw+4PwArgFjZ0JW3a9OmKiAGFHHdgRy
         nBJ5lwySFlwsqhkVNj12jw9+yDp3snfAnofxmh6amn/pNRgtFKm6AfP7jhSY44AruJml
         NULQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216912; x=1797821712;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        b=gvI1IoVF3TKNg2DEtldVxDA3s+Gm/TOd9pPWbsGMIE8cgBoAfIPrueBWWS0JeyGA6O
         4gDKjbWz69Qp+EbwpO0hNo2NtIOxYkc2Qlr7VuEuXe7sclDVi9HPsgd1uIqfdiNs+nXW
         C3gmuIl2emllIkr3hWRRvDbxVuYejx2MSz47mRQn5Zv6ZG8FQsoPJeF1ltdCnzuBzkAX
         CCMkmDOzASi74FJ0RznffThJcE4R54EffymhQ/qSIYQycK1cWU4ynIbiLL+4iTtESiJ1
         Yi1HfP6iF5HMRqTN7cx5j657TUpqd2mNIiz7jyXW3AtYJrGvpTLh0aK4E4j+YHTN8+sV
         dfkQ==
X-Forwarded-Encrypted: i=1; AL+hErEDFySYFdRPxqRE8XBNnvFPrwg3jLiP8wRbPIuFXBvP8hxD6EjMnvhVhMvehv87AUkzOrkEH00=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZykjUbr6byQQY4CJAeyoL8RtihLG7XhSBEls/yWr90Zy9ZgxO
	TGjK71AfhWqMAyxDJbeBYgQigw/rD7sEJrYIMtoTsJskvjNkBXnM8IiiORqagd1gbHTfnUitVpx
	NZznMY+YpmefvPvlrDvQZrxNREFaGSZawBMpwhwKZ+X+gNthFo1cH2ZSE
X-Gm-Gg: AZFdTZchNpwgD/Kb6yCfWye4TGJ68BA6uznjtMgFqCzyizEwZTz00BJ+PLOiW8J+BtL
	TFnL6Ra/PSxVvCxsIaNCSgZ/ADReY29fiE31V3wjuyK7q5K3QT8gzyZZ5HjpdXHUuBro1V9ESDY
	XbNHX6naqboqqVZHfE5azxuhWYKCv/+IYRMHfWWJ/LpYrLWLJkdX5KfeDCLjM9JD5M8+JCTKiYf
	AuBjkPLnVxBSz0GXFu2/oiVb4C6NLtFltJUHwyK8CdriFRGPxEVlVw3qw0gMk8LQqhbPAKw5OM7
	QWi/WsWX15iG0YdZARB7BSHJ3gNToS1Oi6KpFtrBYtXuEl8cAi1tQ8vCI/sRPMy7ShY8D3+Jb28
	nsCrjHA0QnqbppeHvs1O3TtcsX3vGykhGvbZfNHBpS+16hVhrzelb/25tkPHRY/a0HqlRplawB7
	av8WE8l+HqYQ==
X-Received: by 2002:a05:6870:1613:b0:4a8:b8ac:a718 with SMTP id
 586e51a60fabf-4fef5c43586mr5067733fac.54.1797216911490; Sun, 13 Dec 2026
 18:55:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:55:10 -0500
In-Reply-To: <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com> <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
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
Date: Sun, 13 Dec 2026 21:55:10 -0500
X-Gm-Features: Aa3M54oRyJp1brKowvnOSRPqUNRfLRxNBv-r6Fi5viOm8ibCq4uPm5pf5_fuZYo
Message-ID: <CACwAPhMtHifFHjWBLbR=U-SnSd+U+PDJiFRbZGQUXO0pJm3f-g@mail.gmail.com>
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: James Clark <james.clark@linaro.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 14:57:47 +0000
James Clark <james.clark@linaro.org> wrote:

> Isn't there the same issue for aux_watermark? Probably makes sense to
> fix both at the same time. But for this patch:
>
> Reviewed-by: James Clark <james.clark@linaro.org>

Thanks for the review and the Reviewed-by!

You're right: aux_watermark has the same 32-bit sign issue in
rb_alloc_aux() (where a large __u32 turns negative and feeds a negative
divisor into rounddown(rb->aux_head, rb->aux_watermark) in
rb_need_aux_wakeup()). Since it fixes a different commit (1a5941312414),
I plan to add it as a companion patch in v2:

  int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
                   pgoff_t pgoff, int nr_pages, unsigned long watermark,
                   int flags)
  ...
  if (!overwrite) {
          unsigned long max_size = (unsigned long)nr_pages << PAGE_SHIFT;

          if (!watermark)
                  watermark = min(U32_MAX, max_size / 2);

          watermark = min3(max_size, watermark, LONG_MAX / 2);
          max_order = get_order(watermark);
  }

For Patch 1 itself, besides dropping the redundant (unsigned long)
cast that David flagged, I am updating the upper clamp to LONG_MAX / 2
(to keep strict signed '>' safe on 32-bit 2 GiB buffers) and switching
the Fixes: tag to 2667de81f325 ("perf_counter: Allow for a wakeup
watermark"). Please let me know if your Reviewed-by still stands for v2.

I'll wait a day or two for any further feedback before sending v2.

Thanks,
Hans
