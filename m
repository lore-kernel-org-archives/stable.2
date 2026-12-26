Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322982;
	b=syjtaHqHHzYnhiDRnnZjbg8rcyi6SDZ3aMaPXRofQwfZcRrUBL9SS4yRkezZ0iuYDlVT
	 HQYHL55z/HeoKNwP8o2DjRCiAbgL9S9liRMYUnkn6FF1vMtDlf3J8B5KIIdlJVczaID7a
	 ZEE6aQ7Rpze0fo/p/oVXuYexJBHqOBepztoAE2cHKk1ITh9UgaxFia3fRr7kf1LmB7a1a
	 +a8uOjVphkjbYSDOrK+fZqGqVWq03yaXWAzNCPi6m3KVJGMIqOyTg2g+0uJkTAjBAEGk9
	 zi7HjyuJJ2Tc/etRQq0f57Nzhc++/vX/Mvi6TJsxtloAUDFlO3MS5PykAeHLOx6zP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322982;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+fMRYyqXO8y/FF0zLtozNHoTr3WzebFnC2Pab3aUycg=;
	b=hIQM12+63K1c6Xpxpjm6TVo9P1UuQxF5cW4lcY4+ZfrROXVjFnwpWlXEY9HUNJAYQLgd
	 STESTd7MSlta0HuJANW57SwJnKScmiMU6HJX/p1nTtfjgcLfdoW3+3a9vbAtp/Oi+MLi/
	 pVupXQM7PmlH5sjo//glfC37HlmkQf2te8aVAM+4su3inx0+pQ9UVsZVKBavPkK4Lqq7o
	 8zAhQMhB7SYzRp2Wd9/STZV6Np4VLsdHHpKLC9g5WRkvvgZ3Sf5wdNrh8dS5GUobjwETK
	 fXBC7/XnUdiZ+ckR34h2lkcw8cqOJfMYLEevwIO4iLhfMe9e5TtuxMCVay6In1YrGMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3g2puaV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B73606A31A;
	Sat, 26 Dec 2026 22:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3g2puaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A430C1F000D9;
	Sat, 26 Dec 2026 22:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322982;
	bh=+fMRYyqXO8y/FF0zLtozNHoTr3WzebFnC2Pab3aUycg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=o3g2puaVf1mm3eAHsffmxJ+ELGd3aSrgO5dqtKUi7dI+O/lhsb7lGA3QfkpH0BPAv
	 DPlqaXrdq2tYVWjB7SjQGPNVig/QWE36cuEYMmKcPFbeUbquKaSYiyYS1fv6+jEdKm
	 uK56ZvQBO/x6Z6Q/plMVoqZV+1SA7XWCeYiC/3kSnsB5igIdYhtLB83iHqqMkR/E30
	 YKfkyiszskH4mYg/BNoPO1435SPPbcdqTUx4+MjCTjoi57tlS8PbH4qD91AGD87Dgk
	 v8Vts6w0/DoO9RZRGCZ/j6BM4OMts323UV1IYoxhItUhTUcDhw46J5nVIY5gRij8S3
	 TuEzylyJ+sgKA==
Date: Sat, 26 Dec 2026 14:09:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Cc: iav@iav.lv, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Shenwei Wang <shenwei.wang@nxp.com>, Florian
 Fainelli <f.fainelli@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>,
 Clark Wang <xiaoning.wang@nxp.com>, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
Message-ID: <20261226140940.1933daba@kernel.org>
In-Reply-To: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 22:25:26 +0000 Igor Velkov via B4 Relay wrote:
> rtl8211f_resume() writes the saved interrupt enable back only when the
> PHY may wake the system, to undo the PME-only setting of
> rtl8211f_suspend(). A reset of the PHY during sleep clears the register
> as well. With MAC-managed PM phylib does not program it again:
> mdio_bus_phy_resume() returns before phy_init_hw(), and phy_start()
> does not call config_intr(). stmmac does not call phy_init_hw() on
> resume either. The link interrupt stays off, and phylib, which does not
> poll a PHY with an interrupt, never sees the link come up.

This patch is about to cross the 2 week deadline and get auto-archived.
IIUC the discussion about an alternative which would supersede the need
for the driver fix? If I'm misunderstanding please repost as is, this
posting is dead for all intents and purposes :S
-- 
pw-bot: defer
