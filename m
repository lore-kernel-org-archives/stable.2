Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331197;
	b=ht6MZ2xgrVxP8K3KiSLjJ/7pdL1MkhgFB6PVf5F/1zLV2F6hoqt/zlF/ddPrZMKMniDp
	 lI9yE7sXty/iUAsMsQjCZUaVsK0STS2rM15jNarvOCn8wC81rS4b4FfAU+G+sb1p3O1bh
	 Oko0tOuOxiQSBqVgz/JCK0oOLqMH1WEG/gDEOyqEB+hIhVDUu+70Who9DlcxhwCLnBGtf
	 0b8Py5IN7IJKdaoILm8vCLe5JtVZHnGaoW2BuhkkjHjt8NpNQ43cue0ND+yPW+4euLnEK
	 MfE3A0UCec5KHQ0PLms8Qc8vDgaVZaMjxkOgdQFEngOJRsTY3NFre+X0TbIOCqivmcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331197;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=klqKLZblWbAehUXqmiPJ359VVKgGXjHeFNkWsZ/+b0k=;
	b=DNo/vyj3nkVFP6gZk3rXc+F2N78U18P5YBGHaa7DfdoxwchE5X9mR+shk8UkaJojPk+b
	 ye4OkBfBkmzV2MLCzubHrmEx6sYuxFhhggwMdnB+YrAEZrmXwurS2kd3l9s3RIzlo1ucJ
	 YImQzycTz+uhMkgt9vFKgC9PJjMj0ZXK/ABO8e92pzWU0iShvrSUVKtQnZkfEOUS/+X4M
	 g9Dq3Qo2wo/o4CctwimbprrpxZUEkC2Nb3jzVsvpZoWu95SmG7vAP/aP+dwUqGB48IYsU
	 Ek9ew4AuAig3fx+tuAjervkIawXWTjpkCW+9Q0gTScSgNH+m/4MvGkNRO5BmfiIE8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hmf80CBf;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DB3606A322;
	Thu,  3 Dec 2026 20:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hmf80CBf
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id C1B6E40E023A;
	Thu,  3 Dec 2026 20:53:07 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id U0hIhrSg66bQ; Thu,  3 Dec 2026 20:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796331184; bh=klqKLZblWbAehUXqmiPJ359VVKgGXjHeFNkWsZ/+b0k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hmf80CBfOh3mYUyymPLs7yT5KOOQQpCE44wFkQL19lwWHvMkPgUQTI9hAyXmw+Fqx
	 iM1WnOQpKORYXL3QCzsB8eJoazYcyXgYff00wvZrFlx8RTMGqs8a1RKMMATC+H5Dkk
	 mC043Oo+slnFR1XBynXlktsjzvbeQsaDB+Nt5HIevJGmKp4p4dXFNr6+LCARX9hpd0
	 4Ia9XDndd6jyauimSivQiAOa4Fj21uK396nJflkv94rJBuOc3jZ7I2Iz/3W4JnKhwS
	 kN0vekGHatg6OqqZBeE/SwYt/PFrz2CjR+KTBobKrNZ7oK5Ls9+sdlSQ/Pk6b4LjwZ
	 AidG74N0IITMJvwNJDtIzzQimX3BU5ODC2iXB7o9qkaRauAeNzn/nNm7B4JUJATujR
	 S51TDk5bTjCu1IHjpJ992/b+pX6LnptMTcJw8IFt7fcigG3ucNeh6fDxwqLtpzt6NK
	 eck8yTDIeObuV0fz3+6BRoi+tsPG67F0mrPYNfTHUU1wFFdF6yBnpymRgiiP0Hiq+t
	 ndeHGrpPX7YDmvinZug9yVpSW7ywvn+fEIosw0RynMrwZZb4lG9vmRCm4dhucs4DMB
	 qlydqfXXTwwAftGxzRS4olyn6Ffy+j4NPPEaqVSZFqd8NyYaPK39NRsBbyNyGHJjDZ
	 yL0vJfKHOYnvlKUz18HzMjc8=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 33E4A40E01E1;
	Thu,  3 Dec 2026 20:52:55 +0000 (UTC)
Date: Thu, 3 Dec 2026 12:52:53 -0800
From: Borislav Petkov <bp@alien8.de>
To: Dinh Nguyen <dinguyen@kernel.org>
Cc: Yazen Ghannam <yazen.ghannam@amd.com>, tony.luck@intel.com,
	rounakdas2025@gmail.com, linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] EDAC/altera: Fix Port B error injection in
 altr_edac_a10_device_trig
Message-ID: <20261203205253.GGaxHWpaaMXpxuXsg9@fat_crate.local>
References: <20261116131641.3064859-1-dinguyen@kernel.org>
 <20261125212622.GR2156781@yaz-khff2.amd.com>
 <f626a956-8ca4-4ae3-b27a-f0e8a36213d8@kernel.org>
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
In-Reply-To: <f626a956-8ca4-4ae3-b27a-f0e8a36213d8@kernel.org>

On Thu, Dec 03, 2026 at 02:50:02PM -0600, Dinh Nguyen wrote:
> Hi Boris and Tony,
> 
> Ping on this patch?

And error injection patch with CC:stable that cannot wait?

Srsly?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
