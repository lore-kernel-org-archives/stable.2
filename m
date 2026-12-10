Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885595;
	b=jRV7s8kb8/TjjDnxLH/GmAokcXQx/TGR8lvEKB1OOGmTTqxZSwXND3DWx0jmFW75JGFA
	 NKSKBVVh+df2f587HJfaGdByeGcgXColNuaySm0wtUdXXz0nbGQ0ggCu5g7j5dOYZ7zTD
	 RNLt/UaWba1I74VoIffzBI3vtT4KF84y6SF67Z6r3UkZ/Fj1MBQ9p2rxLyqCqldY7bblf
	 3Rm3sxwfUOydrWc6yM2XM1O09Wt8KQXgq1BMs4jyTwJYW2xJptsLzuWNCE8R6jSXOT1hc
	 5Q1Bc7abhU/thunWsbv7R3WgsneTSZsO3KyB1U/jwIzK3dcqBtI4KqA+kvSG9Ld/esQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885595;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=49TUOAyjrd4zqzoYwStcGM2thniF+3o/6tmuiJQmBKM=;
	b=4MXE2IkPVEk04GE2IxmvU6BqdaUa8YKdi08RM2O3VWOwn2GVRlkJCExPghCfQbvC6UrU
	 OmtwcDQB4KnSa8tSTZkUqzdS/gw8dLGKhIg0gBvt4oxsHuZqguV1DFApAiW7tqdiR+l0Q
	 il0hRgnNmo5MgOUB2ddfvLc452IMgTKuJn4McCZz7QxidiUnuDeyZ1SWqflaz3lZRidR5
	 ClZZ/TSrldY5DphEp9avLVib3qweA7gY4Z3KD4/hGt7rzeS6+0HwIDopBFemy+5ab9g85
	 RjAvYfc8zhi1+liOtQQ5V1Rz6QLnw9WQoc6/0oR6+azBYEcllitJIrMSTSDd1lf+JDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJMyV1ma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A8B606A31D;
	Thu, 10 Dec 2026 06:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJMyV1ma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF941F0092B;
	Thu, 10 Dec 2026 06:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885595;
	bh=49TUOAyjrd4zqzoYwStcGM2thniF+3o/6tmuiJQmBKM=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=AJMyV1maGpNnlUCH2hMBCBSn2lr4S+tiswJ82+yPxKXaCo+yk0vEvJovb0dJjSqWl
	 v3Z72ukaLKfgKEY3hWV0e/GudanYbA74Rx7q7wsGEQQXVgHzfU/18SBFR7V5Fp7juV
	 1RmwaPRhEcV16Qpt/sS8z9zoH4f2bKb3zLMgCep1oam+lw1pbgEw8VfwCJ6Rf73fCc
	 Ppek7KSyB7I2eIJBGCA7v6lnGO5OHuKrzRR73bprB00mF1KGtt9mdhzN4zWBZgAJ2x
	 X9TZg4sevpxo6N7RRQQWhjIlXy1/ai9XPjuObVolE3JWGTl+eQDH2u6zAhBaczzjPr
	 ElFniay1mHGUA==
Message-ID: <01ea9da2-a21f-4e84-8fad-13b90b9a3275@kernel.org>
Date: Thu, 10 Dec 2026 14:53:12 +0800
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
Cc: chao@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] f2fs: drain in-flight DIO before buffered fallback
To: Jiale Yao <yaojiale02@163.com>, Jaegeuk Kim <jaegeuk@kernel.org>,
 Eric Biggers <ebiggers@google.com>, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
References: <20261026013536.385261-1-yaojiale02@163.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261026013536.385261-1-yaojiale02@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/26/26 09:35, Jiale Yao wrote:
> A partial direct write can fall back to buffered I/O for the unwritten
> remainder. Other asynchronous direct writes may still be active after their
> submitters release the inode lock. Their completion can invalidate pages
> dirtied by the fallback before it flushes them, causing page-cache
> invalidation failures and recording an I/O error.
> 
> Wait for all in-flight direct I/O before the fallback dirties page cache.
> This only serializes the internal direct-to-buffered fallback and does not
> change ordinary buffered write handling.

How about adding below interleaved race condition callstack to describe
the issue more clearly?

    Thread A (aio O_DIRECT)           Thread B (O_DIRECT)
    - f2fs_file_write_iter
     : inode_lock
     - f2fs_dio_write_iter
      - __iomap_dio_rw
      : bio submitted, -EIOCBQUEUED
     : inode_unlock, bio in flight
                                      - f2fs_file_write_iter
                                       : inode_lock
                                       - f2fs_dio_write_iter
                                       : -ENOTBLK, fall back
                                        - f2fs_buffered_write_iter
                                        : dirty folio in A's range
    kworker (A's completion)
    - iomap_dio_complete
     - kiocb_invalidate_post_direct_write
      - invalidate_inode_pages2_range
      : folio is dirty, -EBUSY
      - dio_warn_stale_pagecache
      : wb_err = -EIO
                                       : inode_unlock
                                       - f2fs_flush_buffered_write

> 
> Fixes: a1e09b03e6f5 ("f2fs: use iomap for direct I/O")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiale Yao <yaojiale02@163.com>
> ---
>  fs/f2fs/file.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 0c759cc99054..e54456e3a226 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -5596,6 +5596,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  		 * The direct write was partial, so we need to fall back to a
>  		 * buffered write for the remainder.
>  		 */
> +		inode_dio_wait(inode);

What do you think of relocating inode_dio_wait() into f2fs_buffered_write_iter(),
so that we can cover common case rather than just fallback case?

Thanks,

>  
>  		ret2 = f2fs_buffered_write_iter(iocb, from);
>  		if (iov_iter_count(from))

