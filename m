Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171674;
	b=hup+J1WvlPe09DvZGNk4caLYWt3KvNcQPgDkiqXOUFDBhMwQmYFnCKX4+bbvMUvgj8CV
	 YBhqM3NBcAri0lGGwFQ8RCqlmOespdpDAg9Qb2DMmp+Bvm0m+HG5/mIbjg18MklpIU2HV
	 Rd8sL3EqZJ9HAE63vDfVocAK4wZNDSoEMwLpxOKe/GY58nP0fr0doZtGEtaU+NiILmmNs
	 TQvBLeX0SFJPu3PfqQ8tXmfz7cgMd2WOfbPwu+kocoxUukxs17TRl1VlYMohIEV+M7McV
	 EQo/NmTgOWLwC0TLQsqc6G5ASU+vDATv6Sv5i5KXzgz32OeFxRELyIr2TGmJ0MUFlzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171674;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0Mb7gY1ZMxfVchQ1pj2811j9OFC9p0hjlJQDZ6jK+eM=;
	b=QNclppmaIpHvK2pbxr28PfxdjE60MUstvUmVUB8ayOkDV3/piKKIfU5mIQMXqQdbZOMD
	 Ed8PnF6KDojDVxv3LgJe7qRESycUXjQs4nfdOvuB7d78Pah3QDDPBP9fscqNHxnLdRoSf
	 Cf3y3XKKDPQ/vBpUh41LaSBrE5mXCSVTzzMrQuWVreKmEL65krlEHWmJ/Cbf8kZ88X49k
	 8gd5TU0auJ4YY01dsTpDxmpeSMFdZA70iwU4FqzKzuLCFBOxOgH4KHZS3K+nGwumSjvgA
	 6sXc9DyskYJrMUCHDA5q6iAQ1amVY3MMCCJnxrF3QicNwqW9k0brnNQz9aiW/r5IFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwHOr+PF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB57C606A32E;
	Sun, 13 Dec 2026 14:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwHOr+PF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7B11F00936;
	Sun, 13 Dec 2026 14:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171674;
	bh=0Mb7gY1ZMxfVchQ1pj2811j9OFC9p0hjlJQDZ6jK+eM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fwHOr+PFtZHgAaX2fDp79ZdB7KJ5tNF662yAcH18Ohtl3kyI9usdZXhj7T5s+PqjW
	 WFh1LtRyahBWZPFMJohMdG4/AuteCUmCFwTmMGz3b9B231SCYfC/HJBJ2FMOK3DqCd
	 1DnD7i/SVOLeRNr0SLG8Oh+mpr88FkWf/af3/qXOBzyId+PfAtSFCkjbgFlSXVMPCq
	 Zm5S+WGjRM2JHJ10YoPyfe8V7eZuSJ6sr1ADdUoYcELaHydhslU2srF6pLrXQJFzg4
	 M7xRtKCYRzAmaSYBiq/A6RQ+uZ59FJzm0ktCGs5qdvS/gZMjmb0KHtlywqZa3pZz6J
	 KtS6r02NGNOlQ==
Date: Sun, 13 Dec 2026 14:21:07 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set
 fastpath
Message-ID: <20261213142107.GA4353@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-6-lee@kernel.org>
 <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
 <20261211084748.GD49569@kernel.org>
 <20261211084934.GE49569@kernel.org>
 <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>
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
In-Reply-To: <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>

On Fri, 11 Dec 2026, Linus Walleij wrote:

> On Fri, Dec 11, 2026 at 9:49 AM Lee Jones <lee@kernel.org> wrote:
> > [...]
> >
> > > > You get the picture.
> > > >
> > > > Something tells me this is easier to read and maintain.
> > > >
> > > > Could you fix it like this?
> > >
> > > Sure thing, brother!  Leave it with me.
> >
> > Now the question is; would whoever is going to apply this like a
> > full-set respin, or just this one?
> 
> Bartosz does the application so it's up to him, but I think
> it's hard to keep track of split patch series so I'd just resend it
> all.

Got it, thanks both.  Wilco.

-- 
Lee Jones
