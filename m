Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=tNzKqDugh7fBecrpRq1wIweMLlFA3dFtOXT3oQPmSgCOzH2zsXb/eBlnKXlNT+M6J8Aj
	 u/2+8l/IdzAOjcIZG2L4ZTiJwQ6RXiJASBICwXpmElwnPBklIvJwiCDdJ0xpcriDJa+JO
	 4SN0CUKNHhVj+ywbiq11iWFzI5615v8d+JWNWoZPlNBqZSgdEqjUdL9qLOyh0xjR3xKxM
	 QYZLWoRSgKIfJ6Lg+pcvR0kzb7E1lulEi8LlTEmK1eMIdtQGWEKAzBMfqzXJEUIX4DNzq
	 5r2vbcLaMEe2ZYPrJhSByMmfb9JAiq11GiFcnZSy2g1Lu7hut6L/9hJD7vCXaVF6sWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sp8t5abowN2Uwhkgfk0oCGptfF95jpT8zgi0EZjSMNQ=;
	b=C8KLC7Tk84pCqXxjOZk9YLaEzQur1NCFLpbPk4JRyMBRAFnyqSATH5Y4dpmR6fIsv8OB
	 H2IE7DOQWbt954FqRStMfTaIFsy4oLVAS4cxGGBdGLTuu5BE5cT8UB4lwAgvmcxxMrQ4h
	 kU0OLj9QDtSSTiwCcIj/sXQCwd9tGbXm08mZiCXDF4gXNEVHQIE3Z15wtK53lvYn+H8g2
	 CNpM7E5rJq9+xSa7t8rH5KMJ7w9r3vW10dJLZm9rrghjqeHLQcD8hdvuO7TzXIegRXQR/
	 y/Q+Dw20B5rwrx0itzaWNWfOyUn8tFhLjnZQc5CHD0tQs/6xi3dCYSkoCPELXEL9g8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhOqHT4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841EE606A682;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhOqHT4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD5A1F0283C;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=sp8t5abowN2Uwhkgfk0oCGptfF95jpT8zgi0EZjSMNQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NhOqHT4bsiAlM/+3Af87rfX5yUrA34F/us922YsTg7b3zgbsvAP2wbbwuXEP4LfDg
	 WHVDE8MB82a+6Ud4MxLNvtfE7zoNamB6VqdSXIPrnXgm61UPaShz6ObvUZNKLvrR77
	 /3IxjS15E3Rlixe3vHPjVEDAISi9T9y4FHfo9PbjJFecjdlFeBMRLBuybeIPrEQ3lD
	 AJAzY9Vpb4v2y7JWoE/G/jAIQcBxtVMtnRXxKFMKC2BPP5LbWDsiJaq2JinOIbIij0
	 W+HwFepku9kZu7oJ299nk25myXYH1JqdiRZY1alH3l3tejNZdErl5jmHpzZMYXXh/G
	 WPE7TAVzts/eQ==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Hans de Goede <hansg@kernel.org>, Vadim Pasternak <vadimp@nvidia.com>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/mellanox: mlxreg-hotplug: fix dwork before
 probe completes
Message-ID: <20261214-judicious-crafty-hippogriff-6df44d@quoll>
References: <20261212044200.2936825-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044200.2936825-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:41:59 +0800, Yuanfu Xie wrote:
> mlxreg_hotplug_probe() publishes mlxreg_hotplug_irq_handler() with
> devm_request_irq(..., IRQF_SHARED, ...) before spin_lock_init(&priv->lock)
> and INIT_DELAYED_WORK(&priv->dwork_irq, ...) run. __setup_irq() adds the
> action to the shared handler chain and auto-enables the line before
> returning, so on a shared line any interrupt from a sibling device during
> the window between devm_request_irq() and disable_irq() invokes the
> handler on a priv whose dwork_irq is still all zeroes from
> devm_kzalloc_obj().
> The handler unconditionally calls schedule_delayed_work(&priv->dwork_irq,
> 0), which trips WARN_ON_ONCE(timer->function != delayed_work_timer_fn),
> WARN_ON_ONCE(!list_empty(&work->entry)) in __queue_delayed_work() and
> WARN_ON(!list_empty(&work->entry)) in __queue_work(), in hard IRQ
> context. The work is then refused by __queue_work() so no work runs, but
> the kernel is tainted by the warnings.
> 
> This was hit with a stub shared IRQ line firing during the window:
> 
>   WARNING: kernel/workqueue.c:2606 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: mlxreg_stim_fir/83
>   CPU: 1 UID: 0 PID: 83 Comm: mlxreg_stim_fir Tainted: G           O
>   RIP: 0010:__queue_delayed_work+0x1d8/0x1f0
>   Call Trace:
>    <IRQ>
>    queue_delayed_work_on+0x80/0x90
>    mlxreg_hotplug_irq_handler+0x30/0x40 [mlxreg_hotplug]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    </IRQ>
> 
> Move spin_lock_init() and INIT_DELAYED_WORK() above the
> devm_request_irq() call. Both initializers are self-contained, have no
> failure path and touch nothing that is only set up later in probe.
> 
> Initializing the work only addresses the warning. If a real hotplug
> event is latched when the window interrupt arrives, the work is queued
> and runs; mlxreg_hotplug_work_helper() then reaches
> mlxreg_hotplug_device_create()/destroy(), which sends uevents through
> priv->hwmon. priv->hwmon is only registered near the end of probe(), so
> the work dereferences a NULL priv->hwmon before the driver is ready.
> Only schedule the work once priv->hwmon has been registered.
> 
> Closing the same window with IRQF_NO_AUTOEN does not work for a shared
> line: commit bee3ecfed0fc ("platform/mellanox: mlxreg-hotplug: move to use
> request_irq by IRQF_NO_AUTOEN flag") was reverted by
> commit 701b54bcb7d0 ("platform/mellanox: mlxreg-hotplug: Revert
> "move to use request_irq by IRQF_NO_AUTOEN flag"") because IRQF_SHARED |
> IRQF_NO_AUTOEN is rejected with -EINVAL. Moving the initialization and
> guarding the handler instead leaves the flags untouched.
> 
> Fixes: c6acad68eb2d ("platform/mellanox: mlxreg-hotplug: Modify to use a regmap interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/platform/mellanox/mlxreg-hotplug.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> Tested before/after on a shared forensic kernel (Linux 7.3, KASAN +
> LOCKDEP, x86_64 QEMU) with the unmodified driver.  The window is a few
> instructions wide naturally, so it was widened to 1200 ms with a kprobe
> on the return of devm_request_threaded_irq(); the device is emulated
> (irq_sim virtual shared IRQ line, software regmap, i2c-stub adapter) and
> a kthread on another CPU raises the interrupt inside the window.  With
> the unmodified driver the three warnings above appeared in 3/3 runs;
> with this patch applied and everything else identical, 0/1 runs showed
> any warning and probe completed normally.  A variant stimulus that
> asserts a hotplug event makes the residual path visible: a build with
> only the two initializers moved (no handler guard) faulted in
> mlxreg_hotplug_udev_event_send() through a NULL priv->hwmon; with this
> patch the same variant ran 1/1 with no report.  On torvalds/master
> b3b75d4f18c4 the patch was only git-am'ed and checkpatch'ed
> (scripts/checkpatch.pl --strict); it was not run there.  No repro steps
> are included; a reproducer is available privately on request.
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




