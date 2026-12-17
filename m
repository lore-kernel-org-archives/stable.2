Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492259;
	b=BFwUJaMFwZQ8yjQXhGQUAS/2dMRXTLcLbkxU1NFjzdZkUZmVDUDn/RbVorvSioKtGN7S
	 YHg+RymUO2gQUAO+xFjbRzSi4RG2JUx6BICbhOm/FFDQ5nCg9tc21k5lqcKk6luw+6GpM
	 L6nHk2XvZ/rLkZnTNmtdfZPgFtFvaXV5MhV4soX58GGI/OJlgKDMjZVLX/JyPfYoQVi8a
	 qUP0VREyEWwbzVJO7zLGiG860/QgyYCvVDL7N9t4inUWxXu0xNCPLeMqIeDcPc2QFbzkE
	 IAiUPrD01Gv2GgiUlWTWFsV2j0RxOLzrOzXAejAoRh5rZiv+zNnOxX5OnKD5hWlxrTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492259;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=UP0c/Q/MHqOMoD9/Tm+5/DO57+Fzcz1sCJ1+k1fp2tA=;
	b=z/9mkaZ8kAJQGjaqfqKmkRM/6CW1Hc9Al2lP04ijObzaz+b8OctYQBMHCJxI+h8oXXIN
	 GtR07e26ORXenXGVxgpPAa9GZP06mNWQryeheV68w7pu4GRFpPBn/vzmqOANMXuc/PG6u
	 Mn3n5hJCoOPoUYrY0x/3dkG0eF8b6VbleupDj9ka1hzxhg7flgxLTMJw/0dOYRC6hn9LM
	 8vWwUfPXhSlxV2k/dqQRN4rKtMTKQpWySltGJJfYtWa2ICYn7F7NRr1pWZJTx9gswK6jL
	 7OKD55RvxTdAFsj8K7REsZ+wlO1LkL73fW8jVdPGRgCQMTO7PQUyOfBOy36EPVXdRWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=keikbYyk;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524F1606A32C;
	Thu, 17 Dec 2026 07:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=keikbYyk
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 2B2981F939;
	Thu, 17 Dec 2026 08:24:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797492248;
	bh=UP0c/Q/MHqOMoD9/Tm+5/DO57+Fzcz1sCJ1+k1fp2tA=; h=From:To:Subject;
	b=keikbYykHUEqi87Kgzs57RPB5cF6a5Z3TMuE6ZPtKHgH2xPK7UvmXC5z0LLhM3xTw
	 6vmLNKTTR4vZiCCkbRfhTPXx6Sl6vtEiqN4dGZ/rgNbbY6POzBCW50GXmA4bCX6cwq
	 /DJT4U5hotZT3u3nWGzwrj9JBZpxtNYg/WcJfJiti3MpPI6B1b2yJEcctb4uys1cDs
	 62RVOU0IG5b+RDPn07vvqzVtdJjj/kzWUmFU3P/hYbntb+7SGwivPWQfHunoZZ+7xk
	 xOYEoLRYs9pChOBuGr9YFpjtcnOGcyKlVfA48NpXN6IhAz1rAYkZraI+BaOUPOb12d
	 b77JoFbxlHIiQ==
Date: Thu, 17 Dec 2026 08:24:04 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Message-ID: <20261217072404.GA16118@francesco-nb>
References: <20261216145329.350441726@linuxfoundation.org>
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
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:37:39PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

