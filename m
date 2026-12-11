Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011455;
	b=sktG9lgh5ewh9S17j+GyX21oJPGP7FAzH4hYXQZ5e+gUyzuGyJnZEszWANpo9/PZn59C
	 llB36UJJT52+BkQx4pc8LZ6Z27tfvlayQVqZB9QQxMEAOV3PmelGY1DG3oJ3mnjKG8TxH
	 KiRC6nzAhmAgdte2gs6gTyZcLryugFBo6FycspLrfkpym+XXWxonQSjnBZo5p5PKwzTmr
	 tYq6oMrrqNIe+dQX/GHhNZwxdShuYAzdlqWMNKrlewjMAd/dLOIXWjTIZzmrMc8PAhQof
	 YtCIRnCJh28fcDa7sJ7vek5rgK7UIKT7iwrpKLGfII4Cx8Ooz0lZLN6+PlRl3ZwGmFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
	b=qKoXQ4TV3JWZIHYwHgceIdtVFc5tG6nTGsjDeUF44gxrcjHwDuaP1u2p16O67MoYnctW
	 sJs9gdwuYDyAFIbJ5dE8uU/9ToukfAuVuWIK2rimH6L6gCyYh+lxNyPi79HHP8xtmDPgI
	 CngFCvuuDpfMnbtYxtj3QOKKjpGj4weAi/s8pU+3tjthE8BHd1GJoN5SVV1ObJMBmcPdy
	 ImRfDBElWs6G/TFwDYugoRP8UPHITJZHz11ynzcmD1sDk/lqSw4xk3ICXDhQVUvl53EGP
	 19JsyJk+mgkCoU+PWkGdWIOZwJjx9JwC0VkK0ru2QhemzOMtAkDvUjL+DJyLQ6911PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIL3G29o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654C2606A680
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654C2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIL3G29o
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so905495a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:50:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011454; cv=none;
        d=google.com; s=arc-20260327;
        b=INbTNxC/CeXsTGQpyXWBoWE10BBZg0fovseBH0/hGzjemsK0YqNPqs9TR7CVpHGc1Q
         ad5AdgQ+bWgkQrhbz4okAJEb60e2WWCMlwi96RSYhGGalybZWTAhH9IE3827ontRYCpY
         Es2byLT5hLN7NnzJYuF9IIHNJwtBKAtfx2/ITkIQ3Ss5KpwpO5W438W+IQgYuSda4uFc
         fEhIw7YFhPKYyrrjEQ4m3YY+WDJqHXLJP/pGYTRMXXm52Kt0IQa1lbdAskBqRLullH/+
         kG1pwWHdEqVi9bPBan0x7ompqMfFn35PJw+OJ2GetXaXDb5mYuM6MB1acU/f8xIQGmZR
         qofw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        fh=D4KTBT+0EVjMy/0sjomRaYzXLjg6ChYDhXK8t+/UTwE=;
        b=GeJNGyC22iWJkiGXDYogymiorFq1e+m0/R1rIee782M1+U6t0uQAHi+RtDnzqPrRIr
         ef28Xmc95sf8tdlKdwTYPAho3VomXbiTFVSogURjNlmafRiv2gT/jvOGesaJ6B8iWkHV
         hFXxI0xwa/jtn4iM/mrzNrdswdkU+xP1l8rom29t//YkEGFUbzalUYdKYvyTIkxpUi7H
         O6DONekJUiy06pY1aOH37zJPbiTCSev8ArNqx42xKFWY7rfq/A9rVAxuhlZ2AeIPs5Tr
         cca9SdY930P96nibQ8A1oc87HaKnO90BZsFBt/fGKHSyZMPycjZ6pdgvhdo78tqQdX5l
         UhVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011454; x=1797616254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        b=zIL3G29oZJeSeWZWJ5he9lkKbUW8Ym1Dchi1qniCr6QQT3FQud1miTq+M2/qXetNjY
         /Z1u1rXUPWjFIAvNfV0CENm7jFv2z7HOujliCHKpBXrjE1SzOHQbb4nEOeLpsbiUKuuh
         8RXfX8vlTgMOZiMMsVWL686ReNrsjXLH8O5ZRFfFv0Se6Icr0YNVHiS6+0FqsfblB2+M
         T8MVQ4k9Yf47gTVwet76bFvsHQ9RaunB+IFTOP5EezmvVa0PNuwUe9AiRiqQQbCdOjJM
         LvCiGqL3yAlPu1IitTGzIWasvjBBT6mpATxdtkX1F+yjGuLBCVQTJAV0t+eIAhy2Kunh
         2R2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011454; x=1797616254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        b=STn3GKTzF6qrqw8X8dTD9Wsfr1/VdSC2YdahUmtZ0Tt0tTwacDS4FeCkWAfYQhRulA
         GtW3Cf2ynqFB0W8ldpezQMDocjo+5oxoDxnCov8IMgQp8EdUbfFpl21cIbJ1TDTsy4OJ
         o829IqNt3f6LKl8Vdn4bpj4wJt0ex2KQRkre7ryWEVV/040jQTp++INoFTu+P9ZQraHu
         MiJ4xq8BjqPlAU3VTCi6XgItH5qRcWSlFY497ZLHv/7fN+EC9nrnoeUVIAOE/+jDkstq
         U0hL3yqIktUNdl95aTDTvEnaIT8JBD5mGzqiN4B3sDvXbz2HJ3yD0Z2phk9+8AGFNnYK
         Olrw==
X-Forwarded-Encrypted: i=1; AL+hErEmD3O8GMyIAGWcdxxt2KV5gYjIgX+htmyA9kX3Gr0ZVbEY4WJs1pqTCD1I7c5niZUXmW+Agmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvgNrIC7862DzWq9CMdFV3VcPtAa2ronwae6CNc+OLe7jPf8fU
	akmo2O6lECWmLE1SxNSK+d2QIgBPhrq9cJM+O5yHFaiZegmU7d4w4yHEf0KUdlvofWyLSVVSztb
	4wNDx1fLx1T5UU6+yc/4wM55KRZ7fxsk=
X-Gm-Gg: AZFdTZcP32m93Ekh5vMskrT5cs0Z5/fASbhRX91HuS5P0cX+Ml5hS7eLhLJqeCb4KYB
	33PWEHpjqONs3fiQH0QPJQ2aXcT39B71hpR8OWVZ/RhEO7ySNz9WzV9YNd9gWlQItLEyDPr8Kmg
	aSA36swFAFR1/KwwTyOJvIUtQCfiD0GVdmxZfsrL08b0aLDSpBbLc7jVrEHYsrMYTeFFMEunNcH
	ktvtVkpNRP9LhdKYFicJfxK+ybPFvQeIzQMYNeeckmWOncpEDgaFRrUn1g5PPETZBhO0nwVZOPm
	d8+RYLyw9Z/8Nitm2UTp8FBkG8N2Jw1/eUuOKtbPs8cuVFQLK8wl5oYd6gN+rKzcyO6yTWsagpi
	W8NkQWQE+y9oNUILxfiOuwhzF2KHdmSqfVDUdAGBwByi9gY3UR5x7Iu89o/PlEXNYErU9+1r1jp
	ADm8Aaa+ZPgEttlp8ahv+H1odH9e2zXMJfZDiCcsbEN8S7Xpw=
X-Received: by 2002:a17:90b:1e47:b0:3b4:1a5f:8664 with SMTP id
 98e67ed59e1d1-3b8ba8a6ee2mr2793012a91.65.1797011453541; Fri, 11 Dec 2026
 09:50:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Sat, 12 Dec 2026 02:50:40 +0900
X-Gm-Features: Aa3M54qdXU9wQwsQNphAtyv_08FmT5A65RXKeR1aowuQ_83iPHm8r4wDlrlg08s
Message-ID: <CABFDxMEFnPLzk+soZMcXReaMmTqRJ128hF9-UvxFMFDQYUbdvg@mail.gmail.com>
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: kernel-team@meta.com, stable@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>, 
	Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

2026=EB=85=84 12=EC=9B=94 12=EC=9D=BC (=ED=86=A0) =EC=98=A4=EC=A0=84 2:03, =
Harry Yoo (Meta) <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:

>
> From: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
>
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
>
> So copy only the requested size instead, like krealloc() already does.
>
> Cc: stable@vger.kernel.org
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> [ harry: use page_size() instead of ksize() for large kmalloc. ]
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> Changes in v2:
> - use page_size() instead of ksize() for large kmalloc.
> - Link to v1: https://patch.msgid.link/20261201165256.1286791-4-ekffu2000=
98@gmail.com
>
> To: Vlastimil Babka <vbabka@kernel.org>
> To: Harry Yoo <harry@kernel.org>
> To: Sang-Heon Jeon <ekffu200098@gmail.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Hao Li <hao.li@linux.dev>
> To: Christoph Lameter <cl@gentwo.org>
> To: David Rientjes <rientjes@google.com>
> To: Roman Gushchin <roman.gushchin@linux.dev>
> To: Michal Hocko <mhocko@suse.com>
> To: Danilo Krummrich <dakr@kernel.org>
> Cc: kernel-team@meta.com
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  mm/slub.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/mm/slub.c b/mm/slub.c
> index d4a5985e8356..e27a3f00a295 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, =
DECL_TOKEN_PARAMS(size, token),
>                 if (!n)
>                         return NULL;
>
> -               if (p) {
> +               if (!ZERO_OR_NULL_PTR(p)) {
> +                       struct page *page =3D virt_to_page(p);
> +                       struct slab *slab =3D virt_to_slab(p);
> +                       size_t old_size;
> +
> +                       if (!slab)
> +                               old_size =3D page_size(page);
> +                       else
> +                               old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);

Thanks for the quick patch, Harry.

In v6.12, get_orig_size() does not handle kfence objects. So do we
also need to send 9ef8568bd7cd ("mm/slub: Consider kfence case for
get_orig_size()") as a separate patch for 6.12.y?

>                         /* We already know that `p` is not a vmalloc addr=
ess. */
>                         kasan_disable_current();
> -                       memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> +                       memcpy(n, kasan_reset_tag(p), min(size, old_size)=
);
>                         kasan_enable_current();
>
>                         kfree(p);
>
> ---
> base-commit: 4eee01b1742414277e0b4ff1049f2402bdddfd54
> change-id: 20261211-krealloc-fix-f41f4f290c0f
>
> Best regards,
> --
> Cheers,
> Harry / Hyeonggon
>

Best regards,
Sang-Heon Jeon
