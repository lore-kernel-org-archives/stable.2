Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796861217;
	b=mw5RWMyGtAo6lOrNhFMKGJh4F7jym5QCkPKyTTcBXbAXg7G519iJRhFsTS9SHGts3Inh
	 1Kxt1DgYpX4QjLfnGLvqsOiYG11rZURU1wWHunLL90mWQ9U+DcgPlW3tZoj/HGPS0cu6b
	 3jFWtWVtYdnXdIe/Zu8lPaPMDLj2HWapq8IItDmpfO71NDmTsDUC0+fNaIq3k47Sn+FHT
	 RmI8q+H1y+2imZNpoKlNLOc+sNfwTYLOTlLKLBPPCbQaVkN4yY1PMyMmjWvn5SHFFAxk6
	 WONFH5tanTf/tpB/vdaywELNnB7D4oasgXh4D0QA0s3DsgQ7GvAzin1rcKT1SPdz58g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
	b=MzsVtyuKGdv0MYNxBIqtkjBMSKDe6Vyg1KRtpeYseSZmBDkgjfNuNgezB6OovcrNV1Mr
	 zBBgdYlhCPv6bbZb7zhjvKbpmkPZbqoP8jP4W/qQIK2kjTsbApwMnNph05C38dMevkdXk
	 5uFWyU3Fuqq1cOoX87oC3vEbco/eMnOwCHpBaFNMmNrDYpOV7YfjPEW/zwPlsWvJsssGN
	 aiEvpfi6fhDf06w96cD50hz2+0Ma3nuFp0p49PqDidPcdCiuI6SPfICzIKs+Sf7HkVmTa
	 n08uBgfRYvOr1fn2dORiexwyJ2E6WizmP/KA6k3hgJbTka7EdlTozJO1nBgdmZ9O3vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0oyXdae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B353B606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B353B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0oyXdae
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so53418f8f.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:06:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796861215; cv=none;
        d=google.com; s=arc-20260327;
        b=k7kaikIV/3Uwxv8pG7j93EhvhppMz+A3Uw47Ob16lv0LnqnR701TLvVZYSZpLS9KYM
         Q80tfpSf5VM7Pz+vrNKRjzYu8mqs3M+p/GrPzu+ynhZBquVJ0ZYnm3rdl5fjMTReuoQ4
         KcsekkvSB2c9iW2Du/Nv91NItW4zqUuB8WZk6+xyMqIAW4dUHRneO9sniRSsg/aaRw13
         i5KDqAPThybtjxLzZgxVynmxfakLSk1od/yx06lKkMf+4tl6cPzsjg77vs6FBfg8u40o
         nuxQBmwONu3u8hLmZ/eP/GMdCntB8GmeMUX0EbPS+l+WoSVGd+0nzanBzq6xKxhIj06+
         o7fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        fh=1MUay6hDOz3quQWz96KoJRQPZ+W0LqN89CI+pQn6a5Q=;
        b=TJpvTaTTyAax3cmubRN0pGXiIsILWqd3PwcAIK00KJ6Tu+03vQKW+sxb4IpDv/YQ/J
         I8C3PomS5DaoW1BAcr5vPxJQ4aP6NmBYeHzQVAg+i/N5YtX7oIKXh9fv2zf9WHQJST5J
         d7QR5A9KSupLbr6J/mbti8lj/aUEkCGHN0V39ZVfwUjjO+ambIFnw2Gg/xLCNKyTtbTJ
         n8iXlaW51HEc7tATRUNrQYEWVwthtTiGIh0+dZXiC0/1ejCFq7Uat8mziMalg6/0yrwo
         nbuXyYlATN5nSNwKYMsrWhhiRL02rGm2itW2ytqbZDXycbWPq1QDh0+A4mQtyCCa7JTk
         IOzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861215; x=1797466015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        b=B0oyXdaedLcY/wYKHqbMoh0PN+uhIz0sFDswk3Nu1LYDAKFCKcPV1hi+OPB8Fy9spt
         5eZkbL9IwzlcjH+4DT5p6n2kgwxI9MWQ0kLMNCHnZnE5p1U9HN/WBukqyUSDbS62KIB7
         LdKL6GkB7WWkdTT+L8amnEj/iJPz94wM8WE6i6igATBqx1fDk40qci4EM2EfzIHjvTi5
         8hsMqA5B3jYvyM1N+nZr3MszOLJK/VdcecpTdp6qappCG97g5/tNxMo2AUM7saxSgguP
         rMkYOzqDw1Bwh16YQ6QOjNLhIprmTwcAlFBqF1SRv1rKGgpHYMa8WqvnWboFDJeSd9co
         4fUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861215; x=1797466015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        b=KEqYbywCZUq1raXUQcnDI8vV7DimISolJW1qd9swEowLjbZ7QQpdPSLbBtFlFwstSi
         tH3iiLC3QO7tH0oa6BdCB2LjCfBY8Zj5b2CCyS+cdOQ++sZ/kke4SybmsNpP97LHEy1O
         6C/1Bd4mFOalYXADawYW0gBdfY6Vnqe5Z3GRL3ANtxfd6WmATBi8HiTrcVhLks9HsDPq
         UULsJCl7uiHvQ3UqH2usnA3Xcy6AhpTymthzPzMrPLMaQX9D3iRHgmTtSYEV/S8n3euD
         DpERqdQN8OgfTdx0h2EwM6DtMv5QrbaogN2C6wvWEiHrxB6rT71EEic3jPlNg9eipMId
         2t/A==
X-Forwarded-Encrypted: i=1; AL+hErE56615i0eS7cDWM7QAN4CbpBIBjAGrg6wIskNvdhIszooe0eRc0nWxfe72eNc55U85VVtVUr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo/LTCfb7vtiVlksefLXDquESptcGJbjjzVpn8/1nqJbqgckGp
	ffP3g45zJd15U2FmV79znlELgyJB+oR9bucrkeqb7HJ5ZWPZ5cdIt7ypsz20tZuGn2a7eoo2s87
	8hjT+Xo7LjnDApajSTFpFJpf0Xc+aYkw=
X-Gm-Gg: AZFdTZd5VqBPLot2TDgfpyGSeTMQP4oq1ugw040VzL3m1mQpPqZ3SekRCQvUsYALuMp
	+6GjRZo36sj7GG4E9zoLrxpUOiR0hKJzIuUe0LyqKkRVDbxxirXrplM+8who5RlTkhmwXF/5Ojv
	lDYcA9Jy9XxDpKgagOkraMR2ZmUAxv7eTCyRw01g4PxXxQYBnMmIDCfsw6RDt/UUsDFUHomMo8w
	ilifgRCenmmDM7koZQkmbwvU48Cpd3i2Yz6DpHOHI3CRklLZ0HRv7N1g9U4fJ0cLkb6nLEybHRe
	1kRZhSk1srdpzVDqc4s48lfLq2c2hy51aWMGHAb2KQRG6pNlMCGrQto6/qYbpT+Mfw800Q1OWhw
	9aTOitB46owD/TfAfrz1ogetU08OJFkXQK5SLUxusyN1zTwaepnkuW2Ropih8brNA0VvEozpQYA
	KoQQkJkGLeY8/4N9Vdq9CRHwr+cn3k07TM7aemLCxJo6qf5D/s0DYn
X-Received: by 2002:a05:6000:454f:b0:491:45bc:d69a with SMTP id
 ffacd0b85a97d-4e049f8a463mr5011962f8f.44.1796861214793; Wed, 09 Dec 2026
 16:06:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 07:06:43 +0700
X-Gm-Features: Aa3M54o4iCWgm8-srSOKdlBJWD-Z1C754zszA7FyXCH9E055oaFFO3Dt7nZFL80
Message-ID: <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:

(+Alex, who did a lot of solid work on zswap shrinker these days).

>
> Zswap writeback allocates a folio in the swap cache, decompresses the
> previously stored page into it, and then writes it out to the backing
> swap device. The allocated folio is charged to the memory cgroup that
> the page was originally swapped out from.
>
> As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> OOM killer if reclaim fails. This could lead to an idle cgroup getting
> an OOM kill somewhat randomly due to a task in a different cgroup
> invoking zswap writeback. This is possible in the limit-based writeback
> worker as well as non-reclaim shrinker paths like drop_caches, which
> unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> force the cgroup charge.
>
> Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
> -ENOMEM.
>
> zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> entry was already invalidated, which would unnecessarily halt the LRU
> walk. Return -ENOENT instead.
>
> Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiatio=
n")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Mostly LGTM. I wonder though, if we should only change this kernel
flag for the background shrinker. The other zswap writeback mechanisms
already happen in PF_MEMALLOC context and would not get OOMs here?

(Might actually ended up being positive for performance, who knows -
just trying to reduce blast radius for safety's sake).
