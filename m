Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749294;
	b=DkI+nJbsLccEBgr6wMptimeykZXhHUctRUzQRLeQcx2qTdLBd9UF1g5pOy/EPBsumyR+
	 RurYF97u9PcyV+BDXXXLlpuihQ9eD8vGGOI0wcMzQJ1Ph/OxGOrgr86a+8KT0UTpdepyy
	 HBUnd5VQFQBm0AIRN1LFP8E0na8wAVVaQCkq+ErUpRBcAgEdAe/TlybgvcETZEFW2pbIA
	 4iWuguofIv6R70CGCztsBxBFkFD2Y4Sq/ykxhSnC1WTvh3f+czvlNVJLVoyp0cs+c8Jg6
	 iTpaeMR20JdMjKYqUf3RZvjUu8O02LZH5RG6PaGYYCMBjOxnvmpmjcdrgOWcTuj9Yjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nsptQYzr3oonHzg3NyiCJG6crJds0TtxLAPo2I79PDI=;
	b=AH4+7UPb4PLHayA2e24u2UDhA6CdFfpu/MLKY5YU6JW3jrRwBWv1okS9yuSnRkDzhlJs
	 +OqNNZ+N69JhEcwVYrkHjgn95WzA/frta8R89s7jSa9HQLXrZ1dMCtqY2g0tw4mpMbJh9
	 psNgN9U03ec+dYhJo5xjbprLEgda/hoZnitjwA1Pl9TJbFym05JLDArFggeb5IYxi7JDp
	 VA0HTA2jyhdtvwphjaXtchPnzR9nnqip/UtQKmlE91VntqbQ1Oa3rI5szy7aC9zddMK3J
	 UETu/1ka85dSQ7uLSTQ6NFHb8ENP59glePM1AJ/OXI5lSFnxgNCzY+GZxF3xvIHA5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6S8AO41;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDE5606A33A;
	Tue,  8 Dec 2026 17:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6S8AO41
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5898B1F00936;
	Tue,  8 Dec 2026 17:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749294;
	bh=nsptQYzr3oonHzg3NyiCJG6crJds0TtxLAPo2I79PDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6S8AO416caz1WXHGnsSh7ZVB0FZKhuKUFHL4bPvHCxCA2NPlgPd2aUOHRFZ603FB
	 xaOYrAcLyEo0Kd6taCxIerh/jDrLaWVtUXERXaxWAtqRhrrj26hsC1sVWh8SI/aswU
	 GNz/IgF7HmrnRdI1g/m7OdDzyeaCZjtKXPk2EHvrB44tTKQ7oNxpiJg54b7X4GXszl
	 ejOKolPQ8EhvofIWQt8x3cpJBPRfaelJX6Um3TnAZYv5XdDAnYifb+QiFXPp/YaYAt
	 NdHvQ3862FF8oxfCITdlVDaVxo7kpOnIpvd2UxwqVL5X13hHLFL6U3NoOxDf6kQxn5
	 pAe3hhrJ4cp4g==
From: Sasha Levin <sashal@kernel.org>
To: "Cen Zhang (Microsoft)" <blbllhy@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	AutonomousCodeSecurity@microsoft.com,
	xmei5@asu.edu,
	tgopinath@linux.microsoft.com,
	kys@microsoft.com,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH net v2] xfrm: hold net_device reference under RCU in bundle creation
Date: Tue,  8 Dec 2026 12:01:06 -0500
Message-ID: <2026-12-08-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179663946893.2392571.8765522607725400292@kernel.org>
References: <179663946893.2392571.8765522607725400292@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Please could you apply upstream commit:
>
>   9fa903b24b1f ("xfrm: hold net_device reference under RCU in bundle creation")
>
> to linux-5.10.y through linux-6.12.y?

Queued for 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
