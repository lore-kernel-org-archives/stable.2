Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966105;
	b=MEQUX6XbBmVhvPNbCmATn+Udr7dZUQOMATTQoAssKpwfFdYXvcVLXpFnR4rZa4aQJWao
	 l3Y019l0E0wGgVNOaEK1zkFGjVtFegg5JNr995i8uB0X7q05uVpUf4sj5TJ1SAkAmkHvE
	 cTmr6oUoDRzuX6Aoc7+rLObjcVDs2AGtJ6UVsjPpGOvU2AKlwzIH4zjW265Ookd9YN1sZ
	 ouMScmu0MXD4K8XZLe2RKzNk+2Jnrv4rMCjX2NCSrZJaSiKUWs4mndy6sbUfOVo84d+X8
	 JkzxdbDfeyLHSDRhVLRf7xefAPrx83SD6irEFKzoPjkoX4IbuEATzrjFUZPQxozyEiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966105;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=xCEPS7LojV4k+K2Ndg86QhZeY89zUGGhCU+cXCce68o=;
	b=AYYR9CrSjhkLoW+bVLrH2sellpp32t76rKPS8T+oKgKBXC0N/qynXAJnxD3BS3ghuCPy
	 NGRvVuoVjxKGJvvVu85Txv4cML4Dh0k2U6hbAyTt32uFPWDZx1lXr8zSWezC1cPePJuOu
	 pxL7bT/9oTW0/fY73KvLGXK0uX51SQ3cUasvXVFThAHqVBofLPDGH1qHcYCEc1sHvdz3d
	 ab/ku3wFNiP0qWXQCjT2Y0U06jnRfgTb9CZahOYLUmbSYr7hEZ8cbvP/xq6eQasi/3DKx
	 xWxMHD+FVoWhbSOjBoe3XZ0MPqAlzBiEboadSjHM2vUXgU74h7GgKx+U+Prb2PlEsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=od1LoaDX;
	arc=none smtp.remote-ip=95.215.58.248
Received: from mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9501C606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9501C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=od1LoaDX
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r4kuq8VXuyjz00NY/ZbVTMwOphKsOpus81o6OPKqAsg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796966101; v=1; x=1797570901;
 b=od1LoaDX8Udjs5uAbeLRqHgCYdxHLaduBGvXaHrX2jbdAR2kE2P+Kvecy7hDi+5ysO8hElSb
 Rw30Wln+LSTAEkkTpTZV9np8llYd02U0wW4Esc0zOUUYuYCcS+CCHi0fKgsQIdY+zhyAPv+Wmfz
 t8ZB3LzgNSR0m0Q9PXv3ZSJA=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 559eb2c11c453d7a;
	Fri, 11 Dec 2026 05:15:01 +0000
X-Mizu-Trace-ID: 559eb2c11c453d7a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210150743.613959-1-vernon2gm@gmail.com>
Date: Fri, 11 Dec 2026 13:14:47 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 David Hildenbrand <david@kernel.org>,
 akpm@linux-foundation.org,
 osalvador@suse.de,
 manfred@colorfullife.com,
 dave@stgolabs.net,
 nao.horiguchi@gmail.com,
 Johannes Weiner <hannes@cmpxchg.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B1F09D22-DFA9-4932-A4E5-442014120D8B@linux.dev>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
To: Vernon Yang <vernon2gm@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 23:07, Vernon Yang <vernon2gm@gmail.com> wrote:
>=20
> From: Vernon Yang <yanglincheng@kylinos.cn>
>=20
> Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> allow shmget() to create invalid shared memory segments:
>=20
> 1. hugesize =3D ALIGN(size, huge_page_size(hs)) can wrap to 0 when
>   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
>   This creates an unattachable segment backed by a 0-byte inode with
>   no reserved hugepages while charging ns->shm_tot.
>=20
> 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
>   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
>   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
>   succeeds and leaves an inode with a negative i_size.
>=20
> So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE =
in
> newseg(), returning -EINVAL for both.
>=20
> Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size =
request")
> Closes: =
https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
> Cc: stable@vger.kernel.org
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
> ---
> Changes in v2:
> - Move the MAX_LFS_FILESIZE check from hugetlb_file_setup() into =
newseg()
>  so oversized MAP_ANONYMOUS | MAP_HUGETLB mmap() calls preserve their
>  existing error codes (e.g., -ENOMEM instead of -EINVAL on 64-bit).
> - Cast hugesize to u64 before comparing against MAX_LFS_FILESIZE to =
avoid
>  a -Wtautological-constant-out-of-range-compare warning on 32-bit W=3D1
>  builds.
> - =
https://lore.kernel.org/all/20261208130536.291507-1-vernon2gm@gmail.com/
>=20
> ipc/shm.c | 4 ++++
> 1 file changed, 4 insertions(+)
>=20
> diff --git a/ipc/shm.c b/ipc/shm.c
> index 83ac223352ba..2e31ce05715a 100644
> --- a/ipc/shm.c
> +++ b/ipc/shm.c
> @@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, =
struct ipc_params *params)
> 			goto no_file;
> 		}
> 		hugesize =3D ALIGN(size, huge_page_size(hs));
> +		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) =
{

The first part of the check is quite unintuitive. My recommendation is =
to add a short
comment to explain it.

Thanks.

> +			error =3D -EINVAL;
> +			goto no_file;
> +		}
>=20
> 		/* hugetlb_file_setup applies strict accounting */
> 		if (has_no_reserve)
> --
> 2.56.0
>=20

