Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=ESLUzVcRA4R4zqlURsqp1jHPilCEpvyJzsz2VeLMY/QE1bkQ6G4AJEGY4xjf4RvYb3bY
	 kD7HBkAu9sPx3mXAk6AkJAuxq4eTkJ1MtyNPV1J5FpjNpbq0LtHaI4BumiEzGKQoWLNlj
	 ZB7udRt4J8RxAmqeHgwIhuzRGrGVaSEWvxr98/HPApB+G1Uy4NBEvSQniZIbv8gQzV7mL
	 fQ2WXl6nTE1KKl6kfznTgqhe1Q/32n9v3e2Ps45mh8t/V2VHWW/rPl7LtFH70QieCWICL
	 9ZtohW9jEUAUa0wKDlLAh03YqJZ7MaCYiUageK3JiaIuWiHrIxBpFD+90/ZbkAaygUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HxFl34p3TzQcmlghSuBePCsnYIxJgm6bn11dN/JxRJE=;
	b=yU7vPDGaeSISwheWFRGCPhwJeH2ZZuOJerj5ijIMW249HeOOpPZ8WrkDE7qzoxxCdga5
	 dgfpESlQf4Bb/JLjJMTxfEMWSGQiFuECpphIzAxsbvK/rmY8w1eUADnw7JnZsySuz/R+I
	 ZMF5aECqgRUJoRQxZEJqbuKN49agP43K/glGNHt7hMbl8IoSgbNcGnk87XBAhMxTWQM11
	 wmhxPNeBM9mvRfkzIuy/tLmPcBPWhb3TnOh6vL8VMF+RuGIzG7inq6R1yw6EY9T+iBUCX
	 OwBuzLRGG7JDZkqFIKEBsNA5jG0wjgas0EqyuFANaGV68Nt2Hf9iO0tEcCnUWgej53g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6L944HD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5A96074AA1;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6L944HD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819011F0180F;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=HxFl34p3TzQcmlghSuBePCsnYIxJgm6bn11dN/JxRJE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R6L944HDUdzZkQNaqRkTPo1shHurp6HdSLESVrTJRUmO4l/ZAZ2Gaa12dPVlHwykH
	 eH4ejLAI+EBj6fZESY0LrXxV4eLUB7ax2R4yzeqV533pe8znky4npChJs5r8d5OEBo
	 dc7aVOj/n8sREZBKpNuq9eYUKSNaurH83B9Wh8g3pne+4gLqZriCbO1VrMkZdfH6fw
	 sW/i9nRh+P7ce4UMYyzbjKxlJG2FDwb1ZYFTmh5WL08+sFGXf1vK+iTXbXH/pDd0B6
	 mVh/mJymBlt0eqZh7c3bY09l5aB+rrOi1IPqVkna86wnqpZgk8xT1461CnyWgtOBlj
	 oTP89rQJOkNNw==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	stable@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: apds9802als: init mutex before publishing sysfs
 attrs
Message-ID: <20261214-tricky-robin-of-judgment-f5fb9e@quoll>
References: <20261211152008.1710221-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211152008.1710221-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:20:06 +0800, Yuanfu Xie wrote:
> apds9802als_probe() calls sysfs_create_group() to publish the
> lux0_input and lux0_sensor_range attributes before it runs
> mutex_init(&data->mutex).  data comes from kzalloc_obj(), so until
> mutex_init() runs, data->mutex is all zero.  The attributes are
> visible in sysfs as soon as sysfs_create_group() creates the kernfs
> files, so a reader of lux0_input (or a writer of lux0_sensor_range)
> can reach als_lux0_input_data_show() / als_sensing_range_store() and
> call mutex_lock() on the uninitialized mutex while probe() is still
> inside als_set_default_config().
> 
> Trace (excerpt; the tail of the trace, including the userspace
> register rows, is omitted) from a v7.3 test kernel with
> CONFIG_DEBUG_MUTEXES=y, with the unmodified apds9802als driver built
> out-of-tree and bound to an i2c-stub device; the reader (cat) read
> lux0_input while probe() was inside als_set_default_config():
> 
>  ------------[ cut here ]------------
>  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1: cat/82
>  CPU: 1 UID: 0 PID: 82 Comm: cat Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  RIP: 0010:__mutex_lock+0xa49/0x1500
>  Call Trace:
>   <TASK>
>   als_lux0_input_data_show+0x3f/0x110 [apds9802als]
>   dev_attr_show+0x3b/0x90
>   sysfs_kf_seq_show+0x129/0x1b0
>   seq_read_iter+0x2a3/0x7d0
>   copy_splice_read+0x2e5/0x590
>   do_sendfile+0x5a2/0x670
>   __x64_sys_sendfile64+0x142/0x160
>   </TASK>
> 
> On kernels with CONFIG_DEBUG_MUTEXES this hits the
> MUTEX_WARN_ON(lock->magic != lock) check early in __mutex_lock() and
> raises a DEBUG_LOCKS_WARN_ON warning; the read races with the
> still-running probe.  On non-debug kernels the zeroed mutex happens
> to look like an unlocked mutex, so the lock silently "works" until
> mutex_init() reinitializes it while a holder may exist.
> 
> Move mutex_init(&data->mutex) up next to i2c_set_clientdata(), before
> sysfs_create_group().  mutex_init() only needs the data pointer, which
> is already allocated at that point; the probe error paths are
> unchanged (nothing before sysfs_create_group() can fail after the
> allocation, and the original code never calls mutex_destroy()).
> 
> Fixes: 22d96aa59cf1 ("drivers/misc/apds9802als.c: ALS drivers for the apds9802als")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/misc/apds9802als.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Tested in a QEMU guest on a v7.3 test kernel with KASAN, lockdep and
> CONFIG_DEBUG_MUTEXES=y, with the apds9802als module built from an
> unmodified v7.3 source and bound to an i2c-stub device via new_device.
> The probe window was widened with a test kretprobe module hooked on
> als_wait_for_data_ready() (the data-ready poll inside
> als_set_default_config()): its return handler busy-waits 2 s on the
> probe CPU.  Reading lux0_input inside that widened window produced the
> DEBUG_LOCKS_WARN_ON above in 2/2 runs; a third unpatched run, from an
> earlier variant of the guest script with a shorter delay before the
> read, triggered in the natural blocking window (the ~330 ms data-ready
> poll, before the kretprobe widened it) and warned as well, 3/3 in
> total.  With this patch applied, the same test (window still widened
> and entered, attributes created, chip init completed) produced no
> warning in 1/1 run.  The patched driver builds with W=1 with no new
> warnings.  On master b3b75d4f18c4 the probe order is unchanged and the
> patch applies; on master I only ran checkpatch --strict (clean apart
> from the missing Signed-off-by, which comes with sending) and verified
> the ordering by inspection.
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




