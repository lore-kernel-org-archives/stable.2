Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=VK4oOwkLRPVS/ena78kBchSrGo8O0MEm+cCpdQ0SJhHnu61NJ3CM50UfAK3JzIZ1Fxow
	 9Sl5mfgaPPEy61zO1RTAmgTW7SbyFlr4orwk5OR7wZZQgFAaibZI+zOeT/Ola25U7ZjeV
	 lqAh1UXgdiy2uWT09H6ixPhm+7kjKLzJ2IOfUuDfIGSQa+8awgn2wmwoLHmR5He7dosPu
	 +lczjGT2CZeFo44LO5uYaNpps211FKFbStLnb09hzCp2iVwweb9T/HyhPS0Vhj+LOZ+Ap
	 cGt1e/hY4MgmuU6XDnisKoWjSgYlRBWwFipXs3XKSH8E5XwYSBoDYW206/iBdqvAPRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HU+4Jo+OZ0TCI35oIh9ilVc3lB+roQSjKmuN605Osgc=;
	b=wjOFGhVdQjquDE3pGT8ZehSVPbaai4fOQtxjxB52mO9nbjEYmjxHDget1Zq1tEbm5fyo
	 DH5UuJWLiVkWwW1GOMC5oqFajTaKiOMJzfkcr6oFBh+gs9xwj77oTGRcP65/Cz8L4kgra
	 5k62NXBikTnautJjUbMH94w+6rNcjMdrPTBNDcoWTaY6xiJL73XZYAXCE4694cGIjgquN
	 82Yp7wL1L0YAztaXeVM87Q5TvLduH+/kH3aOnUYxqa5ZjeKR/1cJt1fV3d4EE/9eblIFN
	 tS/8aVfh4pnFNMnsQ20yi1PkGABzkxxYhMBJUNyAP8YKS2uoawasjOkEmoz1BaU+WYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eR926PVv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC9C6072C8E;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eR926PVv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846BC1F0180E;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=HU+4Jo+OZ0TCI35oIh9ilVc3lB+roQSjKmuN605Osgc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eR926PVvxqpvg9PJCln0MTOoCiwAIcBBx3P3t+hRicmCLQY1es1pSrxGmWHwLDWUy
	 k+YySgXDqKJNoQ42yk5JpXNBQfmz9G6EWlMxF3kSdxqZ1aNOPmOWPJIOeS9zkS0cP3
	 Jd7lRVxjyvf6lbPwj8RbT2buhLpIvMCfRz6YFW5P3+GLvtqLmc2nNaT6wxlKyXNGJk
	 WKIuysdXUILhky+zHbfiffV8qKhwoTZ4htlwpNAhFa4gMJCR2lVs/4JDTIF5TPy0L5
	 CvmG84FkhPtXXEuXXx8m7lPyphNmrTvU4rvZbR7S26gMcMXTKk9FPjcQF5+fRAN0Yo
	 6hgXRzWp06m0g==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "John W. Linville" <linville@tuxdriver.com>, 
	Kees Cook <kees@kernel.org>, Solomon Peachy <pizza@shaftnet.org>, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] wifi: cw1200: allocate debug counters before starting BH
Message-ID: <20261214-meek-quixotic-mosquito-e1bbde@quoll>
References: <20261212073404.3131033-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212073404.3131033-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:34:03 +0800, Yuanfu Xie wrote:
> cw1200_core_probe() starts the BH workqueue at main.c:556, and
> priv->debug is only allocated much later, in cw1200_debug_init() at
> :443; cw1200_core_probe() calls cw1200_register_common() at :581.
> The BH thread runs for that whole span and consumes WSM messages:
> wsm_handle_rx() hands WSM_MULTI_TX_CONFIRM to wsm_multi_tx_confirm(),
> which calls cw1200_debug_txed_multi() without any check (wsm.c:393,
> then debug.h:46).  Unlike the TX and RX data paths, that function has
> no priv->mode test.  priv comes from ieee80211_alloc_hw() and is
> zeroed, so priv->debug is NULL and the counter increment writes to
> offset 0x18, the offset of tx_multi.
> 
> The window stays open while a WSM command is in flight: the BH RX path
> releases one TX buffer for a confirm (bh.c:319-321), and WARNs and drops
> the message when none is accounted for, so a confirm only reaches
> wsm_multi_tx_confirm() while the probe-time MIB writes at :576 and :579
> still hold a buffer.
> 
> From an unmodified cw1200_core on a KASAN kernel:
> 
>   BUG: KASAN: null-ptr-deref in wsm_handle_rx+0x72c/0x1400 [cw1200_core]
>   Read of size 4 at addr 0000000000000018 by task kworker/0:1H/59
>   Workqueue: cw1200_bh cw1200_bh_work [cw1200_core]
>   Call Trace:
>     <TASK>
>     wsm_handle_rx+0x72c/0x1400 [cw1200_core]
>     cw1200_bh_rx_helper+0x24c/0x330 [cw1200_core]
>     cw1200_bh.isra.0+0x101a/0x1160 [cw1200_core]
>     process_one_work+0x59e/0xd00
>     worker_thread+0x30f/0x5b0
>     kthread+0x1dc/0x220
>     ret_from_fork+0x3ca/0x530
>     </TASK>
> 
> Without KASAN the same write faults at NULL + 0x18 and oopses the BH
> worker.
> 
> Allocate the counters in cw1200_init_common(), before
> cw1200_register_bh(), so they exist before any callback can run, and
> release them from cw1200_free_common(). cw1200_debug_init() now only
> creates the debugfs files, and its allocation failure, whose return
> value the caller ignored, goes away with the allocation.  The
> failure path releases wsm_cmd_buf and the other resources already
> initialized.
> 
> Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/st/cw1200/debug.c |  7 +++----
>  drivers/net/wireless/st/cw1200/main.c  | 14 ++++++++++++++
>  2 files changed, 17 insertions(+), 4 deletions(-)
> 
> Tested on a v7.3 kernel with KASAN and lockdep, cw1200_core built out of
> tree from unmodified v7.3 sources and probed through a stub hwbus module
> (the driver itself is not modified).  The stub fabricates a cut-1.0 part
> (CONFIG register, DPLL readback, AHB CUT-ID) and a firmware download area,
> and it deliberately never answers the two probe MIB commands at main.c:576
> and :579, so the probe thread sits in the command wait until
> WSM_CMD_TIMEOUT (2 s); the WSM_MULTI_TX_CONFIRM frame (0x041E, count 1) is
> injected 20 ms after the frame leaves the host and the stub pokes the IRQ
> line: 3/3 runs reported the KASAN null-ptr-deref above in wsm_handle_rx.
> With this patch applied to the same sources and the same stub: 0/1
> reports, the stub's read-side marker shows the confirm was consumed, and
> probe returned 0.  Both builds are warning-free with W=0 and W=1;
> checkpatch --strict is clean apart from the missing Signed-off-by.  The
> patch applies cleanly against master b3b75d4f18c4.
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




