Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239279;
	b=ScWBBBSAdU/6aPmbAag1dweUC5klmoo9cEAiUyN/ADGWtEmOZ6dxfNR2oG7LkOB8yISd
	 PeuIK//Eub6eudhEGEG9y666mQDJASvpVqfrrFeNtu3zqrPX4HxVV3XNSDFGcquOpIgQQ
	 GVOUkypbnSMwE4HLbjmI3VBn5SMpFE6aaTsYb+WM/fiYGq9jsbrwdndhNWycnjUb1Xnst
	 fzqIjUsIZ/LYHnYyQNuB4pv4eN1BWVaNlrWAr4IFQXp76/GgjbOO+0Dvb0bIGJ3/hd6UM
	 1QhsM6CefKJOi3sqoIem/29//QtgQQHhe2recO9Js3z39D7UtMWZfh+RnotB4H9s5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FabkAYaLw+ATq6099YhlEuaIjHHvAP1DRkYL61rrhXE=;
	b=C03JjthssDNt3vHY27Ft/8ufqgTB0pj7ZLF19EsghBGL6PKRPr5ud09AWerz5kEQGzkJ
	 OsXQi/9ur4omXzq5CfA0N4EZV1TEPhwYQfjSw9b7sz5VNG5qynnljBQymtSlsQ6+s8YAm
	 6//r2dA9iDWhhHLqtLgPBx27OnAfsAhr5sXpJ58LZ3SFTa8szC849KWZLXKV076TGECLe
	 QCltKh9U5Qf0Haf9wODqenwuaJuLKs45NYRG4ntjTPtNkrOBuND5qUVHWeolfnTvhqkoo
	 VzUZDeOZko0uqfC1E7uAzCG7t1r7hUvjhG1MUWgdCp8JaP+/ePweV18J3hSda5bvdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OscgLwSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EEE606DDAB;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OscgLwSA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DA9C1F01565;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=FabkAYaLw+ATq6099YhlEuaIjHHvAP1DRkYL61rrhXE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OscgLwSAHxNljtZzqreE310pUiyF/ayAQbldHNgaIxFdnkQftpHW0EDTYVKVs1zNB
	 cAIP4zzwRM9RZNNv9xDTDJvPmqJRNLFBmunLk1UB3gy2GG07RgEOsIxAMZM3dDlVYP
	 nvVo6eGf1P4auKthGnzY/upcf81zN5qEX1rrZ+vc/vSMpa9P9pW5GtLD9mdTvJqkgk
	 JBifJwN8nRxiOCK5pDAbkrfwp13MVO7RYdbMgQVggVcd2Tdj7rSD3iiOFPwjWyek8W
	 z2cfE7gTKJt71zbiiNY9xjE59vBH6U3j9zDKmy/WSNBpuKad0KSkhsEm3vK9y3zMRS
	 h1Z8G+GRaSJiQ==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, linux-kernel@vger.kernel.org, 
	Ruben Wauters <ruben.wauters@linux.dev>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	stable@vger.kernel.org, Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH] drm/gud: initialize backlight pointer before it can be
 used
Message-ID: <20261214-pretty-solid-rhino-ab5ca3@quoll>
References: <20261212144413.3789915-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212144413.3789915-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 22:44:12 +0800, Yuanfu Xie wrote:
> gud_connector_backlight_register() registers the backlight device with
> backlight_device_register(). That call creates the
> /sys/class/backlight/cardN-<connector>-backlight device and sets
> bd->ops before it returns, so the brightness attribute is writable
> before gconn->backlight is assigned.
> 
> A write in that window reaches gud_connector_backlight_update_status(),
> which queues gud_connector_backlight_update_status_work(). The worker
> reads gconn->backlight->props.brightness while gconn->backlight is
> still NULL and dereferences address 0.
> 
> Store the backlight pointer from the update_status() callback argument
> before queueing the work. It is the same pointer that is assigned after
> registration, so the callback and the work always agree.
> 
>  BUG: KASAN: null-ptr-deref in gud_connector_backlight_update_status_work+0x173/0x250 [gud]
> Read of size 4 at addr 0000000000000000 by task kworker/1:2/31
> Workqueue: events_long gud_connector_backlight_update_status_work
> Call Trace:
>  gud_connector_backlight_update_status_work+0x173/0x250 [gud]
>  process_one_work+0x59e/0xd00
>  worker_thread+0x2d0/0x6c0
>  kthread+0x1a8/0x1f0
>  ret_from_fork+0x3f/0x70
> 
> Fixes: 40e1a70b4aedf2859a1829991b48ef0ebe650bf2 ("drm: Add GUD USB Display driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/gpu/drm/gud/gud_connector.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> Tested on Linux 7.3 (c03c1a14507d, KASAN + LOCKDEP debug kernel) with
> the unmodified gud module: writing the backlight brightness attribute
> while backlight_device_register() was returning produced the KASAN
> report above 3/3 times; with this patch applied the same trigger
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




