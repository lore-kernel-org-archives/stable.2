Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733134;
	b=TzYfA4Kyp1kR4A0PZgiOysxGS/vorUDJBb3CnQTPqZr/uSK0F4UeI6hEwvGzQiNISwUC
	 uqlR91bXbVpLs9f5oVaDeiIRciYopeIXAbv0ukcfu2LuWbkdpKShe1y2IoUbUl44GXCEQ
	 edL6fxz/RlJEFVV4r8EGtyJriREO4gjKSKLofyIR640bOo6iCoYgqVrpsnUHKJkR8u/Cr
	 eYFEWeFrVyT3EUXrM6t8bAY4g1aW5u2lN8ZKsjlDEQECzuPijkYRUiJUOsHRTTtQwRX+4
	 wlABrZSN0iFo1tB/r4U3NmLjR4EuqNlr/dIhNLSPkoQvVrp5lUsl7J8PUuWyVuYYqRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IQZx9JP0r4qvIsErs+ghO6OKi8ExSegNAW1LhD1X0QU=;
	b=4Nl1Mf7/MSjMJY3CRM03Hc/4fOb4lnA5D1exG9OzVAKIt7G8OxSJIZtKVm14rUHaxkEq
	 Ie7qyZKTsIDGK3WOejC02p0TbPCxo1FTUlAmCvmImYz643Umju7P0Hidpj890nlkfQcLi
	 ErHMQdlzk2VgbzNwtdjf24vHyqA6OJChBYU1YD4eRq7dX2bihAkbyWWlWiHekmYYc6WW2
	 LKFnWtDH5jSLxKjOi838bRPP5ujwzyPK6XGh3UiBFT7RqFunh69IZ0IRFKh7HDnEf4pKC
	 K/mScfedk9XXvNK1NCIEpB+5Wb1/MJaqceLj13Kdvp1l/pBiaKG+eloOCRYaf2CSqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGYl4+iS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4359B606A33D;
	Sun, 20 Dec 2026 02:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGYl4+iS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 127C61F000D9;
	Sun, 20 Dec 2026 02:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733134;
	bh=IQZx9JP0r4qvIsErs+ghO6OKi8ExSegNAW1LhD1X0QU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGYl4+iS4UQCh28rHn/as/jpr8eBTozMUE9vhCTBjLlR5oe9fOBgWQPs1p3fEg/ly
	 HkX2nMxvHKkpSlUrCnlTND9NBsuzlmZ12cB+ka0YIdM7ITabUmEHj6coXvtWkSG10a
	 k7V5iecCO8QrwtWPqcyZs4Wh2RCjY2/FuSytXftRbS7MqstuESnbAVpBb7GEvcxs6x
	 x+1knl9AUa2xe2Hk+kQfnOeCujrWfCTAOg2BDgR+a4IJ5h92mZyGo6hq90wLLh+Rri
	 84GpktypYMA5K8QqfW05nRdkq73paJeULeUlKuO3Yfb2CELA6Mcduza2j9Iu8EWolG
	 PXcFGiK+fcc1Q==
From: Sasha Levin <sashal@kernel.org>
To: Linmao Li <lilinmao@kylinos.cn>,
	Hayes Wang <hayeswang@realtek.com>
Cc: Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	nic_swsd@realtek.com,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Vladimir Timofeenko <vladimir@vtimofeenko.com>
Subject: Re: [REGRESSION] r8152: RTL8156B never gets carrier after "r8152: Use BMSR to detect the link state"
Date: Sat, 19 Dec 2026 21:18:20 -0500
Message-ID: <2026-12-19-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <7069e172-9bbb-4043-9474-fabb27681101@vtimofeenko.com>
References: <7069e172-9bbb-4043-9474-fabb27681101@vtimofeenko.com>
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

On Fri, Dec 18, 2026 at 08:58:44PM +0000, Vladimir Timofeenko wrote:
> Reverting only 85b4bc79dde7 on top of 6.18.68 (built as an out-of-tree
> r8152.ko, everything else stock) brings the link back: carrier ~4s after
> link up, 2.5Gbps, DHCP works.

Linmao, Hayes: 85b4bc79dde7 ("r8152: Use BMSR to detect the link state")
is in 7.3 and 6.18 through stable, and on Vladimir's RTL8156B the link
never comes up with it. Could you revert it upstream, or fix it for the
RTL8156B, with Cc: stable?

Stable will take the upstream fix or revert once it lands. I'd rather
not carry a stable-only revert in the meantime.

-- 
Thanks,
Sasha
