Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298713;
	b=fOLHRGYV6ZbxluzumAlUBVTdyhO+m/8MSx7YGuri2d96nC/1tlaFe1LTFwNR25nT4xex
	 cjgYPqeQJI2Hl1RX+N57X27N7HZ7E15x9cLoIVtgnuMIu2HDu7Se55cM01+T8h8TxjRQC
	 +tENmyYplE2d0GYY0KOJqeBuJK/5n55TRp3uhN85fFVAXSEl/r48AfBDoIITcPNy2jdsO
	 H+meg12/4+iiHSqczQDktRTS4ws8G4TNEfPkDsBeo7RiFVv4EmIt3E3fL/yjWvadCYNco
	 fj2xJfeSsmXFnmTY37j0tHccfy1vSvKHfeliAmBCBJt8Llm3J+M+XQ3ryHYocNjZxwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298713;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zz1l/xtNUMo2S+RZJpfEtJ6T6tggboPQMfV4CWZnpmc=;
	b=5jtgs+B+7KFSWX6Uv7zPWjAkW5AImkjzs4/JiMegowMndHEFsT6JJIHSDS70HUx4dC9U
	 x34lc+cxrp63TU/p93Yn/dBMq74oWxw/eGQsSoq7KwoKUXet69YvBp4rFhka+ksYYGsYt
	 LgT2I1PB1Mzqs50CsGjapGEPEwFzFNdOt1dP3lFwS65ejevGB2q9e3LVz5Ha9soQNVxKD
	 PFjYjOL9NcxtawpK4us5trgClxFW7SM69HqbGGDciN3oGzwZ3zci8Jb74BeYScZf4T/kx
	 Jj9p9xGG7/27J5AFSsSXnGeB6zrAwPFfXE6xAWgQ+XGGMdm/oD3h4HFSrSIHVuWkhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kO//Naxk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED9A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kO//Naxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A2C1F01568
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298712;
	bh=Zz1l/xtNUMo2S+RZJpfEtJ6T6tggboPQMfV4CWZnpmc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kO//NaxkJo1WRGuLIc4sw6kBOPh1FdvWkfbhbvWZiE0UNGMHlN1vKFeeki27Mu+gR
	 /e2zJEb67Xis4AQJqu626Wnz8+h8lYuCLHoMtqibkjRLjWRuLQEoNfSJrHnl6YoEwv
	 8MNd+cIGQ5bHJurju44YCNVWWLna8PRIjA/P4pRatXzrEENr55aM7+mluVZ/ODfKex
	 SIfsxPFWfPh1eELOV3hHs2WbCtXDTO0Ros6QM3Blec5hSZ0Pe1THhcGe/9wnw/mppQ
	 34YGr/uuTpq6kQp9Jc7XOHUThp3wXRmYmcFlYBMxlea8+QqTqd/XMbP7/JzTXYHcN3
	 c1S6t+cW0KNLw==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f20c3aaa5so21089285a.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:38:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESerwnV7BrJfnQQTcyoSHcLeQWFWa5/eK3F7qk10i3Ri3VOlYxm3tPtqhkg+b1v0N8n/+L/Zk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+45U27WGKpAd4d2T8uu8IVU0uQKyDT658DxD/An6etDe21zsdV
	z7l0ugyNaD9+YBOuz02GiHLIMT6msINSVZOD8Y0D2/4Nk6lVqAtjQU6aFmADiGC01/qkTErCIvc
	lMWoa1MCeHkehlNiCQOxzAKyVq/K0s4A=
X-Received: by 2002:a05:620a:c44:b0:94c:9f1a:ccbf with SMTP id
 af79cd13be357-94cae950c61mr121226085a.34.1797298712116; Mon, 14 Dec 2026
 17:38:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
 <ayCZHK6C5jnW9yf9@fedora>
In-Reply-To: <ayCZHK6C5jnW9yf9@fedora>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 09:38:21 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
X-Gm-Features: Aa3M54oDu9mOtx-O3LmO0STQJpcsRrqmdjZEeUPcbx7dFIpaeQh8ViTJmeIDzqk
Message-ID: <CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
To: Baoquan He <baoquan.he@linux.dev>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>, 
	Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:34=E2=80=AFAM Baoquan He <baoquan.he@linux.dev> w=
rote:
[...]
> >
> > As large folio swapout on such systems will be split into 0-order
> > folios, and those will rarely lead to aligned contiguous slots being
> > used, such mTHP swapins will rarely happen. That means that checks for
> > such alignments will also waste CPU time, so just not try to attempt
> > such large swapins in those systems.
> >
> > Running thp_swap_allocater_test shows no such large swapins happen. Tha=
t
>            ~~~~~~~~~~~~~~~~~~~~~ typo?
>
> [~]git grep thp_swap_allocator_test
> tools/mm/.gitignore:thp_swap_allocator_test
> tools/mm/Makefile:BUILD_TARGETS +=3D thp_swap_allocator_test gup_bench
> tools/mm/Makefile:      $(RM) page-types slabinfo page_owner_sort page_ow=
ner_filter thp_swap_allocator_test gup_bench
> tools/mm/thp_swap_allocator_test.c: * thp_swap_allocator_test
>

Good catch! I guess Andrew could update the changelog accordingly?

Thanks,
Barry
