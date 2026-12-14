Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=ZjMEe+FxHrAcNM7N1zbu+1X7RKmvT6YHj7pFj8neSWCrE+OsueO94J353wuKkGPgVhe1
	 2eMh0iW5ZKyyWa94eoWxBe8d4c+Lpsl4hK1OXnN7xexGc6L+rFH3UU9SvzdaznmDbLPhp
	 r6vVVq3sFEoHP6d72Y1mszog6Sn+/uhS6XlUBzxkROKWSNCjhWkHj3yNKSj567KwjMsRV
	 Jl7fLVD9HczgaIdXTkcq+CiCzeySgKOaCPua1PaaS1osy5ZP4cLfhVk1NTeFCv3JsYXA+
	 BQSCzuQR3Q9K2SAy5VTM9bCbJ/Wqi78kthkrUCIQ/AnH8X5Y++mUNHxB2N9He/RGeSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eZkpXfkGq3GSpVTXJefQ4Edwsf43bISu6MxoKfGuJxA=;
	b=Ierz/kIzsoH+vCPcuzmZoIIyZ2Z5+lttumlLu6Mqqj6R0UN1eaxtUAr/gcz7h0zxdS1F
	 VTxKZBSkKUOYDiu0thOa7Jym8DtkE8X6e8LKZIFxwYtG+E1Bzg6d52jpQMn0BAC65op2z
	 cX5cibuFMrz9dxbovOR9rKiL2d5z5PyaaVZ4DTo+EsD3YJDNIxds0AIcCmaBvTlJOFX9/
	 +4znJbg9ygb4Pj1Q1Xh/+epWDu1cnuIn39gabziHVR+tiJuxn30gFLFKkMCpeK21Oh3X7
	 XeuYZFp2tyCbi01Dyg1EGCIpF5xdDSa2STd43BjpgRxAcu0/LxMni0DmhacDdh15Y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2KoRsEV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0722B60A5BC6;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2KoRsEV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0017C1F01576;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=eZkpXfkGq3GSpVTXJefQ4Edwsf43bISu6MxoKfGuJxA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J2KoRsEVAw1EbyYhGYpscQ+mBsKEqZPXG1XnbyimQnW78TCvve5ysDtm+JLO/m5u1
	 sS99AMT9tf1A0zGBIBko8aL0eboUO+Mll5mcsmN8LW5AciQERSMibgIA2Ktrm7siCR
	 m4Ae0aXDXt940KM2uYSdsci2SoE4yEcaPviiwH9OsGsbI6+hpEByg+kgyC7I9ec0tC
	 4wDGtgvR18W4E6fbqm8QbDbi3f6CWqhyNpzDykrarVweCoXprtVSWbdAaVvBgbsJNM
	 kzWqwa9UYfi9rpLdrvpBWxp0pbQ+MbH2uXCBEaAPDhjUmk5E9Z1t4AfgLfjCQgCuGQ
	 K5AkqHIrJayyg==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, stable@vger.kernel.org, 
	linux-wireless@vger.kernel.org, Arien Judge <arien.judge@morsemicro.com>, 
	Lachlan Hodges <lachlan.hodges@morsemicro.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: mm81x: init rate control before
 ieee80211_register_hw()
Message-ID: <20261214-resilient-anaconda-of-maturity-e0d642@quoll>
References: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:05:44 +0800, Yuanfu Xie wrote:
> mm81x_mac_register() calls ieee80211_register_hw() and only then
> mm81x_rc_init(), which initializes mors->mrc.stas, mors->mrc.lock, the
> work and the timer. ieee80211_register_hw() registers the wiphy and
> creates the default wlan%d interface; once it drops rtnl and the wiphy
> mutex, a station can be added through nl80211 while mors->mrc is still
> zeroed.
> 
> The station transition to ASSOC ends in mm81x_rc_sta_add(), which takes
> the uninitialized spinlock and inserts a node into the uninitialized
> list. lockdep reports a non-static key for the lock, and list_add()
> aborts on the {NULL, NULL} list head: list_add corruption turns into a
> BUG with CONFIG_BUG_ON_DATA_CORRUPTION, a WARN with DEBUG_LIST, and a
> NULL pointer write without either.
> 
> Call mm81x_rc_init() before ieee80211_register_hw(). The error path of
> ieee80211_register_hw() calls mm81x_mac_unregister(), which calls
> mm81x_rc_deinit(), so the moved initialization is undone there.
> 
> Fixes: b1906cea00b021acea22460225401d5b27bc7c36 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 mm81x
> sources built out of tree and a software bus stub around the exported
> mm81x_core_alloc/init/register() entry points. The unmodified
> mm81x_core.ko registers under a 40 s kretprobe window after
> ieee80211_register_hw(), and a kernel thread calls the driver's
> .sta_state inside the window. Unpatched, 3/3 runs report a lockdep
> non-static key followed by kernel BUG at lib/list_debug.c:27
> (list_add corruption) from mm81x_rc_sta_add(). With this patch applied,
> the same in-window call reaches the driver and returns 0 with no
> report. The changed object builds with no new warnings (default and
> W=1) and checkpatch --strict is clean. On master the patch applies with
> offsets; it was not built there.
> 
>  drivers/net/wireless/morsemicro/mm81x/mac.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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




