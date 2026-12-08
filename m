Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702940;
	b=ux4xweCym6n/h62hRfMWdOcT+1768J9HvNw+ITJE5JieewsIZJ2BGNDuKuIJmO01OG3+
	 3Z1IwrgK6MYNa9pTBpTpcilu4N2BYvz38+gQbmXaEx3d3BOg0yhnjhLBRGMsCROK2iVA7
	 Mc9bTqgTizsuKwXxbGAGJoiWgq8qSU2Ys8cNSlnH65+UKrZ2h5vu0B01A9dJZ2KfB+YpU
	 D2tClCFNUwS7rJkmyz+dLu7RNdwtC33wAmGdItevgRwvTglh5JVjEEj/0PU/flAXiUTSR
	 TowGEVvBlgjZiNk0PIpxuzvOpukumfUau5w5YqmajCOWnqhbKOK9c8f3Du12uAu9EBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702940;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+C3t8s5aOxWzrMwxGwvw36AlGyPS2RJDLsGfFdUaz1M=;
	b=DDmYWBNja/LzB6ABOrsm/LAF7/PVNLrtZDg6M2SR7Jp0LkOkqPtTrIwdd6YsqRXotPM1
	 I3T4pF/6+edmdcA//A7SIeVJnwsyJ/jBVDTnP0QNVNuLCBqLah84N5stIrFChQj1y/vaI
	 ypRrWzep6bT7CGRQqKJ3elFoeJGYLNtI6/1sK23U2/VBK0Xxs16CfdI4sbdpyf7NxiNae
	 oMvKCuQyHeZkmtfJCZWqIFXMfbO2/EWeDYdByRPPpX9bpvy2sqlIP29bdcFQ9rh6rNBsZ
	 NJVK29IZMmEQcpFp2RxR2HG8eJHzZ8VqYX59+oK1QGRLtFbp6eIzb568urSMsJWob4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQQ5echN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E7B606A31D;
	Tue,  8 Dec 2026 04:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQQ5echN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF78B1F0092B;
	Tue,  8 Dec 2026 04:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702940;
	bh=+C3t8s5aOxWzrMwxGwvw36AlGyPS2RJDLsGfFdUaz1M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JQQ5echNYWrV0IbWkJrb6+lalfJcEFWx5ick+kdJRYaaigVpNNaBpX6gbrGS2kbVR
	 8J3/LUR7jgLv+FKIcbgH5pzYDz17YknCdoJcyPh6haA7BNdY1kOTtAECHyQZzIqYTY
	 AcUwbPfnsEH+HDAcB3NOHArrYhSoaNzAYy+zATf5yiQmGWV5FdDHDM++dP3Ug/yuXz
	 8DaYu1NZn7eSftN3tCnPAPLO+etEQBH19bYjCWiQhq4UGwCZMc6yansxZS/TJlPt6W
	 l3ec8xJqgSYIkWOX4LTAGAKE1V5Xr9ZCJI3O8DycsK00p0pfGBCu/f0OBItMOFtx/e
	 YcizSsZti8EJg==
Message-ID: <c6fbd8b0-c4e8-46e8-bf90-6c493bc083d8@kernel.org>
Date: Mon, 7 Dec 2026 22:08:58 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/14] EDAC/altera: Tear down SDMMC Port B via devm action
 on Port A failure
Content-Language: en-US
To: Lee Jones <lee@kernel.org>, Borislav Petkov <bp@alien8.de>,
 Tony Luck <tony.luck@intel.com>, Thor Thayer
 <tthayer@opensource.altera.com>, linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207191843.1919506-7-lee@kernel.org>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <20261207191843.1919506-7-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 13:17, Lee Jones wrote:
> altr_portb_setup() merges its devres group into the parent
> altr_edac_a10_device_add() group upon success.  If Port A subsequently
> fails setup, devres_release_group() unmaps the shared MMIO region and
> frees Port B's IRQs while Port B remains registered in the EDAC core and
> on a10_ecc_devices with a dangling MMIO pointer and debugfs entry.
> 
> Register altr_portb_release() as a devm action before requesting Port
> B's IRQs so LIFO unwinding frees the IRQs first and then tears down
> Port B cleanly, and clear drvdata->debugfs_dir when debugfs file
> creation fails.
> 
> Fixes: 911049845d70 ("EDAC, altera: Add Arria10 SD-MMC EDAC support")
> Closes: https://sashiko.dev/#/bug/linux-3271f5ea-6513-4efd-914c-ec6181856fe6
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>   drivers/edac/altera_edac.c | 32 ++++++++++++++++++++++++++------
>   1 file changed, 26 insertions(+), 6 deletions(-)
>
Acked-by: Dinh Nguyen <dinguyen@kernel.org>
