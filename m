Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797537355;
	b=AbhiDNFId0tQnHCfi2Lh9ruFOlIXlKgISOdTPlg7RnRhMmdyuy39limtStAGl0o58JdW
	 wC2f9ZZRfrRmju9Gn0xtFNjF5CN5pKu6D6X2WMZtJ+0LgoOs5EOOZ8UZnGrqJgAS0j/sQ
	 wEtb7yAdvMzz1aVXBvwW21k8/AgADy04LDPLp5ReJ9vEyR51DeT4ZZlxOWsERWsoionye
	 j0yefcl1xEnFB/5qaHHHG0eaHhXmOyFkBsdNQEDvPtMDF1wc2qQR0/68MDYUR5CMHajdJ
	 aQdkyQsDmnVBn6a6ddpAmC3DZOno5n4hLBf+gSHh97UY19VtLv9Zli2sTAcYHjFKfDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
	b=eLL34Ln+XndHMj//bJ7OiA7lDC8m8j0KPs7l41Hvfm9WKssxhIE7nop2v3/1zoug3gvQ
	 JeIjS4kPInr+sWu4T3MCsCqu3kB/ZgcCVPtmN8JJz34thcArc1kKE6kbO5SDInVfodJpq
	 DgQt1D2Vod+jyQlUEhoZJ1HCzG5a0ife5fQMWre+SJkTfrjm1FEUc6eeWX2Si39AdIsJN
	 8zja6BQXc4uEvo55sSVp6ZF5PCkBvBc0o9aL6sES2u5DpkP/n5NEsLwvdVvcxwBKwHKlP
	 aM4bLwSQNa9zA6kBsNmjZxwSrKm1GK22WX7N055R7owpAbrMC13FQ0JI6ICJMxzSqJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t8lQ/wOa";
	arc=fail smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFCB606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFCB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8lQ/wOa
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso9316845e9.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:55:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537354; cv=none;
        d=google.com; s=arc-20260327;
        b=jrk1cr+dpHpOQ8jKkq21/VRLRcmGYFsGhiAmx621qJ6Denk3ojxkcRJitVzq4E+5eX
         kgDxYkXOKtH2+fn7+6wFuh9YHTiibpjrV9TTFgSObNpc8PYko7tSz34i6JSX2fvGPGft
         Z86waSOT+k5iF1PDffejlE5NEBVqlA6HEV+WgeBPn6l4lLp6BEuVNBVdg2bKW4aeEm3C
         uTPcknnSFN3wxeTGekXuJf0V5qwKk6dp8ylJfouRnRUJ0vY2/Dc6ksH1gvVRpfZyp9M5
         BP7fnpZoPh9Duglq/PrQ/cLNpTJOHs0+fWaTeQOoaiiOsWKq6TvnO1sV1i8FmKLatecC
         M1eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        fh=UOx8HhvI0gVfvZEljHJ9c4wV5omkSqqdIfaOSjzzrOo=;
        b=Mp9d+oszbHSYd6yw9/JIT+USu0WMkvdLckUyBGLWkQ7vtlgvryuDYXJROhfhjQ780i
         J6fpMr9C0oVjXZzgEMNHwGfxzqlEQaoitot2SfWdDujynTiOYvk1Cdk7oMw5OJ2dWXMw
         zUptRk+hCc52rHbaandeqsY2GUQXKBNo7ZeApl6SdLCXScHsDVrRZyeNopp6tq9uiYdU
         atGP+k7/Ggwjgsiymskt9+ZKWVMAXZLFiGxM3GDCjGn/aXmGfwHh0FEafwDGhwWFSY71
         m+rslBV0q4kdJOyd89ws60qU0IuKsTBFk5kZ5BvSqlCxtrCwu9ZE1hHzBXc0tM62B9P3
         KE1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537354; x=1798142154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=t8lQ/wOa6A3uRD1Uq1ef/PDm/e0rLK9TOGmt99DhNLK7EwOZqdfeyesNHi4+P0nKe8
         1+Bg/zxavthEcg8JT3FpFGXScJCU16I6da44ZX3/uvRq3t/uEX446r3iza1LoPydEfV6
         gPUuchSRLo7xUbbtH8bv4SpA0h/rGRAKXDme3qBV7Y+XWSZu4EyV6aDeBS3YTl4jBXBY
         7c7wJPiQWfSxb2yoERbno50VE7Wlbwu2fksEeXEOkn9YJw1x8x7o9q82w4ooaX7gD9j7
         IFtYih8lxdwmDERYCmE1QzOsmJOBkW/thzc8joIyvRdAAUba5gFaMprAXLDWu4znNbhK
         I0vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537354; x=1798142154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=G3BWTNjG8YWih/sb4psWC5kBHMFMTkQLB0Kb99PqhvT3VHB4QsYEQU0DkDB3LmlVPx
         kxEl2AKnLXoGmU2c+y1csU7bD28OAfEgXK4CJCNcfY1ISteLUOGiBUfswl5uw3Z9n4PE
         jlbSj/WlMu80ExWU8ijGLgYn7KYqSGup9BttuRbhTHW8zQ6XayTY5m0pFxabbEs38Jqv
         RM4wvAPuAFyFhqyi2CfVGrLPGey566a+okgon9bcPjR1hAbqq0Op6/gKbD5qOqlbHjZA
         ahLE30OU0eWVywNYffBTt8jd8mnN+bnGkh3NcaDjSi2rBWFYqze7elWLdiOQOkBXTHLL
         USCQ==
X-Forwarded-Encrypted: i=1; AL+hErE8I108WgwhCBrPW8jRavsMwF9xXWMQqroTt1NUd7KbRagL1cK9u+LQGiip8g0RBQTs6SAwQ44=@vger.kernel.org
X-Gm-Message-State: AB4q+uHubUeDNxYqsZoZL1TTs9VG1rd0I59kafRFHr4+6T0MW/OVvUxT
	AZldN7cc4u3iVyGtbP0qn1Hv7p+Hao4LckiDYDbgI7xvmAD5iD77PoHZliXAkWNxCiFMLTXbuYj
	agy8v2h4ZbGVpazkL5IPH6Ranl9R6JQM=
X-Gm-Gg: AZFdTZdOQjuwvP1UoClOAZDbGEU5iurEhwopIUYfq0BzDSngskdJ4xBkEJ1Zz6BwJQQ
	YeaPosvYfX2F50tf5f6qCHHwGxKaG2PC/U9syQy8SGwUUf2//EDwAdyw3LDpoRLurhpeiJM/BfH
	R8VsbdIP41Iu8o+4UzpJ/yBP9A9PETE0mG4+IVT5yHHTi4zibYrrfnpTid2mXCeNpS2aY9kUsQU
	EB44G8bg2Qxc/aC6TlZiB2MOlkN30mIzThVDl7ppwI8ir2Xfy63mdAYVqNmAYNqqkUtn/aOcGwj
	Nc6c4gM9J8gu4/czD05f40LeTtB9KC7i31oM0KCnfTN41WGBAxAmwb/fMmUnbNywwAfmILEtTFo
	V1vR/TjmeMaACh23QhiVtorW2id7jXiPw1xZJWsmIXYTJ0aNOgK3ZFu4HEmlwXy6csIeEhBxc5f
	Ey/sTfNKjcVbAbBpY57KyodhYhvKvHxhvphgPLJ1w=
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr54811875e9.25.1797537353657; Thu, 17 Dec 2026
 11:55:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221644.79-1-ndokutovich@gmail.com>
In-Reply-To: <20261215221644.79-1-ndokutovich@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Thu, 17 Dec 2026 11:55:42 -0800
X-Gm-Features: Aa3M54r5yBS3X85RRJkf6I-0-2Zw0IwQIYHxfaIed3v0QX8A-VIEb789nvpN9ks
Message-ID: <CAEf4BzZ+Nf-p_5rJnU0zTFh6WwpWao-yG9pghiHE5yVX=2NfHw@mail.gmail.com>
Subject: Re: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Andrii Nakryiko <andrii@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:16=E2=80=AFPM Nikolai Dokutovich
<ndokutovich@gmail.com> wrote:
>
> find_active_uprobe_speculative() computes the probed file offset as:
>
>     offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
>              (bp_vaddr - vma->vm_start);
>
> The shift is performed in unsigned long before the cast to loff_t.  On
> 32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
> lose their upper bits.  The speculative lookup then searches for a uprobe
> at the truncated offset: if a uprobe exists there in the same inode,
> handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
> consumer, and emulates or single-steps the wrong saved instruction from
> uprobe->arch instead of delivering SIGTRAP (or handling a real high-offse=
t
> uprobe).  If no uprobe exists at the truncated offset, a real high-offset
> uprobe misses the speculative path and falls back to mmap_read_lock().
>
> Use vaddr_to_offset(), which casts the page offset to loff_t before
> shifting and matches find_active_uprobe_rcu().
>
> Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=3Dy: a uprob=
e
> is registered at file offset 0 (on a nop instruction), the file is mapped
> at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
> Before the fix the offset-0 trace event fires and the int3 is skipped
> (child exits 42); after the fix no event fires and the child is killed by
> SIGTRAP.
>
> Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-u=
probe resolution")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/events/uprobes.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>

LGTM, I assume it will go through Ingo's tree?

Acked-by: Andrii Nakryiko <andrii@kernel.org>


> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 747c680b1f6e..5c089c3fc660 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculativ=
e(unsigned long bp_vaddr)
>         if (!vm_file)
>                 return NULL;
>
> -       offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
> -               (bp_vaddr - vma->vm_start);
> +       offset =3D vaddr_to_offset(vma, bp_vaddr);
>         uprobe =3D find_uprobe_rcu(vm_file->f_inode, offset);
>         if (!uprobe)
>                 return NULL;
> --
> 2.43.0
>
>
