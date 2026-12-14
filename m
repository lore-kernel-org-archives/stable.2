Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=0cswB/bUnguAbzwE3Hy8tZO4DrcHGRKqe0aHcFchEh+PNqAfRCAVIIScPpIxvixXKxIE
	 Vw6+dtcouwvyy/UNB6DiP4vg0w+gxIatqJr5oodl/yBL7a0CKJCpvOGwV1lnkAMIAmvRP
	 dXg0YAPWq9vus298Myfuur0xDmpLI4/tLb/lyTM+v6fV303G39Ky61g4rcb7ifpYAUHLo
	 e4GSrAyN2WNZUe1gJwJ8AWBPSRqaeXos9/nVQXqfMNz8powgSUyHHlbwF+SoU+jgosgWt
	 lR5/5aBAnRtkEW3yZxpF9gAD1PJ6bYLMmB7T/PNblbW08cT35GIm+sbzccrMw0hsLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/ppaFpofdQ4sltB+thk0Gt8o/J778UuByWlv1tPYugQ=;
	b=hp/RK29wviHlF8bUOGTVEUOd8uMabUQACi+Nk4rbS2jKEx0cSdiMY7a7pJG5QfpZKDmq
	 dolGqLA+5WLFHMGNR25b4J96R879GAKQJ1/fBKFssVVP6D6pRGxu3jEOBBRxEiEC4lYqe
	 w6nLqMA08SJ5HuCH8Xh6sxUK1Z13C2Hmdd0k+po1HkpgPQ0eraxWcN7sVUATNwBWYvleV
	 3h7ce/X1NTB8dsdSue8uNpbYLVS2kJJ4tKlPpyLMZMmFmYsyG1yswL5DAZa/NT1rECu3O
	 I0UWuW5iRD+mBq//Lhlg5xC7cACDw8y9uJeiW24AeoEL8GABCnibRHsL3DAP0rjFeWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ul0bKsXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0481607238C;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ul0bKsXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030921F01823;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=/ppaFpofdQ4sltB+thk0Gt8o/J778UuByWlv1tPYugQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ul0bKsXWAkT6jn83wtZqAbM3Liqiio8fsHLR4M6Q4UgTq1cSQLNB325BtEEZWkh+C
	 jDQtQ8acEPtv7VhDudNMUtpKr352GpZq13xScDF0K3Yx1+VtNtiXKoEJJdUsoUp7Nk
	 /Vx6pIpogKz08BjcOAYliKbYdh8Frxs/LS47IhXXpQ/DxhrIGUmSG41dyn71Fv/Tlt
	 0ljog1olk725O4FWqc849pvFOojgv2VeQLkjax8dZQ+4wovouMbt5XW1GWMG0CX5kS
	 pcl7vc6c6mDkWCiEMZJcL8fVQ2mTZ/7o7ZeTuD5W0yijMTbVGnHqvKZjBl4sceLwaQ
	 hIW6opayPNQOg==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: kernel@collabora.com, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, dmitry.osipenko@collabora.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH] media: synopsys: hdmirx: register CEC before the video
 device
Message-ID: <20261214-groovy-wandering-buzzard-d93f84@quoll>
References: <20261212074132.3139145-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212074132.3139145-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:41:31 +0800, Yuanfu Xie wrote:
> hdmirx_probe() publishes the video device with video_register_device()
> and only then calls hdmirx_register_cec(), which is the sole writer of
> hdmirx_dev->cec. In the window between the two, the device node is
> already openable and VIDIOC_S_EDID reaches hdmirx_set_edid(), which
> dereferences hdmirx_dev->cec->adap without a NULL check in both the
> blocks == 0 branch (cec_phys_addr_invalidate()) and the blocks > 0
> branch via hdmirx_write_edid_data() (cec_s_phys_addr_from_edid()).
> hdmirx_dev is zero-initialized devm memory and ->cec stays NULL until
> hdmirx_register_cec() assigns it, so the ioctl dereferences NULL and
> oopses.
> 
>   BUG: KASAN: null-ptr-deref in hdmirx_set_edid+0x14f/0x280 [synopsys_hdmirx]
>   Read of size 8 at addr 0000000000000020 by task s_edid/95
>   Call Trace:
>    hdmirx_set_edid+0x14f/0x280 [synopsys_hdmirx]
>    __video_do_ioctl+0x317/0x650
>    video_usercopy+0x3a2/0xa00
>    v4l2_ioctl+0xd6/0xf0
> 
> Move hdmirx_register_cec() before hdmirx_register_stream_vdev() so the
> CEC adapter exists before the device node becomes visible, and rename
> the error label so the CEC adapter is unregistered on the failure path.
> 
> Fixes: 7b59b132ad43 ("media: platform: synopsys: Add support for HDMI input driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on Linux 7.4-rc6 in an x86_64 QEMU stub environment (DT plus fake
> clock/reset/gpio/irq plumbing) that reaches the probe registration path;
> the race window was widened by delaying the return of
> __video_register_device() with a kretprobe for 3 s. The unwidened
> race is untested. Unpatched, a VIDIOC_S_EDID ioctl inside the window
> null-derefs in hdmirx_set_edid() 4/4 (one of the four logs ends
> early after the oops); with this patch the same ioctl returns 0 1/1.
> On torvalds/master b83b037f934ea2bc the patch was only applied and
> checkpatch-checked, not run. A reproducer is available privately on
> request.
>  .../media/platform/synopsys/hdmirx/snps_hdmirx.c   | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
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




