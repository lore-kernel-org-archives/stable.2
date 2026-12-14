Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=STfX4xDVZxdLmWxGKhk84xyR79ikcUpBKgHUoQEbeQJ0g2owmbuItwk3y1cXpAYpdX/v
	 y3FvR6vndPehyY43FTlTSDExY1fLki3uChAzYVBkYPNyXBRkn52M/wcbwg7HOGD2Mc9i5
	 QT9I+8vdFXa+LVt21PUEZ7/SuCnY+Y6y4SG5WwdbrDRFuD8wp4Hi0jOKGpOfNgQHSN+Rb
	 0AuVS/iKMeJxCJxEjBfg/Ql+eAsKenASjcvInJw5XCE261i/4d3mooRhfOq/yhKPaIaC1
	 i/PBnmo7fO+ZV8NsYuJGlGv3aAOiuXXorro+dmMM2VxyLd0HrHYGRzXKmAVAuBBgqUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Li0ehwK1q0iK42KLNX64sCPQJ/V761nJ9ctK3hJELRY=;
	b=VKoEFqqz6VlxCMo7Q1U+Wjo6g/QBmF+ClMAKc/BeymubM/tEL7xX9GUYwRLfVGw9ZMVW
	 KMc2Z4HmnpHkCed2UUcQeGxHuBvfxeoGn3XGaPaJZ8Dm8FqGC58a+BqCrZauOucytDWSc
	 MwCYpZbFetLk2f3rXpXygMqQN0SVFnjWbSX/OeH/Icb69pmCiG4MhkJxPKoHrKY+gaE7Z
	 O8QRYNQ20lNlvdRT1YqW9+EAu4Kani5tdN85fo5kTUxe/0uluMfxRW/2fZXX7Vff6/r8i
	 /Zqzh9wzfTpnXEeZYFvxAhpW4yNqW2T+IKaA0TIIH5F1kM8c/IFrZZGUnszuU2kyC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPLnNW95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DC8607407E;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPLnNW95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D981F01811;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=Li0ehwK1q0iK42KLNX64sCPQJ/V761nJ9ctK3hJELRY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VPLnNW95zmivwZf0h+bJAAkmI6onl1+b+47ykkxCwz7/nmJkXVvNcyMstwHCEGfZW
	 Yt2BcjE2veJRPN8C8VdWl1PYEJJDgud9lEztTZOokRp3bC9rhbHVtB53qgXJEkF0EC
	 b677uFx+MAvZ8itnjkpyexGRqfh61CSx8F+kQzFrEeI4JRPmro+pfuMD/rwo0vMH7m
	 3tkQl06NP7TCxpGCSjCNDyRaESzF5V00Gp0UFA6cP7K+YIfxyH2VFzylK+VcEJr8hY
	 +cVBy822pdTFlpSykVE0SOKWLdSt7XUCuMueSyxEzhE7N0k6y76beF8rPQOKPzUS9e
	 HbEyqiZGu7oJA==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH net] net: fealnx: initialize the timers before requesting
 the interrupt
Message-ID: <20261214-essential-gaur-from-lemuria-e052cc@quoll>
References: <20261211152435.1719044-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211152435.1719044-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:24:33 +0800, Yuanfu Xie wrote:
> netdev_open() installs the shared interrupt handler with request_irq()
> and enables the chip interrupts (iowrite32(np->imrvalue, IMR)) long
> before timer_setup(&np->reset_timer, ...) runs at the end of the
> function.
> 
> The handler must be ready from the moment request_irq() returns: on a
> shared line another device can raise an interrupt immediately.  If
> intr_handler() then exhausts its work budget, it calls
> add_timer(&np->reset_timer) on the zero-initialized timer.  With
> CONFIG_DEBUG_OBJECTS_TIMERS the untracked timer triggers the ODEBUG
> assert_init warning and is faked up with stub_timer; without it,
> __mod_timer() silently drops the timer, so the "too much work" recovery
> never restarts the queue.
> 
> Move both timer_setup() calls and reset_timer_armed = 0 before
> request_irq().
> 
> Found by a static analysis of initialization order in network drivers.
> 
> Trace (v7.3, handler invoked in the getlinkstatus() window):
> 
>  ODEBUG: assert_init not available (active state 0) object type: timer_list
>  WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120
>  Call Trace:
>   <TASK>
>   debug_object_assert_init
>   __mod_timer
>   intr_handler
>   </TASK>
> 
> Fixes: 8f1482080104 ("eth: fealnx: bring back this old driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/fealnx.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> Tested on Linux v7.3 (KASAN+LOCKDEP+DEBUG_OBJECTS debug build) with a kick
> module that calls the unmodified netdev_open() and invokes its registered
> handler inside the getlinkstatus() window: before this change the log shows
> ODEBUG assert_init + WARNING with intr_handler in the stack (3/3); after it
> the same sequence arms and runs reset_timer() normally with no report.
> Builds with zero new warnings (default and W=1); checkpatch --strict is clean.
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




