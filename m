Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796976043;
	b=2TWOgQsS/7mYeZxZX6+KRDO3L1YE5cfL2XsmyE+fsR0pEKXDu31P2wVeofM7bJ9+94/d
	 ZqtiheaZdbBLHc0iJdrJw6Tf7ky+pQzo4/rW4LlBrUTY4fKfSmVJIoD51ID/wAeTsac0T
	 0PeS0xz7EgCvVatLgo/EvuvTEKAfMQ6KL/9rpkyBts91/xSk1JaZxnN17dPMOk16hMemL
	 IvtUg12JWU0wzNub1TCmhfXB7VoRCQhaA6d0xH1B0xfRJXw6iW+CkxzGwOmCfQfO7e2R3
	 HHWjaZQtQlxJmBFROFT7LdQWFFH9P7JX5/QKgOBoncPSzDZJ8ztmO5ugSbOXq8vQsiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=B3Yp7LMp1v+PFXEavrKAYv6ofzuPzFHV99BGJRaUjPc=;
	b=pusQtw4pkOnwhSQ+e/JWHtUUs4q01Ugk3bMgYPUlm+I7vhoHoJ49CFjZBCn+2V5b0BE6
	 tboHQEUokUL7jsRF7lbG5uyLnyMUsWwKlvcLqqOyIJxyF5cXJpO8kuLzM6Ahk++vwFQzS
	 sriAHpmCrF5L2KF/Zu0O4HOfRRMdwF/EiTdwWzvk1lf/qT2Jg6WKYUAxQu35SAesC7cKO
	 /ZI51Fv/AWg2/jH2GsPLhY7eprHH6RgzfXZM0KDCWArq2J7ewYj7Oa+Oy5ZTfs+lpyWJg
	 n1z9UdmoeZ7S3WyjXGaJzVUl8PNk3Q8qgXvEwu8hdELytaCdwFEQ74923eshAIYxwbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="f/U3P0I4";
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA549606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA549606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=f/U3P0I4
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4tQsN4110279
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:00:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=B3Yp7LMp1v+PFXEavrKAYv6ofzuPzFHV99BGJ
	RaUjPc=; b=f/U3P0I4yME0f/+waHUuzOLw4+5N4zsu8bsbYrXp2kvfR9vRes5f+
	14WOLLslFIWpmMTWePqfo7wlNLgs696jox/8Fqftuv1Hxuh3M6tvt6YaSnXbduTz
	YU8AxhM3HHX0u/zP379Yk5gDvIYdlS1ukEFi+Z6+frRoDxOOqmUbpED+4LpXOxPN
	83qiWnFk64kNm2sdgczR1nY2Ky1UsY3v5GnfuZq30dxYzFhRg0HWfm1b1vBRv6DH
	EexlLZgHEBlDzALho0J8b3ShZLISukcX8nLAm/jz/B9HMWT2bSk0bcroLtMRrlTy
	SN2o3xqdiwgGtcMkYGvyLmr4vv8bHCfUQ==
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfmdss4xx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:00:41 -0800 (PST)
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c55c62103eeso47597766b.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:00:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976040; cv=none;
        d=google.com; s=arc-20260327;
        b=jJFRyTj/F/wTcHaNmkIlQ1ZHG8wKBuf9Fex1P+lPeMrzYwYnl8adWqsTBlakt9wn9G
         0tmsCmrPuzU+xy2TQ8Il6PZeJDpT72Z3eZhWeQz0WIiz4SU3po4k0VlqchG5pWgLc5oy
         hDFtlsle9wiPov4PCEuf3YgcBT40I97Y5VZGoRxCQWjt7LHBfYop6xw9IXridvZYEuY+
         YRFDFZjIAMS6QGoZyu0YSBI2s8mAlIrBjbxOHwsYWyY7F/6nz92NCJqmqibWf5hfZ2Vx
         sp5HZ+nbC8EBSHT9Xv1TtUZ8iSY2JY0bR2F/TkP9Vej9wZfL0Jw0traqMrO1DnFOk3ge
         vLAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=STs3jm2EElTwlSjBXI7td8nT1g/eZiNqhZ7ssi88XrI=;
        fh=jZpyNnNq9mPcaacwqsLIROdsr3zqMSO11bgTF6gb1fQ=;
        b=RW/97Ld4eAPX8SLhvwz2dguV4HzmC3lJNKz/kFQGxIh+R4KmJsbsGVfPShG0E/VfED
         jI8QrvxwlC3MAldTc5lZoWGo/oDm98HSHbUGlU0NUa+44yWTnFXWIAEq1ReIDHDW+UAN
         z4PdAERZGg1h8q1Kv3XzbodSQR/CkMVkpZocgDvwSrXsdqCN5PhImePk5WYLpLLzS4/9
         1QgjdxuVqzOtZxMPkSOv56KFeYILJiYph/P7ZCYlUDofBXHVS+YB94v4p+dVcxyB+7Qx
         PPXbNj4p/UwUlBAn9lk+//Of1aDB26lqtXEDla2oOcBFips6RuhmmpcbZaV/6aPbFvlA
         PK1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976040; x=1797580840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STs3jm2EElTwlSjBXI7td8nT1g/eZiNqhZ7ssi88XrI=;
        b=XDJROpdGevD/t89uD8IWaDlOgNG+asz0V4gCoPYNqUfWNQjinDq3QEOAsJ1TZ12VrT
         hMg4T058QROG23Ko/8JDFrvA+HXPWDfaW1xDCETM3A9qys8gaEXtqk7Gpe13a3j0Yvdz
         MOzcRgyWcALABqtMAw5iIqfop7nriEhKrpGC/5k3XSakp/WA0mtwupcfJYriYbNRYYxv
         6Vg5vGl52QhQXDETdw58ZcsA1rqHH4LxaRESRi/y6lmrEwpRrj1/XNvjqjlzeyxzCDUS
         BNbnlI7fn6ZdH4JYPfKa3OMdSplZmi48I+fQRESnW5wuYDxpNtWPJGcwc3qwwHMT/d13
         loiw==
X-Forwarded-Encrypted: i=1; AL+hErE3vpuF25lQghoOEdpQVcTGtHm362IPOSplTrhmHhlS8h8g4safpQkq+eYWBHJrYxsWTFEDlDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyz451KOugc4jzPX7sxdjqRlyuAuN7RmzHOaQt2Rr77GpSqdWX
	nVYPQIRVyLezVTId/Jran+0ylL7nWN3ePfMylgtvzy6rVz7adFE2aNCBFeE9bqFSdRjOkhWetyd
	DVfygwCBaJh51mi/nVkUjDWSZ13J+/nkQc7dbpSNu2a/b1ZSovwBgBR5ZOHFr0oRvENSrC10cOu
	O7fanmaevDplImT3YVelwbExffvZGaoWE=
X-Gm-Gg: AZFdTZfAH80AzkMmhHmy6DQbY28Z1F2kjq+S75h0fU0JLY3S4kisabSWmYBxBznBr2L
	YopzOLUHeWFDoOTN98Aziw7EC3ZYmN8EO0q6BxZdr91e2RUXUc36tZrBgVvEbTLpK55WsOJ/DMK
	ZYhMdzYj2xdumIqw95AoF/Kvxe7/vfObSuaHMV3kq+//mwdsaBhTwspK5wh7Roi69WK1Fe1R2b6
	kvUo7HOXk/yETbB+w==
X-Received: by 2002:a05:6402:274b:b0:6ba:3738:aa76 with SMTP id 4fb4d7f45d1cf-6c16caa579amr1186304a12.28.1796976040011;
        Fri, 11 Dec 2026 00:00:40 -0800 (PST)
X-Received: by 2002:a05:6402:274b:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6c16caa579amr1186262a12.28.1796976039206; Fri, 11 Dec 2026
 00:00:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
 <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
In-Reply-To: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 11 Dec 2026 09:00:28 +0100
X-Gm-Features: Aa3M54qT_8VmwGd1ySl-8JbOTE4jAAoBl_np7Tb92eYZfzFUCn0AfbDkXZ916gE
Message-ID: <CAEmasaWKJ6=Nnfcm2BzVcNxe8jvHo=rUuYR4r9yC34KGGYB4JQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMSBTYWx0ZWRfX7MEB3P6sGL49
 XGcWYbic3SbB6fmvly+HjUjn7Lkf4HjfbjypM7y7laJXjKoudNY44Gxf7w739vtO0TVrSTwZ/mA
 AizkUEniocBDZvF8eV8WeuiaqFoixgE=
X-Proofpoint-GUID: wAifRj-_U4gj5Wmr5nqvcdNMt398OOnt
X-Authority-Analysis: v=2.4 cv=RNkmjIi+ c=1 sm=1 tr=0 ts=6b1bada9 cx=c_pps
 a=edIAN7ErZTGbxav20d8A7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=4OgE2WNpP8yww339eGMA:9 a=QEXdDO2ut3YA:10
 a=nIuFr-8touD1a-RngYHT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMSBTYWx0ZWRfX1VnYvUanqYN2
 FcY48i9q6yO/J6FWksFbcal6pKNK6JcDrdDFRZHxWMOTB3tv5VeKcSYbr+DLPl31NcVPhrANSIf
 GI3SjUxpc2YQHAduOultUwmZdklYyteOz1MD5XjXqY42GPBLi0Z3V0unob1Qe25g9t+XjMbSvcw
 e/iR5iMJg2+M/nITdYErPzwfLIIZNgIA64laUlsZzQJucispr02sPlWOyRnB6SYM3LBCGaaclu9
 fdaA1WEkhIsYMQBv2bZeW6khaeGiHpF3iytyJcsQ7+Yg7P9Gd+sDvRDGG4Om5XJPL7bWqcwSXTr
 KaapRRUedPJrOwHpRO0AThjXE2wkNPvhdg96BZNVcPZ+9or27xiZf8MOTdYcAnTZLFKRAYOCBK0
 nDWMWIMqQiYCt+5o/SPv3Y/nDbHm1bywL2f/Ev9yFTqKIoLZ835PdDDp/dTqOOAmm+VangqyRPp
 oVzdPfHwlgfQhZy7Reg==
X-Proofpoint-ORIG-GUID: wAifRj-_U4gj5Wmr5nqvcdNMt398OOnt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01

Hi Yosry,

On Thu, Dec 10, 2026 at 7:14=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> > > diff --git a/mm/zswap.c b/mm/zswap.c
> > > index 811e240d71c8e..75635319314a9 100644
> > > --- a/mm/zswap.c
> > > +++ b/mm/zswap.c
> > > @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_i=
o_ctx *ctx,
> > >                 return -ENOENT;
> > >
> > >         mpol =3D get_task_policy(current);
> > > -       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(=
0), NULL, mpol,
> > > -                                        NO_INTERLEAVE_INDEX);
> > > +
> > > +       /*
> > > +        * Avoid OOM kills, reclaim will fall back to other memcgs or=
 using disk
> > > +        * swap if possible. Otherwise, an idle cgroup at its limit c=
an be
> > > +        * randomly OOM killed from writeback.
> > > +        */
> >
> > This comment could be a bit clearer by explicitly stating that only
> > non-reclaim paths can cause an OOM, but since that's already in the
> > changelog, it's fine.
>
> Hmm I think the key point here is to avoid "remote" OOM kills. Reclaim
> paths happen to avoid OOMs because of PF_MEMALLOC, but if they didn't,
> I think we'd still want to use __GFP_NORETRY to avoid them here.
> Otherwise, global reclaim can cause the same problem and cause an
> unexpected OOM kill in an idle cgroup. Right?

Yes, I agree, we wouldn't want remote OOMs in the reclaim path either,
so your comment is right.

Thanks,

Alex

>
> >
> > > +       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __G=
FP_NORETRY | __GFP_NOWARN,
> > > +                                        BIT(0), NULL, mpol, NO_INTER=
LEAVE_INDEX);
> > >         put_swap_device(si);
> > >
> > >         /*
