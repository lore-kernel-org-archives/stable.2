Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592253;
	b=ddpnfhi7q/EkCC53pMAn2nfAJ5NcFucWpUJhJQZ8nilSZVbwj4byyzdTfMHFVBrxAvdO
	 vNbDDKmc8KNgbpiTtPsh5+tdI2/CUm8XeLORUPH5ERM0R8BOtsCRBOpCgTPH4+rRJ7LWz
	 8O+uZc3dBiX9i5gHsC5eYYEXebUhP3V45C5C96B6rQbpZsVO7RZrU1Trj0Tq8NLo0B3Q/
	 wx6opFkO/UVvXGu1EknYXeMx5laZasqEuMZB/7ivWVDF1ces7z5V0SQ/Lqa5Y2qcEi8uM
	 SA1TodG03KiUReoPPm7lm0RMZ2Ez8kY2iKBwftZUyg1pHibSdezBu2rOWsK/c+mA77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B0FQjSXBbGdUuozKtDIcYoMM0pEIISGrMgwLZ6ZB4bc=;
	b=EKiv9satRy8hzyZkqlnfnBQMwkMuzo5pVsz0Nq5Zcdqx4t6DbxzdpGzeeD1SzcAXC4w5
	 95DGCYdkk8FuHevK+XVec7vSVUdtH3bmNY2Yb7AjZ5iK4IlmeTmXiLvgCJZs1yvtHhVcW
	 yCWxRnJ7nu//YE+RORsMlDPn7SHaSJbTfeaPeGYs7lKlNHjh2fKN9Ivmck3RZnDUXPJIC
	 VKOxWDJqi8mNFF9tK/sYvwmloBsi9iqMETViSwElME/TEyYVBMOlUdfkYJFikB5YyzkyF
	 s38zybpO7qa9vLOFBHX3IQlbQXTx7MbQDs/xLro/7R4nYDavvJ6l9b0PIaBHsH8VcAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5ybq5yI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5059606A339;
	Sun,  6 Dec 2026 21:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5ybq5yI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFD171F00A13;
	Sun,  6 Dec 2026 21:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592253;
	bh=B0FQjSXBbGdUuozKtDIcYoMM0pEIISGrMgwLZ6ZB4bc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i5ybq5yIy9ynFm4yA3lW/udYMc/IL9dZLFwIRx5k1yJN5JWY5Gv+orTbJ5RwIbMMy
	 8js1qVVLSjVcXWKEXKa7qVDHTmdjpnCvNEnhrEC+1GpC2PVcAOAXTadcuFMnmGRIad
	 38/Gm/PzHe1jh8ajM2Zw7DBU2AzHubp28F2BdNR78VjlRK8xK1GJ6jC8yZVFa9EhZt
	 PcrtCbgS4ZSksY+WO3Bu9hfdwkhQgoovGvFTtFizt3Y9rIOyX5LNpOFTQOUaXmo1oX
	 J0FZuwe+irl7l2CCsIChgxkUY+vilDDlvo/tyVkoyN1LtX/7VeQEtvMJKOURU3N3kA
	 sGMhnmVeL3ijw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 6.12.y 00/15] io_uring fixes for 6.12-stable
Date: Sun,  6 Dec 2026 16:23:53 -0500
Message-ID: <2026-12-06-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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

> Here are 15 io_uring patches for 6.12-stable.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
