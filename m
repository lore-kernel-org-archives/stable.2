Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=vt9+v6/ogAEiFFh6Vk7NybWSxlHoth8YZ5Ul4CXP4ZwO4xJK6TTnZLA9zX/Foe+MSs04
	 O7dVz4FKMYNhF7ruN9Omvh3PZtQ077gnN6a4rJN1JRDFz5SWGTxRZVi2w+ejKQhcCtv8D
	 Eyi9NmD6LQySn/HpNXKP9a810oa8Plhrkfk3YI3TZ+M1hkz3pVjTCt6isxu8L24sd+alJ
	 t23VkyBqyZ2LnEwULk5A/MemzhYIIV//z8eaCDVZZtMEJnUPudFFZgRr9gTEsajX7pqLH
	 4D01zysHf3ZOkGFXQhzvJKgGSoLyttHwQGwUkK3bCG6nmj0oDimwZiHk5IiacuKVPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+LYZ0o3JH9k3tzIYUq9qL4xVu2UkcvgAPcO35/zsWKc=;
	b=3uEL9gYkc3OCtFFkYbS1rwHwTM2YqS8pqa+RxDbF47osFoW6lemm2H3pgRgM5bFt9mPs
	 qF1FxZnloaCylXovgDWIdX4lsz9Tcbr+GUK8E4eAmcV+scmIlTPrkIjl7LKVcEdhgp2M6
	 EkVA73GHzKHZzh70rviRZHBRzN3XPJSiVGHkiXBIYLlVnGqm3iOwN5v3+vKwwZjom/PB5
	 UNScmdZLhKbuMrnj2uDWIbiD17eOaYWrEUVlKTWXDYKgk/yUbegX1fnIUQWyGKQnvGHWp
	 6xpx1H4EXeE82RX4gm6CmpGNSsMPfFuPnttcrUnFI/n6kd1Y5Ty3OYmy5jOzJ4o88RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcFPH4yp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3631606DD8C;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcFPH4yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00F01F01D67;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=+LYZ0o3JH9k3tzIYUq9qL4xVu2UkcvgAPcO35/zsWKc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gcFPH4ypxGErfq0+GvmIzN6IqeLKys2Djh35E6+AIFSN6R+XJYBHD+I/g7xq79Oh/
	 DATxuZrKCsTrioqemWv4CNPAM+SjdIOnPqUM6YoVLgzte4/XkkAPCP5mFN4ZpAjx/4
	 hMaumuMJHq381XhF1uPfMNoD7QeToFwTlc5GpCgUHJVbWjLL7MMY/mR9GCn2ZKprY0
	 mdLloa2BoGyK0NDsYa7uLvQKOhASmY6ZJri24JVZiRZFlAmOnckuLFPGJdWP6mboS0
	 m0E8nG1O7v37E0+tRwp15fX+HDP09A2P4pEQEYZXQkaNjlZ7/ttjl2Tz5g7dYPwheU
	 R+Ii/2/yzgJpA==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Lachlan Hodges <lachlan.hodges@morsemicro.com>, 
	linux-kernel@vger.kernel.org, Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Arien Judge <arien.judge@morsemicro.com>, stable@vger.kernel.org, linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: mm81x: init rate control before
 ieee80211_register_hw()
Message-ID: <20261214-little-swan-of-freedom-da980c@quoll>
References: <20261212150306.3841908-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150306.3841908-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:03:05 +0800, Yuanfu Xie wrote:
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




