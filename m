Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536779;
	b=Q8g+EVvfTSfMKWfirJCa6KwKLQL6Za3VlRkQxljUJHJilonOCQX0hGrF5PlJdD2ajEpz
	 m97kQTWqj3Q7MBFTjqfrpO0QibGl+27vE070xqEGcTUluBHzQd2No8nkNgm1M40iSMWu2
	 CD+wZcPhPmcVfHYdQKgydrxH2nKJqe/8fPy1dGJf5QVwcWkD92HKeVrC0RoddOL7qG2vU
	 EfPG6Y+bkpZ7WK2l5Az5Wc1zPu9O5S+kH/yMr1YU72O0ObOmPPHMAdB/87OYWRyikIoM8
	 sCbBZkt/oXU9rUO1NGUQ58TFlccMs9IF/TUNq+TAUCpiFy1Fz7L5RWnG1W0aP5ipOWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536779;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Mk65e3wDX6fOJa+Ls44YQsZ1TLqLNOmm7U0cHtmBQm0=;
	b=RkXNY92os/SrCwxc6lMv+ts32DSQ+vZmJWvUiXZVcScrxA6ZtK4sqSO0EblPCQGoQfh2
	 B5n6kfHp80IL4OxywWigUUOZK77VxGh5d7wmrPPULcVEaEXa8ei2IETbSEONSlA/NKhFQ
	 tfA5oWSKiuecHMfrxTnR9xkHI7mro3QJEX7F6toLWzurgBhBLRBRZ7Cdajdv2hrVliNJT
	 atko4sYnvclXrXfltZ0w8274xjzz9EZAw1lKad1qbDUNPM7odHGEVJf6mFiBSdtWWLWoz
	 E5ov7bnV/cwkMgnDgpUw4e3Bm1Us2gve7GaITkNTcrcCGIVxeI61/uT+Joyqi+eNsSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hSIKc59Y;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E6D606A31D;
	Thu, 17 Dec 2026 19:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hSIKc59Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Mk65e3wDX6fOJa+Ls44YQsZ1TLqLNOmm7U0cHtmBQm0=; b=hSIKc59Ylt+3eNRqyhlLltMN8d
	oFfSbk8HMp4lXpegevxKSEr6YO+ClpAzVScz9htKJzKSzAfT5GnbamTcMZ3h6/QGUNCjihXdYmjlc
	rSEWEL+1nnIiXK5Q2EDciP8tV8kZNFvM55IpXE5+H47nSrTJuhExidmpX4dk28M61jHs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeHQM-005kVs-Qu; Thu, 17 Dec 2026 20:45:58 +0100
Date: Thu, 17 Dec 2026 20:45:58 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Russell King <linux@armlinux.org.uk>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, git@amd.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 1/3] net: xilinx: axienet: Fix NULL deref on
 remove after MDIO setup failure
Message-ID: <fcbc80cb-7df8-4330-9cad-7bfe5482594d@lunn.ch>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-2-suraj.gupta2@amd.com>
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
In-Reply-To: <20261217122704.3807004-2-suraj.gupta2@amd.com>

On Thu, Dec 17, 2026 at 05:57:02PM +0530, Suraj Gupta wrote:
> axienet_probe() only warns when axienet_mdio_setup() fails and carries on
> binding the device.

Is there a reason for this? Maybe it would be better to make errors
here fatal to probe?

     Andrew
