Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740946;
	b=3KoEA8tcyyE2+uAD9xPQl7I0nW7aVEJAKkSsOVxRGqjVll/DKmyksbG2YNYln9Dhgguv
	 KiPQSE4r1+SV1lfPxfxs8RP/1+L7uyzPTDpQjZ87sO8u2ppDtNktWQC2MkXVDg7yaFpfw
	 w8QnONibt1ls4gAu4oLsOi/Y4qI/sxZ+hIqMEwl+ZKV7J62OmGNDTKZZya8SNbvzUAia1
	 XTtUzoZmxPHozy+Gaepf3lRLvQfkTY8aQtQFpl0TKP7OzGWsSRA+BzRHcvb6lOE+jGhdf
	 z4COglI3GqbeO+CvI4Xow7Z8py4iuvlAXkIgRAWTuNUN4r99mYWLe1C0pzOqmE9g1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740946;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SjyHZVCZDUGHZe5yb4/UREpNXYi5hRR0yjojXxecdIA=;
	b=VLFPGzU8OOx6MwPgtap35LgR3pDr+lv5XVfSQDBGh1g0GpNcysr44fBvEeySweye5csS
	 AgLQKgnAjwGMBybnsJ9DpWBn/Q2ttUbFhGgN0IY3gALO2k3VrAH7mm+mekeR+rNh9a58A
	 CLjDGEMFscTN0BMcHoiwPu6Y6eg1WcuJ05U+0EA5ba28hf2QuJas2WaQEHxmxBMFb8rS9
	 F0iPmS2J8OSNZpeEKY66hhPO0n7n/6FastZSOQCWK4etLTyMNocS+8msgFkWb5121EqAN
	 llS6IOReZDbjHbfQCegJX3NO8GgIDHIGWUzPZc9qFtaBYjlkU59LR096028Ta8R+E+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKKSkh8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DE792606A31D;
	Tue,  8 Dec 2026 14:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKKSkh8X
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 75C071F0092B;
	Tue,  8 Dec 2026 14:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740946;
	bh=SjyHZVCZDUGHZe5yb4/UREpNXYi5hRR0yjojXxecdIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VKKSkh8XKVj0riIui+kd1u8inqSuyXESz1doefne1E9aj0zccWfOAiIjGVEKPrvWi
	 bd2PaRfgup/iMhvuoeUJmIn7XO66dk51UdRj+6uDPs92cN78Mwz4fdOnh2cHcmWquV
	 VGE7ikupT9KISO82ZNl8XXKUHCligsyiRFUCBjvYEaV/cmhijHlysSWu2vQgJUtFPg
	 FgzQYxJm3iZNtSmAzBuY3RWWAfvACMujuY47XE8WacIDxQbovlHpsAEnlZhwt1ww9x
	 P3buiUhn1vq9MDFjPDI6uhWygoMYmFHUUKHiOnKLBde/URaaO5AaOH33pPL31GD5bA
	 KNJqifyJ5B0yQ==
Date: Tue, 8 Dec 2026 15:42:22 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>, 
	patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Message-ID: <amlntvtunhlr72l7j54u757p5pwmwa5fr3axgtfoh5xyzhw34s@kk4mxv4rosy6>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <axFcB-FEomsVgqOe@ashevche-desk.local>
 <76b37401fb46d112333b5490740b6dd1@gmail.com>
 <axKJp_fpNEW4ij9G@ashevche-desk.local>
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
In-Reply-To: <axKJp_fpNEW4ij9G@ashevche-desk.local>

On Fri, Dec 04, 2026 at 11:36:39AM +0200, Andy Shevchenko wrote:
> On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
> > On Thu, Dec 03, 2026 at 02:09:43PM +0200, Andy Shevchenko wrote:
> > > On Wed, Dec 02, 2026 at 10:45:45PM -0800, Dmitry Torokhov wrote:
> 
> ...
> 
> > > > Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
> > > > gpio_chip.fwnode was added in commit 990f6756bb64, making
> > > > gpio_chip.fwnode the direct mechanism for passing a firmware node to
> > > > gpiolib. Leaving the platform device's of_node unset also keeps its
> > > > uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
> > > > conflicts on rebind.
> > >
> > > I'm not sure how it's possible. If you look at the Git history you can
> > > see that 990f6756bb64 was the first one followed by 6dbe6c07f94f.
> > 
> > I compared author dates instead of commit dates. When you wrote
> > 6dbe6c07f94f on Dec 6, Bart had not written 990f6756bb64 yet (Dec 13),
> > even though he applied his first on Dec 17, so the timeline still makes
> > sense.
> 
> It's not true. The "gpiolib: allow to specify the firmware node in struct
> gpio_chip" comes from v11 (sic!) of the series, which was started some time
> before my change. I think the verb 'written' is misused here. The date of
> the commit does not give a comprehensive information.
> 
> Whatever, this is cover letter and I don't think Bart uses `b4 shazam -M`,
> otherwise the paragraph in question should be dropped or rephrased.
>

Why would I use -M with b4 shazam in most cases??

Bart
