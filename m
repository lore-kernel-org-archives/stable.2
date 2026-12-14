Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239279;
	b=ngbb0f3VVS2bBIz+xVOsTaffLU+evbyrAdVctI5vVVCnVeSYlWFiWASHxt9Bv5Yaxe3r
	 Iauo0Lv9i9xHX7b2C1GlnVF77Jr/upeK18KsGiEq5oGEWKcQSj3eYpnKh/EeX0c6ZSvOZ
	 N1bo3jDCkOQF6WcT7GFNKbjJ+17t20xadQ5nhK7lR1aGH8qaRjc+tp+6RVnuMGm6HqTjc
	 8RkgNQi8YMcyBVCI+081ECKmxg+wuzRhgDxQYOUl7z+hSzjr3AUMHaXFNXIx3IY1/gCwf
	 91S3dlrwjB2JfV18RzKfzbWCi0jMsCRmAfSo8LHGDRZxWwmDwnUJSev6NOoEyHgWT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W/1Uw0TP1iDo5BYDBGH+gk9hDiFtK2tq7qSrNMM1HPc=;
	b=Z1HyYETR9aLuAGGGscsVKdSOteOjq5jnwTHCWI5XMhIPxZi6+Za1drYqlADJt0xvg+AI
	 fPqdXZoUJBv2v3wXkDVLq6IO17yAujSSezXOK/rXj14FyZsUSyasJ9jHaOcVrvEuwii4X
	 O5lD3qZVEAJQ7IBja08f+K0ZMdgmVl5bOUdYEuicNXHD7J/+gi+rdadfN+MbSmACWSguJ
	 +I3kH59oP0gvcffKGCVyrUcy7XKUuBhYmhbIWphT0nAw/zjGP/NxX7Rp0cV0EOmegcOrY
	 slLlAv70zcu10iqote1JFOkdtT4R9oY5bMXHRGr6c33vENeC/qq7dYuFV37ZtXghloA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU2yiU3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34899606DDB8;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU2yiU3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE981F0280B;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=W/1Uw0TP1iDo5BYDBGH+gk9hDiFtK2tq7qSrNMM1HPc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hU2yiU3VApDuo88cobCzwRew3ETdEKwoXk1Y7a70wdVyWP31+dwfU1Woe12Wiczan
	 k5Q3yIolKiZeig68tR8k8qPwL6poE/TmC79/dxztbSryV//f5wKPNM14wPPq3pFhtS
	 y4XfImspIY+T7ODmByjRkNVBqXAO2o6mRvJ4hTNnSN2UET3VcxkFqxdCdGE77hrx+C
	 894d9y+S2LsMtuPPVD+LKhKWMtKmjaEaR0GTLaBwSd0A1wAnMb/ckmDGKv7se3mrDV
	 ia9pYNGKJxEFFjE+zxXcjysxIvhnbTeENxLe5aG8eJdGm9DKB/T6bJ1nuyAOZbFWxY
	 3c961eJanZFGw==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Hans Verkuil <hverkuil@kernel.org>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-media@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH] media: radio-shark: initialize usbdev before registering
 the LEDs
Message-ID: <20261214-quixotic-penguin-of-finesse-f9626d@quoll>
References: <20261212144435.3790592-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212144435.3790592-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 22:44:34 +0800, Yuanfu Xie wrote:
> shark_register_leds() is called before shark->usbdev is assigned. It
> registers three LED class devices and INIT_WORK()s shark->led_work; the
> LED sysfs attributes become writable as soon as
> led_classdev_register() returns for the first LED.
> 
> A brightness write in that window schedules shark_led_work(), which
> passes shark->usbdev to usb_sndintpipe(). The pointer is still NULL, so
> __create_pipe() reads dev->devnum at address 0.
> 
> Assign shark->usbdev before the LEDs are registered. The assignment
> only depends on intf, and none of the error paths use the pointer.
> 
> BUG: KASAN: null-ptr-deref in shark_led_work+0x14e/0x280 [radio_shark]
> Read of size 4 at addr 0000000000000000 by task kworker/1:0/24
> Workqueue: events shark_led_work
> Call Trace:
>  shark_led_work+0x14e/0x280 [radio_shark]
>  process_one_work+0x59e/0xd00
>  worker_thread+0x2d0/0x6c0
>  kthread+0x1a8/0x1f0
>  ret_from_fork+0x3f/0x70
> 
> Fixes: 8e2ce73e932b629c3e12546e5fffac7ee54d0093 ("[media] radio-shark: New driver for the Griffin radioSHARK USB radio receiver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/radio/radio-shark.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Tested on Linux 7.3 (c03c1a14507d, KASAN + LOCKDEP debug kernel) with
> the unmodified radio-shark module: writing the blue LED brightness
> attribute while led_classdev_register() was returning produced the
> KASAN report above 3/3 times; with this patch applied the same trigger
> produced no report 1/1. Builds with W=1 and the default options add no
> new warnings. On master this patch was only applied and checked with
> checkpatch --strict.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




