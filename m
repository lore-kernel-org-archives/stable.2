Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008628;
	b=YyiZzBN724Ag7d2YsLSD/RwylJ1vQ+YDkoEWMrWWqvqBELjHPDvbVXyQSHdqSRTCyL0a
	 9+eRSNryp57x1bPgLfshErPeRGkyHE3oFRGMhuvf/0FyUSK3RitGAk8+9GROhU2gNBoSo
	 xzILklKffjxz0ur6O7C4ealYsFcpFH9Z2j9mCsHaDrk/NcSFaZcgmLoRlehB95D+fREyX
	 TYqqnRAX8UlUUTvzJpQHfMHCQsesgkjQ0ZgevcjIcoQJ/27CP8gDQDk+zhlb6gTvQDVJj
	 ocqYGrxWSNhNA3TY/Ay93j6MLDZvGrrsiQWwFRO8zd072NdcaUdQ3hT91vjaY5O1/Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c0NPdsy2qh4ozCvA4DYMACBmlwmxzqZEt4SoQfDLxvM=;
	b=Hph3Tj86HnZwagRv+n3GjMqrNeyf77s14LD21PVMBryCPU1sOomE+44+ieVuEBvEudpY
	 cqjPYH2j2FK6TGw7+rlsMnWW658bqotfbV1mCAgYT9cQaGqLhFfwgfTXykGtwSUUzh9Rj
	 DuQvZnPYYzCow+9DlAFOntsD9rGpNhdSP0lsJaAYBk91LmCJqVxpmLnqWVM3xL/Nl9ATI
	 jfELDEIcnViQ4gnyiYn5ifvh3hifr5q5kQRiMBtR0QFqhToTkwMUdt+lEWx4YOPNrceP5
	 Ct7WMOlPOTRUZxUVIQljttM6WqTWVQ1icdPvu7XyqLxb5eEqn7gePUhB1ARGWzbkgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGlctCSJ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BB2606A68E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BB2606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGlctCSJ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso12201305e9.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008626; x=1797613426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c0NPdsy2qh4ozCvA4DYMACBmlwmxzqZEt4SoQfDLxvM=;
        b=cGlctCSJe8R/Fbb9LJPr54N6ApHTGT9IDHiTPQjrD2lbcAZ+RuvfQVdxrdGbele/Um
         u/QpezutrTx9L3uloadt8RZWDoDFhVJX6mWQho0f88ow/k1MCAmZK5CcLkrkOMYsnZ7a
         lcTbyNQ+mrsV4BWf6pfJm/rr8iuZpVNGQPJrg1XW9m3BFNUlzDAjdKjE9QsRXbdYBEXB
         4HiRV7qa0PDTf1g1L7cVybbpLDVUfCae2onPAH+7fL8+F9BmAcuaNxhwuyw4ceNVX5S5
         LROexU6gqGe/SZ/Gzw7yyiJDA6HuWlGBvyvY1lndK/9sfV7a71HXjqIzaqs8vQ+7ltJt
         gAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008626; x=1797613426;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0NPdsy2qh4ozCvA4DYMACBmlwmxzqZEt4SoQfDLxvM=;
        b=Sll4co10KjlvDn1crFS2E+EyktwH+A1DMBPU/IDi07O4z+3FtAS/Dwcu3LTu4EK9zk
         7zEzfDJSHOEcyaEZqaiBrRq5wYLmIAcT8gX/TZh8ibr8SUHEu6dNrP4FiDKK28QYI/1k
         egQ/PBDZPQfidZ2MM5AziMhsB9cJr8Fvs7EJNbHtB3o3t2voe/AqcHajEPpw/V7GGTYK
         +eQBZhIrVoLLgKc6UroOwRNJ+MBLCg/pr4LMGCIADIbeSUCTxhz9po1A+Qap7iJm2k/0
         JNpVObPnM/7hsxj++Da0gDM2X4N9lsur3NWZ2arbQCaMFmK/E1MQXg73XIsk3g+u1Vdh
         FxUQ==
X-Forwarded-Encrypted: i=1; AL+hErE89wtbQAe75o5oMIsBP9J9JC0ZzWhnH6iyjIYJOGKMU+fbYBfy/1Rue93klFb6BX49PUN5tU8=@vger.kernel.org
X-Gm-Message-State: APuU4Z84FcWmG1ORT42PuK/GIoG3IlAd/jEaeMR5tGtYffkixJbmW/zU
	mq0ldqDQ5LvBBY6mzZJJAtYa8oGOJAIKIk9BWiFrz6nfIuT6wpnHbHmW
X-Gm-Gg: AZFdTZfKmwhBTkUl6U3GCURth6n9x/I9blZOyD6I4lLylzfQ7mPCFOb9xIIUzUMEypW
	iaLi973pgr4g8mQr8q1ustB9D+k57B30+ZCjZAvCln6kmaXjUWpFbXpioh2GXXlnLBq3jiyhj2b
	t2XukhQrLmtWHSrAONoG/e6MNAVf1wyPdqeb6i/hJAyxqzRUtdi2aK7juCjIshYXnHGUwMjW8ks
	y7dCDnCFGc8r0SHbOz7HFAeGx2rGA6A462vrVltGvmezrKHPx0vnuupnZPpDMQQFl6DClspxDPU
	ZboyE6xJWcTH6cQECe/fFz+XiuM//nBfZdzgjwe9V5maxfYW22HPlKp/J5m7MQiVh0bI8/pcOPD
	JVUr3yF/oNPznw8ABO26phC2OeAPN7rgUN0Ty1caVYQjsZh/VPcLaFbmmqKdGCIhjZkMId1CHBw
	TIPyVMfT6aEOTytBAf87aq1TFR/pJuwRj7d+Flv/MYv3HCCkJDt8Cz1lWopzmvx0g1XTJT7mFbi
	BjQbVXb1GQ4F+HmIJ2AEx9ofN3Tq6P1txLJvNq9h0C3A1oKJMj/NkcSni1I0r5iQcn942UAG1bX
	6S+EQR1YXLAF3w4H1TyDHtkvPkuHbRSCL6la5VVNkDhOGwrWUCgZbRH0z4wmbTNNOHJ9N4Ci4MK
	I+vIN4pIiDmI=
X-Received: by 2002:a05:600c:870e:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc28255814mr61925615e9.8.1797008625929;
        Fri, 11 Dec 2026 09:03:45 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cad9sm6195431f8f.38.2026.12.11.09.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:03:45 -0800 (PST)
Date: Fri, 11 Dec 2026 17:03:44 +0000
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
Message-ID: <20261211170344.192f0297@pumpkin>
In-Reply-To: <20261211035632.2181390-2-tsehanlin@google.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
	<20261211035632.2181390-2-tsehanlin@google.com>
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

On Fri, 11 Dec 2026 03:56:30 +0000
Hans Lin <tsehanlin@google.com> wrote:

> In perf_mmap_rb(), event->attr.wakeup_watermark (__u32) is passed
> unvalidated to rb_alloc(), which currently accepts a signed long
> watermark and forwards it to ring_buffer_init().
> 
> On 32-bit kernels, any wakeup_watermark >= 0x80000000 converts to a
> negative long. ring_buffer_init() then computes min(max_size, watermark)
> as a signed comparison, storing a negative value in rb->watermark
> instead of clamping it to max_size.
> 
> Change the watermark parameter of rb_alloc() and ring_buffer_init() (and
> max_size in ring_buffer_init()) to unsigned long, and clamp rb->watermark
> to LONG_MAX as well. This keeps the clamping unsigned and ensures
> rb->watermark is always non-negative (<= min(max_size, LONG_MAX)) on
> both 32-bit and 64-bit kernels.
> 
> Analysis and this changelog were prepared with assistance from an AI
> coding assistant (Google Gemini).
> 
> Fixes: d57e34fdd60b ("perf: Simplify the ring-buffer logic: make perf_buffer_alloc() do everything needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hans Lin <tsehanlin@google.com>
> ---
>  kernel/events/internal.h    |  2 +-
>  kernel/events/ring_buffer.c | 13 ++++++++-----
>  2 files changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/events/internal.h b/kernel/events/internal.h
> index c03c4f2eea57..e9bddd0fea11 100644
> --- a/kernel/events/internal.h
> +++ b/kernel/events/internal.h
> @@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
>  }
>  
>  extern struct perf_buffer *
> -rb_alloc(int nr_pages, long watermark, int cpu, int flags);
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
>  extern void perf_event_wakeup(struct perf_event *event);
>  extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>  			pgoff_t pgoff, int nr_pages, long watermark, int flags);
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd276..39448cdf758c 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -311,12 +311,13 @@ void perf_output_end(struct perf_output_handle *handle)
>  }
>  
>  static void
> -ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
> +ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
>  {
> -	long max_size = perf_data_size(rb);
> +	unsigned long max_size = perf_data_size(rb);
>  
>  	if (watermark)
> -		rb->watermark = min(max_size, watermark);
> +		rb->watermark = min3(max_size, watermark,
> +				     (unsigned long)LONG_MAX);

I don't think you need the cast.

David

>  
>  	if (!rb->watermark)
>  		rb->watermark = max_size / 2;
> @@ -827,7 +828,8 @@ static void perf_mmap_free_page(void *addr)
>  	__free_page(page);
>  }
>  
> -struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
> +struct perf_buffer *
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
>  {
>  	struct perf_buffer *rb;
>  	unsigned long size;
> @@ -909,7 +911,8 @@ void rb_free(struct perf_buffer *rb)
>  	schedule_work(&rb->work);
>  }
>  
> -struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
> +struct perf_buffer *
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
>  {
>  	struct perf_buffer *rb;
>  	unsigned long size;

