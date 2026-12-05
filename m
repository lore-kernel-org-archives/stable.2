Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796454348;
	b=zF3s1+P/sdc1h1mYSkrPaLd450MMocfQ2QmJexRWK/KHNuUjPdn/OHAJwfyxf3YGgCbp
	 T3lpCex1P0AuRwqdC919ZTQJ//e2gPK9TKz+ZHd/XT2+xEbYO2C6ZkeCdlxsDg8gMCxT7
	 cBjdZDzP4E5dqnA0KEfyDjujupp+zrsXdxyySGBteUDxG6DpMmtRPXNKZk1hALsfW4Ls4
	 hQUdqAAAvXN4eyRzWjWkzWeoKfJl4o+iqFPEtAtuvirbleAgiPY2bTlkf4bx9yyayZI7n
	 e7Q5jWjHQc2sUf6iRChQqjSiU9FeHJ+901WP/0eQOWhX1jDuKIQTFqjho+WGv5MIGfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
	b=AcpCO4jZ0rFedKBGJe5alOXFG7hkht5DkJhtYA00bTlGRFGRdD/G0gkisvGFCQUQrUsd
	 DejAezdFcSB8X5lT57bPbAP7LxpuGkCUAa0d+x6QVQYOD1F1PPzaaAHpBousXvg/miSmU
	 ZIjSGWSq1Ddl4Ri8UOLCp1zprWOPeRRoA0OJTSkAKkxs0XtiRJ4ipaT/6lngKvCz87ZQJ
	 M2szvc4Cw8fpJlBKqBCHj2uBtEsPk8frcgtFhayissccKIxaKL5WA5BpDFz0kzEzCjJcE
	 LDrin2fcaHR3DyMYjbP3V4U/Ojy6RjCtIgIw8sfFv55o/NMHt8Yd0N2TtDXOS4nLJcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mil1lfyo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41969606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 07:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41969606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mil1lfyo
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5126505cb3so276717366b.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 23:05:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796454347; cv=none;
        d=google.com; s=arc-20260327;
        b=lsVlYxOCaLWX0HRTv8UXqKWft03IJX8qQYikaYVZErEIuwCbaAAXG6iWxb/1yXbbBN
         l1v/DaNZJdTk1bAAZmcy9FNKPZfB8uFcpfAd1/DR6L8DwYqTAcscK2VjQj9lh+vYIYhc
         1hya5gGCl3dU5De0UO8+1eJiFf11aR2HLKy3uYG0kHP6P5aly1YPMKnkS7eih9fiUV4W
         G1wAXJv6zwzopQvcVPqU+btR3CT2X82RGouhY66bVPh/g2IrR+10peQ1g+OAxJcl3+at
         XJYpyTkzj3lH4RuV++JZb7AOl/8qpu/GRVY2Py9+UYxeTT/t4artcaSByUOYbf7A9y6u
         XAOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        fh=p6iYOj4LdqnPjkisqMuqgmdvUJULav0bpFeg1bF2U44=;
        b=RCAx4re/HrqBkngCYajq6gokXG5KT+YwCtrveNPx8bb4uSpCGseYOjWSVON5A3D16X
         0HMGtDe3WvGcKmMn30aw/+goxR9CAjIFeOnwCnY4WuO3GS8LtprOJbfoxfO7cp1mqLUT
         vj7udIOkJPRXUIPnGSud9x6F3H9cEO7yU6rdMtzn6Y1bnQwPOP5LYXWZmy5JZGjQ05Y9
         tvaLlNyYf24vR60sD2enx9QgMlt95jAEHciYgHrXSYK+3XfTROwy/xleZTU4TNhoCR/h
         vcz9vou08WaEcvUNzrX9qbz+IEFBsV3q8tnm1S00FmdoMqb5I0LSOKnk1B6dBsP38333
         oDIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454347; x=1797059147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        b=Mil1lfyoPE6mkPzxcxoTzkNBctBGX+Fv/yg0VwQJ30Hsbp48ntumPk+NCYzjTK6NnP
         /yr4QAh/jDxmwhZNIc6dxln31iuSKyr5yryek6OpA13nvELeyfywaodbL7raPMuRrxRo
         olf8tY/zGZk+Sk0n1McLwyplsVdr3q3pklnqIcTXPln8stD586o4vEDE7jIQPeZ0BBSU
         UX3X2RLtxwpvB4yi4wcvXeuIpAeWYILIpWbepbxtNorvWly53d8x8RpcgVgqXHH7WdNT
         WfXFirn7UJJIqaYpQMvlRVdwkHwNunal+zHV1FxKuci5uSR/ZoxoWlQgedZF8wKpeZQ+
         GPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454347; x=1797059147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        b=JyROIshxPBYZ2yfVtaNVNaMhP0PZX9ThRpkXjg3kKbPjfHnjD60k/ofTXCVDs5b+JM
         Qyxe6AEQDaciP+hukXA2RhceUl5N+QIa00y5tVB05CcD0Wx+b3/id++5vjprLr4kPSad
         RIUqRP9IWN8i6QwusC99LeuXZ5apr536J0SDgTfJ+dUAew5+dzXIQfi+DT56Qwg5BHrh
         O+gautX/D0LFLEzVoYPd0zwUXZsXmX6KMgnCnLGSWZ6Lr9r1c+U4P/u67oGdm3LikjGL
         cbKPrMPK3ScuiDQkE012bvCOp2Fm+DnqWeVpbQMfAHVbiepABbxHdIlXi9sWequDm+Gr
         Em3Q==
X-Forwarded-Encrypted: i=1; AL+hErE2ozNooC/WkxZ2SXE5NO2W1ApofdlifSHjnHwFKsXRRbTmF/RAizb3qdCUQvu96oGHwfSSBbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ww6U+ZIKc/4+VpGogN48fYDgbioY72OgF6UVuU2jkjWIKm+X5
	4a2Xn3lzGZPt0QRq15YJyPJN4UhlPKdl2tBvE1RowSJ6hS5JNQZDz+iZYR1ioBFcBVtub/vmYqA
	NIif4ZlyMKaDYXzpHeP5uTMQc9CtJ7ZQ=
X-Gm-Gg: AZFdTZfRiokPLXxv14HUHJXvIKtsCh44IyeMHZJ9K6RB/lUXCpD0OBxm20lTsoCzzWK
	Sp2SbQUygv6I+sSHGGkKjlR8eBXzrNruy0ip2T85XOTJwqNlDzyYTHDxVz3VTZJqDkz30YVezjj
	vPLNA5EdzMBQxTm1bO0nuMPpV1UID8nTfz2X1u8YSW07MsgGSgJJK2V7KMdLIoSjYug0W/ZYDlQ
	dnnrAbtuTkEEUet6QtLNko7Hs1H4QdtFwOwM74UCdn/weKhtQ6fDfdyJ4hyI6ZG4W+BzhgJH+q+
	/MD8JSZ020TybuXN2uPyXfS2OJ4kKrTZ63uxatlRPQ1hmanlc4gj1FqEF0K7c2kin1Tlo9hU6lR
	sQPs7iTgjmSLC38Jun2WltPqbXXpgL3+XDS3GvYZ/sKKDK3QPPqugkYQRbu3FchKrRCMf4GDEYz
	B06mdXmMmjcl5kLcGl
X-Received: by 2002:a17:906:794f:b0:c2e:6a4f:a88b with SMTP id
 a640c23a62f3a-c5261830631mr261303266b.0.1796454346443; Fri, 04 Dec 2026
 23:05:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205031449.319131-1-albin_yang@163.com>
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Sat, 5 Dec 2026 15:05:09 +0800
X-Gm-Features: Aa3M54qqZ2TmdgWCIVXpNAfLdWh-5LQNSsd8RXhKMI-TO3q0TtbnkCYve73Dt3I
Message-ID: <CAMgjq7DGHwB2cW6z=W89YHD4DaFjdnh8WVHVPigP=5WSbZCyxw@mail.gmail.com>
Subject: Re: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, nphamcs@gmail.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, albinwyang@tencent.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:15=E2=80=AFAM <albin_yang@163.com> wrote:
>
> From: Wei Yang <albinwyang@tencent.com>
>
> swap_sync_discard() walks swap_active_head and, for every device, drops
> and re-takes the global swap_lock and does a get/put_swap_device()
> round trip.  A device without SWP_PAGE_DISCARD can never make this
> function return true, because swap_do_scheduled_discard() is only
> reached under that flag.  For such devices all of that work is pure
> overhead.
>
> Skip them without dropping swap_lock.  A skipped device cannot affect
> ret or any global state, so folio_alloc_swap() behaves identically.
> Holding the lock keeps 'next' on the list (plist_del() takes the same
> lock), so the plist_node_empty() re-check below is unnecessary here;
> visited devices still unlock/relock and re-validate as before.
> The inner check after spin_unlock() is redundant, so drop it as well.
>
> We backported the upstream swap sync-discard changes into our 6.6-based
> kernel.  LTP/stress-ng swap stress testing then drove swap 100% full
> and triggered a hung_task panic: the vmcore showed 17 of 256 CPUs
> spinning on swap_lock here, with 25 active devices and none carrying
> SWP_PAGE_DISCARD, while the mmap_read_lock holder starved on block
> tags.
>
> With swap full, each failed folio_alloc_swap() on an order-0,
> non-swapcache folio walks all N devices, costing 1+N+N+1 global
> swap_lock operations plus N get/put round trips.  The walk is over
> swap_active_head, so an empty avail list no longer lets it exit early.
> The same code is present in current mainline.
>
> Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB
> swap devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap
> 100% full), unpatched vs patched:
>
>   folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
>   allocations in 30s         916,734   ->  6,216,609  (6.8x)
>   per-page                   30.2 us   ->  4.0 us     (7.6x)
>   spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)
>
> The per-allocation cost used to grow linearly with the device count
> and is now independent of it.
>
> Semantics are unchanged: swap stayed 100% full in both runs, so
> allocation outcomes were identical, and swap_do_scheduled_discard()
> had 0 hits.  A separate test with 25 no-flag devices plus one enabled
> with --discard=3Dpages confirmed that flag-bearing devices still take
> the original path: swap_do_scheduled_discard() was called once per
> folio_alloc_swap() call, with no hung tasks or regression.
>
> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is r=
emoved during discard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Yang <albinwyang@tencent.com>
> ---
> Changes in v3:
>   - Drop the now-redundant inner SWP_PAGE_DISCARD check (Youngjun Park)
>
> v2: https://lore.kernel.org/r/20261204024446.3612318-1-albin_yang@163.com
> v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com
>
>  mm/swapfile.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..89abc9e09b27 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
>         spin_lock(&swap_lock);
>  start_over:
>         plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +               if (!(si->flags & SWP_PAGE_DISCARD))
> +                       continue;
>                 spin_unlock(&swap_lock);
>                 if (get_swap_device_info(si)) {
> -                       if (si->flags & SWP_PAGE_DISCARD)
> -                               ret =3D swap_do_scheduled_discard(si);
> +                       ret =3D swap_do_scheduled_discard(si);
>                         put_swap_device(si);
>                 }
>                 if (ret)
> --
> 2.43.7

Looks good to me now, thanks for the update!

Acked-by: Kairui Song <kasong@tencent.com>
