Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105750;
	b=L6WvEKqc02GaBYSQHNkeo2aL0leQh/kQfc4zmVCDnRqXIg9EGgvG2jxrLjuLX/hUT+Bv
	 mpP87lCgXmwCpK280Kz1imrlWP/03NBMwTy+2uq4RdStmTZfes0DaVAqXc36XBqOt2c0P
	 oPdKKK8D+fx3YMbPCSpaNaAUSMkUGETgeTGanAB4z+nCywydvIhQ78YwJAOy3VyMSM3Tr
	 F7U1j2JgOer/UTIKL+CscODFwWY4Tx1BvQcp8ZbbN7bP7+alURJfQDCzhLMObXmntua+s
	 pDOH/BgEy8pzvpogSitYh7dA0gUG0qJrrs3F0QHfbA2aF2zN/xWdizSx4y7wfQK9Mxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105750;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vz7i/RzwDQwvz2S2syMMV4OalL4SBXil974d3zCOTXM=;
	b=ncZEbX1le8R5zoseoH1E3W4C4+Qhoa7n7R1TRIaOryyMTsDXkszP0SZhsdRz/dsOsNID
	 rwLW8paHt2fAgUDXX/NeHaJJUfn1Ws9+IswMbGAMBhuLb2IWw0lBDkiIGN/0Cxyu5BGUg
	 yf78F56Z4Sg/wy7TeJyQ2iu1YVPHtvVD94dgLQyyycqG3D+8EnTwBpFo1R7wkt5YbHsJk
	 2Xvu7glSoMkcSCpPqPpSuyKvmir6asx1nHzdDh1MppY4FQGYty7k1w/ow+zpuE40hpvaG
	 m+Weqx6Gg/FCYcqC1t2061DLLZ4NU7wFlcm21xeT/wH6TDkwd0gVTb/JbdX4YVW/liw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2o1Qrl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76603606A684;
	Sat, 12 Dec 2026 20:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2o1Qrl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A461F00936;
	Sat, 12 Dec 2026 20:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105750;
	bh=Vz7i/RzwDQwvz2S2syMMV4OalL4SBXil974d3zCOTXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D2o1Qrl7fc7SNxWrh1awE3aKLTCZ53P6zhDKI6U/uzPtwOM6oL/CbXtPOYRjwoV+4
	 o96G37LorMN3dWDxBrocyKIrJ7YQn0suarClsMi6uZAG2vJVVZWC8kyqJPJmNIYbiF
	 8llqLu1yTLp02JLKPRncH7m6rubPRqr2YkMD5yJT+bCdk1SHQ7vMOVO5t50+Vs5PnQ
	 BO9p46iI134PJjWNztFWb+Vsfv1K+XGU1VrOwUKZXD8xu8ftOW0+0i4Nk0aOdm4hT/
	 YViu7foQLQqjJevUJgrzGBdj6zjFgG7yU4EYrWiEGzm7M+5DkY4Z+nVwj3FV1b6ndI
	 OIZU17D6sr/Ng==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Hao Tan <guwolf@guwolf.com>
Subject: Re: [PATCH 7.3.y] wifi: rtw89: coex: Disable pre-AGC for out-of-band links
Date: Sat, 12 Dec 2026 15:02:02 -0500
Message-ID: <2026-12-12-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <01C5EC5290DB1ACE+179706173869.667014.605557767850584183@guwolf.com>
References: <01C5EC5290DB1ACE+179706173869.667014.605557767850584183@guwolf.com>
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

> [PATCH 7.3.y] wifi: rtw89: coex: Disable pre-AGC for out-of-band links
>
> commit 685dc94d51ca427c0ae5983491916b1279617047 upstream.

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
