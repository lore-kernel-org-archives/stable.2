Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239279;
	b=rPTOdSTQ3Nzc3c7wDhDFQECKJSu0C5C7YXnTslfd5toaVpyErNbiok9TDdTYRI4dU0hw
	 EUDg8wjG7Xk2ybOFw2T3+EX7DY3wEIqidEv3g3yuODdArkJ9HeDrr4S0vGElTNY7wFteJ
	 RDnLuBcSQH7+FGswWttYdigX2KEAi/CrsmLz0iclfwg6l4VAf7i9qQU7mO8g9rmPJKV9E
	 k5sXvQ5CH+I56Dp6Cw+/uPlisTwejN+HxR3iPE6mqUtDEqEDQhSnK8m5CrMH9v5ENVHUd
	 65uukKZ2t+wtW0ev5h3Kh/+VWDlioW2XSboNeoM2TRKzMKReh6W4c0QQW2zV1yBhf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aWO77xuLTMjmshkB8igYrqQOseJihI/asYbhWfVCEco=;
	b=zAUEQw5GDQYdjVQzdt6iV9Mb3aXAHsAgQcsulDAvIeJAO0syTH7Ly7u1uywUOXGUt7lF
	 VndHSJOz/crg3XQSRD+Oip12/ys+3vrGlDRUWE6Qzpx6Ef0W+XnJcppxzrGQ3MdcpvHIs
	 UezQ25Ealg3bxzmyArBf8cgpGUoky+22klsG0I3pRfi9WgMb/YMyeQfsFJgZmfJC/FxgD
	 knP+ao4F+Uy22b2TiZiabpc9aird6BU0c7hTO06AvhBWiNGsYAqGOFoNBLVDjyjKTmqXb
	 cnFAgIvf3a88LTDM7s0ESw3Eud+M/Bf6E9ni0Iffl7k3f7KqWD00yrQKi7MDt5U6c0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1r1Jvbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F323606DDBE;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1r1Jvbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741241F02807;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=aWO77xuLTMjmshkB8igYrqQOseJihI/asYbhWfVCEco=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l1r1JvbtZHeH21kFuldwGF+OWEBE9jf5sj3qmCuUI7MRAFkmYcidwyQtAjsjFWqXS
	 +loujqFHUNKekfktDDfLWwD0mQRY5y0qnehRoK0LQNEXEPLcwM9F8RENPFh1jgbATG
	 ZHMyQoNCfcXVLGywsA7mFlPpd9E1QloZ9pw9u7xocffgszA6sFf2TNQ85LWKaUDkUi
	 yQut0ec2n38d+HRpJz1xWF2g1ykowVB0Ioe+616az25lgxzUKIb+uFv+cgDBTT8mFB
	 YMAWetdiAwtMVf773ew3lYduK3dxrgTlC48WdqlQngBbCFWMqRmP7SlLRTXZcYFnrQ
	 ypKDnIZOK+z7g==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] media: radio-shark2: initialize usbdev before
 registering the LEDs
Message-ID: <20261214-tungsten-barracuda-of-leadership-3a152d@quoll>
References: <20261212144503.3791533-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212144503.3791533-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 22:45:02 +0800, Yuanfu Xie wrote:
> shark_register_leds() is called before shark->usbdev is assigned. It
> registers the blue and red LED class devices and INIT_WORK()s
> shark->led_work; the LED sysfs attributes become writable as soon as
> led_classdev_register() returns for the first LED.
> 
> A brightness write in that window schedules shark_led_work(), which
> passes shark->usbdev to usb_sndintpipe(). The pointer is still NULL, so
> __create_pipe() reads dev->devnum at address 0.
> 
> Assign shark->usbdev before the LEDs are registered. The assignment
> only depends on intf, and none of the error paths use the pointer.
> 
> BUG: KASAN: null-ptr-deref in shark_led_work+0x142/0x1e0 [shark2]
> Read of size 4 at addr 0000000000000000 by task kworker/1:2/31
> Workqueue: events shark_led_work
> Call Trace:
>  shark_led_work+0x142/0x1e0 [shark2]
>  process_one_work+0x59e/0xd00
>  worker_thread+0x2d0/0x6c0
>  kthread+0x1a8/0x1f0
>  ret_from_fork+0x3f/0x70
> 
> Fixes: 4faba767c6243b43ad975406fe027be7394e4591 ("[media] shark2: New driver for the Griffin radioSHARK v2 USB radio receiver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/radio/radio-shark2.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Tested on Linux 7.3 (c03c1a14507d, KASAN + LOCKDEP debug kernel) with
> the unmodified shark2 module: writing the blue LED brightness attribute
> while led_classdev_register() was returning produced the KASAN report
> above 3/3 times; with this patch applied the same trigger produced no
> report 1/1. Builds with W=1 and the default options add no new
> warnings. On master this patch was only applied and checked with
> checkpatch --strict.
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




