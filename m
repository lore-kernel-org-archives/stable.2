Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639594;
	b=elnJ7xHcQg/kvNpYNjrUBSU/qqNYvbDPFkgiKA6ldmkyxi7WLeSDGExq91DRoWFviPnI
	 4mmSID1DZfwFIFEpaYCJ7tlhCsSM7Td873aYIAA+BgLeHq2BKU9GDzF6a9lkziSR++woa
	 sLgS79cV/Wvy106OQg+PXVPVxrYkhcwkYGCLdEtBL+mkpp7zqvMW0GkspudOL+C1GKPg0
	 BFhVSRhXSl8w1gFbBsfnvAUPQkgEapzY7Qq0V2KnT5kDhtw8VchdJ/msgntBiLzc5mm+K
	 zN1HSHpKIHbNKe7dsps3h/TCkXXklqcNJBZY5qh/zCYh+T5LLMzsy4vmRSzSx4VlfLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639594;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=y97+zyLxy9KgCjyYWfalNqr4johXH6DkZYwtF9fpp4s=;
	b=c27dDC2uuTQA1HuchcaH3FcSKMI8Co4aZlnWWLeJGOS6v76B4aPOJTRFC5NQFvK6CTzu
	 qOOyA5hqW2AS27nwZDDTWxmkTL92MTykRyiwQkd6nB4/lGiUisQzCFS2fsgdvLqGKva8x
	 prM7QNXF/5vz7SvMqHuDb9LsyFPi0B421Wr4jYuk1ch99B4YwBqdQDudShJ7Yy/JY096h
	 aEROIywjdZGtCsRILNVnsP6n0f7ui0rhToFgnnqJtCJXrJwFEOmTJYn9QO81JvamYpw8K
	 8xacN6EW7Ms6QQgWw0r+B4wDrjtujLR+vI3EZ6k+/e5Fu9xh78c1FnNJW9UrGpl7C0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsUGfSvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083A3606A321;
	Mon,  7 Dec 2026 10:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsUGfSvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A47F1F0093B;
	Mon,  7 Dec 2026 10:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639593;
	bh=y97+zyLxy9KgCjyYWfalNqr4johXH6DkZYwtF9fpp4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DsUGfSvQs24px3Vl8TxXr5Bpnt8VhhF3G0ozCVmSy115w/JshsJRWiOaQtmDWvHxG
	 RFTcg9SJUeKOMUgps4Lz52VgLILlDNTHeLaB/wVAS5bPj61N8rY1KrcctxzsWCsBBm
	 7gSTl9Ay/FQXdx7G1V8WllqhYHnOAOCx1dyhBl/qil7+23VzfSTvRbADRQfJfepIBv
	 HSIOBcpQ5theFGUF0c61lEiQQFyVrWpxECGEQ1k/wWpAOb0GNIN2DaTIIkMxAdQ5Bo
	 8uV8mGZ84CYcS0EYPvtnKuECPTXa3nuI5MAcQJtE3NoRwG/uQZvkRIXdFzIvXK6qvV
	 5STByO47McfzQ==
Date: Mon, 7 Dec 2026 10:33:08 +0000
From: Lee Jones <lee@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>, Jason Cooper <jason@lakedaemon.net>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
Message-ID: <20261207103308.GC12361@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
 <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
 <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
 <CAKxU2N8ysHQPssqPfAsO3DNE9J_7g7KV8rN5nUr373PayMv94w@mail.gmail.com>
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
In-Reply-To: <CAKxU2N8ysHQPssqPfAsO3DNE9J_7g7KV8rN5nUr373PayMv94w@mail.gmail.com>

On Fri, 04 Dec 2026, Rosen Penev wrote:

> On Thu, Dec 3, 2026 at 5:17 PM Andrew Lunn <andrew@lunn.ch> wrote:
> >
> > On Thu, Dec 03, 2026 at 04:05:36PM -0800, Rosen Penev wrote:
> > > On Thu, Dec 3, 2026 at 2:11 PM Andrew Lunn <andrew@lunn.ch> wrote:
> > > >
> > > > On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > > > > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > > > > devm-allocated mvchip structure, but neither sets suppress_bind_attrs
> > > > > nor removes the chained handlers on unbind.  Unbinding the device tears
> > > > > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > > > > remains registered.
> > > > >
> > > > > Register a devm cleanup action after installing the chained handlers to
> > > > > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > > > > mvchip are torn down.
> > > > >
> > > > > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
> > > >
> > > > Does this bother anybody?
> > > The issue is, Sashiko is enabled in most places. If not merged, it
> > > warns on other unrelated patches, preventing merging for small
> > > obviously correct patches.
> >
> > I'm not saying it should not be merged. I'm just saying it should not
> > be submitted to stable. The stable rules say:
> >
> >    It must either fix a real bug that bothers people or just add a device ID
> Counter to this would be that it would get backported anyway as a
> dependency of some fix.

This series sets its sights on squashing potential security bugs.  As
such, it would be ideal if all of our active kernels are patched.  Since
most kernels in the wild run LTS (including my own), I would like for
them to benefit from the effort too.

-- 
Lee Jones
