Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=1Kufv3XYwJ1c/mm2NIy5f67Uj5LxbiBkYE/9LOg+y+TjHAINYvWggBcDBjS+vKwebOGy
	 9VLVgMRhKdwlVoVMX9a/aDM6PioGNpkf52n5NpNdY+eCSgi7EUM/bB07oKUXO8d6ehFcv
	 aovJwejAO8caW5sC7dlVjkZ/4Fl3bKKtKJaVWj1wRdRh954J67ZWX5nNiIvnCjshWPsQr
	 gMJssZE1ev4AXe4kSbsHZFmEo/j8vdTqqhEwtvhFqIcpLrHEs/Op5O+y85ZznSz0uoLwb
	 xhFNo6VE/dLy8MyM5Jo8hYDys2Hbu/YYGuk1WcjWx5MkKOejk0eiJL6j2e1ZckO/XrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NOaNIDjPkN/ElhHq/Occ4Wtkl4qPxSzo0qpPcFn+ots=;
	b=D6v+EHqMyvEvslQZaN0X6Eoc1qd43EYVGr1yAJjfkk4hEFA7Jr5MUxLuTeNsvNki/64u
	 hXJ0HqwupsgP6/5ym1RYCjnxqD0rXbOOh+RkWRsdzAjLV1owkQhPXuC/UfE0Pvc2np0BO
	 nD6N4PHgOhPVblzzrUw9jEBFsB85/nKx1Zk3pAiz2PFCvBxMl/EWuw4f5fvA9XI82TI0E
	 7ZvxIxuuHgd/jhbtQPrrW5zQ4H//5xM5umPzEXh2PyM2w0foKfjBrLtUBwlkDw46N/WSr
	 01KWg6o0RtuhqkmawvDC49o9dxQ61fJpJEQTdAfUgeup1cavx+IgulceKuLZZtH1JjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHY9ejUJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90ABB6072CA6;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHY9ejUJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F08B21F01823;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=NOaNIDjPkN/ElhHq/Occ4Wtkl4qPxSzo0qpPcFn+ots=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AHY9ejUJ9E0751Iyogk2Lb+6H+dfCX/k1vhITNTiI9msrwq3+cizs90pYiWHpCqXQ
	 4gDpms1Ijrs5aviK0Ci+hVT7cu2njATcjg0GhOMhLX2bEQiElRkghDFeV6AJgXojMM
	 dJ8wy2iQUzgk+EByMLDfHBJssXwZJ/XirqAXYYHeTDz5sQ7oEkKqq6gMHyaD5uT7ZP
	 sng5dBtVWnC4hX51Fpa0ziaoZWzJ2qu827jWwuo3fwObfD6aoxWTuf1r70PVrOeaPH
	 ACjNS/KbzLNBI5L+e4hadBemhNdW+t8gTQ21w+j2GxMmsPAxGBfZNpZj6z35YyC+6B
	 l8yq3Im2roNew==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, Houlong Wei <houlong.wei@mediatek.com>, 
	Hans Verkuil <hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, stable@vger.kernel.org, linux-media@vger.kernel.org, 
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>
Subject: Re: [PATCH] media: mtk-mdp: set drvdata before registering video
 device
Message-ID: <20261214-overjoyed-olive-buffalo-f70e29@quoll>
References: <20261212044104.2934732-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044104.2934732-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:41:04 +0800, Yuanfu Xie wrote:
> mtk_mdp_probe() publishes /dev/videoN by calling
> mtk_mdp_register_m2m_device() before the VPU side is set up:
> mdp->vpu_dev is not assigned yet and platform_set_drvdata(pdev, mdp)
> has not run.
> 
> v4l2_device_register(), called just before the m2m registration, has
> already set the platform device drvdata to &mdp->v4l2_dev (it only sets
> it when it is empty, drivers/media/v4l2-core/v4l2-device.c).  An open()
> landing in this window therefore reaches mtk_mdp_vpu_register(), which
> takes platform_get_drvdata(pdev) and uses it as a struct mtk_mdp_dev *
> -- but it is a struct v4l2_device *.  Reading ->vpu_dev at that wrong
> pointer loads from beyond the end of struct mtk_mdp_dev, into the
> zeroed tail of the surrounding devres allocation, and yields NULL,
> which vpu_ipi_register() dereferences:
> 
>   BUG: KASAN: null-ptr-deref in vpu_ipi_register+0x32/0xc0 [mtk_vpu]
>   Call Trace:
>    <TASK>
>    vpu_ipi_register+0x32/0xc0 [mtk_vpu]
>    mtk_mdp_vpu_register+0x51/0xa0 [mtk_mdp]
>    mtk_mdp_m2m_open+0x77d/0x8d0 [mtk_mdp]
>    v4l2_open+0x11a/0x250
>    chrdev_open+0x159/0x370
>   </TASK>
> 
> Move vpu_get_plat_device(), vpu_wdt_reg_handler() and
> platform_set_drvdata() before v4l2_device_register(), so the video
> device is only published with the VPU data in place;
> v4l2_device_register() then finds drvdata already set and leaves it
> alone.
> 
> The failure labels move with the code so that each error path undoes
> exactly what the completed steps took: vpu_get_plat_device() holds a
> reference to the VPU device (it looks the VPU up with
> of_find_device_by_node()), so a failure of vpu_wdt_reg_handler() or
> v4l2_device_register() now falls into a label that releases it with
> platform_device_put() before the workqueues are destroyed, and a
> failed mtk_mdp_register_m2m_device() undoes v4l2_device_register()
> first -- it must not call mtk_mdp_unregister_m2m_device() because the
> former frees its own state on failure.
> 
> Fixes: c8eb2d7e8202 ("[media] media: Add Mediatek MDP Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  .../media/platform/mediatek/mdp/mtk_mdp_core.c | 39 +++++++++++-----------
>  1 file changed, 20 insertions(+), 19 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> mtk-mdp module built from an unmodified v7.3 source.  x86 has no MT8173
> device tree, so three test-only modules provide the environment: one
> registers the "mtk-mdp" platform device with a minimal device node, one
> fakes the VPU platform device, and one holds the probe for 1.5 s with a
> kretprobe right after vpu_wdt_reg_handler() returns, which is still
> before platform_set_drvdata().  The natural window is the two statements
> between video_register_device() and platform_set_drvdata(); it was not
> tested by itself -- all runs used the window widened to 1.5 s.  A
> userspace loop opened the published /dev/video2 in that window and
> produced the report above in 3/3 runs.  With the fix applied the same
> test gave no report in 1/1 run, and none of the 525 opens produced the
> driver's "vpu_load_firmware failed" or "mdp_vpu register failed"
> messages.  The patched run used a module built from this exact patch
> (default and W=1 builds, no warnings); the failure-path rollback was
> rechecked against the resources each completed step acquires.
> checkpatch --strict is clean.  The publish/set_drvdata order is
> unchanged on master 07aa4b02beee4a45, where the patch applies; the
> master file differs from the tested v7.3 file only in two
> devm_kzalloc_obj() lines (:113, :152), outside the patched hunks.
> 
> A reproducer is available privately on request.
> 
> 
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




