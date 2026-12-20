Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778898;
	b=eifX8I0bhiXWboI5bkbza1o2Ua3aT5rduGmNzBGGz3slIxCHt6wp3TemJ4WGyuA7O2fX
	 fB0QmxDzCGZRA9EKh71+uvTECjBgwRtblDI5XkTNsbPg4ZP6zL98E/pso/G1jngJudT9O
	 pYJgno34IaApzrCoYClHJ5LLvPEcgDZ1gbgv5pfVTs3qNA0QgLg0dIell+tGFcskvY6tJ
	 44LsdrML5ajxlgOPU2KC9qbLD4SSazZ80xjK0F+Rm7DmXSffv2F3kG2/z6uvD5pgVBQmh
	 FwnwcpyONRDkkMfxyK0YoegI2pJou38pKY+fxMbZ5gpWWFEDKX5q4GKMiOZ80xl9lOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778898;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GTn5zelnkzXeqUTRvwNzQLvrq0BCK3+979fkqQ3anBo=;
	b=5LRcalYXR3vcXjpgSr6vU+uBOMRY3wTWGZD7U2AzEvGC+Wc8lwTB+kem4A+lJBHfMp9M
	 Kgm3SMdi97H1S5q8j+XIjDVRhzERgRMjfXTBnKZaH/y8sjpZ5ayNCQbZNzrLwjzy0w0ry
	 N5hrX8OxilYZtugIgqxQdVr+6Po2e3LY/pgtEuN8vu2Q/r3FtKljoWFGKC0XsOMZ2hUao
	 4VA5GWPzcFWbjvTAizjTdQQ37zP/Ei5szrq6JxqAl1PYz0iU1HWk94IzDrwq8ZgJLJ6MQ
	 MdaMj0l2sah/MljfWHzDw/jcWts6pTExqJRq5xLN7JvNAl0hINhGTd/pND7dQRMnynA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=A0uKD8Yy;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A9606A332;
	Sun, 20 Dec 2026 15:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586A9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=A0uKD8Yy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=GTn5zelnkzXeqUTRvwNzQLvrq0BCK3+979fkqQ3anBo=; b=A0
	uKD8YySBqT4p0Fc3ZS33uJU5ef7MMJ3rknf4dEmEWzdBQqRzD4IqJaPRikvQ0ohs5s6lw6/sZG7n8
	WWOdV0O6ttxnTaQjt8fwH+7PgBM+FFLxvxBwnMgBD/FKdxG29j3aUuNUWxCwO1DclbiHbtWlrfyBF
	CafqcVTRrFDQXuE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfIPj-006FeI-9H; Sun, 20 Dec 2026 16:01:31 +0100
Date: Sun, 20 Dec 2026 16:01:31 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Matt Place <matt.d.place@gmail.com>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Oleksij Rempel <o.rempel@pengutronix.de>,
	Florian Fainelli <f.fainelli@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: qca: ar9331: write MDIO_CTRL lower half
 first
Message-ID: <dd05e2d9-609a-452d-a425-9c16f1b5f0c7@lunn.ch>
References: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com>
 <6fed4799-6257-4b40-9db4-e2405f86e3c5@lunn.ch>
 <CADZxGNtAQHrGtZHuY9RNerm-swR1_yKOM06Tj3+0Md4cSY_yMw@mail.gmail.com>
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
In-Reply-To: <CADZxGNtAQHrGtZHuY9RNerm-swR1_yKOM06Tj3+0Md4cSY_yMw@mail.gmail.com>

On Sun, Dec 20, 2026 at 09:20:06AM -0500, Matt Place wrote:
> On Sun, Dec 20, 2026 at 5:40 AM Andrew Lunn <andrew@lunn.ch> wrote:
> > What about these other _BUSY symbols. Does the same problem exist for
> > them using BIT(31)?
> 
> Hi Andrew,
> 
> I do not believe so, I don't have any qca8k hardware to test on
> myself, but looking at the code it appears the qca8k driver writes the
> halves in the other order.
> 
> Looking at qca8k-8xxx.c, qca8k_mii_write32() writes the lower 16 bits
> before the upper 16. So QCA8K_ATU_FUNC_BUSY, QCA8K_VTU_FUNC1_BUSY, etc
> will not experience the issue observed on ar9331.
> 
> In ar9331.c, MDIO_CTRL appears to be the only register with a busy bit
> that the driver writes.

Thanks for checking.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
