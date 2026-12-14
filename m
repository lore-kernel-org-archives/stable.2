Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=YR1vlO0GojDO4lYIJJq9/SqcA6gMngN99K5RPSifhP2R1RpyJpe37qVE1nXFvLFCqZbj
	 HHZZJGhDRs1fXXSCZNDJC8uXQLxi5Kb9S18TjDBV5fr8u2VqX0zje3lPoJA4ZP0B7tEmQ
	 SVnLmLdAnrb5xzwUGZn/0emRt8bSjzXNiYmQ/Qrm2ng8jeCPYkCuFlauojNMllNS4HaTS
	 unGggBJbZrWcabX5D1fFdIACw51fH7fBhnu64bS918FU5sJ0/5tr0niGwUv6a2EhpFE7t
	 K+pq6JaaD+hpthW8+v7jbPQw6UFzK3rtMxjTlMZcSeCOYPTY9B1Y86FaX0AbAA7XSAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t4dqSDSFbjJKEZFY0SI+4SbJjOFXlr3cteE9J3tmsds=;
	b=YF86kv3ZgnHAUvPUz9JOoGP2OO3PBpJx+5YLr5FYBkVR32NxHo5EsqTMFZpcyrm1p8aw
	 Razwc2YajXWIRrNA9t/CclWFDWcVBoqBKXyb97fpolZvarYBYCsrc10wp910C4zskZnKk
	 BRt1UlJuiXYTM6wJhM5SDnSf78ou33oQwIgjlpCyz/qU56Q/NgrFmcXwG9qaKQNH16xoU
	 ErRFDbEhT8C8zTFgFe+UbdzxhEKQXDOJtmrZbo6jtFyJ4Wol3GVFKL5NVS6Jjp+KE2OPd
	 oXUKvHEd9Eq2fjTI1VDfeqAanvtBaema8hsecbxNtIGXJlvLKQC43Go8H/Rg4RhXhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gopIrs2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E27B6073960;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gopIrs2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50151F02830;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=t4dqSDSFbjJKEZFY0SI+4SbJjOFXlr3cteE9J3tmsds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gopIrs2HP2kc1YXerFp7CXCMinZoTGprbNj2F6vZP8SIqosz4CzOezOVRGYLYsMC7
	 5RV4YjUrRQMWw0m+Wp1MO2Vi0lqj3c61idXTNx0JXgRgcHedQyqVyuumzbjckbUKOe
	 IZWLwbToLRzl0h0CgI5r5YzLTA9yPFolkulF0+FRBViEKoCAWFKRyBL/Y9Kkpt6+bD
	 8xGPsVPA3jiHLYRoLGGXI3Ak5GLfgCXrR080JVdf5Ie/JEqBRCRPHb8oEXDvnIBTxx
	 l4bbqwokwPF/faaxGw45g2u1cFbfMzOUJrTnAX50H37tJOVjd3ePeFVaAydjXYr6mJ
	 OQvxXjAGjZqbw==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linux-wireless@vger.kernel.org, 
	Christian Lamparter <chunkeey@googlemail.com>, linux-kernel@vger.kernel.org, 
	"John W . Linville" <linville@tuxdriver.com>
Subject: Re: [PATCH] wifi: carl9170: init led_work before registering the hw
Message-ID: <20261214-bizarre-banana-shrimp-5bfeb7@quoll>
References: <20261212034336.2877805-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034336.2877805-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:43:34 +0800, Yuanfu Xie wrote:
> carl9170_register() calls ieee80211_register_hw() (main.c:1986) and only
> then reaches carl9170_led_register(), which initialises ar->led_work
> (led.c:168). ar comes from ieee80211_alloc_hw(), so until that line
> led_work is an all-zero delayed_work.
> 
> The two register writes in carl9170_led_init() (main.c:2000) go through
> carl9170_exec_cmd(), which waits up to HZ for the command completion and
> sets -ETIMEDOUT if the device does not answer (usb.c:686-688). Any error
> there takes the err_unreg label (main.c:2002), and carl9170_unregister()
> -> carl9170_led_unregister() calls cancel_delayed_work_sync(&ar->led_work)
> (led.c:161) without any setup check. Cancelling a work that was never
> initialised hits the timer debug check in __timer_delete() and then
> WARN_ON(!work->func) in __flush_work() (workqueue.c:4614). The same
> rollback calls carl9170_cancel_worker() (main.c:2047), which reaches the
> same uninitialised led_work through its own cancel at main.c:435.
> 
> On a 7.3 test kernel, a probe that stops at the LED register writes
> reports these two traces from that rollback. The first one appears only
> with CONFIG_DEBUG_OBJECTS_TIMERS:
> 
>  ODEBUG: assert_init not available (active state 0) object: ...
>  WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, ...
>  Call Trace:
>   <TASK>
>   debug_object_assert_init+0x1c2/0x250
>   __timer_delete+0x6d/0x130
>   try_to_grab_pending+0x48/0x3f0
>   __cancel_work+0x7c/0x1a0
>   cancel_delayed_work_sync+0x19/0xa0
>   carl9170_register+0x4b8/0x6a0 [carl9170]
>   carl9170_usb_firmware_step2+0x133/0x1b0 [carl9170]
>   request_firmware_work_func+0xd7/0x200
>   process_one_work+0x59e/0xd00
>   </TASK>
> 
>  WARNING: kernel/workqueue.c:4409 at __flush_work+0x6be/0x6e0, ...
>  Call Trace:
>   <TASK>
>   ? __pfx___flush_work+0x10/0x10
>   ? __cancel_work+0x119/0x1a0
>   cancel_delayed_work_sync+0x81/0xa0
>   carl9170_register+0x4b8/0x6a0 [carl9170]
>   carl9170_usb_firmware_step2+0x133/0x1b0 [carl9170]
>   request_firmware_work_func+0xd7/0x200
>   process_one_work+0x59e/0xd00
>   </TASK>
> 
> The second warning is not behind any config option; with panic_on_warn
> set that probe becomes a panic.
> 
> Initialise led_work in carl9170_alloc(), next to stat_work and tx_janitor,
> and drop the initialisation from carl9170_led_register(). The work
> function is a static address and ar exists at allocation time, so there
> is nothing else to reorder; the failure path in carl9170_led_register()
> stays correct because led_work is then already initialised.
> 
> Fixes: fe8ee9ad80b2 ("carl9170: mac80211 glue and command interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/ath/carl9170/carl9170.h | 1 +
>  drivers/net/wireless/ath/carl9170/led.c      | 7 +++++--
>  drivers/net/wireless/ath/carl9170/main.c     | 3 +++
>  3 files changed, 9 insertions(+), 2 deletions(-)
> 
> Tested on a v7.3 kernel built with KASAN and lockdep, with carl9170
> built from the unmodified v7.3 sources and bound to an emulated AR9170
> USB device: the probe failed the LED register writes and the rollback
> reported the two traces above in 3/3 runs.  With this patch applied
> the same trigger produced no report in 1/1 run.  The patch applies to
> master b3b75d4f18c4; checkpatch --strict has no ERROR or WARNING apart
> from the Signed-off-by line, which the author adds.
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




