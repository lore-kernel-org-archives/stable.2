Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415003;
	b=qnHIrT03CqcU4PZjMV5FcXDyzU//edRMJnQnjOCgMwVHxXIDyp3GyMXD4BrPGEjzfr5k
	 euYMhLnfXyeUKKMdkaj4DjjbSR8/oSLbrE74ldxuUN8LEimdHGVkTI4lSOOW4mAcvcWL6
	 nhGp1KUB2LR1DTiojcM3dE54kA3R98C9Sx9L38CPSpszZzjz6e0fdkoQ3pQwwggjziL6c
	 W/aWL9bVjE8RAFqm0qFUkJqkugKmTJo+5G38meil6g6YrOXFbTVjBW6Hbf5SCPfGKxcap
	 +i3dBknUbtah6qVRW1wCpBU6XXjtmKBsAY3Kap4OBqGexrjPzvZ3IftexcH6VdyvdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415003;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:Message-Id:References:
	 To:X-Mailer;
	bh=eqzSf/nXBY15okTqDJGug5FQI7ToXVyRO4i85Xc4QjM=;
	b=rXEXaLHrtoD6FCg5Wj3Mh0daM8uOK5k5AUyI4gHCfXInn7sOMDycfXY523U7fK2joc1z
	 H6RgpuHm86ymb1r/W1i9gD7sRIpy3VTPYlWsYm596i9AMShjRk7xQQbf+XjDit3fgUUGZ
	 IPNjxNhu24Ut4zrx0iO7CmMHLjm3C8hm+5uqlK8OjVSaID9SndWrV8vrnYfnUbeu93GhV
	 Ae58aK96jzOOBvc+C2TP/XD8/Z1xn/qM+IaleVPuSZg8lXzqt1g095ny0bbJBw+GivzzH
	 wzkalDyD1uHmIYpdaZF2KSAQCgXZWCq/q1a+J3DcdNr8xXYgRRdU32k0OoKUDr1Waaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QzSvzdxQ;
	arc=none smtp.remote-ip=91.218.175.82
Received: from mta0.migadu.com (out-82.mta0.migadu.com [91.218.175.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5498606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5498606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QzSvzdxQ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ldwqjgg2eg4DF7M2mmOFJVWJx1L/dRrTx4IBVC+ecs8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797414999; v=1; x=1798019799;
 b=QzSvzdxQUoqPSrRfLsQnUxf9HKO0qDIGv33NUoaJa4SKRIVdrwEqR2tBoyNbKLcyRzMkU6sa
 sJY/JLrh3p8bs0Vm58GX8MHaoW8Ln/MZepjw9eeLGC5QE9PrsLX95u/T9q5DccJD2En+Tl1tCpc
 9x3026Oa9VoDvOJ8I1gMZ2Bk=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 341c96a315608f81;
	Wed, 16 Dec 2026 09:56:39 +0000
X-Mizu-Trace-ID: 341c96a315608f81
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] mm/hugetlb: keep max_huge_pages when dissolving surplus folios
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261216083436.3532978-2-love_goo@163.com>
Date: Wed, 16 Dec 2026 17:56:04 +0800
Cc: mawupeng1@huawei.com, sunnanyong@huawei.com, wangkefeng.wang@huawei.com,
 Longlong Xia <xialonglong@kylinos.cn>,
 David Hildenbrand <david@kernel.org>, Jinjiang Tu <tujinjiang@huawei.com>,
 Oscar Salvador <osalvador@suse.de>, stable@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>
Message-Id: <71614A1B-6D3D-484A-BE34-EBE4800B63E5@linux.dev>
References: <20261216083436.3532978-2-love_goo@163.com>
To: john <love_goo@163.com>
X-Mailer: iPhone Mail (24C69)



> On Dec 16, 2026, at 16:35, john <love_goo@163.com> wrote:
>=20
> =EF=BB=BFFrom: Longlong Xia <xialonglong@kylinos.cn>
>=20
> mainline inclusion
> from mainline-v7.3-rc2
> commit 267bede12d3b108ca29997ce280e927a570ec97f
> category: bugfix
> bugzilla: https://atomgit.com/src-openeuler/kernel/issues/TBD
>=20
> Reference: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.=
git/commit/?id=3D267bede12d3b108ca29997ce280e927a570ec97f

I don=E2=80=99t know what you are doing here?

>=20
> --------------------------------
>=20
> dissolve_free_hugetlb_folio() can remove a free folio as surplus when its
> node has surplus pages.  In that case remove_hugetlb_folio() decrements
> both nr_huge_pages and surplus_huge_pages, leaving the persistent pool
> size unchanged.
>=20
> Updating max_huge_pages as if a persistent folio had been removed can
> therefore corrupt the persistent pool target and underflow it when
> max_huge_pages is zero.  Keep max_huge_pages unchanged for surplus folios,=

> including the vmemmap restoration rollback path.
>=20
> Link: https://lore.kernel.org/20260814083027.1419487-1-xialonglong2025@163=
.com
> Fixes: cb402bbdabca ("mm/hugetlb: fix surplus pages in dissolve_free_huge_=
page()")
> Assisted-by: Codex:gpt-5.6-sol
> Signed-off-by: Longlong Xia <xialonglong@kylinos.cn>
> Reviewed-by: Muchun Song <muchun.song@linux.dev>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Jinjiang Tu <tujinjiang@huawei.com>
> Cc: Longlong Xia <xialonglong@kylinos.cn>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>=20
> Conflicts:
>    mm/hugetlb.c
> [ OLK-6.6 still has dissolve_free_huge_page(struct page *page)
>  instead of mainline dissolve_free_hugetlb_folio(struct folio *folio);
>  the same adjust_surplus guards are applied to the 6.6 function. ]
> Signed-off-by: Wupeng Ma <mawupeng1@huawei.com>
> ---
> mm/hugetlb.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 16e828e1c792..5e98980d7fb9 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -2448,7 +2448,8 @@ int dissolve_free_huge_page(struct page *page)
>        if (h->surplus_huge_pages_node[folio_nid(folio)])
>            adjust_surplus =3D true;
>        remove_hugetlb_folio(h, folio, adjust_surplus);
> -        h->max_huge_pages--;
> +        if (!adjust_surplus)
> +            h->max_huge_pages--;
>        spin_unlock_irq(&hugetlb_lock);
>=20
>        /*
> @@ -2468,7 +2469,8 @@ int dissolve_free_huge_page(struct page *page)
>            if (rc) {
>                spin_lock_irq(&hugetlb_lock);
>                add_hugetlb_folio(h, folio, adjust_surplus);
> -                h->max_huge_pages++;
> +                if (!adjust_surplus)
> +                    h->max_huge_pages++;
>                goto out;
>            }
>        } else
> --
> 2.53.0
>=20
