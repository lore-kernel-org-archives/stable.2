Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491329;
	b=umoz5yp+uSqsp27l9RZv75WQfhtpjTQDTkXl1VBHgfcplXxcg4ZZVrKOHhNwzwEOirwf
	 qh1KLX8hN4wCrBDMMGyRq0EbdmVCpNGJruiBZk4gJ0psySZrsPtF5OUjrxXITJBParGqV
	 M/Msu4DySD8lT8nAHIlTtHAq4R5mWusQkwNhAmBVO9o0XHsj7BTKP/pP6/jd2zJOYMYxa
	 mnbcQlQR4+il8vVWTUkQpFTXLN0WAZO9f2JAyg2q6MLBlDZjGnuuL262FqlczcZMzN8Rc
	 k9ma314prv+KbLEF/ttTP2Rewe41eMsvYENZMJCBSBLmeZO609d6bA4z+Ib2lDKme3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491329;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=s1p0g/lxseDwdXwrPZpmHhSynPxkjLa4cDxmONhcLOw=;
	b=J6B8DRO3z49jwCdtpWLAOhUNTH/SxdfTgGyZt9Mor+TdwdnNJavaYafodAwXbZOVFszU
	 +NyCgS3M3STIEqG5X/zXmdt/vlxxXF9za2EorDUeUiYHZlQ+tpvVIEYK1c5Cq6s48qoRj
	 tD1w9zvcnklHvzSV1F9ZZJAjwoXmCOfpMC3rR8k6UOPSO0cBEIzCXPgke8oZccpHlS/GH
	 RlUDQBPN+4wkEY7/RR4kuQclSmRGKHYhul3m8Ab65scUq5zkYm5/h/LBFegPlNwiqsNQb
	 vt2Rl/3GE/2y2Wx4s1W040RGXK79GjetNuVO2MCV5teIbf5CZRE2GkoCbqusch4q/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=tOuapOfd;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BC5606A31D;
	Thu, 17 Dec 2026 07:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=tOuapOfd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=s1p0g/lxseDwdXwrPZpmHhSynPxkjLa4cDxmONhcLOw=; b=tOuapOfdC5f5sjJRtCDb5vfndJ
	41DjisXPGEryCnISwty7RgHojHwZUFFwmP08kWXey+zl60ekuVorkW1aQWchULqiMqbIvtH8tLhf+
	zVHhpddwr7nZ21PbaMPAM0w5xWFMmdFelHAHH0jHg/qk+x30lyOOofTLxKZa7PlIij8A=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xe5bS-005ciS-50; Thu, 17 Dec 2026 08:08:38 +0100
Date: Thu, 17 Dec 2026 08:08:38 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Martin Schiller <ms@dev.tdt.de>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	John Crispin <john@phrozen.org>, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net 0/2] net: dsa: two fixes for the fastest ageing time
Message-ID: <7e0726c0-2c5c-496e-b399-68905ebeab57@lunn.ch>
References: <20261217-dsa-ageing-v1-0-d6f460b1b42f@dev.tdt.de>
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
In-Reply-To: <20261217-dsa-ageing-v1-0-d6f460b1b42f@dev.tdt.de>

On Thu, Dec 17, 2026 at 08:02:48AM +0100, Martin Schiller wrote:
> DSA programs the shortest ageing time of all ports of a switch, as
> computed by dsa_switch_fastest_ageing_time(), because the ageing time of
> most switches is one for all their bridges. Two things go wrong there:

Please search the archive. There have been patches posted which i
think are fixing these issues.

      Andrew
