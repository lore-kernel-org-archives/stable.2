Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=rkbhZhn+LIoyQ0Z4b7PAPGVODdhPeQfkuM7haWH4cE0BDBQnxq77Xx7huNRqtOymbhEX
	 fBg+HlYSspovgXHDRJ1troOnLwrdXQNntfzs2oIDCJZ2HY1EFJt2Nw7YyF2vixOy6f810
	 ccyLz+noglx61VeqbTIW1yLjtnO6BddsmG6Mql/Wzkk94MqxOzvpU7De8zpV46SggyD2E
	 rclzZkEwPFuEv5zDL9JYkL6wbcXFFOmMo1q7r24y0SKpxCwa8+Ds6Lzg2zzv80nNUeDXV
	 pyAYhibJNKdcuALsGF9QL4N5+QVl4O6AL3p+ma6BMr797AGCLfKR/j1Ut93hIhw51lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zOZlr996oqY3vJ9QXu89tjYnKlIJ2KI0LNXHibaZ0eU=;
	b=FoKUolwzkoIKT3bblFVCPEudlaOG7bzcROUtHJ8THSnYa8nV6esWLLhpXUU81SFQFGzq
	 f7TifeQOC1ZWLq3IXTDeJgF0iasXgtrsBiWZIq6KMkIQHkIAabPqNEnlUIfV8Uv6/hBUG
	 HSGtrkiTSOa9XAaGwZoBd922jTxjnLP1hcoZKSGjqAiu4BNI4mmud3m1+RgAFUZGXx17t
	 C9QNy2PdqW8XcsSihy+1BxWF01QpgNlrqn1HIgKJNKURzdUc3kciaPFvAVSyu1TYT2yO4
	 KvC04/g++iDTS3OTr/QY97JzVEoNcp9t83ctjhGW7TDrBpXqZmyBzGZ2xufJl7szGLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAKkMutd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB5F6074AB2;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAKkMutd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0C01F02822;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=zOZlr996oqY3vJ9QXu89tjYnKlIJ2KI0LNXHibaZ0eU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OAKkMutd9P0FYyGq1FDBFY0ReK/1AWahQOm0tkeImXxP6XMzK+Ez6bBHhpPPTyggp
	 DvjIyxpBh3a1OlAV/PkvHR6eR/4nlM+5mN1mGxJRJRbWjQqG3pj7IQxlzgH8bIOGs3
	 nZVevWjzSZ+OivaTO+zppqYj9zusWnmeeBbjL0hJIAnW+3Oy9qMxmkYh1Ivz0C5J5O
	 1LU6JbUo6rOX+H5qreLBav7a5vc50Mf91u74e4EMHbrbM/Ou/BY+H+ffMrSJ9QxgDG
	 uYBLVKJur9McTHrFXh+L5NgU++sMhhI//Jh6hKt24BQyhD5vAgsG+AwfyLTRXD+vw/
	 OY+tLGk2FzD7Q==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
	stable@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>, 
	linux-kernel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH net] ptp: pch: init register_lock before registering the
 clock
Message-ID: <20261214-eager-snobbish-falcon-c6c1bf@quoll>
References: <20261211145652.1648804-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145652.1648804-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 22:56:49 +0800, Yuanfu Xie wrote:
> pch_probe() publishes the PHC device with ptp_clock_register() at
> drivers/ptp/ptp_pch.c:475 and initializes chip->register_lock only
> afterwards, at :479.  chip comes from devm_kzalloc_obj() (:455), so the
> lock is all zero when the device becomes visible to user space:
> ptp_clock_register() returns only after posix_clock_register() ->
> cdev_device_add() has added the character device, so user space can open
> the new clock as soon as its device node appears, and nothing serializes
> that against the PTP chardev.
> 
> A clock_gettime() on FD_TO_CLOCKID() of a descriptor opened on the new
> device inside that window reaches ptp_pch_gettime(), which calls
> spin_lock_irqsave() on the zeroed lock (:376).  With CONFIG_PROVE_LOCKING
> lockdep cannot use the key and shuts itself down:
> 
>  INFO: trying to register non-static key.
>  The code is fine but needs lockdep annotation, or maybe
>  you didn't initialize this object before use?
>  turning off the locking correctness validator.
>  CPU: 1 UID: 0 PID: 325 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   dump_stack_lvl+0x68/0xa0
>   register_lock_class+0x6ae/0x7a0
>   __lock_acquire+0xa1/0x1c40
>   lock_acquire+0x187/0x2f0
>   _raw_spin_lock_irqsave+0x40/0x60
>   ptp_pch_gettime+0x3f/0xa0 [ptp_pch]
>   pc_clock_gettime+0x99/0xf0
>   __x64_sys_clock_gettime+0xda/0x160
>   do_syscall_64+0x116/0x5f0
>   </TASK>
> 
> On a kernel built without CONFIG_PROVE_LOCKING and CONFIG_DEBUG_SPINLOCK
> the same call completes without a report: the zeroed raw lock reads as
> unlocked, so while the window is open the lock excludes nothing.
> 
> Move spin_lock_init() before ptp_clock_register() so the lock exists
> before the device is published.  ptp_clock_register() does not touch the
> lock, and the new position depends only on chip, allocated earlier; the
> error path is unchanged.
> 
> Found by a static analysis of probe() ordering in PTP drivers.
> 
> Fixes: 863d08ece9bf ("supports eg20t ptp clock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/ptp/ptp_pch.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, using
> the unmodified ptp_pch module built out of tree and bound to an emulated
> vmxnet3 PCI device with driver_override (the guest has no EG20T).  A
> kprobe module held ptp_clock_register() for 3 s, and on the second CPU a
> program opened the new ptp device as soon as it appeared and called
> clock_gettime(FD_TO_CLOCKID(fd)): the report above appeared in 3/3 runs
> with the unmodified module.  With this patch applied the same test
> reached the same window and made the same call, and gave no lockdep
> report in 1/1 run.  No ptp selftest was run, since the guest has no
> hardware clock of this type; the gettime path itself was exercised by
> the trigger above.  Both module builds are warning-free at W=1 and with
> default options, and checkpatch --strict is clean.  The order is the
> same on master 07aa4b02beee, where the patch applies.
> 
> A reproducer is available privately on request.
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




