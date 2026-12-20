Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750900;
	b=y/09r0sKzDDdAn3IEN2hnnFhJRrgzpRXWsa6cprRdErbXXlKFP5lRT7d1gsmwyeZoje1
	 frz4TOpwr2J0Q61jIosFHgEX1Oxo/1DQrZZ2oqIQHjgjsA49KeSsNn2qas9CDQB7dpEBr
	 mchtwP7qKefsHd4aibozdJHjiTZm9Q2998usomZIldmmC1FGaAoEQ2sIUFuQG+rXtwZ2U
	 /HHcQ+qxxmY4jxBdGfM0UmaIzg5vPwBOQUnrJIMryxf32y1dTKYG18rmoWxJCWj2oRFSh
	 knO52cGQwwIRp6F8mxN14/rquH325+zDKdx9uxfFJCFmR2njomXeqD8MqdwlTh3ho9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VqOW3NruGY0ULDqJy7xoRJCUOkdiwaE0BTxzWRoLeII=;
	b=E95+818nFIlmHc6IJta3sMuzZcxkKdS4w45/X9EWySRQcDixKnluCINsvl4qBbn6Vd5k
	 tU325ELMzB7AwYNb7uEPP1F56JOd9HU76ZrzMbae+lWevyj2nRnT8waHreOP/wgjDtXCz
	 KSDifwSszNqz8HkNh3hZKpdm56McCjAYMU7sZGmQkcMTLP638xFgyumwY+ldw1t/FJodX
	 JWOYElrTkmS89e/vMOgoTeRtAsLU79Qm60YfNqejAJ2ROJERfUCAKebLglPDBLyNxjptN
	 exIwA33jGMJydd+W0fnZ1I11d2bEZ0UUXR/Dmhby8X/Xqm47Jc/xHJ9Ruwej0027K5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FgBfPCWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8E4606A336;
	Sun, 20 Dec 2026 07:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FgBfPCWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496DB1F000DA;
	Sun, 20 Dec 2026 07:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797750899;
	bh=VqOW3NruGY0ULDqJy7xoRJCUOkdiwaE0BTxzWRoLeII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FgBfPCWry20IqWlFhMu3ECvnKSTA6KEq+Cbetx2/yMmLcNztMhpyjx3Gb+g7qXDZv
	 GevajAWVZdvee4K34BUTJcV0gTkxte+4InTbVYZ/1+xIJFvAMNicnMpzhAb6Y0oJnr
	 F20X/+7QFYx0V4TetjfRbZJOziS2J5aVP3mlQfhY=
Date: Sun, 20 Dec 2026 08:05:53 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
	driver-core@lists.linux.dev, linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] driver core: bind an already claimed device even if
 drivers_autoprobe is 0
Message-ID: <2026122037-entwine-varmint-6914@gregkh>
References: <20261219174243.288845-1-vineet789thakran@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219174243.288845-1-vineet789thakran@gmail.com>

On Sat, Dec 19, 2026 at 05:42:43PM +0000, Vineet Thakran wrote:
> usb_driver_claim_interface() can be called on an interface that has not
> been registered yet. cdc_ncm does this for the data interface from the
> probe of the control interface. In that case it only sets dev->driver
> and leaves the bind to the later device_add() of that interface.
> 
> device_add() ends in device_initial_probe(), which does nothing at all
> when drivers_autoprobe of the bus is 0. device_bind_driver() is then
> never called for the claimed interface: it has dev->driver set, but it
> is not on the klist of the driver and has no sysfs links. When the
> device is disconnected, cdc_ncm_unbind() releases the interface with
> usb_driver_release_interface(), klist_remove() is called for a
> knode_driver that was never added, and klist_put() dereferences the
> NULL n_klist.
> 
> A device that already has a driver was chosen explicitly, not matched by
> autoprobing, so it must be bound whatever drivers_autoprobe says. Do not
> test dev->driver in device_initial_probe() for that: it is read without
> the device lock, and a concurrent manual bind through sysfs can set it
> and clear it again on a failed probe before __device_attach() takes the
> lock, which would autoprobe a device on a bus with drivers_autoprobe 0.
> 
> Always call __device_attach() instead, and let it apply drivers_autoprobe
> under the device lock, in the branch that looks for a driver. A device
> that already has a driver is only bound with device_bind_driver(), and a
> device without one still honours drivers_autoprobe.
> 
> Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
> Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     Changes in v2 (sashiko review):
>      - v1 tested dev->driver in device_initial_probe() without the device
>        lock. A manual bind through sysfs can set dev->driver and clear it
>        again on a failed probe before __device_attach() takes the lock, and
>        __device_attach() would then autoprobe the device although the bus has
>        drivers_autoprobe == 0 (it is also an unlocked read of a WRITE_ONCE()
>        field). __device_attach() now gets the drivers_autoprobe value and
>        applies it under the device lock, in the branch that scans the drivers.
>     
>     v1: https://lore.kernel.org/r/20261219171711.234455-1-vineet789thakran@gmail.com
>     
>     Testing, QEMU arm64, KASAN, lockdep, next-20261211 base:
>     
>     A. The race the review describes
>        There is no way to hit it on stock code, the window is a few
>        microseconds. So a TEST-ONLY patch (not part of this series) widens it:

So this isn't a "real" issue?  It's only manually triggered by a fake
device and root permissions?


>        bus_probe_device() sleeps 2 s for one platform device, and a test
>        platform driver has a probe that sleeps 5 s and fails with -ENODEV.
>        The test writes 0 to /sys/bus/platform/drivers_autoprobe, waits for the
>        device, and does "echo ptest > drivers/ptest/bind". The manual probe
>        holds the device lock and has dev->driver set when the delayed
>        device_initial_probe() runs, then fails and clears it. The number of
>        probe calls is counted, 1 is correct.
>        - base (no fix):   1 probe
>        - v1:              2 probes in 3 runs out of 3, the second one is an
>                           autoprobe with drivers_autoprobe == 0
>        - v2:              1 probe in 3 runs out of 3
>     
>     B. The syzbot case, same test as in v1 (raw-gadget CDC MBIM emulation,
>        drivers_autoprobe written while the data interface is claimed but not
>        registered), on v2: 3 runs out of 3 without KASAN/lockdep/WARNING,
>        1-1:1.1 is linked to cdc_mbim and listed by the driver, the
>        disconnect is clean. Control run (autoprobe left at 1) unchanged, and
>        with drivers_autoprobe = 0 before the device is connected nothing is
>        bound and nothing crashes, as before.
>     
>     Not covered: KCSAN (not run, the unlocked read is gone by construction),
>     other buses, real USB hardware.
> 
>  drivers/base/dd.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 06ebe7ee8b8f3..268d947890fe1 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c
> @@ -1099,7 +1099,7 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
>  	put_device(dev);
>  }
>  
> -static int __device_attach(struct device *dev, bool allow_async)
> +static int __device_attach(struct device *dev, bool allow_async, bool autoprobe)
>  {
>  	int ret = 0;
>  	bool async = false;
> @@ -1119,7 +1119,7 @@ static int __device_attach(struct device *dev, bool allow_async)
>  			device_set_driver(dev, NULL);
>  			ret = 0;
>  		}
> -	} else {
> +	} else if (autoprobe) {
>  		struct device_attach_data data = {
>  			.dev = dev,
>  			.check_async = allow_async,
> @@ -1175,23 +1175,23 @@ static int __device_attach(struct device *dev, bool allow_async)
>   */
>  int device_attach(struct device *dev)
>  {
> -	return __device_attach(dev, false);
> +	return __device_attach(dev, false, true);

You can agree that having random boolean values in function parameters
is a horrible thing to do, right?  This forces everyone to always
manually look things up for what the function does.  Having 1 was bad
enough, two just makes the mess ^2

thanks,

greg k-h
