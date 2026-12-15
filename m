Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330691;
	b=z+NTAKC4XIuU/WuqVB71+gm7/zdNkDN3H2NWTq9Et5pf9UCxJWPe7MvdmqhcxNT2EzA6
	 u9MT33iEnfdFgcUO4CKn1K+/P5tt4RKLKJWoIGhu+6HsZ5plqXziOdiNmtt0vs27XgXaO
	 531wmgS0hjJ4T8OLXrhL13y1xxVmNFAR+7esgGruzsSR0aPMZJCbFpDY3mTk65nth+T2R
	 zaQ+Ow4BhKqujMSDt3uaedZNOoU4x9Cnt0WiAYMW4jjJFvE/912D2tnMX7QGt4e63jHRj
	 jughxlOxnjZ/M4UwHPYybDpo4TQonWZfsE8WkFSy3crx7by8Sh4mhBDfqURHelp7ocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330691;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OixR0SZ3qZNmOyFCdHLCYElzMhtjGMC6QZ5jrU06LBk=;
	b=4SXOKpKLbd2JI9J6D9sC4FeF+XXPLFHRg3u6LYRHQJE8/fwNeB3ceO4EWr0yraotLsU6
	 f/PubBnKBpkb++TIM+v0a5FOiUzbzh1JbkmTlgYN81/PTFONecLdnPUE3akjjZMKbcrsl
	 eg5Zi6xeKl/J/wpkrHMddW6tKT1ZRmADePBj4VlRQsePB1JGmVjzxtRZpmr+VflimgOfG
	 zeo9lBGB0Zc8vfC0WXSzcMKZ12RpLKeAkyrhGuu2OPpoEswcMnojZFIAUMY/05EzO0hs9
	 NZTbPNklMP2PWdwQwikvZg84CqFqvw+PyPyG6pZwa1xxX0zBu71s4BU1NVxZ2Ri/jlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bNLu0cJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1B4606A324;
	Tue, 15 Dec 2026 10:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bNLu0cJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633E81F01564;
	Tue, 15 Dec 2026 10:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797330690;
	bh=OixR0SZ3qZNmOyFCdHLCYElzMhtjGMC6QZ5jrU06LBk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bNLu0cJeiarAaED5KcIPe/gS/PPzu1xfa99E/uqnEag5OuvbTMbdEhcDx18h2zDEG
	 PQfpIkz2v+lTtavuG7M/mdkZEw8mdTHHfzDYI8oYHB0guMLFHi0I2pg5/mEzdLPemF
	 Zz7/Sg21y7+ICC69Di/Kv6rE5UHk5vKiH7vB2Ygc=
Date: Tue, 15 Dec 2026 11:20:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: David ENJOLRAS <david.enjolras@r2s-cyberdefense.fr>
Cc: stable@vger.kernel.org, inux-ide@vger.kernel.org,
	regressions@lists.linux.dev, Niklas Cassel <cassel@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>, Arthur Husband <artmoty@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: Re: [REGRESSION] ahci: forced 32-bit DMA on JMB585 causes silent
 page cache corruption on Intel; please backport 6b28e0e7a073
Message-ID: <2026121511-ambiance-briskness-157d@gregkh>
References: <PATP264MB7258ECB1A600CBA7FF91DB2C995F2@PATP264MB7258.FRAP264.PROD.OUTLOOK.COM>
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
In-Reply-To: <PATP264MB7258ECB1A600CBA7FF91DB2C995F2@PATP264MB7258.FRAP264.PROD.OUTLOOK.COM>

On Tue, Dec 15, 2026 at 09:55:52AM +0000, David ENJOLRAS wrote:
> 
> Hello,
> 
> Please consider backporting upstream commit
> 
>   6b28e0e7a073 ("Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"")
> 
> to the stable trees that carry the original quirk (at least 6.12.y and
> 6.18.y, and 5.10.y if it still gets releases). The revert carries no
> Cc: stable tag. The quirk itself (105c42566a55) reached the stable
> trees through AUTOSEL, for example 5.10.y cef1ba8d04ab in 5.10.258.

It does not apply to those trees, so please provide a working and tested
backport and we will be glad to consider it.

thanks,

greg k-h
