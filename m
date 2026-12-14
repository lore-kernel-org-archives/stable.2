Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=w396LWaSRTwBM496Q26It0kgdlNr1XrupNM9fidonErSbney7J9q8yYd5/hledzbnTmB
	 fuNLBoCaFoVIXp0kxsNmXP1sE4P1+2DafWxO116u+DttB6RDaP3dIWgU3t9Qlrlm3hoC2
	 kohAGx745Joi/9rzAxFI40mU3el7WZ2lH5ehiTvtK9UwEdzmLmQHmKtxs2/4APKhqpKSL
	 SE2rqR4bnSMw3FIH9Z04jNR+fV8diYiXN4yNkWus6T10BWE9P7X0UOQrX/x/gLK/6qXYU
	 98N13fj5cSAS9hen4BnlnmrfbxV3DvHPYek6QK1zejtT5rA4pDiP/G6uCqyXKL5wnLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B5g0BHsu6xLTnZ9lgxk0z0lcGuqZcboe8Dkk24QorI4=;
	b=TPoJUyh3B0q90EOblkYLfP836sAz6BaQ4nyou/LNgwSlViFEtLI3DJpMTZkgGZUT8Tim
	 J15b+U4x0a2bRInnHe+ZM+OUGhuH+DbfIwNr5pn4Tml2SGDKHlE0PwDqSd23eoQevqByp
	 d1TmwYs5eB8GtspbtGrWd85N++hUkuC95ulEVg/8raVNg1hP1uRHs05JxX4e5t1Ex3COA
	 y6zFd9FU2nw7XokxgycJweHx1pl5mwZs/OlYRHNLbRrZSDoAhSCR96quoKgG6d3Zto3Cg
	 8goLTN90O4kml7a42TWHBCNm5r8rL4ocx2e9WmaDNBluM6z7I8VXTFuwpQkL2BphZ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGlmTIb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0133560A2629;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGlmTIb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CCE1F0156E;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=B5g0BHsu6xLTnZ9lgxk0z0lcGuqZcboe8Dkk24QorI4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LGlmTIb1V90A8qGr2/emiJfXxOL1BCGn+mmlvfkwfR47G3+Gudy5HZw262HIJein1
	 Pdq9n6TfenD/fGyp8FuOBky4rOm99ST/m9f42C+I7WHwxU0y6oWYS1GzRj4Dln+wry
	 G/rL7mjFws/oTBky64HShr0KguJc+uQQ9flq9S14epwk9AYRzvchk7uGlNYlGr93SB
	 F52dMb6+S8kn6k/jJj8b6tT5ROwYqhCk5t1Kwn9l63Loqff6l8P558YdnHfR3l/bLE
	 CdfOI2wltxIFvchMH0iw3bcGrJ/Ish6sAB7PWb5ZNLdVMEpfAL9sFPENc1Xc/6wKla
	 5N469QNt4zCHQ==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org, 
	"David S . Miller" <davem@davemloft.net>, stable@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	linux-kernel@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: Re: [PATCH net] ice: add the NAPI instances before registering the
 netdev
Message-ID: <20261214-neon-yak-of-diversity-2d0bee@quoll>
References: <20261214082849.2496810-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082849.2496810-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:28:49 +0800, Yuanfu Xie wrote:
> ice_load() registers the netdev and only then calls ice_napi_add();
> ice_sf_cfg_netdev() does the same for subfunction netdevs.  Once
> register_netdev() returns, user space can open the device: ice_open()
> then consumes q_vector->napi while napi->config, napi->dev and
> NAPI_STATE_SCHED are still unset, which ends in a NULL dereference in
> the XPS path, then in libeth, then in the napi_enable() BUG_ON.
> 
> Move ice_napi_add() ahead of register_netdev() in both paths;
> free_netdev() on the failure paths releases the NAPIs again.
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 5b246e533d01 ("ice: split probe into smaller functions")
> Fixes: 8f9b681adb44 ("ice: implement netdev for subfunction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
> W=1, before and after the change: no new compile warnings; the modpost
> unresolved-symbol warnings from the missing LIBETH/LIBIE/PACKING/PLDMFW/
> DPLL libraries are identical before and after.  The patch applies cleanly
> to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.  No runtime
> test was possible.
> 
>  drivers/net/ethernet/intel/ice/ice_main.c   | 4 ++--
>  drivers/net/ethernet/intel/ice/ice_sf_eth.c | 4 ++--
>  2 files changed, 4 insertions(+), 4 deletions(-)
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




