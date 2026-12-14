Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=evd75jirx76Aq7+qIRXeEONKSE7e6q3yNvIeZVd5CfNwni4zcP5gN/+29sIwrHsoBk3K
	 Fw21c9LtJH2CmBOMpxya+m2HG3ON0kRDD4AFkbWLYUBT4HXue7FI461obnoEOEK+K8shR
	 WU5pH0Txp7BpH29KEu2ggshYaUPnM0ftg1zUmbKVdhHlCoIypIYRZHV3kU4qf15xKkAyY
	 DByYhPiVPeqFGFbsVVYZoLdZdhQBwN+oQ0c3+2SF3356nH97nz8HgPHIP71islOHsrnx6
	 XWzgJQ7OoOZIgOJBU06939Jc+Q22eJTeQfNs4nfrBWjWchq4pg1ZDdx0qpbo9cZ2cqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qoLJegd1y/4jJuXNr1vxA9J++4rQBuML4gAggGYPU+A=;
	b=wPpOK1iroeRJlxKFVa5Zt1Ka2Bk8XsIfQCjOY/AI9h2OKJFa3Q5q0wNGq4P2W6uRsK4Y
	 Lr6fQOyHbzWiK9NkVFW4otmwQQQHFYC532nUg00l3S0npSFBllUAXdcaCHOKi7uh6Q7LS
	 dwpMaRm4738jdf/fr4G4wk78Xt/yUUUUqxPjAFIUrFNNpWoFTMeTabpSWju3pP70mM+V7
	 BhGHF+V+l7+r+ORYllK1h5NSZRIEESyOpP5y9qAxxqPQrBUtGhseGO7UIncbxzwiSj5TO
	 sarNXx4udjDJmYqhMobBZYrTnTVSHFCvzddHcvdpeKPMyyaJN/NtYgKzQtJrEA4Vb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdLU0clH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1630D606D227;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdLU0clH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A111F01D5F;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=qoLJegd1y/4jJuXNr1vxA9J++4rQBuML4gAggGYPU+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HdLU0clHWVrqEtyKvIytFv4D88zmyexbSM34xjdUAKgAOAreDwN+zlWqI0BwfToWT
	 Yaj6/4agApcdIrApRhmg/rV2CKdzf36utiKvouc3NsN0EHLybtRCB5DqEKciFWXVNU
	 S+6nPNEn83X5FGUawABNniTDXnct+oZDI9Bz/MSeIsWqOHFn1UcG1YK+p+uxDMBF9C
	 x/Ek+7M9/cWdiGsk6mpZyxV2foQzAKbsScIu2BupwYs9atr/OOv8QS++uYv2r+S4nd
	 JusI2wxneOzt8h9qqF6WuyD6yefWOfSgXaX/sdrT+5WGJDeWIzSCIh6B7MIW6X+kRY
	 gYdX5pSSSwoyA==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jeff Chen <jeff.chen_1@nxp.com>, linux-wireless@vger.kernel.org, 
	Francesco Dolcini <francesco@dolcini.it>
Subject: Re: [PATCH] wifi: nxpwifi: set adapter->wiphy before wiphy_register()
Message-ID: <20261214-congenial-prawn-of-tranquility-7aadeb@quoll>
References: <20261212150542.3853827-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150542.3853827-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:05:42 +0800, Yuanfu Xie wrote:
> nxpwifi_register_cfg80211() calls wiphy_register() and only assigns
> adapter->wiphy afterwards. wiphy_register() publishes the wiphy and drops
> rtnl_lock() before it returns, so nl80211 commands can reach the driver
> while adapter->wiphy is still NULL. The driver then runs four synchronous
> nxpwifi_get_802_11_snmp_mib() commands that sleep waiting for the
> firmware, and regulatory_hint() when a region code is set; that keeps
> the window open.
> 
> On a 2x2 chip, NL80211_CMD_SET_WIPHY with antenna settings reaches
> nxpwifi_cfg80211_set_antenna(), which dereferences
> adapter->wiphy->bands[band] and crashes on the NULL pointer.
> 
> Assign adapter->wiphy before wiphy_register() so the cfg80211 callbacks
> always see the wiphy, and clear it again in the error path of a failed
> wiphy_register().
> 
> Fixes: 73b01e57ed3e3d6102c0cbcb21f62086c5429437 ("wifi: nxp: add nxpwifi driver for IW61x")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 nxpwifi
> sources built out of tree and a fake-transport stub module that runs the
> firmware handshake and calls the exported nxpwifi_add_card(). The
> unmodified nxpwifi.ko registers under an 8 s kretprobe window after
> wiphy_register(), and a userspace NL80211_CMD_SET_WIPHY is sent from the
> other CPU. Unpatched, 3/3 runs report BUG: KASAN: null-ptr-deref in
> nxpwifi_cfg80211_set_antenna() (Read of size 8 at 0x1a0) followed by an
> oops. With this patch applied, the same command is delivered inside the
> window and completes with no report. The changed object builds with no
> new warnings (default and W=1) and checkpatch --strict is clean. On
> master the patch applies with offsets; it was not built there.
> 
>  drivers/net/wireless/nxp/nxpwifi/cfg80211.c | 2 ++
>  1 file changed, 2 insertions(+)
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




