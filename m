Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=KJEj63a3tZALdhoaW7pOClawJJP5Jd96bpFtbtNqeh5zlh9jOwxrZIlb/RxR4/K0iz9S
	 mk0dP7dDvm0p+e+6FQ07pbqWGAj7xNNwwihumb+TAqwrbK4SV1QZnFRIfGKC77j3MQzf2
	 6YUD/hL5N+dk3MnuU6bG5W2MMZ0JhM/WJUJdCQpOrjjNFrEhJh9wi9aQRdvthQEoy1vdS
	 X5T4eEgFkKpWuk+HKqofiogiSRXjeZktcBu8+qqH+HEPc35w7cCLP53mTEAAP4oTgJQRo
	 ZwblfrJVd1lC9reIKEHwnShMp0SDJgkmUhos7/m/EucjqFySdNezXTZ8iuhFBFRHs7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FGKXX/ADaKkoRX5zORGUZk+wPFuR+QZLS3Qgs3LMZn4=;
	b=w1LxGmAh/JdUjllpzjw60OY2XvosGRoGHeGSby/8/5ce8rpv6D1A3iVVnXJdk3BltP1c
	 2ejf1b8DqRbiFWbAPOm37XPohKtPoAFtZqa2YUl1rZe0bs5XWBbGwl3xe5rlUjWBsx/n3
	 lo7zVLmOeii7RcwqDxCHHWR5IHErVV2mFELgqm8G3kRySA5SrYvmBNmgAlZxzSH/D2GZp
	 w+MhAQATpWF3tlS8Rml0+2lkZZtKSBTDggYBpIOttgHw4HRX32VbyO9JWg9FsvHslyMl4
	 NQa5yLdKShI4pwnnd8nbEnlKZtfX6ymv5QhAAmyOq4hLCKstIhZ2Om1jiUEymTgWoqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1l8OqSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB866074AAE;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1l8OqSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F121F01822;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=FGKXX/ADaKkoRX5zORGUZk+wPFuR+QZLS3Qgs3LMZn4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c1l8OqSa3xrbdJMYv52F/NLHZmZOdmu5JqNlfJnT/ZW1XmfuqylJ8cpPDaxBVhfq0
	 sSWagRJUnCI3rlk/6y7Ra/0PUwvH2AZajexeAeVpzAts/rKhU/bnP+93WbQSbNWRe+
	 aofF4ij5cEC7ZPRZ3NsIPzu7xD0/Jaf31oGI2d8Ix89yGnLA6+nkXsnCZS+tuYoVFd
	 bK9k0Y0oaMyxIZe5HCWF0eBjtUI5OLk0DznBRdMicWGXw5MdFOLQa/QiDH8b+TTnRB
	 uk8fXvjSW4x0g5714z1DHO3yoGrlw+pRpkWN+6ya8+sRtZx7k9gysiX3tx7pMcnLJH
	 WYJANQOj+yTWw==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, davem@davemloft.net, 
	Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Alexandre Bounine <alexandre.bounine@idt.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] rionet: initialize per-net state before
 register_netdev
Message-ID: <20261214-woodoo-careful-wrasse-d1a4d9@quoll>
References: <20261211145715.1650779-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145715.1650779-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 22:57:14 +0800, Yuanfu Xie wrote:
> rionet_add_dev() registers the net_device before it initializes the
> per-net state that rionet_open() depends on: register_netdev() happens
> inside rionet_setup_netdev() (drivers/net/rionet.c:527), while
> INIT_LIST_HEAD(&nets[netid].peers), spin_lock_init(&nets[netid].lock)
> and the nact/ndev assignments run only afterwards, at
> drivers/net/rionet.c:590-593.  nets[] is zero-initialized at boot, so
> in the window between registration and those four lines
> nets[netid].peers.next is NULL and nets[netid].lock is an unstructured
> zeroed spinlock.
> 
> register_netdev() releases RTNL before it returns and the device is
> visible to userspace at that point, so a concurrent dev_open() reaches
> rionet_open() in that window.  rionet_open() takes
> nets[netid].lock with spin_lock_irqsave() and walks nets[netid].peers
> with list_for_each_entry() (drivers/net/rionet.c:354-358): with
> CONFIG_DEBUG_SPINLOCK the zeroed lock makes the first
> spin_lock_irqsave() a bad-magic BUG, and the NULL peers.next makes the
> loop read peer->rdev at address 0x10, a kernel oops on any kernel.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> From a v7.3 KASAN + lockdep test kernel with the unmodified rionet
> module and a test module that holds register_netdev() for 1500 ms and
> runs dev_open() in that window:
> 
>  BUG: spinlock bad magic on CPU#1, repro/78
>   lock: nets+0x18/0x360 [rionet], .magic: 00000000, .owner: <none>/-1, .owner_cpu: 0
>   rionet_open+0x1db/0x2c0 [rionet]
>   __dev_open+0x231/0x460
>   netif_open+0xba/0x110
>   dev_open+0x5c/0x100
>   trigger_thread+0xf3/0x180 [rio_stub]
>  BUG: KASAN: null-ptr-deref in rionet_open+0x20a/0x2c0 [rionet]
>  Read of size 8 at addr 0000000000000010 by task repro/78
>  BUG: kernel NULL pointer dereference, address: 0000000000000010
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Move the four initializations before rionet_setup_netdev() so the
> net_device is never registered against partially initialized state,
> and clear nets[netid].ndev on the setup failure path so no dangling
> net_device pointer is left behind.
> 
> Fixes: 2fb717ec3ec7 ("rapidio/rionet: rework to support multiple RIO master ports")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/rionet.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 KASAN + lockdep kernel with an
> unmodified rionet module built out of tree together with the rapidio
> core (the guest has no RapidIO hardware).  A test module registers a
> fake rio_mport and rio_dev, which reaches rionet_add_dev(), and holds
> register_netdev() for 1500 ms with a kretprobe while another thread
> runs dev_open() on the already registered net_device: the spinlock
> bad-magic BUG, the KASAN null-ptr-deref in rionet_open() and the Oops
> above appeared in 5/5 runs without the patch; with this patch applied
> the same test gave no report in 2/2 runs and dev_open() returned 0.
> The window in the unmodified code is only the version printk between
> register_netdev() and the four lines, so without the kretprobe hold
> the trigger was not attempted; the report above needs
> CONFIG_DEBUG_SPINLOCK for the bad-magic BUG, the NULL deref and Oops
> do not.  No rionet selftests exist, so none were run.  Both module
> builds are warning-free at W=1 apart from two toolchain/pahole
> environment messages.  The order is the same on master
> b83b037f934ea2bc, where the patch applies; checkpatch --strict is
> clean.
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




