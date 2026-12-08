Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740885;
	b=IHohHdFZtZZs60L+DCSJZUbulhvbbbJ9XSeK+AJfMUqQKA6BCZGtHh4VgyjNs4++o/qp
	 rXG93WlQgJIivVxnrrwSOUfVC6pu7QXmnDkAuZQ5BwOStNWGmCEzCgIhComPr5ZxeZV4s
	 H1BDAMxSwxUHz+98W9tLjX/lcyKs8TAB34fS5ML7+0LqmivCCn07cuKUssrj4wpIaojE5
	 3bFeJ5CY3ZGWzKvfr3utp57/sgdqF+8oEe5LGb3siQxoWFgIQbbCWRt+JLquNSw+sSYLz
	 aj1/rF5xgF6EzmTPivrp+d7q4hUVHhkr0BBKJ+QRnp5PnniTUpy4nD7/MWPglzexKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qf/JexsUa8ByHQpSPQtDHFSZ8ybMWWPtyAaZzlzKZX4=;
	b=kbEZf2agCZ26mtCgnwxcgFWAsd0uIMbUCqZa7gTm344YOA9DIaEvJdHoMsDt4jaAuQib
	 80yDx7GEq7duaw5wtY7K7B4T8bcuzQpT+ORr1A+s6Kz2tQ57Zb8/ib3FjMck2Zib4+0Vs
	 vpY8Uj2+Xo11CdI5FMi5Do39XOeIrcWuSFucNOopb9kc6jtdbMcG6DEjmB7avhRC2nwoG
	 oP9QpH70NiLVkGiAhxAWREIEZuqCt4jX/e/JBEdZ/ZnBKkHzk5kSXMdxNmmW/YdSNwGyc
	 6Rv1xjtRcYiZv217so0XFFrHHgzZLed4hnKOPsNgoyCF8KTaGTAzARE85NqzrkDR7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7xihCp0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CAA26606A31D;
	Tue,  8 Dec 2026 14:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7xihCp0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C3A8F1F00936;
	Tue,  8 Dec 2026 14:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740885;
	bh=qf/JexsUa8ByHQpSPQtDHFSZ8ybMWWPtyAaZzlzKZX4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q7xihCp0bfOrjrOuFRjYZvPkZxv7lf7uIWkWUNxz34LtTep1yA1iTnUsZjTOLTOK7
	 ZVNrs2XlSl5zILyIOQBcg4ORgiZPGE8irOjQnJOiI3QwdbQppd25HeKyiP4JfDwYZh
	 Cl908VIptqyihKzd0l5F2Wop9SDEpXh0Lsuby1xi9C8uiD9ZTmvDe9hbCY121D7JF/
	 C3oaadYPXWBMIDYuCGGrMX8vMuDEb0xFrzzENjPy5EsGfzI13AvexCKINpFFFpJmFZ
	 977I4pT1naRW/tGJKXnjCwAkcvH4GeCHrVFcWofTLbqikGHrGeczO/2hjATFHj6I9F
	 pjhzbOXx5WAyw==
Date: Tue, 8 Dec 2026 15:41:21 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>, 
	patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count
 underflow
Message-ID: <h2yk4nx67fhsonfduuyu4hqctf2k6vjuzfn662s34raezeusuw@tqyh27a6dfew>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
 <CAD++jL=WWLxQ98g-75RuGBSgyeEM50sc1SQVi3YZ=1h9RLHtiQ@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=WWLxQ98g-75RuGBSgyeEM50sc1SQVi3YZ=1h9RLHtiQ@mail.gmail.com>

On Sat, Dec 05, 2026 at 10:11:30PM +0100, Linus Walleij wrote:
> On Thu, Dec 3, 2026 at 7:47 AM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> 
> > cros_ec_gpio_probe() attaches the underlying EC protocol device's
> > firmware node to the child platform device using device_set_node()
> > without taking a reference. On teardown, platform_device_release() drops
> > a firmware node reference and removes any attached software node,
> > underflowing the protocol device's reference count and prematurely
> > tearing down an attached software node.
> >
> > Take a reference with fwnode_handle_get() when attaching the protocol
> > device's firmware node if the platform device does not already have one,
> > and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
> > before devm_gpiochip_add_data() to clear the platform device's node and
> > drop the reference. Because devres runs in LIFO order, the GPIO chip and
> > acpi_gpiochip_remove() on the parent device finish before the node is
> > cleared, and device_del() unbinds the driver before
> > device_platform_notify_remove() and platform_device_release().
> >
> > This preserves ACPI companion attachment for acpi_gpiochip_add(), which
> > inspects the parent device while cros-ec-dev does not propagate it,
> > while gpio_chip.fwnode is also assigned explicitly.
> >
> > Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
> > Cc: stable@vger.kernel.org
> 
> I dunno about that, nonurgent fix I'd say, stable, not so sure.
> Bartosz will decide.
>

In general, I treat memory/reference leaks as bugs worth backporting.
Never had any complaint from Torvalds on that.

Bart
