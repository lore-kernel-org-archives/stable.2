Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562760;
	b=t18+XV8V5lRpJsv09Nt1BIU1nMxWScbdIsEfXtVZzkluGG4Izn0MitNyiJ1VK3lsTYZY
	 vXpuWsu23PhJH8+FkeWf3Kv4EXoQrnmxbITmztUsa+UXG1IDacvizmcj9H5JJidVMld5L
	 gDtqkYxdXCaPSsYmZr8LoQaqt7NmF1ioZdeDhP3gBLbBaD6mgjNlGF07tgsg16llAPkic
	 NksYywqQ4w8JqI4Sx+o5BNBXSqhUGUJ0I0pnglRAXPH9g5NFME4CgYKL3yq/XL+gUwZ7h
	 E1XCXm7sJQh/q1OeDmU24WAtXFN5yjrFxaufb6h1KhRJ7HoFL2t6ouInYu4Ibbsv6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562760;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CbliwWEgs6xGVI+MqxQMmYYD5Tt3MAQ1AyNzNBA94qc=;
	b=ef3jDbB+AqR3WgijnsDk9rFQwqSfFq4Pguw/kw9SprZcG5z4OhDbZEVamjJLZqV5P8/+
	 f323X3z3gLT1d51jy0GKVcuZQ6dX7WiAKdbvU2iXT7I4+GW8y5XbL+gaHaQQJb13Hr7zQ
	 cmi4IRhdaLGf9Cm5epdA/TH2JntzQAPyXO1V+GA8QUxTfCtNhBrX73l4V7GmzVllejZEE
	 /vAZbK4efTn8KfVRokj6ToPhtwfwzL1UqSiReAzWJFxobMQCNuvz0JUUD1fypVo6x6NiS
	 MK7t2jNqx+2jZIBMsS1bk2/HtD+iTbwYjqA4B6GTabwKMhpE7WnFX4d4KdyRJpWMwag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=HNbnFy4w;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF4F606A31F;
	Tue, 29 Dec 2026 16:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=HNbnFy4w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=CbliwWEgs6xGVI+MqxQMmYYD5Tt3MAQ1AyNzNBA94qc=; b=HNbnFy4wYEE4GZsEBUgiF+aaLg
	KdWFT5+RjFlAeP7eLA2Xzc7gfCQkT7BAueiMMMC9+j2bAhni4VqczLK5mcMawYm9rLcTX+fKYcvFq
	LEIG4ntIW3D4Znh0Du8MMgxpWt8/23mWsGROaeWKGytDHPbeFr5hJSUOqMcl0zLuVRAk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiaKB-007U7V-AY; Tue, 29 Dec 2026 17:45:23 +0100
Date: Tue, 29 Dec 2026 17:45:23 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>, netdev@vger.kernel.org,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	stable@vger.kernel.org, Jiacheng Zheng <jc.zheng@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>
Subject: Re: [PATCH net] net: phylink: Stop PCS polling synchronously during
 reconfiguration
Message-ID: <ac8f34fd-4bfb-4cbe-a4e0-62684d1ab42e@lunn.ch>
References: <20261217072748.2026120-1-runyu.xiao@seu.edu.cn>
 <20261228165025.7d80ab5e@kernel.org>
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
In-Reply-To: <20261228165025.7d80ab5e@kernel.org>

On Mon, Dec 28, 2026 at 04:50:25PM -0800, Jakub Kicinski wrote:
> On Thu, 17 Dec 2026 16:27:48 +0900 Runyu Xiao wrote:
> > A test module switched virtual MDIO, PHY and PCS devices from polled
> > SGMII to non-polled 2500BASEX in QEMU/KVM. A one-shot 160 ms delay in
> > phylink_fixed_poll() widened the race window. In the 2.4 seconds
> > starting 200 ms after the switch, the new PCS received two
> > pcs_get_state() calls before the fix and none afterwards. No physical
> > hardware was tested. No kernel selftests were run.
> 
> I'm not a PCS / phylink expert but it's far from obvious to me why
> this extra pcs_get_state() call is a bug. Please explain in the commit
> msg.

My brain is a bit fogged with a cold, but i don't see an obvious
reason why an extra poll would cause an issue.

As Jakob said, if there is something hiding in the fog, please
describe it.

       Andrew
