Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278970;
	b=va6QQB51CW1AcyeKZGlP63W0yI06KSgqX8y6VmJQB8qPGloS/x0omWmOr+mcp7r742no
	 fVjuw3ptOF0Va3LO9SErLzCovKDX7Ke22l50YXX9md3B4Cl/XyK+yGdHibggXbXRLIeQR
	 5rJeukjaHLPpFuQKF9Nx2x5zWDMRROrhL9YtN+BoTSNciyM87WcsvJXUyQJrZZ0xfelmO
	 Au9nnpO3B4nC4qCrj5IeqB6jsXsFammvPSh1kCeJuyCN7/jJZpUwkBflE9WOO6sVS6AmG
	 IS/2J4hyNjGCa4bQ7i/GkcEbXXOidY0gCUv2SjOk5BrXx1awHxk5+hqgymAKfHUvQ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YkkwyDmcQgj5gXZEL8l2p0b/XG5KAZV1/Q0rty0Dclo=;
	b=mBX2Ik0/DB/LcPQNQ35PD14aIjWUQelfN0cyB4ep8QB+UuByUrwmuMNZ4Dp2Mpobn069
	 +3OkNb/WjekVjwcxUqriDq/LuOlcPmybIKIABZeAxv/wV/yhBy/+aTz9voDlYHgmz1CYQ
	 twAT9ZzZa9zNzOBRM72cU0fH97VsdYrXWikXRagEsru1wNsG+86MFKhJTgIFUZo2PX4Hd
	 FldsXzVSXl0pBlFZ+/d+2V7CRuT8DpbKpnAc25aBGDNcQ8pwr9CUs7VVHdcUBAbErt6/P
	 Ap9C2mr2oW7HYbgDWbtmk1E4PwnsZOCNR5h0jrINLhR4wn1f2BMF/JhXfzH4T6a1OnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZ3Y1+Oo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAEC606A31F;
	Mon, 14 Dec 2026 20:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZ3Y1+Oo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097921F00936;
	Mon, 14 Dec 2026 20:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278969;
	bh=YkkwyDmcQgj5gXZEL8l2p0b/XG5KAZV1/Q0rty0Dclo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZ3Y1+Oojx2COs/3XsHebn5E9rqpxnExioU5wF2XMR91tcslbcEWYFnEGmQWtZcLB
	 /gvPWcQ0nqqBKKZH0EuWsFvG3WZD4nLPiQixdvyygFgqhyNc+dJHaqdppkPf/HNmGz
	 wWG2ZM2ft3TtMvPrAc7GMi/lmCm0uzyCjfmVKTZZUrixGxhSu5Lvmc4wcAQZnN7w4z
	 AOVltJs43am0ilvJ+ns1DfnLL9MECHiijGxpEuPP5BRBK/TCDRutaVSSEFlyV/9JD9
	 +IMKgYmPt4vF9xo9kkYCNATh5tdknQzI27PnggfKHJvt9ybu/5MBTHcfCFwvT2W+CQ
	 adzSkYSPhubPw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	vulab@iscas.ac.cn,
	tiwai@suse.de,
	linux-sound@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] ALSA: ice1712: Fix the card leak at probe error with the auto-cleanup
Date: Mon, 14 Dec 2026 15:09:11 -0500
Message-ID: <2026-12-14-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-ice1712-61-v1-1-a226ef76dbe0@certik.com>
References: <20261214-ice1712-61-v1-1-a226ef76dbe0@certik.com>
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

> snd_ice1712_probe() performs multiple initialization steps after
> snd_card_new(), but directly returns on failures from later steps
> without releasing the ALSA card, causing resource leaks when
> probing fails.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
