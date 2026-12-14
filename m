Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=BReK7PUxtpgv8+QE4ThPuimqWyBGvAmC6uj5MHTLfaM8daszGO4gWoA4eb31VXfsNYVZ
	 qgrhOkUDEnk8sxvuRsiDO5SdnDn9hcqQly8cUXFgG0qUydUOgYaqkkoxORUHagUvVjfS9
	 zZNmZ80Bd3d9DHjUSCOO8nymetx3M8k83vZhqm5R4cAd0zJtcVWhoNh3GH5siYotLO6lw
	 L+J2Q3DynXH9xDZZMGkkk6vnSxlSfU7Prj8wi/frjRsRMuL6JhQLgMDjXOMEkZ9CWKrRQ
	 HTfZujucHCYwqIVwicnV/EwDWxpcNxQC5U1811auxPbktxrf9g0sPrPz/Ebnlq7z8Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1Ib98+lpkGKN5ExslwkTikmzj9MzxeLfyMkxLz7N7fA=;
	b=yKYl7d4x5OL9GCDBbsoUMUKfgrEiE+lAS01mjE0m3RdPElqGp3iVbt4qtDlUAAsZ+E6v
	 r4qcnDabZHhYMxlsiQtE0AVsmUHD4w4urHykevdX4tFxVlE3nWz3hhiEuUzMYYOC002Vc
	 wSnjoAbYLSqKZnH0JrxM15aDSpirLcT8Y/a9V4kJVoL1mLK1pn7iwvFOOJ4PvL3kkMXrz
	 PxoHLMwtrDwM+UaiE+u+vKeWqfk/A7f6F5bP4w6b4fyubtmr4ZBZ66QYHVdfLdh+PHdFe
	 uI5yqQWOqsrdvyaKmvjzFhQNVNGjV8iZRfMvAZ2BNYZ+6DCxM1NBpFRyPted4TIzFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv1H5hth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78906075CE5;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv1H5hth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A5D1F01822;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239287;
	bh=1Ib98+lpkGKN5ExslwkTikmzj9MzxeLfyMkxLz7N7fA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hv1H5hth7n3vUH8AOCMV/pxTuAKWadsFAsE48rWWiKl9ylnUIxywCD1Y468884Wy/
	 ZzeOta67VI3yb2sgF5l8kZrvrWNeCJxL/vMfGrKIjSML1JAhRftw3al6tkbkkQva9t
	 9y5V5DyuSd3Carybo1Cv+mYf8UWglj8PHOALGwDHxJaCRCpeTPHzk2YGQEFDCPSkZz
	 42FSZh0NxRxzV+kYsKDBmqAXwWZCJJDClkp402vI63RKex5ZsBNpdTySJfvI+4zOPQ
	 7Hdx4VPsH9ciKQTw/hUr2Zb/vO1B+BMHwELDcFkN85D/aDEUGnqXKnHMgr5F+nb3s6
	 CmtUTodDY1aZA==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, 
	stable@vger.kernel.org, Nam Tran <trannamatk@gmail.com>, Pavel Machek <pavel@kernel.org>, 
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH] leds: lp5812: fix NULL deref on early brightness write
Message-ID: <20261214-bold-encouraging-bird-ebd9ec@quoll>
References: <10746364-6322-4263-B8A8-CB1DD21CE184@stu.pku.edu.cn>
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
In-Reply-To: <10746364-6322-4263-B8A8-CB1DD21CE184@stu.pku.edu.cn>


On Thu, 10 Dec 2026 04:38:26 +0800, Yuanfu Xie wrote:
> lp5812_register_leds() creates the LED class devices one by one via
> lp5812_init_led(), which calls devm_led_classdev_register() or
> devm_led_classdev_multicolor_register().  From that point on, a write
> to /sys/class/leds/<name>/brightness reaches lp5812_set_brightness()
> or lp5812_set_mc_brightness(), and both dereference led->chip.  The
> assignment led->chip = chip only happens after lp5812_init_led()
> returns, so a write landing in that window dereferences a NULL
> pointer.  leds comes from a zeroed devm allocation and nothing writes
> led->chip before the assignment, so the field is NULL in the window.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified leds-lp5812
> module probing a stub I2C adapter with an OF-described ti,lp5812
> client; a test module holds the probe for 1.5 s right after
> led_classdev_register_ext() returns and a write to the new LED's
> brightness attribute lands in that window:
> 
>  BUG: KASAN: null-ptr-deref in lp5812_set_brightness+0x46/0xd0 [leds_lp5812]
>  Read of size 8 at addr 0000000000000098 by task kworker/u8:2/36
>  Workqueue: leds set_brightness_delayed
>  Call Trace:
>   <TASK>
>   lp5812_set_brightness+0x46/0xd0 [leds_lp5812]
>   set_brightness_delayed_set_brightness+0x4b/0xa0
>   set_brightness_delayed+0x1d7/0x220
>   process_one_work+0x59e/0xd00
>   worker_thread+0x30f/0x5b0
>   kthread+0x1dc/0x220
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000098
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x98 is the offset of the led_config member of struct lp5812_chip in
> the test kernel: the first dereference is the load of chip->led_config
> in lp5812_led_brightness() (leds-lp5812.c:296, inlined into
> lp5812_set_brightness()); the guard(mutex) at :298 never runs.  On a
> kernel without KASAN the same load faults.
> 
> Move led->chip = chip to the top of the per-channel loop, before the
> lp5812_init_led() call.  The assignment depends only on led and chip,
> both ready at the top of the loop, and the failure path (err_init_led
> returns the error; leds and chip are devm resources) is unchanged.
> 
> Fixes: a0309dc699bc ("leds: Add basic support for TI/National Semiconductor LP5812 LED Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/leds/rgb/leds-lp5812.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with an
> unmodified leds-lp5812 module built from the v7.3 source probing a stub
> I2C adapter with an OF-described ti,lp5812 client (the guest has no
> LP5812 hardware), and a test module holding the probe for 1.5 s right
> after led_classdev_register_ext() returns: a write to the new LED's
> brightness attribute inside the window produced the report above in
> 3/3 runs; with this patch applied the same test gave no report in 1/1
> run.  On master b83b037f934ea2bc the patch applies, checkpatch --strict
> is clean and git am applies it.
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




