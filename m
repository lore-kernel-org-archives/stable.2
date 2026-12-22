Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907002;
	b=e831feSUVQWQrQijqUS0dgoGxVNXFQXvi5zYKhydld8AwdIHjVVBt3blb3ARP+3loOKb
	 qzioLSYoMbRSQwf0fPWvRz7bZjTYoVEEE7pLGidTNvrxt39A+DixhXjNsyiTYIh2uizFF
	 EUbGEcc+xSlNJLwICNVHQ6kMvYlDMrVKOFJr1RbJ11YBr4IU6ITreoStJSq65MI3m1TVs
	 rXtbRXK8zN6LpLaWcDwh6Dl2oeDNqjqFx24pg6tnPb2eA7Lrw1yhRrqj9aIz+zPvhNhnp
	 NmmWKz883+LON8tPLkbst9pYyiN5wYetpAnerLEmpEvACRLEXJD3sI2q8wExcS3VunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907002;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=LhPwMArNbe80MnjokXa+dCNAWF2a//kNuyO++oSLClM=;
	b=jMf8ZlAwZSX8pb4hGI16Mv/NPZOkZWkX/V8JjcRGZl3K6hA6aq9BNPhVQbczBM3kosiM
	 GvrFYBKm8vUAH5fUcHQhA+rhZvNpoGNockA/6w/FVNCSVXeQAKYiIBx+SyxJiwk1CCtgN
	 rYWuvTn19QJIK1uLBOcTB59xFpNvyqv8uekELvQtNt+qfI0AOg54iWPB/VxQvucO7x8Ig
	 iSjy4y5mAgsmKSmJaxV2RNN8IWEPMKlQMOXdhJ6b3WurCpccXsfgCZKvLWZZTR3ucrOls
	 VvMaqOBQisRc7/WXbScBQC6X+y6PATwaLNSThD9E4VLFbZ0r4F3xwvhEyyo8BvS8F4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RjUBdG0D;
	arc=none smtp.remote-ip=95.215.58.137
Received: from mta1.migadu.com (out-137.mta1.migadu.com [95.215.58.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80599606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80599606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RjUBdG0D
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qC+aa5gv+UPu2Rq1FLzlVAyQC3H3cieHTIOBOP/0FV4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797906999; v=1; x=1798511799;
 b=RjUBdG0DHF5Uidau2/IBZoJOUMRsue54z7Of3QyutbHX2jfywRbQ60DDNoNPDuBir96wkMzL
 sbYUIqwtPYLZSNdLWh70hz5tHrR2L5CkD2hbMSHUvpZ+WFspwfFAukO3gtF1XQ2fT0gvopVEGGx
 +kBTWQhfW1ht39Zd1H7nWNP8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78839bc24c27830e;
	Tue, 22 Dec 2026 02:36:39 +0000
X-Mizu-Trace-ID: 78839bc24c27830e
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNQWU8M62M6N.1VXK9795O6NG0@alps1.migadu.com>
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether
 swap is full
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li"
 <chrisl@kernel.org>, "Kairui Song" <kasong@tencent.com>, "Nhat Pham"
 <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song"
 <baohua@kernel.org>, "Youngjun Park" <youngjun.park@lge.com>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
To: "Lian Wang" <lianux.mm@gmail.com>, <linux-mm@kvack.org>
From: <kunwu.chan@linux.dev>
Date: Tue, 22 Dec 2026 02:36:38 +0000



On 2026/12/20 22:26, Lian Wang wrote:
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>=20
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>=20
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>=20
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
>=20
> The xswap v8 series also includes this fix [2].
>=20
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>=20
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b628..3c79ff7f53ff 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_stru=
ct *si, bool swapon)
>  	 * that updater happen to be here, just skip adding.
>  	 */
>  	pages =3D si->pages;
> -	if (val =3D=3D pages) {
> +	if ((val & SWAP_USAGE_COUNTER_MASK) =3D=3D pages) {
>  		/* Just like the cmpxchg in del_from_avail_list */
>  		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
>  					    pages | SWAP_USAGE_OFFLIST_BIT))
>=20

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
