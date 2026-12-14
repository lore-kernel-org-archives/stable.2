Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246490;
	b=oDD3gu/27Io0myMN22YzdRoLOWgToNSK3EKHxZPprRCHW8JUN6oPIatEUli/VwPyrcvS
	 5eDg3EVS9CKQvJOpIcaaoN1FgbaG0idusnwlFR84WRDNTsvl0cOtikPGpy6X1HcZhYo8M
	 E8oUtpV47/m0+IjWlAO01EXeQWE8C9VTqJ43n4BbmX+KcDge443fPOL35fJVBP92RKEbo
	 RB697cd7dUxO4ii5+05D/joUiuxqpFkX4G8k5rhKL8indOAxO25EPIkBXGNCAcW1/0Vzk
	 p0VDh/00nVNFnEXnFrYjbiuIKCUYPjFm1rwzQUPgBYdtiC1m4NPtgsbI84swK77dsBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246490;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mdzxcxLtNU/GLOiRmhLVcvycSXckcjvpX2gLMtUFdts=;
	b=muCUXVZVJbH6G5L89pY6dsx08zzAWgaRr+/MGfA0fst2SX1IkRsGh1RaPeBpDfvO4mop
	 K3toKuTs9eDyyUeJR5XJDfRzMFTUahQ0l/8L0To8bhcbRlr0CHVf5mk8GaYY6PPeY5C+u
	 9XhQPax9+4G0rzlNZx3qvDZcIlSa8gpF0Wt+PFT7Tc/ul/6coO93T9zHumjOygWtRTUnw
	 dmb7UrIWQs6YDgsnQ0aZYcdUjQiXoYPVEeedMO3/Jxw5F4+eT7xzkRBXzUpJ/x9Cj9J26
	 me5eC68ZBW3DGKrEY+M//pVad0IKaGQIcFCsCKpNvewQvADYXt1iYpmep+YQfE3YbeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XlVRyc5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE18606A327;
	Mon, 14 Dec 2026 11:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XlVRyc5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8AE51F01576;
	Mon, 14 Dec 2026 11:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797246490;
	bh=mdzxcxLtNU/GLOiRmhLVcvycSXckcjvpX2gLMtUFdts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XlVRyc5NOCZ5aFW5q/Ik4y8xh9k7J0Ru2JnLnAP+Inq4WobAoSYSYysAThoa8cIRp
	 yYYvd/qguUt/MlZM5t3fANUkw6e1K6bEWtqWHpEejE1NFdeSTfbhNLIX3IKcvWsIx/
	 MTkOzdfIcbPP2egEXCCFzWqp05R+FfIcAcw0Y6cE=
Date: Mon, 14 Dec 2026 12:06:41 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: stable@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH 6.1.y 0/1] io_uring fixes for 6.1-stable
Message-ID: <2026121432-herald-maker-bb31@gregkh>
References: <20261213220318.2619562-1-axboe@kernel.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213220318.2619562-1-axboe@kernel.dk>

On Sun, Dec 13, 2026 at 10:03:17PM +0000, Jens Axboe wrote:
> Hi Greg,
> 
> Here is 1 io_uring fix for 6.1-stable. It went to Linus in
> io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
> 'io_uring-7.4-20261210' of
> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
> 
> The patch applies on top of v6.1.194 plus queue-6.1 at stable-queue
> commit 9b23eebc5a2d. It also applies to v6.1.194 alone.
> 
> The patch needed no changes, it is the upstream commit as it is.
> 
> Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
> in KVM guests with PROVE_LOCKING on two kernels: v6.1.194, and v6.1.194
> plus this patch and the io_uring patches in queue-6.1, except
> "io_uring/io-wq: apply the current cpuset to new workers", which the
> tested tree did not have. The patched kernel fails exactly the tests
> that v6.1.194 fails (napi-test times out; cancel-fd-userdata,
> io-wq-unused-exit, poll, poll-mshot-wake, send-zerocopy and timestamp
> fail), all from the test environment. No WARNING, BUG, lockdep or KASAN
> report in dmesg on either kernel. io_uring/ builds without warnings on
> v6.1.194 plus all of queue-6.1 plus this patch.
> 
> CVE assessment, by the io_uring maintainer:
> 
> Should get a CVE:
>   1/1 io_uring/sqpoll: report an RCU Tasks quiescent state from
>       the SQPOLL loop
> 
> Jens Axboe (1):
>   io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
>     loop
> 
>  io_uring/sqpoll.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> -- 
> 2.55.0
> 
> 

All patch queues now applied, thanks!

greg k-h
