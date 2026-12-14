Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239272;
	b=QY26hCcs6IE6d1E3iVuDu0TPYuQTJ80pUlHFvm9rmpRxVACZWFvFfFZQVFmBygkZkakT
	 nogUrqYc30faLYy5vYTm1I6e2q2Wnd/qyBB2pJmHOoAi0QF12Z041iJYr9eiHJTJ/Kf0g
	 f7V4IQdqLQO33LZ6+HBHa9YFAB1Xf/SJhSVonEi97OA9FRqcmGsP4QOjkb+bXzXk/vSHN
	 6LVatuvEFS8vC1VAiZwkWDC6cA9ekUHSzHer2WFzytl1N43QO9taqNKaN5jo1O8eCpLii
	 8flntgpNwKUzb/ZV6ZvhRQfZ2ikFm9i89WyDgeVsCY5cS4gjcG/GnGfRlb1U/86vHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IZz8D8zq37NTj5nOIHMmpnU2GuAI50gcnMAKZrysR28=;
	b=Ao1i7wfucKd0rEifSZYjNANZvUizPoDxI310QavcOtfv5DOs2Nzhul83PCnyyaZiowv9
	 G1KCVvRcl6zAmTXx9+AYrjCRUhAUDPiJ97gUeCkDOpA3a6S4QAgRkHxLTatquGVGjMGuS
	 V7bcHk8SdcVmmnpkmPR37RZ1T0ihI/1zPWlIO8kmTkH+Zj87LzMsFhSO+0FBeTw0CWKu2
	 g7ACeffLyg0U3aMBNUCP/bGfkidFgEz7MxsMhub6hzF40o2NN853lwZ9O0p4WueE5DhjT
	 EUjZ/xj68cWjFHtd3+kS09LhEkf1bySvJeY3MjBTICkxbO3wSBngtyQcJcPmJHEcZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0DhaFxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3461F606A6A9;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0DhaFxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674C21F0156A;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=IZz8D8zq37NTj5nOIHMmpnU2GuAI50gcnMAKZrysR28=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E0DhaFxD8cEzCoF79ZoVIJZhf75ObXQQv+yhbvEkQZ74DxoeOSTwNPmjDx+CQpS5A
	 2sYxGnokwvhLtzIYze4+bILYdh72hFY37uk3jTTyv2TwJLv1aRncvMR4BLP/DVLRWV
	 qjkg3kku5+t5Sk8YUQ15PrFaAHz/qRI8n5CoJK16eTCNZGO8bCE9wo3xVmQlC2swgE
	 zyjR54yGg6ZiiAJ59M63lS7sqP4azYrB5LOd8j5WhnFR/dPlbuRiPDDfZGB30BNnWm
	 MpL+gYdCynxfWCalLxp5yXoTvI7CL53lH6T4z+Jw2nxVW0jLD2Reg9Zdpi91mlkedF
	 ih/Bimm5Ed30w==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
	Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>
Subject: Re: [PATCH net] net: wwan: iosm: register devlink once the channel
 is up
Message-ID: <20261214-important-hasty-kittiwake-7faab7@quoll>
References: <20261214082926.2497363-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082926.2497363-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:25 +0800, Yuanfu Xie wrote:
> ipc_imem_init() publishes the devlink instance through
> ipc_devlink_init() before ipc_flash_link_establish() opens the flash
> channel, and pcie->imem is assigned only after ipc_imem_init()
> returns.  A devlink region snapshot or flash update issued in that
> window dereferences the NULL imem and channel in
> ipc_imem_sys_devlink_write().
> 
> Split devlink_register() out of ipc_devlink_init() and, once
> ipc_flash_link_establish() succeeds, publish ipc_imem->pcie->imem and
> register devlink before setting IOSM_DEVLINK_INIT so
> ipc_imem_run_state_worker() cannot tear down devlink concurrently.
> Track registration state so the error path does not unregister a
> devlink instance that was never registered.
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 8d9be0634181 ("net: wwan: iosm: transport layer support for fw flashing/cd")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested (default and W=1, object-level; modpost lacks WWAN core
> symbols in the test kernel config) on v7.4-rc6 (292ac9b693fa): no new
> compile warnings.  checkpatch.pl --strict is clean.  The driver cannot
> be loaded into the test kernel: it has no WWAN core, and QEMU does not
> model an Intel XMM modem.
> 
>  drivers/net/wwan/iosm/iosm_ipc_devlink.c | 13 +++++++++----
>  drivers/net/wwan/iosm/iosm_ipc_devlink.h |  3 +++
>  drivers/net/wwan/iosm/iosm_ipc_imem.c    |  2 ++
>  3 files changed, 14 insertions(+), 4 deletions(-)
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




