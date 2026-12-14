Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=acg1gokvfO1GmCeJ+FsZeTcQ1BiOQJzuiJUO1ek2jLCb0UyNWzXVt5lTMwq85Zah/yPa
	 U9XJ9oVocKrJXnchMxoO7McnTcBdkk3/rkci/I3zTupBRI6ViJgC3pPEEzF1KvzN1yHu+
	 3qNDMQ2hmpBLf44KrclPlhWVH/x4Nb2x7MWQbCf/a+HpSxOS13JpM4I9l29iZyRbInbjP
	 jAZbefkqpunMRxYaWq7lWetgtNu8l01D5kyYZtQsYgVhX3/PxxbmUVMUrqF/oyR2u0dL8
	 mWYncY2P53poyVKWd7vxpzDPchn6dkcrrfZFD479X87591Cp0LYx5sxuskcIR0mFSyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OBR30U5UyrRz+7wOBv+9Se44mAklOxW2jvwNPy+en2c=;
	b=pK4xyeB45oulysrzzQdfpZEsZ+nC6R07f+RmZDZeFInp37DMs28lLwDOl8w+nWqNOqCz
	 lkYJfLGD5DIsStdk1MyPpfCfwRxWGEuXUZJzwBUyOmNlRBEIvaHlMRJQGk5orEajJKujF
	 UiTdlCHzCHKtCw50LhwcGg1Snjk5iQiqQWjjOkbmuHpOw5/LV+G3sEQId8PbUNUL4K4WS
	 Eu6Ei+3tBupjcTbso57blnPiCMcomjrU7ZySNEOR+R9VbJCrFU5SdY4EXrizMK4+PAt+I
	 1UwIAz70/bodhomtGrY/f8PWqaz4ga3tES/m/EIRe0qcx/8QYazLAMISAKlMx+hs0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlpKKVBP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E731360A2624;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlpKKVBP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8621F00936;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=OBR30U5UyrRz+7wOBv+9Se44mAklOxW2jvwNPy+en2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AlpKKVBP3GWYL9mqYBttP+oUzVDeof+s/nQkBwzzDh3KA43q9iatrWFVrdiwTpCnl
	 gJWZlB4LAWMWPQAlb0Q90UnlrnLZQ/suSERsplkna1EiOlZHfER5yj6po6YwPBS2B1
	 ZarV+6zWJ7vRvZEMFUDiCoUC7RyR7oBdwfhcrEcbBfcGJ5DVO+vCbTwj705+Wj/mxy
	 LVbZTrcAlHkYCbl2jZDlxkwgZO3as1gmVLtTkIjAqeI2bzG5a+fGXof8lb73G9ST0x
	 BE4gHCGZA68bYisyj2k1ESBxaVIQ6dXR4qzenon7Jf4IssqbUN3uFNPw0Lm7XGyM3v
	 rfNgCzEbF62VA==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Simona Vetter <simona@ffwll.ch>, 
	Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-kernel@vger.kernel.org, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH] drm/verisilicon: request the DC IRQ after vblank
 initialization
Message-ID: <20261214-demonic-rhino-of-honor-bb12f2@quoll>
References: <20261214082902.2496948-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082902.2496948-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:02 +0800, Yuanfu Xie wrote:
> vs_dc_probe() requests the display interrupt before vs_drm_initialize()
> assigns dc->drm_dev and creates the CRTCs.  A VSYNC interrupt left active
> by the bootloader runs vs_dc_irq_handler() in that window, and
> vs_drm_handle_irq() dereferences the still-NULL dc->drm_dev.
> 
> Pass the IRQ into vs_drm_initialize() and request it after
> drm_vblank_init() and drm_mode_config_reset(), but before
> drm_dev_register() and drm_client_setup(), so dc->drm_dev and the CRTCs
> are ready before the handler can run while vblank interrupts remain
> available for initial client modesets.
> 
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on v7.4-rc6 (292ac9b693fa) with the default flags and
> with W=1: no new warnings.  checkpatch.pl --strict is clean.  No runtime
> test was possible.
> 
>  drivers/gpu/drm/verisilicon/vs_dc.c  | 11 ++---------
>  drivers/gpu/drm/verisilicon/vs_dc.h  |  3 +++
>  drivers/gpu/drm/verisilicon/vs_drm.c | 10 +++++++++-
>  drivers/gpu/drm/verisilicon/vs_drm.h |  2 +-
>  4 files changed, 15 insertions(+), 11 deletions(-)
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




