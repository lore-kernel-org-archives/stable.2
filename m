Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239272;
	b=Nt64NeW4haDM1iAbLVcKbarQEAmd3KCJi9gl0bP5q2UEmIyYPFURgQogViUxIDdtoRZU
	 VFAz7u4UTsFYa7RPPk87+Tau/bn64wQfbw0skjsPQFC3MRFa489aGyCL5wLhzTlQMKXUr
	 Fq1EAvOY18LKvQHdGcr+SFtc/BRPnlI7omCJac098muizfg6/fXMXv/XIfXKAtcTKwx4M
	 f+vYcixBPzM5/3Xrc00Tcz2cP21KerkUfo7aqHb9wvsK2fd5UxOgooxiBMrgrO0Stb5J9
	 ib51UKuP1soR5/BXPFZwZem69l8gEheCfVSnkT18pR4LsjIAnUQsNyk3N0IQuEuIkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GwPH6cxQHaFq64FkPfQU6/oM4T/X4N99MSzM0ZkA22g=;
	b=3darF3IBb9SmVPJuhaWoU1ACivlNdB7S1tUrorxzZvJoIeuz2S36t7cFobXeGW2Gh6ES
	 Gg1Y3n8ZSNWP9z10jfWtDFmtdrePMjjG3/HjAsLviFtQnkAANFt6I1IP18zwHbxGeLRLz
	 ppP8v5FcA8oK3SMBDVPAsKTJj211RlSSC5bEabciNXLVdykI/YYk0cw/RGzX6JBE5ZQMP
	 uF45OaOwgC2Q8ndNHbq1gSRt/qo6Fmp1ROqCY4qLogz10y4NipuGMNyl9zH3mx+zqzgYQ
	 35AF6fBTRrJs878BpUZN866mB6g6hy/wo8BUSWem3oCx2neokbelXeDLOk43J/lvQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGPdhDpu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64553606A6B8;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGPdhDpu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0F51F0156B;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=GwPH6cxQHaFq64FkPfQU6/oM4T/X4N99MSzM0ZkA22g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AGPdhDpuzmyPbUDt20ce/7mqRIB/MTEZi8KRN7hJn8ik8umoXGraWbkTfeGDmPZys
	 6AYW2ZpUGgP3fB1NEOmlinpadoWptob0C/leRZVxij9Qt0MlxTxJLMiSqE1xmI1DUE
	 V/u89dAxJVNxzFjlVQnm5cMIqsogwYu3UNw8H7JNg7Bixh5b7kiZQA2qMR09srX5bi
	 /EDrotMZDErwkctURzsSsOmQas5sHIUhfZtsVsPolKpCQaH+LBvkbDbkONrPqpHPG4
	 k1jnOsMpmBa3WppvrY/4mY2NbidmSJBp4RLnGMeOSjgSfcI97iHW30bgMZWyp8Fl35
	 j5EhjoRUHnPDQ==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, 
	Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, David Airlie <airlied@gmail.com>, stable@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Maxime Ripard <mripard@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	Michal Simek <michal.simek@amd.com>
Subject: Re: [PATCH] drm: xlnx: zynqmp_dpsub: fix the audio drvdata lookup
Message-ID: <20261214-pragmatic-black-eagle-baaaac@quoll>
References: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:22 +0800, Yuanfu Xie wrote:
> snd_soc_register_card() overwrites the DP device's driver data with the
> snd_soc_card while it exposes the ALSA control and PCM devices, so the
> volume read/write callbacks and dp_dai_hw_params()/hw_free(), which
> fetch the zynqmp_dpsub pointer with dev_get_drvdata(), operate on the
> wrong object while the card is being registered.
> 
> Store the dpsub backpointer in the card's private data and read it back
> from component->card and rtd->card in the callbacks instead.
> 
> Fixes: 3ec5c1579305 ("drm: xlnx: zynqmp_dpsub: Add DP audio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested (default and W=1) with the patch on v7.3
> (c03c1a14507d), with the required ASoC and clock options enabled; no
> new warnings.  The patch applies to v7.4-rc6 (292ac9b693fa) and to the
> master snapshot b3b75d4f18c4.  Runtime testing was not possible: the
> shared test kernel cannot link the module, and reaching
> zynqmp_audio_init() needs a ZynqMP DP device with clocks, resets and
> DMA.  checkpatch --strict is clean.
> 
>  drivers/gpu/drm/xlnx/zynqmp_dp_audio.c | 21 +++++++++++----------
>  1 file changed, 11 insertions(+), 10 deletions(-)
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




