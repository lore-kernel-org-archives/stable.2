Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746106;
	b=d6fGGUOYE+RSOnnXlgib6dm/ypRz+1PFjFezVh4OPS8mUmsPywbnhPHQleO3UzTx/t4Q
	 XLL/Vqka7cfnBR6F8Jd2HL5eMecGfA6Kmk+lFd2caKu533D4HM22XdRhP+Ux3SwiVgfug
	 XDzb3JFMk/vrJimkyoNHvv2s/W06V06Z0dIicsazce467Q3+WjfAR7hMd4vbU4U0IGcZO
	 be4CfVNYWO4a07KJGR6MoxcxjT4Teu10rrZbxExPrvNKKPdsHflKQHzr9tWCcZAEhg9jU
	 9Oue4BwSM9EQOOI9zoCNtVO8FTODZYHUAcqRDkyxGKECQLOSdbR4mnKkLPrZ5uN8Lpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746106;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EdqfZHS9HrC0+Ubj3gY+BcHQmSKz96cblgc/vHef+0o=;
	b=C9ZRTBT7lPcIquhHqK4dA7qkXyhCCbTJyhVjjfdfAU8upkRimjXcV7tE0zPWut1kQti1
	 tyH2kcffnNMIYG3C9x3+n1J+xsqgHJhFzViKkoyepSV+EL+9VJCKa57jnpmXtJibPtpK5
	 Rezk4EvQERU1gKhiBAgsj78cU47R7Z69SVsKznfG1vSUzuzZuASjIGa0yopZod5394Uzq
	 S0t6BK3dOkGYJSBU6ZmnqlAUNdmCT11n7Zd4FSC41trofsjw7SBxnf21XLxxfPlJ0dJMN
	 k7mfzAA+a/fMni0BaBOo7fG+daCulC2swJeAZFMdueo08lkdRTzLdvXWGcobIwbyx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8Eo1CKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 13CEB606A33B;
	Tue,  8 Dec 2026 16:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8Eo1CKu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C5EED1F0092B;
	Tue,  8 Dec 2026 16:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746105;
	bh=EdqfZHS9HrC0+Ubj3gY+BcHQmSKz96cblgc/vHef+0o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j8Eo1CKuZ6AIvKG118bDS72V8nSQGZknhvP7OMRJsui2q9/H7sWjID/xT2VfMzyg+
	 zjHSXklSikO/qtHdM/asnfC7io+1O+JeXyHoEuHKlqXEgsC4OM5d1t1V3Nq0tWCsvC
	 VtVsiyN6JN8PQ6qQPNUbhNoXUNhVUw2uQWZln53Up2mY9ZcvXdBCRa3G6cQALcIiUZ
	 Qrz1rjFmUIgJUVN6vqcyWuEjCAWHtv7OnHS2CKYVKb2BOC9h74QOkfk52xECvF3piF
	 syzbS7f6EWTA1eYc8OJ3xDv1OBd75f+rVzfJij7vWjBuFnIdPxcU9TBuM4y0wXmB3U
	 vMf3qKOA3mNBw==
Date: Tue, 8 Dec 2026 17:08:21 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>, 
	patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Message-ID: <mtepo67ahddt66uypt6wbqxxsrfysnij72yqot3n4dcc7xpgnl@bklyl2fzo32r>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <axFcB-FEomsVgqOe@ashevche-desk.local>
 <76b37401fb46d112333b5490740b6dd1@gmail.com>
 <axKJp_fpNEW4ij9G@ashevche-desk.local>
 <amlntvtunhlr72l7j54u757p5pwmwa5fr3axgtfoh5xyzhw34s@kk4mxv4rosy6>
 <axgq02IlktwgpCXJ@ashevche-desk.local>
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
In-Reply-To: <axgq02IlktwgpCXJ@ashevche-desk.local>

On Tue, Dec 08, 2026 at 06:05:39PM +0200, Andy Shevchenko wrote:
> On Tue, Dec 08, 2026 at 03:42:22PM +0100, Bartosz Golaszewski wrote:
> > On Fri, Dec 04, 2026 at 11:36:39AM +0200, Andy Shevchenko wrote:
> > > On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
> > > > On Thu, Dec 03, 2026 at 02:09:43PM +0200, Andy Shevchenko wrote:
> > > > > On Wed, Dec 02, 2026 at 10:45:45PM -0800, Dmitry Torokhov wrote:
> 
> ...
> 
> > > > > > Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
> > > > > > gpio_chip.fwnode was added in commit 990f6756bb64, making
> > > > > > gpio_chip.fwnode the direct mechanism for passing a firmware node to
> > > > > > gpiolib. Leaving the platform device's of_node unset also keeps its
> > > > > > uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
> > > > > > conflicts on rebind.
> > > > >
> > > > > I'm not sure how it's possible. If you look at the Git history you can
> > > > > see that 990f6756bb64 was the first one followed by 6dbe6c07f94f.
> > > > 
> > > > I compared author dates instead of commit dates. When you wrote
> > > > 6dbe6c07f94f on Dec 6, Bart had not written 990f6756bb64 yet (Dec 13),
> > > > even though he applied his first on Dec 17, so the timeline still makes
> > > > sense.
> > > 
> > > It's not true. The "gpiolib: allow to specify the firmware node in struct
> > > gpio_chip" comes from v11 (sic!) of the series, which was started some time
> > > before my change. I think the verb 'written' is misused here. The date of
> > > the commit does not give a comprehensive information.
> > > 
> > > Whatever, this is cover letter and I don't think Bart uses `b4 shazam -M`,
> > > otherwise the paragraph in question should be dropped or rephrased.
> > 
> > Why would I use -M with b4 shazam in most cases??
> 
> Where did I say "most cases"? I said that *if* you use `b4 shazam -M` (or -H)
> then the cover letter become a merge commit message where the paragraph in
> question has not to be present.
>

Ok, anyway: I don't do merges with b4.

Bart
