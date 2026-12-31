Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706975;
	b=JmtpSFJJZ/KPIxO/faX8gKF7Lm5wlFbW2XF3nVT5Vm6sl/rj/6K30XHGzuF5yQxe6Fem
	 SPDUTyN2QRZw1p8J/xvjX783k5OT1Q775kqqSKhg3JzwXXC6pe9srwNzYl9jjo0qFaGrx
	 rg2QGMyuszmKgO5ebBcXhDFOj0aIa8TEh7S9N6YNTHwmVy0qphy/k26Jzbc0zYz6RfyfT
	 kOn7VJhbE2xhId6d35aOoawJMNXLE5t85fZpFqEp8WAG/STYmqPR1ac8c8KslWZ+Zt9Ls
	 fBOiYm4ht2PXa0dPGKEaKVpeOMusXCmDDKOcm8u4zU7od545wyogH7+sx/5vX9reEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706975;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2LTcDgXmLs0WIB0evkMCnJZH35367goa73AzJD0H/18=;
	b=cSngEPlilOLQ954ZDbo/31ChvRyAPRFASxKe+yTtmuVEoU27fcxIsWJ5L7H8d8XJXxYi
	 1IZ+ojX6M5+KTYUKhnV7B94K/tEGHj9teeX6rtc405ny4XMBru+MHEIrIttBAPZ7RlrRL
	 cvN5F6OBsqOnPlGNbbi0BJ2zCXBN1h9oWh4cOqdZnGQCTa2XTkcNXOz1iLlMrWyZjwFhQ
	 KaRUOEjuvW4J4iikQZy1AV4b2Xhr2F4RosN4Flpg3nZY6gsxheeDTmDiGaiJd2fFVRIDj
	 Jl6A3t7aU+zwB8OlLzANLZ1czbDaARrn5kDF88WPgD9AytWT6HA4u66Hh45VSQzRCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UxJWiclp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00EB606A683;
	Thu, 31 Dec 2026 08:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UxJWiclp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11961F000DA;
	Thu, 31 Dec 2026 08:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798706974;
	bh=2LTcDgXmLs0WIB0evkMCnJZH35367goa73AzJD0H/18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UxJWiclpoG/zG0xBFjXRBbpZB6Kb+Wgc/UIzI8gPgxm5NHP5cvlrJsUBlmm8vh2Pl
	 DYn6huR8Yi+nCjWVMYNtWnbZKlaq+SVTRSl0bWsF31xavsdCG3zcaBXROV0E3r5wYn
	 Gc82xJXtMlAfMlm5tb7Jfg29h+OefRvAL4MCnRDc=
Date: Thu, 31 Dec 2026 09:48:49 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Peter Schneider <pschneider1968@googlemail.com>
Cc: linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	torvalds@linux-foundation.org, stable@vger.kernel.org, lwn@lwn.net,
	jslaby@suse.cz, Salvatore Bonaccorso <carnil@debian.org>
Subject: Re: Linux 6.12.124
Message-ID: <2026123121-clubbed-conjuror-f375@gregkh>
References: <2026123028-amusement-survey-0212@gregkh>
 <2026123052-passably-asleep-5e84@gregkh>
 <9db68607-0c52-45df-8c3c-1a08ca0c342b@googlemail.com>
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
In-Reply-To: <9db68607-0c52-45df-8c3c-1a08ca0c342b@googlemail.com>

On Wed, Dec 30, 2026 at 06:46:42PM +0100, Peter Schneider wrote:
> Am 30.12.2026 um 14:32 schrieb Greg Kroah-Hartman:
> 
> [...]
> > But for those odd users who still rely on the older
> > LTS releases for some reason, here's some releases for these issues that
> > you are now free to upgrade to in order to feel better (you can just
> > ignore the other few hundred unfixed CVEs in those trees for some reason
> > just fine allowing yourself to stick to these old kernel trees, so hey,
> > whatever makes you sleep better...)
> I would hesitate to call Debian Bookworm (kernel 6.1) or Trixie (kernel
> 6.12) users "odd", especially because I am one of them.

They are "odd" in that "why have you not upgraded your system to the
latest version of Debian already?"

Seriously, why not?

Sticking with older versions of software has never been recommended, and
these days, it's even worse than ever before.  The older the base
system, the harder it is for patches to be backported properly, if at
all.

I've always said that, nothing new here.

> I had the impression that the reason why LTS kernels exist is that at least
> all fixes for very serious CVEs (i.e. those with either RCE, or LPE
> triggerable remotely via typical web/mail hosting software stack) are
> backported to those kernels. If not only by the upstream stable kernel team,
> you and Sasha, then at least in cooperation with disto kernel maintainers
> for distros known as "rock solid", like Debian and the RHEL familiy (OEL,
> Rocky, Alma).
> 
> If that is NOT the case, please educate me: are there any such serious open
> CVEs (RCE, LPE) in uptodate stable 6.1, (6.6.), 6.12 which are neither fixed
> in stable nor in distro stable?

Because we do not know, nor do we dictate, use.  Some people use these
older kernel trees in systems where they _DO_ keep them up to date with
the latest bugfixes that affect them (case in point, Android).  Remember
you only use a small % of the overall kernel tree, AND your usage only
means that a small % of the fixes for that % actually relate to you.

So if you do rely on those older kernel trees, you "know what you are
doing" and so all is fine and good.  If you don't, then always use the
latest LTS kernel, OR the latest stable kernel release.  I wrote about
this years ago here:
	http://www.kroah.com/log/blog/2018/08/24/what-stable-kernel-should-i-use/

As for "unfixed CVEs", here's the latest numbers that anyone can get
today from our vulns.git public repo (remember, we are the only CNA that
does all this work in public.)

	$ ./scripts/strak v6.1.197 | tail -n 1
	Total Vulnerable CVEs in 6.1.197 : 863

	$ ./scripts/strak v6.6.167 | tail -n 1
	Total Vulnerable CVEs in 6.6.167 : 653

	$ ./scripts/strak v6.12.124 | tail -n 1
	Total Vulnerable CVEs in 6.12.124 : 487

It's up to you, as you know your use case, to determine if those unfixed
CVEs are relevant for you or not.  If you don't want to do that work,
great, just use the latest stable release in which all CVEs are fixed:
	$ ./scripts/strak v7.3.11
	Total Vulnerable CVEs in 7.3.11 : 0

> Because if that's the case, then there is absolutely no point in having LTS
> kernels at all, and you should declare them EOL immediately, and tell users
> to update to the newest stable kernel available (now 7.3, next week probably
> 7.4.1).

We always tell users to update to the latest stable release, nothing new
here.  Again, see what I wrote back in 2018, which mirrored what I have
been saying ever since we started the LTS kernels, decades ago.

thanks,

greg k-h
