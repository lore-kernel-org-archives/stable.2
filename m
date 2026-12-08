Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741012;
	b=btDYXVP2kPsoHx3dMIdKnjTSBaw8GMIKM400cjT5eSU9ZnesiMF6Ajg6gUBGPlB5QGbt
	 EXOajC+f2z5OaAs4IcSs+EJN4ZnRg0ERx54HCiRFFapyCkJ3j4s3FMQR+f3EKTjOhu6R8
	 v6YfGOsdS1zOO0wP/iASv/uJ/VFsFzv1q8Irwg3K0dxNkkimxNlpdJlwptorb1nboz1PO
	 BK0VL6RQUdd5rMorolhxydUtTE8QVh7Wmj0GFcQM2HJDMZO1W2CCyvLSIZL6XtO0jpIzi
	 IntBQBsoR2W38q3Bb+O5MIN1Bq5TBfA3sL9wx9uxBgtxjX8bV3CyferMl4eb5oYgYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741012;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qGRv/nRyh1N8RnImp1dGeNjW8+2SHGIR7+bR4Alv3WU=;
	b=OKdU1IMlh/Ajaq9/c/2h3mQq8B6wxu/pHMEQXz2B9P5pSqSgy0UZtqw+w5LmAsv2y5ly
	 LR/dkI24rp5x+LVoyWExcm9LDm3GvqQIeDjzfhqzEMcKW1SVa8FtZrCage7hMBoQixvaj
	 UiLXGV9BujB0+GNydTzBvNxAZjh6/fwJUxKCFAes88KQeKiy4shCDNIIfPTY74UtJxp73
	 DJbMbV877kR+gQRnLHkWf6P56mHP/+gcJcmIMu2oCWpbzz4lxkiLMIOLnEg4/ssaO2yIN
	 ejESXE5vWXALNeVJ9wiUWkC6gdos3IA2r8EminnsepSDMnqGClGszKfsD0ZHfArfWwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="irpKtVP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EC491606A31D;
	Tue,  8 Dec 2026 14:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irpKtVP/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B75E91F0092B;
	Tue,  8 Dec 2026 14:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741011;
	bh=qGRv/nRyh1N8RnImp1dGeNjW8+2SHGIR7+bR4Alv3WU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=irpKtVP/ukoH5R+4y3l9grKvHda/DYRhigW3YneqT780KHrD+VYgO2X+jR3P6CzuR
	 HLwysN5KoHpAa4BpSmMebxAxbRMzX6baV/NMjXIN5ePnGKyLJbRFMUw2vVXR8Oux4g
	 otVgmesESgiN5REz7IwV4hVOeR8hrOQWKV7z5bEewnx973Ob5bMLXTFySBOLXhbMhv
	 YLotTdXptPtINkBjdr5JBADCxdKTX+lmpU+15lrz4Z9yJhhmxHvbhhCFrN1x7lIwU1
	 3VEgqsK2jKq9l9cgAga4HLtKlQMVjM7G5z8CjS4CqadGh/8A6Exj6/tbRj52QNf35k
	 jICbgvuuf75ww==
Date: Tue, 8 Dec 2026 15:43:27 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>, 
	patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Message-ID: <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <axFcB-FEomsVgqOe@ashevche-desk.local>
 <76b37401fb46d112333b5490740b6dd1@gmail.com>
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
In-Reply-To: <76b37401fb46d112333b5490740b6dd1@gmail.com>

On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
> Hi Andy,
> 
> On Thu, Dec 03, 2026 at 02:09:43PM +0200, Andy Shevchenko wrote:
> > On Wed, Dec 02, 2026 at 10:45:45PM -0800, Dmitry Torokhov wrote:
> ...
> > > Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
> > > gpio_chip.fwnode was added in commit 990f6756bb64, making
> > > gpio_chip.fwnode the direct mechanism for passing a firmware node to
> > > gpiolib. Leaving the platform device's of_node unset also keeps its
> > > uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
> > > conflicts on rebind.
> >
> > I'm not sure how it's possible. If you look at the Git history you can
> > see that 990f6756bb64 was the first one followed by 6dbe6c07f94f.
> 
> I compared author dates instead of commit dates. When you wrote
> 6dbe6c07f94f on Dec 6, Bart had not written 990f6756bb64 yet (Dec 13),
> even though he applied his first on Dec 17, so the timeline still makes
> sense.
> 
> > > Update arizona, tps6586x, tps65910, twl6040, and wm831x GPIO drivers to
> > > pass the firmware node directly via gpio_chip.fwnode while keeping the
> > > platform device as gpio_chip.parent, since MFD core already propagates
> > > any parent ACPI companion to those direct children. Because cros-ec
> > > sits behind an intermediate cros-ec-dev device that does not propagate
> > > an ACPI companion, set gpio_chip.fwnode explicitly in cros-ec and keep
> > > attaching the protocol device's firmware node with a devres-managed
> > > reference cleared on unbind to preserve acpi_gpiochip_add() behavior.
> >
> > As for the series, 5 out of 6 are the culprit of my single commit (sorry
> > for the troubles), would it make sense to combine? Otherwise it's easy
> > to have one in some (custom) kernel and not others.
> 
> I'll leave the decision on combining them to Bart.
>

We can keep them split. Do you want to address Andy's comments in
another revision? I'm fine taking this series as is.

Bart
