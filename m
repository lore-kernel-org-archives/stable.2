Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001071;
	b=eIE4HOex89JG98tdEqwrdT6EBaCfxNSHtwh9X9ZIr5gu2RmgT9pUT5c/N/PNOivfibG8
	 VhFw92vsELpg933vA9X9mA8v3BQIInPy6rp7YNOCWLD/LDm5Poxjm4Z6f0/a58Wd3NMFH
	 pI6up2XpGHgFwaEbajh7rcbflb9WDuPXlbl7RoTn2PW5YOn8IFompmXHDfmaGlxB2/APq
	 vvGG2pZ2bEWL3DCjscODykkYPd2yXN2asvNj3HnbCWl1sidJBOHAoxB0/m+tvDfDL1Ikt
	 FtFN2uD2/ppc9DF2dn6MN+b0DasMlZsCtoihBvsYYodypM7vWfndnZs8+BN161XMERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
	b=ghIBl8Vc4k+CtCJkw+IGgYSsNTB1ZWybpKwUcZVDB77NSy5vsDNlp+fCXY4KOq78eEFr
	 0y+EK+Fzgt+5JgHlPOJA662GckdPb0KIb6mrXRc881UuQ2YVCGhIreSu6xaMdyYx2+fRg
	 DRBgmiCIMGG5EOCjvyqytmZY1Z36Zu0kx33NKpqVq/Xg1ZYpDkgmchoXnXojJiQ8kijeR
	 /kRxvrLfMXVAbeFKJwRD1m62TX4PggKrJR9LYryIcyRg3J6S0ERcApq0ZmNOsvfg8EolS
	 0+YqLdMdykorKGtFSflRWGH1yM2EKkmKGlNE+HaE4nux4sPZRmBzFW4FthJ1duPGpHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oRXbJXIZ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4D0606A329
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4D0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oRXbJXIZ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so650870f8f.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797001069; x=1797605869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
        b=oRXbJXIZdmCRQ5Z3dTEixSYTBDJtFixtrnexzQ+/edmgRa6gjczQ3K155LvIIuCM+J
         69u/vNj0+I2CcDNNoAKL/+tRGCRj7buLFNAUYSjZmdUbnKzmA+y+54xQmpst8UrywTLx
         MxJwqNcq9HowdItxONKQzS2BErZvEfdE8bSpEXIkvnn1qv4Ns14EeuZtyc3fuCu0rjG3
         tM6EDXvtlsPjSANu99mZZgYP8ArcPcJPRozGIrblFE8XEdl5NiJVUi8dEcJqRZVeZkpA
         T0wf9l59mLY8xuSO5iPsqW2FI7wcYAMaGrmxYDh0Lbw85SezxC7GdKow4w1q8c11U1Ew
         QvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001069; x=1797605869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
        b=w3zP2suz+2/X8XX6HW0leTOKdtPMlNxtDwmKSJh1hq1nf+83+WjnZ9mFDx64eGjT8O
         stzbtn2q4oS1KdCIrMvYsxTmBPKT2758B4GII0HCWgxVsB1TfaPOrTBnX7yDPzTbsjjg
         Pic4uGywmPYda3AtWFESc2Q7tm2kD8xHLEdz494nadDDWC4hOUu93/O4MRQCsql9G9jd
         0dm4ELHLJHak5nOqfYWyIRsJW3gaLnOYCSvCdTRTBD2Jd2L6BBa0IUlqmzlp9/Ku33+R
         CKSEHUFxdBtZUy+IYw3sf8MrcJWSl9ngqIu8VGjQSJptjvzFqzksG9/oUpYZnqu37UEt
         HTgw==
X-Forwarded-Encrypted: i=1; AL+hErEoPEuh8ClNnn1peSj1tNDvBAKlK4QxMvNhW/G0xqqq8IDfakVb2AAHq8rHp/IIIQbtpFIXqmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXJSiW+TM69UqGlnTK4Qpf1lnhp2PfZZLH1n4e97PNb171SAk0
	M7FIq52R4wv4dVsYNkJlMpOgg0gkF4LQGbNTbmx7D8kDmwMy1FM3Dn5tiIJvV8RnL/E=
X-Gm-Gg: AZFdTZfoKa88MDjf95X8QCEaIOrz9L6DJJ0+eq/Yeb3b5CGNRJ30GBZxsNgYy8Ne/iq
	Hym+v+n5f5SiozUk3Y44gcKqaEJFZQgHNZgSASxANxNH0ElG4Q6+vlTCOg2tfZlXEDVtvRFE7wK
	3uDXunbyTt7RVaI7AplaT+d92cL8IK4ehuibwkG5qDY56G0PTJJsPWU4xSm/l9cJzL29Bo8TrqX
	MWN0DL6xW+lAmpfkrzngZ3PVn3uMoz1Lkx9is3BLq2UP650JWYBSB83P1t4EMnDLji5leS8aCl4
	xpe9Z2PNtyi3KZMhWSIuPQDLNkuRklO5+WfoMOy43A8gEE78Ed8LhYuyqhqnq4rQQiCkacjN4G6
	IPIw/nhHCn1WGB1wKwrTgNwmlA3UraCWjQOH+O1nCwg9COaWqZsOtg2ffHl77D0a8yaXzKCXoOD
	W0jIwULAx1q2BwC3dUHRDWYa93e8Avm/PVaKfXsaAnKfAbkHiLjAm9Csp2ssPyQerQeBpnXWCB1
	eE586jg5k7RTVLG7hxJnIUuL4nMHpMlUsQV+1ARhhAiI8KagdJC6ornzvtpMx+XfeCOT+4DrerI
	JYxSX2SinoYmbVlOK44cWUweFOaI4jH+uQ==
X-Received: by 2002:a05:6000:2b85:b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4e33d26617dmr3752597f8f.26.1797001069279;
        Fri, 11 Dec 2026 06:57:49 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm6489091f8f.51.2026.12.11.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:57:48 -0800 (PST)
Message-ID: <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
Date: Fri, 11 Dec 2026 14:57:47 +0000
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
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: Hans Lin <tsehanlin@google.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211035632.2181390-2-tsehanlin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 03:56, Hans Lin wrote:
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
>   kernel/events/internal.h    |  2 +-
>   kernel/events/ring_buffer.c | 13 ++++++++-----
>   2 files changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/events/internal.h b/kernel/events/internal.h
> index c03c4f2eea57..e9bddd0fea11 100644
> --- a/kernel/events/internal.h
> +++ b/kernel/events/internal.h
> @@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
>   }
>   
>   extern struct perf_buffer *
> -rb_alloc(int nr_pages, long watermark, int cpu, int flags);
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
>   extern void perf_event_wakeup(struct perf_event *event);
>   extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>   			pgoff_t pgoff, int nr_pages, long watermark, int flags);
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd276..39448cdf758c 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -311,12 +311,13 @@ void perf_output_end(struct perf_output_handle *handle)
>   }
>   
>   static void
> -ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
> +ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
>   {
> -	long max_size = perf_data_size(rb);
> +	unsigned long max_size = perf_data_size(rb);
>   
>   	if (watermark)
> -		rb->watermark = min(max_size, watermark);
> +		rb->watermark = min3(max_size, watermark,
> +				     (unsigned long)LONG_MAX);

Isn't there the same issue for aux_watermark? Probably makes sense to 
fix both at the same time. But for this patch:

Reviewed-by: James Clark <james.clark@linaro.org>

