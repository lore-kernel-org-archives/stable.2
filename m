Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310289;
	b=qZnR9RE4f6tRbPsMqasgM0uiCh81w7TP9dzqsPmuKSl6bEK4IB0GrWsa+gNLIM0t4D0d
	 xHvt/hZWwxXTwZVY7395jbKL2EtRkb3ujpJgpsGwDKN13ZUOa94yKwQTZ8Lc1zQ0/uRq/
	 +ychOKwnsBxo7HPP1SwnJlNxB+uhbj8IdQUVaJ89d874yHVtQqLKFpOD+A1LtQPXantZq
	 tzSbmgGUPwXvEnK09/dxw+vDFlUuwcgUV8SBHgZFIg0g8hmyBI/A/CMO1FcyQl+rrV3nq
	 5w0bSbfvnmwc9bdEWa+i0m6to9jTKJEgausiNIPR/YLP/eUCYdXshkmmhAbbsZzeUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310289;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=M4zulDEzh8dltgDkQrwDyGvx1ytpPAE29JVgaWuWmnA=;
	b=F5Oh+RqkgD9C7atjHIB7LpwMTv4LO7Zt4XsCUSAJbLR50H5XqQLKM/SzH/7Cvq0ZA/x8
	 ogNLhRlaUF0J8WI/nkNdGwhvO5GP11SSfmKpWUGZFXxz2194jO7j2coTcWfIysvDl2hsU
	 kOGTxr00vCswfOluNKRBS/ZyMKWJBX/TNLI64isvcvXbyBT6GEkA2b5QLC0f8u0zxNhsR
	 H+EBkde65otYtapro4pYSP9GUJgb5RmyEoDn3ywgwoncPTRkZRiuQjvFCRjtR4YNl5vHN
	 PvsMi/92LhmN6sigXKDgGSMEh5qYSS0Qeb8VzO5dKqulU5mTBB0La9iFD4G3JiPDQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyEnK5+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755FF606A31D;
	Tue, 15 Dec 2026 04:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyEnK5+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04B11F01564;
	Tue, 15 Dec 2026 04:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310289;
	bh=M4zulDEzh8dltgDkQrwDyGvx1ytpPAE29JVgaWuWmnA=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=PyEnK5+o42KZU7xaRSxGBx/4ph51yYfMaSSVMVIAsFchP9Ybo5rybESWUeMSC6m1n
	 8hug3zz7o66NubyxhzIY2TRwtJmQ4iH+DcGLg0Hvg9mMqs2cmqjNBL8lf2mWB677o2
	 M/UBkjyufRhGCVgXjcd4RNp9Pgbq05fa+EJ7eHgcIzm1BzSG7ADccl7bd05D7Vu9Eg
	 gqsVuzT0+EEcOfb/avZkq3XGtovx6XtlIUjJrDiMyZm1Msxw/PDH9nAD1kS2f755Ub
	 JcnENC6Hq2fRIBBAYYCO4F1TZ9QRVAQ+UrYuekgmsBEd4ELJb3OFxlZ/TQoWz888uJ
	 Tp1vVxGctbMmg==
Message-ID: <5e6b540e-b2ef-466f-9408-ba09f75f1b5c@kernel.org>
Date: Tue, 15 Dec 2026 12:51:26 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, Daeho Jeong <daehojeong@google.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: fix multi-device resize div-by-zero
To: Daniel Zheng <zhengdaniel@google.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261214230238.4139665-1-zhengdaniel@google.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261214230238.4139665-1-zhengdaniel@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 07:02, Daniel Zheng wrote:
> update_fs_metadata() updates nr_blkz of the last device with
> div_u64(blks, sbi->blocks_per_blkz) whenever CONFIG_BLK_DEV_ZONED is
> enabled. blocks_per_blkz is only set when a zoned device is present, so
> F2FS_IOC_RESIZE_FS on a multi-device filesystem of regular block devices
> divides by zero. On x86 this oopses after the shrunk superblock has
> been committed:
> 
>   Oops: divide error: 0000 [#1] PREEMPT SMP NOPTI
>   RIP: 0010:update_fs_metadata+0x110/0x130
>   Call Trace:
>    f2fs_resize_fs+0x45f/0x5b0
>    f2fs_ioc_resize_fs+0x84/0xb0
>    __f2fs_ioctl+0x74d/0x840
> 
> blks is also negative when shrinking, which div_u64() does not handle.
> 
> Only update nr_blkz when the last device is zoned, and divide signed.
> 
> Tested by shrinking the last (non-zoned) device of a multi-device f2fs
> on an x86_64 6.12-based kernel with CONFIG_BLK_DEV_ZONED=y, which oopsed
> without this fix. Build-tested on this tree for arm64 with W=1.
> 
> The fix and changelog were drafted with an AI coding assistant (Gemini)
> and reviewed and tested by the submitter.
> 
> Fixes: 2e2c6e9b72ce ("f2fs: remove power-of-two limitation of zoned device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daniel Zheng <zhengdaniel@google.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
