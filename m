Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854033;
	b=rIXI9uiZIGoHGoKqjLciLye57m+E4Ph2S49xQ5Xdvk/oz6FyWoHIvC9PKUznTSheZKL4
	 KAQ6ivrmXlRbtNtJoh9yyYxKsn5sSYiN+38Wt7w0VTM5HMS/QvUiUvkOFr6rdzNykXEOe
	 /AVXrb66E4IqTvb+ivl0Y0AAfycYAnY8mikSDvIXCOQN1xziDiyGVo/y/WpxJhnDGLc7Z
	 gRSIN6E7oQwDFH4DAGMosKP6oh+nLRcR2yP1VpOKVmbhxJEfzE9feKkcGLfcic444UiVF
	 qxgjwFJ4eGWoAicpV8Dr65og5JxIe9s5q23MMV86+HYPdHgXbTC5+72iNMJ9H5o78iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
	b=v6ADIYb7hah9y2fv6ZAifBiMOztUpgB2tZFcNEKjNdOsgiiV5/ddBYK5Mzd0PN9Xd50N
	 FfSHMTtwjI7tM1R4k9BXI8870l2yko9+uKjbvP8u3qFP+/bqJr31TmkSc02Opkr5ZEaRT
	 LJMSTmfDanpTMcgtCkFdAUYqg7txn9Z5bKZ7UUV3hJt8OrvOjHCc2vAkG4r05+Lsf04fA
	 xfes7aEk2LTdv6n9ll30mF3T6Mje+jYbiKhjYAKl86Pp2O2IRvDFK5qFLqcN166+wXH0v
	 SAgy2tcnGdrTOxQYT5DBIc/EgVmRvw6tqTpfO7C6XEGiO0iKPMzcx3mvh8AEvfLNTjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMjvIJfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC4A606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC4A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMjvIJfd
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso24607e0c.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854032; cv=none;
        d=google.com; s=arc-20260327;
        b=HbLLjsrDXK9txWr4rNZmcGvhR/D9e8K+rKmvxjk7u28cMJ93wTrACgLMrbse4ERBCL
         ymNe29uaD7TbO7qmJ/+auF9FtUJTlU8vWnxMsFI9YoxzB/SAHZ0TR3/QSpIR4Mjl//fg
         cnrTq88YYcoZ2yWOn0vLpgFfsBrn2e3MZw1Kf4ZRXqxU/4RtJPkIcIvyVVem6TJXGABH
         iL1j4VUnK9rwLzfexpiWlNGMKFK66Ct6rNJbimLs7vDICMRhq1xijqs4PGRAupOYZSjg
         1YlJaPxgVFbHSKbSo35WBLSQkdNzq7HO0yOJwUK/ocCytymTCLmPuZ4JguoM+eIOXvBc
         dAuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        fh=SIAl3HWWFSEsUizXvXwzGlH5hOwsEqHIGhv2GfOb7ZQ=;
        b=e5LQQek38g/9SqoREJEXnNBFnEXbOngiBCssOJWePH7mqnHh3zkPnBMu/PBw3eaOAh
         OCaaVstOx0ktXXZzSNUJSk/NqXo003tHnUQzf/qEpr9TJaJ4fuksTtiurMNH06s+VWXi
         UJNUbkUU7iiEhaR4bBafhJQ01L/xgEJ/DWXohPJ6roW2tU7u5TlC7ktiytYOc3PRD0d8
         D4CZIngyZ3U9DqEsAuXikIpZasGfFcc0Y1uvDLVxnaOcccf3Uj57TbZzIwxKNw9kLMy2
         NTf+YzvhHeH89VYlwsmaOAqmkKRljm7JfFflJWkH5CFYsm3H3pI1jrv4TjY4GOFuznip
         Nylw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854032; x=1798458832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        b=vMjvIJfdEEXXv/QYFEjDHYMlGbNyov1fm6jknjEnln5ZMc7yotrI4ei28rBGh3uUzj
         n8Xm+pBQRU9Hc/UmTzPsocxEUKW47X3tIrkF3Pm8FqweLdyNy8yVRm15XuResWOUurGH
         TWjDBBLrhTMj8AvfVgGBdMA8yrnkrpXpJiiu1Nw/cvc+RL7KxA9GKAojuw4MsdatQ3+k
         GW+37f43TxQaSPK9PB9/4abPaBXyYsvN4spxapVWWi7nQyiTkMlLVQLuqs1FZ9ZCB5VR
         y4y1J0T+Y3L+JcI3ayWoK79x8s2tTnU+bCjYjP/QCj3kWxUKP96+I9ZeVFA5RnPSZrHE
         rOxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854032; x=1798458832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        b=Nrp5dZO9vkJuVqEoQtQTtOg8emGOdEc3xSsKBs+wW9jm+qdDyUKwr33YFO6bLJtYzm
         AjS8oredQ3NPg+XA778l1s+wXtx71Gz8RXvCQlKfh5IvIcqJNVoftiPsHczgqTO7+Z/D
         TDjwEqlbqDiv0Nzn0UfCFxxCOM4chtYDERM+dpWdjd9tZGHIRWu1A6Eu++s/J1beXrBP
         M95mjOH7n9lEs99y6z0QrwGZ9OJ82ufOn3MLnhwkP8anHpjOlbM3QIGPrNbK827ZlRsw
         LTZ2tt4tqlWbnV52OOkf/oGftdn95w1mfTt74PhjUgTMkVoRQh0i2T5Hkj1wodA57WrC
         cw7w==
X-Forwarded-Encrypted: i=1; AL+hErFuw7o1kpaiylS4Iz07vgSZk+m9A1inRdUFIbPwTTscxvQLzYhZK+19oaa0jwChoBO0F2ZKioo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAjmi4Oq5IQpa+LaRRR+t3474y6hUM4zVTFQus4LPiz0/uo5jF
	mGr+7LMFGiBqEN5QFOKIWzxg3DvqG+5tO3TRcWsDnYGVJWmOXNkf4E/eO/n4bZPYkEav2Ooe/Yo
	RpdwndbVzzz5VsdnoSQXVZGTypCGSoGA=
X-Gm-Gg: AZFdTZcEbcwifUPYE69a7C+gQSm+k6tAqEyx5j8ExmLRGRpg0m+xE1DKFJTW5NetMGG
	MqLw7Gw56SsbCVH70FgSQUGRCTEFHjckQO53p/IDlj8plJGeSULywKQqTz1/E8GZ1nsjSlfxspW
	dfW4baN5pUduWTRtVwVgUzX2utuuD6WiUjUV1SkPMWV0HrKXxzPmBJECLOsw8GzCyLpxF8S17Xz
	kyLnW75gmwRzKjkudFkcemwuWwcE8v79ri2GTgh5Hft1gj47ZW+f38dGY3bpvYQ1C9K6DpJpyQ/
	VrV+xYF+X+04VrW+SnYMpzWmeZnFtXGSBlMOx4XKHUwqki0bfjFDI20jGCBj4pOE6BcBPSbsK8I
	lAfHohTb45azMQO2PL9k+/sJYT3IAXFfPdAT2AjXoq2MaToQuAsvXoic83cFEQs/p6Sx8npD379
	IW9gGPQ5jp2gdn2Nw9hCeUcz62kmVM90g5UtU8
X-Received: by 2002:ac5:c778:0:b0:5f0:355a:37c4 with SMTP id
 71dfb90a1353d-5f1d4ba7abcmr1312063e0c.14.1797854032400; Mon, 21 Dec 2026
 03:53:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 19:53:15 +0800
X-Gm-Features: Aa3M54oB67h_iIbhgHBReRwSkGcOMkHvn0lbRqE1jidfAr3P7PPUIsJbGztBihc
Message-ID: <CAMgjq7DZdCEMfGNiAoKC2LYku2CgB1fp-gVvqZfYW5kAV10=hw@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap
 is full
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:27=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4d=
f@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.
>
> The xswap v8 series also includes this fix [2].
>
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b628..3c79ff7f53ff 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_stru=
ct *si, bool swapon)
>          * that updater happen to be here, just skip adding.
>          */
>         pages =3D si->pages;
> -       if (val =3D=3D pages) {
> +       if ((val & SWAP_USAGE_COUNTER_MASK) =3D=3D pages) {
>                 /* Just like the cmpxchg in del_from_avail_list */
>                 if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
>                                             pages | SWAP_USAGE_OFFLIST_BI=
T))

Nice Catch!

Acked-by: Kairui Song <kasong@tencent.com>
