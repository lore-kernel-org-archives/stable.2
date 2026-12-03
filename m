Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272683;
	b=XMgRwmrk4cg8Y29rOZKkz7PvQTPqHpZXyh6EhC37x2jTHByByr135s3hk9DKVUvPNd0D
	 6SnODWj7/QQrZuH46PncoXe87FYh2nNbRqN64D89QEhzDn6Uw51ebit/DyJh7UFjXQrV1
	 Lola23bt7l9tybimqPzht0xll+ohvxIuTbpYFSzLZZ2620Uzmg2TtuY7H3v42TgnklXXN
	 Y0t4VyZXMpajkdbp7zj3/R0zwAzyoaTZsLiYhJhxeGlFPhzeia0l0AhaMkJhY38wZihEv
	 ASn0rs1ItasuZo4aSNrp70F4Fl/vWtub8SacC2mftsyWHBouaeHa1gm26rceASfthWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272683;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VpOC0NDDv0+xxYb0i9hbwBNCAjmj6oZN/HC5Csxh7yg=;
	b=oEughaABUQRS7xYr/fhQB5ihhHFoZ1w/SAU3W+kNQ3QLOhTMuWyejiQYKzsadsagjWzl
	 778nX/HLOlR/5snxXsgo/8YbAudmgmlu6TsJas94IMEGNO141hmXtst/0J2m8TYzRdrLw
	 7nkbSxonhmHYJlBidcYgoWRKy+wCiGs6ZymY0/m82HXjcEmt6inRK83qdihZHgoY94Qfu
	 O/cwGiNe8vj58HlwBKvu2UoG7be2T1jTE4RkBxOZApuiL+xMB0zv4c7gniJS77GuEyXgC
	 C/mHVNroomFjPlo2M6pkaeZ0hm7D7CmynSk9xFdPvqEF25j0VQVW3qOOd0MJy3U/8BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkWl+JOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DBA606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 04:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkWl+JOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455D41F0089B
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 04:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272683;
	bh=VpOC0NDDv0+xxYb0i9hbwBNCAjmj6oZN/HC5Csxh7yg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YkWl+JOqClI+dAK2bBUJNavQoez85O/4jbYcVeUNJEmkWuvrf7l15GRqAW1/Ysdli
	 dExbgrRU1kBcvHu712xUTBR63atEO8EvkMqP/3TB40yTW7AM6D96CU/ADj+mXPMq8z
	 OF3q97kZQnJQ4oPD3wSR018EUPB3JF9XuBkDWhUYiHujBpfp/WE21WU/AaKK1RnSNu
	 iWuAeAIHkNaOIXJACj0n0Jne1tWhMq5nAk0XzB+h1GYjPg2nNsKcIPkuDqjILRVMLU
	 ON7emgmggvNTi+dMFYsc7h7rZt8LsUlrxZALf8Xcq0Ez++DEV8xyy0S0M3wuD3ZtLt
	 hFqgjPgqWfOig==
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91f0274f88cso180977726d6.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 20:38:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7qxQyBPHXr0ha2K2QENZwf5WD13kkRot+6S3E+CImEXD7lg0hzW1srAzdemZrnncCRS6iPLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9otCwtknNK844I3u4w4V5gsVSAv6vchV/SfRA7AFCY6kLXLgi2
	qtzhl6LuUwJIV8x5sZup+AhN71lic/aHYpBT6tpn89Xd9SjZUS4VmeMSCjtJuxXePBQ+pbwVO+p
	XlQ3T+beKmbrU1JLIwDpD5E0PKY9ZRbI=
X-Received: by 2002:a05:6214:2682:b0:91c:67a7:1373 with SMTP id
 6a1803df08f44-92134b89818mr819596166d6.54.1796272682566; Wed, 02 Dec 2026
 20:38:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-fix-mglru-kswapd-age-v2-1-4cc37437af9b@tencent.com>
 <CAGsJ_4z-UdXQg0LYqymEZdoHALPmAZC7eGcXbGad6f0sdjmkcw@mail.gmail.com> <axCkraL5KIE_1bl0@chrisdown.name>
In-Reply-To: <axCkraL5KIE_1bl0@chrisdown.name>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 12:37:51 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w9-YnL0kMg+6KitrpDyoeJxGeY9Yg5CmrAiEeWqah-cg@mail.gmail.com>
X-Gm-Features: Aa3M54oZ-NvhoHA2OGGdnc7Y1MNVprBI5uANVAuuv2HgyLuO_TLERL8SyF8GVmE
Message-ID: <CAGsJ_4w9-YnL0kMg+6KitrpDyoeJxGeY9Yg5CmrAiEeWqah-cg@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: skip oom killing for order != 0 allocs in kswapd
To: Chris Down <chris@chrisdown.name>
Cc: bingfangguo@tencent.com, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>, 
	Bingfang Guo <bfguo@icloud.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:07=E2=80=AFAM Chris Down <chris@chrisdown.name> wr=
ote:
>
> Hi Barry, Bingfang,
>
> Barry Song writes:
> >I'm not really convinced this is the correct fix. It seems to work
> >around an issue with min_ttl for higher-order allocations, but it
> >doesn't appear to address the root cause.
>
> Hmm... the over-reclaim for high-order wakeups does need fixing, but I
> think the OOM kills are a separate regression and should be fixed on thei=
r
> own. Before 30d77b7eef01 ("mm/mglru: fix ineffective protection
> calculation"), lru_gen_age_node() returned early for any non-zero
> sc->order, with a comment saying that this was to exclude
> compaction-induced reclaim.

Hi Chris,

Thanks for your comments. My point is that rapid aging is driven by
over-reclaim when we already have plenty of free memory but still
cannot satisfy an order-9 allocation.

Once we fix the over-reclaim issue, we should no longer see such
aggressive aging that leaves all generations across all memcgs
extremely young, which in turn leads to the reported OOM.

>
> That commit needed the memcg walk to always run for
> mem_cgroup_calculate_protection(), so the early return was dropped and th=
e
> order check went with it. Its changelog only talks about the DEF_PRIORITY
> part, so it looks like the order check was lost by accident.
> should_abort_scan() still has the same check with the same comment.

Meanwhile, if fixing over-reclaim takes longer, I'm perfectly fine
with addressing the OOM issue first if it is more urgent.

Perhaps we could use the following patch as an interim fix?

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 91b301c9e6fe..5d325c20e9e1 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4569,6 +4569,15 @@ static void lru_gen_age_node(struct pglist_data
*pgdat, struct scan_control *sc)
                        reclaimable =3D lruvec_is_reclaimable(lruvec,
sc, min_ttl);
        } while ((memcg =3D mem_cgroup_iter(NULL, memcg, NULL)));

+       /*
+        * Higher-order allocations can cause excessive reclaim and rapid
+        * aging when memory is fragmented, leaving all generations younger
+        * than min_ttl despite having plenty of free memory. Avoid
+        * premature OOM kills in this case.
+        */
+       if (sc->order >=3D PAGE_ALLOC_COSTLY_ORDER)
+               return;
+
        /*
         * The main goal is to OOM kill if every generation from all memcgs=
 is
         * younger than min_ttl. However, another possibility is all memcgs=
 are

Thanks,
Barry
