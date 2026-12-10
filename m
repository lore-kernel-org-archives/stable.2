Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925424;
	b=wxNX0d3bMCWwfcVHZ8dvc/9V3rtq4Kc88Hk8WY3GkdU25uJUw0mkqoKRgzwfW29nhVWN
	 7eyZ9xz4Yk53nQFVgRZ/yQgEodgq+gIPTcb2Mf0XBqmXNW7glf0FrL3tAt0885Ozv7oRS
	 Q9r6R2nTcuy7/I8lHc5fxa6BH3gKhJSgZVbITP7VqRPU/F3I6d+t50Sv/Yzqc7ylTmeWe
	 e2hgRja2YPhpfkkO92JJDlJJD+95f62txNTvWmKbgddM/m2JPAMabm72Z/DroOYXT046p
	 qB9jVf73IkM4RqHdCjQhj3BsYMUmKW5URd0X81ABlOMcTQI0pJN/RSYo7TxaYGapiBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925424;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L4vGMixSTX/WECAH41MbDo9yEwavA149wQnqFCgt57s=;
	b=YiGOIThEr+Wpgzhg5XZskiemR5vK4OyOHZHauInhmXfUKj+VSdRu+OJvXBVaHt/dGH2O
	 1d6pS0CwOauXL1CVj8+kIE7akqg4mi7MPTsaDWdiN6kFVFXswx3zS+LgVBMeIvJKUscab
	 1BIHFfeHw9h4Dn+HdloQ9pnd6t+Nl5iKuvA3lDTfIZTWxrbGn6gS9DUW68t4u309vHaQp
	 cWG7StkA4jNpmzXya4Yd2p2tEc7pBm0hzoogXpkqL6ySjkUgHc1f9Abk5lOo5Yls4PXue
	 8XcF3IPZAyf2TrWRZX66mPPcN59YbDmOcsV7RNVdebIbENEv2YJvRz5FdUCv+66ZQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iiKEOw5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC1B606A31A;
	Thu, 10 Dec 2026 17:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iiKEOw5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DFB1F0092B;
	Thu, 10 Dec 2026 17:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796925423;
	bh=L4vGMixSTX/WECAH41MbDo9yEwavA149wQnqFCgt57s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iiKEOw5Ug23DRlTbnsJDtDB2YA9drotDy8aoPoOVJYd9W/yymt8S2nMNYVOxng15E
	 HmnZI41Qcg6uWPKgBBkFRnkpx0zsHuS1DVMp7q6seVF4nu5Oqalw+70lJVDLqgihPX
	 1Lbk2CfYb/KW3NJSE77jPiSTBfxSLllXIl+zEyAM=
Date: Thu, 10 Dec 2026 09:57:02 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Vernon Yang <vernon2gm@gmail.com>
Cc: david@kernel.org, muchun.song@linux.dev, osalvador@suse.de,
 manfred@colorfullife.com, dave@stgolabs.net, nao.horiguchi@gmail.com,
 hannes@cmpxchg.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Message-Id: <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>
In-Reply-To: <20261210150743.613959-1-vernon2gm@gmail.com>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 23:07:43 +0800 Vernon Yang <vernon2gm@gmail.com> wrote:

> From: Vernon Yang <yanglincheng@kylinos.cn>
> 
> Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> allow shmget() to create invalid shared memory segments:
> 
> 1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
>    huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
>    This creates an unattachable segment backed by a 0-byte inode with
>    no reserved hugepages while charging ns->shm_tot.
> 
> 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
>    loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
>    SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
>    succeeds and leaves an inode with a negative i_size.
> 
> So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
> newseg(), returning -EINVAL for both.

lgtm, thanks.  afaict these segments simply can't be attached because
do_mmap() rejects both sizes and creating one needs CAP_IPC_LOCK or
vm.hugetlb_shm_group.  If that's the worst effect then I don't think
this needs -stable.  If there's some worse impact, please tell us and
we'll add that info to the changelog.

Also, a request above LLONG_MAX without SHM_NORESERVE used to fail with
-ENOMEM and now fails with -EINVAL.  I think that's fine - it's what
shmget() without SHM_HUGETLB returns for the same size.

