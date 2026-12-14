Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=JI51b6QRXNDfESJ0ED2uSEY6LLS6easpguNh8wFFjevRQJrEDN8EM1wiY9it2YXCNEvO
	 a/H6G6jM+NMd68U4F3dIs5aG/VS9Z9KtDVdgw31+UaWA4Lgd7IwR+1lmbDmMRmbIoT9y7
	 sp/vbVWPrvvFQvP7R6tHHw0sr7y3yyrogEGnOHX5GWynlI4UZN+Xs+16Unkxy7yUCCGW9
	 O2Snk0MUwaePHVFF6e0CEzZQlCyaGw/B4kE6XgkglD37ZiCihLeKWBb3aK5xdJhRc6KOk
	 Xg0oBY/pghfSE3STpnHQJTsdpYuk6+5ga9xViLrpBVIs9WGxx8VOnM7vTMoyZJydgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NeNxLSVgLvmXG5hz7VvF0qgK5BCWIXTIFCZaG6M3hLY=;
	b=d7eal7fY1UggnyzuQu57EN96vvLAITYn4rD4omquTZKKJSGKmvL04DeazUubZoR+p6x2
	 m6Am9YUtwohA3rIHEp7sH3FKMgPqeeXeVwRMp9TaFuOwjQXmvWB2RhMLZ/9AkAQKVYrsK
	 Joms9g+NiaNbqtYhOm7EWOpHol2++J1W9IItLc9OGCQ7sR33cLsNCirNijxImdlVn2Lln
	 QWjoP0kc6eruiTnWqx2BLPH1EpkYpETCWtmoaK963SCbKKGQUAEFbGzDZcyrZq0K51/xp
	 5bnBntN+otEmtP2Dg5Bf51ktv1LXQJ1dtHwB2DlzIkTG4MLNhUHYfpUun/lREVGF75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSTKWhhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC606072C8D;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSTKWhhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7BE1F0282E;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=NeNxLSVgLvmXG5hz7VvF0qgK5BCWIXTIFCZaG6M3hLY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WSTKWhhnIELld2CR2CQ2atALgI1EsXB2z216eFHUXtthCfi1gX2ujzqc56Jr6ZRyJ
	 ZYsyAkpVXAPpVnBmYj34+w53dII8KIOg5AgMfLqVDx1k2v5OOfntVo9NdLLqw3ii+A
	 a/n3GuZ7pUhs7LeXaN+YvSYbWVk86oDorU32q5zHy+K9jmyO8K/RG0GtcnDTriLOnN
	 s8/cv33dpsKW2IOG1tW6FJhM/nd4zI3WJbGLnzBgq15iCAMaZ3I96kExMKgDqXtQwM
	 5Yxg8EdRTphs/eYDrUzMtrPLQrfcpgP2fvIiTWjJxXJbhHWSf//vXBz9bwO37q8ESe
	 2OJ7JVYCuUAZg==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Herve Codina <herve.codina@bootlin.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Myeonghun Pak <mhun512@gmail.com>, 
	Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Pan Chuang <panchuang@vivo.com>, Kees Cook <kees+treewide@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: snps_udc_plat: init drd_work before notifier
Message-ID: <20261214-fabulous-smooth-eel-e007ad@quoll>
References: <20261212044017.2934115-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044017.2934115-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:40:16 +0800, Yuanfu Xie wrote:
> udc_plat_probe() publishes usbd_connect_notify() on the extcon notifier
> chain with extcon_register_notifier() at
> drivers/usb/gadget/udc/snps_udc_plat.c:169 before INIT_DELAYED_WORK()
> initializes the delayed work that the callback schedules (:183).  The
> order is unchanged on master 07aa4b02beee.  udc comes from
> devm_kzalloc_obj() (:107), so the notifier runs with a zeroed
> udc->drd_work: timer.function == NULL, work.func == NULL.
> 
> The notifier takes effect immediately (raw_notifier_chain_register(),
> kernel/notifier.c:507 on master), so an extcon state change arriving
> in that window calls usbd_connect_notify() (snps_udc_plat.c:95, the
> same line on v7.3 and master), which runs schedule_delayed_work() on
> the uninitialized delayed work.  That trips
> WARN_ON_ONCE(timer->function != delayed_work_timer_fn) in
> __queue_delayed_work() (:2715 on the 7.4-rc6 tree the trace below
> comes from; :2720 on master), then
> WARN_ON_ONCE(!list_empty(&work->entry)) (:2717 on 7.4-rc6; :2722 on
> master), because the zeroed list head reads as non-empty.  The
> callback passes delay 0, so the timer is never armed and the middle
> timer_pending() check (:2716 on 7.4-rc6; :2721 on master) never
> fires; __queue_work() runs next and bails out at
> WARN_ON(!list_empty(&work->entry)) (:2527 on 7.4-rc6; :2532 on
> master), so the work is never queued and the NULL work->func is not
> called.  The run ends with those three warnings; with panic_on_warn=1
> the kernel panics.
> 
> Trace from a 7.4-rc6 debug kernel (292ac9b693fa, KASAN + LOCKDEP) with
> an snps_udc_plat module built from the v7.3 source (the probe order is
> identical to 7.4-rc6/master).  The natural window holds only the
> following extcon_get_state() call, so a kretprobe holds probe for 5 s
> right after extcon_register_notifier() and a kernel thread fires an
> extcon state change in that window (task names sanitized; ? guess
> lines dropped):
> 
>  WARNING: kernel/workqueue.c:2715 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: repro/85
>  CPU: 1 UID: 0 PID: 85 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   queue_delayed_work_on+0x80/0x90
>   usbd_connect_notify+0x46/0x60 [snps_udc_plat]
>   notifier_call_chain+0x5d/0x1e0
>   extcon_sync.part.0+0x149/0x360 [extcon_core]
>   trig_fn+0xd4/0x110 [udc_env_stub]
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> Move INIT_DELAYED_WORK() above the notifier registration so the work is
> fully initialized before the callback can run.  INIT_DELAYED_WORK()
> cannot fail and only takes the address of the static udc_drd_work, so
> moving it adds no failure path.
> 
> Fixes: 1b9f35adb0ff ("usb: gadget: udc: Add Synopsys UDC Platform driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on the 7.4-rc6 debug kernel (292ac9b693fa, KASAN + LOCKDEP) with an
> out-of-tree build of this driver from the v7.3 source (the probe order is
> identical to 7.4-rc6/master): a stub module registers a fake platform
> device whose of_node carries an extcon phandle and overrides the three
> DT-only lookups, and a kretprobe on extcon_register_notifier() holds
> probe for 5 s to widen the window (the natural window was not tried on
> its own); with an extcon state change delivered inside that window, the
> unpatched driver warns in __queue_delayed_work() via
> usbd_connect_notify() (4/4 runs) and the patched driver takes the same
> trigger with no warning (1/1 run).  The driver compiles with no new
> warnings on v7.3 with default and W=1 configs.  On master only git am and
> checkpatch.pl were run (clean).  A reproducer is available on request.
> 
>  drivers/usb/gadget/udc/snps_udc_plat.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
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




