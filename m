Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231041;
	b=bwKxRVuO/XFQCI2FZPcRNw4WmB4R8oETnoucYruz3bYa/hunTBrwdQS1MCNUz5vBnwya
	 /pShOqm6/Iu/IOgoeTgj2k9657CQN69Vl+0lJ1v+Fq+QBER7aEHX9OQ+xCWcrWJFgRotN
	 T0tdVAa6achUFBQocFumC/+dBGdKEVEn8zJVHtf2NUlgHBtUnl7p6nR336O2Ocn6oMLCA
	 bgs9RC4eNd+7jJ1PrGBH3jit7/kFEkQo4kVkOMCU6HuznY2i5u0I8mYdO/wyaFCyGEYxT
	 4HnskGTiZ0/t9tT5vweua6Wi6eXAWDQg7Opd1lSJeKnXd9GqwW4LLY3RR8GQKBQmHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231041;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jTOZZLULDpW+MvH5gqLn0lE6To4fh2LcOy3EIOctCkM=;
	b=t7VKq20NKNm61gdtGItJgsQLBYuILkwq/k+EhEb2Q1mChBDLTmvnE85rgQuOA+X5XhiH
	 8SFSBE/G7NXh8vko8OhM60GPX/iokbYRpdZKMu/jThW+oP0N0uceztd13TBBYTM+2VAoU
	 ne0WHhtfkq9w+wKZvK2ZC96NlTI966wsVe/ewI/OtPgNsPt1lVqAszm/WuWj/rToCkej6
	 QkpKxh+PvF497kHoBLYdDtkyevh7i19+74A/6GrP7g49veP+Gfm8+vd0WiBeg3m08VwIU
	 L2hkkNsZCicadXyibi+XKmwx1K2ivEDIdTa+hmDS1IwE6hC18kPrDkmsO1yJMBi9N/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="G/UKl9Vp";
	arc=none smtp.remote-ip=91.218.175.34
Received: from out-34.mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F6B606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G/UKl9Vp
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V8hBelrhNbDxboYtLL7ZeJ3qKyMQVuShj6W+oHbFdFc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798231037; v=1; x=1798835837;
 b=G/UKl9VpcirWFjLYuqbZWzGawaXCfUxO8pyIPPDo+HBuy/CYI5+lQzu4DryJqeB78d7j4uif
 MuvqxN3Yg+TJYGC9ca+indhG8RljxZszTJ9nFdWAgQRsJ5hv+0b/0hzdKffh/WrvVLsFx3TFrx0
 bCiqcLHbk22PDH3J80lBqyF4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 15283d041b393dc1;
	Fri, 25 Dec 2026 20:37:17 +0000
X-Mizu-Trace-ID: 15283d041b393dc1
X-Migadu-Flow: FLOW_OUT
Message-ID: <b64ea967-a54f-43dc-88fb-4b009990457e@linux.dev>
Date: Fri, 25 Dec 2026 12:37:14 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] RDMA/rxe: fix rxe_mcg double destroy race in
 rxe_attach_mcast()
To: Junwoong Doh <jdoh.kernel@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: Bob Pearson <rpearsonhpe@gmail.com>, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224125932.2712512-1-jdoh.kernel@gmail.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261224125932.2712512-1-jdoh.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/24 4:59, Junwoong Doh 写道:
> Two threads can execute rxe_attach_mcast() concurrently on the same
> mcg object. If both of them fail in rxe_attach_mcg(), mcg->qp_num is never
> incremented and stays zero. Each thread then passes the
> atomic_read(&mcg->qp_num) == 0 check and calls rxe_destroy_mcg().
> 
> rxe_destroy_mcg() removes the mcg from the red-black tree and drops the
> tree's reference under mcg_lock. However, the function itself is called by
> each thread, without checking if the mcg is already removed by the other
> thread. This can trigger an over-put of the mcg's refcount, which can lead
> to a use-after-free bug.
> 
> Reproduced under KASAN on QEMU with fault injection in rxe_attach_mcg():
> 
>    BUG: KASAN: slab-use-after-free in refcount_warn_saturate+0xf0/0x110
>    Write of size 4 at addr ffff88802134d798 by task c2_race/9840
>    Call Trace:
>     <TASK>
>     refcount_warn_saturate+0xf0/0x110
>     rxe_attach_mcast+0x71c/0xf40
>     ? __pfx_rxe_attach_mcast+0x10/0x10
>     ? kasan_save_track+0x14/0x40
>     ? __kasan_kmalloc+0xaa/0xb0
>     ? __kmalloc_cache_noprof+0x2f2/0x720
>     ib_attach_mcast+0x269/0x320
>     ib_uverbs_attach_mcast+0x41d/0x630
>     ? __pfx_ib_uverbs_attach_mcast+0x10/0x10
>     ib_uverbs_write+0xad0/0xfe0
>     </TASK>
> 
>    Allocated by task 9840:
>     __kmalloc_cache_noprof+0x2f2/0x720
>     rxe_attach_mcast+0x7cf/0xf40
>     ib_attach_mcast+0x269/0x320
>     ib_uverbs_attach_mcast+0x41d/0x630
>     ib_uverbs_write+0xad0/0xfe0
>     vfs_write+0x2b1/0x1140
>     ksys_write+0x1ef/0x240
>     do_syscall_64+0x132/0x7c0
>     entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
>    Freed by task 9840:
>     kfree+0x2d0/0x6b0
>     __rxe_destroy_mcg+0xb7/0xe0
>     rxe_attach_mcast+0x473/0xf40
>     ib_attach_mcast+0x269/0x320
>     ib_uverbs_attach_mcast+0x41d/0x630
>     ib_uverbs_write+0xad0/0xfe0
>     vfs_write+0x2b1/0x1140
>     ksys_write+0x1ef/0x240
>     do_syscall_64+0x132/0x7c0
>     entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    ==================================================================
>    refcount_t: underflow; use-after-free.
> 
> Fix this by
> - Clear the node (RB_CLEAR_NODE) after removing it from the tree.
> - Skip the removal and the refcount put if the node is already cleared
>    (RB_EMPTY_NODE).
> 
> Fixes: 8a0a5fe0c462 ("RDMA/rxe: Replace pool key by rxe->mcg_tree")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
This looks right to me. Thank you for fixing this race!

Also, from a performance perspective, rxe mcast currently uses a 
red-black tree with O(log N) lookup complexity, compared to O(1) for 
rhashtable. Would it be worth considering replacing the red-black tree 
with rhashtable in a future patchset?

Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>

Thanks,
Yanjun.Zhu
> ---
>   drivers/infiniband/sw/rxe/rxe_mcast.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
> index 5ca9211ab33b..8e426db07408 100644
> --- a/drivers/infiniband/sw/rxe/rxe_mcast.c
> +++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
> @@ -110,6 +110,7 @@ static void __rxe_insert_mcg(struct rxe_mcg *mcg)
>   static void __rxe_remove_mcg(struct rxe_mcg *mcg)
>   {
>   	rb_erase(&mcg->node, &mcg->rxe->mcg_tree);
> +	RB_CLEAR_NODE(&mcg->node);
>   }
>   
>   /**
> @@ -297,6 +298,10 @@ static void __rxe_destroy_mcg(struct rxe_mcg *mcg)
>   {
>   	struct rxe_dev *rxe = mcg->rxe;
>   
> +	/* check if someone else has removed this mcg */
> +	if (RB_EMPTY_NODE(&mcg->node))
> +		return;
> +
>   	/* remove mcg from red-black tree then drop ref */
>   	__rxe_remove_mcg(mcg);
>   	kref_put(&mcg->ref_cnt, rxe_cleanup_mcg);

