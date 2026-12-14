Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=z5cQHxTNpi1vBpL3OB3kbKVpuhOFJ2AMaFHmcJU/O63Orq0D/zTkY1zb1tSMXxupRsC3
	 gTBu9mfkXT3akm+2JhPJjZhDTXzWbtzR5sQHR+ycXZ+SaBtvEtBjLCEnm/SqeYUalOiii
	 PdFxPugeRl32u/OlonRsurFaWfEgBMgyEQHd3flFAcYYv4ksuzHrQe0msjB3mfWyykTX5
	 Dvo5P4ZO16hI15OxvaGjpP5AGgNI16JTbJSA+3tgVwIdcelnDSIFQWJUaom/3juJUrq+t
	 F2K/hScaJ5wC8d0dlpwHW9peMT5eZeHuvUQTb4xPJFH8B6Bo/gSqrJhdLvN1EuPdd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3tg3tUnxYGMxauDkgBCHAoh8vqtLkPPnqOj0Gsc7y6Y=;
	b=wDgXIASplqQibnOgyUm3xJ6Z0rvtJAWslnEIQQ5u3xY7aSB/d7fzQgL3Ap5gUAdue5dl
	 4KQGUCuN37UcbCew+ejy+lNgZmZlhiix9slooSDha8hKAiCsyP0h/fbJPKn58ElApNB4i
	 3sQSbnB7wKRNAZ9VE00nOxR1+5uCb5ccX2nvmOt2VdG+eJDvb194+ZVz/HnTDcFAnOGKM
	 7YgpCKULY+fF/I7BalJBHoUSK8QC2+xqUnMlmGaP0whd2hZHeCyTm0s8zWbNdH2+20qRN
	 Kx3Z/lXpYNdHu+6Ix3qjmcABAcmuCFCnf6Rvrag6V1lHk57BwpbVXCJ8D4La6Y0EtEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiaXclPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390C3606A685;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiaXclPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40611F01D68;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=3tg3tUnxYGMxauDkgBCHAoh8vqtLkPPnqOj0Gsc7y6Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MiaXclPBshNVrERmpfq6/ihGr39c3PI7iG2jyv+jfLppZjMU/6usjLNpSu7u4u2kP
	 g4YZsHwy981nhef8hjAtSzaeyI6AtipWVXaZUhZYSYpe+JcR/lZPHBwsPIgvkf6R3s
	 P03cDOPSz2aL/33TBrGfaWnIh0Gaur9hxSUIjq+BOTkl0jB85POPEvyS9Qhtn7jLjs
	 O2RG3pSAlxM6m+mSnVLyor0CNp+wwgLzAXyib58hssuq+5w6hmx3c1JyhpLAaJxgVT
	 PRlaYaa0pIJPIkNsayurUPcTuTE3olejugHOndFaJO50wG9wwFbiBhxKHX/MUvGSxF
	 MOGaZt/uycusw==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Francesco Dolcini <francesco@dolcini.it>, stable@vger.kernel.org, 
	Brian Norris <briannorris@chromium.org>, linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: mwifiex: init channel stats before wiphy_register
Message-ID: <20261214-fair-invincible-quokka-522e21@quoll>
References: <20261211192116.2237520-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192116.2237520-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:21:14 +0800, Yuanfu Xie wrote:
> _mwifiex_fw_dpc() calls mwifiex_register_cfg80211(), which calls
> wiphy_register(), and only afterwards calls
> mwifiex_init_channel_scan_gap().  wiphy_register() returns with the
> wiphy already linked into cfg80211_rdev_list and registered set
> (net/wireless/core.c:1237, :1258), and with RTNL and the wiphy lock
> released before it returns, so from that point a user can create an
> interface on the new wiphy and issue NL80211_CMD_GET_SURVEY.  Line
> numbers below are from current master.
> 
> mwifiex_init_channel_scan_gap() stores num_in_chan_stats first and
> allocates chan_stats afterwards (cfg80211.c:4700-4701).  Until the store,
> dump_survey() answers -ENOENT because the count is still zero.  From the
> store until the allocation completes, num_in_chan_stats is non-zero while
> chan_stats is NULL; the allocation is a kzalloc_objs() that may sleep, and
> if it fails the state lasts until the wiphy is unregistered.
> mwifiex_cfg80211_dump_survey() only compares the index against
> num_in_chan_stats and then reads pchan_stats[idx].cca_scan_dur
> (cfg80211.c:1632-1635), so the read dereferences the NULL pointer at
> offset 6.  mwifiex_update_chan_statistics() has the same hole in its
> memcpy() target (scan.c:2515-2537).
> 
> On the reinit path the exposure is wider than the allocation itself:
> mwifiex_uninit_sw() frees chan_stats without clearing the pointer or
> num_in_chan_stats (main.c:1493), and mwifiex_reinit_sw() runs
> _mwifiex_fw_dpc() again.  From the moment the new wiphy is registered
> until the reallocation finishes, every GET_SURVEY sees the old positive
> count and the dangling pointer.
> 
> Initialize the channel statistics before registering the wiphy, so a
> registered wiphy always has chan_stats allocated.  Prepare the failure
> paths for the new order: a failure in the initialization now jumps to
> err_init_fw, because the wiphy is not registered yet and
> wiphy_unregister() must not be called on it (it is NULL on the reinit
> path); and a failure in mwifiex_register_cfg80211() frees the channel
> statistics, which are already allocated at that point in the new order.
> 
> Fixes: bf35443314acb43fa8a3f9f8046e14cbe178762b ("mwifiex: channel statistics support for mwifiex")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/marvell/mwifiex/main.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) with KASAN and
> lockdep, with the shipped unmodified mwifiex module loaded in
> manufacturing mode and a test module calling mwifiex_add_card().  A
> kretprobe on wiphy_register() and a kprobe after the num_in_chan_stats
> store in mwifiex_init_channel_scan_gap() widened the two windows; a
> generic netlink program on the other CPU created an interface and issued
> NL80211_CMD_GET_SURVEY.  On the unmodified module the GET_SURVEY calls in
> the post-registration window returned -ENOENT safely, and the report came
> from the later window after the count store:
> "BUG: KASAN: null-ptr-deref in mwifiex_cfg80211_dump_survey+0xd9" (read
> of size 2 at address 0x6, offsetof(cca_scan_dur)) in 3 of 3 runs.  With
> this patch applied initialization completes before registration, so the
> same program walked GET_SURVEY through the post-registration window and
> got the allocated array, with no report in 2 of 2 runs.  The module
> builds with W=1 and by default with no new warnings, and checkpatch
> --strict is clean.  The order is the same on master b3b75d4f18c4, where
> the patch applies with git am.
> 
> A reproducer is available privately on request.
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




