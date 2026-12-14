Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=bAxVguzs/iODJdCR47g95OIf0WcKU/TiniSMfFswSyPFI/7MHDjnD4GYR7LD8UhikGXK
	 emN0agIy/s7m0HZtSriFFI10UKMAd2cdpcdR72cwKsgAUWzjr+GvetFVT0mYGnmy9UtBl
	 clode2ieDc8niN97u7Wmd6FiDU10ewHVx/GIGh2wA0ShZRrZmUx/a005V4zuECD8N6gri
	 E7zBo+X5II6OYLmKpX9h+ANq+Wi0otO9ZR0cYVT5TymOqh2+S0HS+fNO0sRoQDdlD3joK
	 zHEFg6PW9m+DPFhj5mii/iqS46v3hyMdQj0bfRh0G6YTZt4S2l/QEApV6I+tNsqoUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HoJdHnYD+voRfVZ41mN6tlhtibp36Legz23mi37vSM0=;
	b=3yxGuJ8Wt+Vso6NfLI4yL45M//EYSq1rZm444Zk1E6V+dsWnU+0pBe6Mww32lOxIjeza
	 G6yCN5c4PQOk2rBlNeNjY4uln6Gwv9yFmTBiIxPLdUQ3rlIUbJrHe0PzQp0bRa8Dj3/zo
	 CytyihNZd3NrNZvKm+mA6MtiJ4e+7Od75hup4Qfd3v8T4siTKDFWQ4tYBoKiG4I4nUNTb
	 73EFs/j33Tc5TeSOp+Fc0/1pV+MoJt75p+l/RxTlq+UG2ACSKWRXtR6tqyDwhMWPT8da4
	 eKYvFNCTlDcMQt8p8WXUyvttZ6/PMm5CXc1tny/UvLnpHe9RZgvYv0wbLMKsVRvfefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDXwhuan;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247976074058;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDXwhuan
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9DF1F01824;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=HoJdHnYD+voRfVZ41mN6tlhtibp36Legz23mi37vSM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dDXwhuan1kNcDChzbJMIaJ3TCin8cC1VBsB2AOnxs1s8jYwpdRiCYS5tSgu0i4Gb/
	 97PDAdQ1BKzvgSlVU7M0GxcGKlJxw7sJSqC42Wl3keEfoR0CpkvTzLD6mEcPWC9Jws
	 alGotfmNg7pvTzatFTGhnv+5qdEDUeaYRdzXlyt67DozW/dczNVWUGt8AxS6bszmIN
	 HWqewnTxSfMAnO5H6478VBidVH1r5uZXcC6OBYDGRgumSX3OtBqT4i7wCbFXRo3HGN
	 wB/0bTI5My+OYK/PDqIcWb/duIFOiBJUHmopgXIL33GJnfBIjE2CB6T0nn8ri4T0d3
	 a9lZixAnxaCuQ==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Dmitry Osipenko <digetx@gmail.com>, stable@vger.kernel.org, 
	linux-tegra@vger.kernel.org, Thierry Reding <thierry.reding@kernel.org>, 
	linux-media@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Jonathan Hunter <jonathanh@nvidia.com>
Subject: Re: [PATCH] media: tegra-vde: init completion before requesting IRQ
Message-ID: <20261214-lavender-beagle-of-fury-c8f2cc@quoll>
References: <20261211192648.2249975-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192648.2249975-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:26:47 +0800, Yuanfu Xie wrote:
> tegra_vde_probe() calls devm_request_irq() for the sync-token interrupt
> at drivers/media/platform/nvidia/tegra-vde/vde.c:307 and only calls
> init_completion(&vde->decode_completion) at :337, with the OPP table and
> the IRAM pool allocation in between.  vde comes from devm_kzalloc_obj(),
> so until :337 decode_completion is all zero: done is 0, and wait.lock
> and wait.task_list are uninitialized.
> 
> devm_request_irq() passes flags 0, so __setup_irq() auto-enables the
> line before returning, and tegra_vde_isr() can run on another CPU in
> that window.  The handler's only guard is completion_done(); it returns
> false while done is 0, so the handler proceeds to complete(), which
> takes the zeroed wait.lock and calls swake_up_locked().  On a zeroed
> swait_queue_head list_empty() is false and list_first_entry() yields
> NULL - offsetof(struct swait_queue, task_list), so the handler reads and
> dereferences a near-NULL address.  The offset is 8 on the x86_64 test
> guest and 4 on the 32-bit Tegra SoCs:
> 
>  INFO: trying to register non-static key.
>  BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>  Read of size 8 at addr fffffffffffffff8 by task kworker/1:0/27
>  Call Trace:
>   <TASK>
>   complete+0x5f/0xe0
>   tegra_vde_isr+0x77/0x90 [tegra_vde]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   </TASK>
> 
> Move init_completion() to just before the interrupt is requested.  It
> only touches vde, which is already allocated, and the statements in
> between do not touch decode_completion, so the completion is fully
> initialized whenever the handler can run.  It acquires no resource, so
> no failure path needs to undo it.
> 
> Fixes: cd6c56feb591 ("media: staging: media: Introduce NVIDIA Tegra video decoder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/nvidia/tegra-vde/vde.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Tested in a QEMU guest on a 7.4-rc6 kernel with KASAN and lockdep, with
> the tegra-vde module built out of tree from the unmodified 7.4-rc6
> sources.  A kprobe test module held probe() for 1.5 s right after
> request_threaded_irq(), and a second module raised the sync-token
> interrupt from another CPU inside that window.  With the unmodified
> module the run reported the trace above in 3/3 runs; with this patch
> applied the same test produced no report in 1/1 run.  The natural width
> of the OPP/IRAM interval was not measured.  The module builds at W=1
> with no new warnings, and checkpatch --strict reports nothing except
> the missing signature.  The order and the surrounding code are the same
> on master b3b75d4f18c4, where this patch applies.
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




