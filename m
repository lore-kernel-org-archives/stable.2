Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266986;
	b=Os5Ud6CP4UvN2a39n3BVvb3CADgnIo1FVsHoOj8NiyzOARLGg0wYSg0t0gqmmkppEk1H
	 LkYF+boGS+L0/FD/lm3mrm/I+O7cCkCml53bT+oWtlYtip1eXEV38sxmoGmu08z6ZzGp2
	 cVmoPrw8JKwvy4BwQNbEmjeFebhQeNOFwCHNSpsYbnm4sO4BhnqeOTiomKpEL8jg0xM/p
	 xAdKUB5AO1ICaFqtlSmkuXmkgeb/Z5ZGb4hzqZYhACNgnUHUyy3QUiXjEmwQYhkmj9Q1C
	 +So6aSwQ1+tTHT9U3q/7iVXJck9QM72K6oO/ag7gGPzqZGlcoZ0y+r3TBEAm/3czAww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266986;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N9iQjYPJUCbQYMzELIu2dHoatQfaJn+gBhsKqgeck18=;
	b=3aMGa9XnkVuzSDXhYu03l20X+2FAzaTkuvhHNBfC3KMiaP2vNebo6kg3QaBZQ7hfAqxA
	 apbuWM1KfYskuQGO5A17RJ0vLfJ5joUPjDw/dO/stfR9zqyP5pbzw4q0uaPkhU+Mbklbb
	 oM3r+8WJd9vo8F3d25ONV3r4BxOue3wFH/wCEW8YgdjI819IbkU/4dKvXp0MzcwcVBhGE
	 9zU1armT0cL0ifr/PQdCtvm2dM6n/aCq6pGjOlsGpgFFFejd+/L+2mS7nDw87a2TGoiBm
	 RJgBE6aYdhaafsl19V41Cr3iiUoZcHHVu0rSD3hP0A8yQEhn5xKiWi5oTqZi+geeGjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2HCv9RY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3708F606A33E;
	Mon, 14 Dec 2026 16:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2HCv9RY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D894A1F01572;
	Mon, 14 Dec 2026 16:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266985;
	bh=N9iQjYPJUCbQYMzELIu2dHoatQfaJn+gBhsKqgeck18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d2HCv9RY3RS50730mVo4E/3EwHDbDmhQxcKN5JFK0ISokTmzMbEz0i53kulOtUWZY
	 OX1boUI/Tu6/ozy8kxdjbk6lbPjKJq5wTVumNxGYoLRMj9xuIXj2gpQTzuCfP8e3Fa
	 dpIeFpB5eHY7bBvUZI7JmBXglMKB+k1pNnT0Bb2U7+h23JHTu0Vzxw1ennazZAyhrD
	 KFc932pQKgHBURQ2DZTMeveGgtozUZn9dzhpziw/ZjRx7oyZqBYdt4YO+d45ju7m0F
	 aWMJrssPcVpmqLBWntoY3tTzlVLJy/nD0XkQAMV0hAkKWWH4M/pDchL5wdNOBwlVKZ
	 7CKg8g61Kd+hQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xd9F9-0000000Bs0t-3CcX;
	Mon, 14 Dec 2026 17:49:43 +0100
Date: Mon, 14 Dec 2026 17:49:43 +0100
From: Johan Hovold <johan@kernel.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH] USB: serial: mos7840: fix use-after-free in write path
Message-ID: <ayAeJ9yVcn1ohAzq@hovoldconsulting.com>
References: <20261204162226.17678-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261204162226.17678-1-25031212351@stu.xidian.edu.cn>

On Sat, Dec 05, 2026 at 12:22:26AM +0800, YuanZhe Liu wrote:
> The write URB pool is allocated at open() and freed at close(), but the
> TTY line discipline can still invoke the driver write() callback after
> close() has returned.  tty_release() calls the driver close() before it
> cancels the flip-buffer work, so a port that is still processing
> received data can flush pending echo characters to the driver and
> dereference the freed URBs.
> 
> A KASAN slab-use-after-free was observed in mos7840_write() while
> reading the transfer buffer of a freed urb, followed by an "urb
> submitted while active" warning when the same freed urb was resubmitted.
> 
> Give the write URB pool the same lifetime as the port instead: allocate
> it at port probe and free it at port removal, after the URBs have been
> killed.  This matches how usb-serial core manages its own read and write
> URBs and makes the write callback safe against a racing close().

This isn't the right fix either as I/O must not be started after the
port has been shut down.

> The issue was found by exercising the driver with a virtual USB device
> during automated testing.  The change has only been compile tested; no
> physical device was available for runtime testing.

Don't send untested patches for things like this. If you found this
during fuzzing you are able to test it as well.

Johan
