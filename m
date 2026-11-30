Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030614;
	b=Q+mcUxMl8TuYD++b4Z1EDEkUqBYs7L+dc+o20jpz0KCiKfYd+uL4WtJi6CDFCihAro6V
	 2650jMSntbC/8MVowscMClgOCv8iYJ2Tw/dz/qiLevDo8wKHG+FdiHnlFdCH+W8KMqv+z
	 mn/xX9EWRSHR6v+39TiiEHtuJU1nIPEzMuoiq9qKHVD8FZBXr29zn5mi5zSVgtXzDiseK
	 Y9dsnBDcyPrloPzlLXwjNfZSLGRVaxOb1Gs6E7iu9tZGQ1WpP43l5tLPGC0fRh6cSvShh
	 36k+yuSzgjm8DZWSe6qKwKRsviyan3uWIOPS5mXd8Xs38pnu0trLHoRih2WUgE0ufvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=nE1GFsDqLxEtfh/hfAXkKVbQGkc/waEjQnmJivR2gjGntKAXBar/p1LeZBtPOIqasHEv
	 3i9ecT4+9/mVLB4Sd8ucrLGauq+ZjVOSGPOLw0vpm+LkagpWjre0I1nAWC0NBhOB7IZrm
	 m9QczRTS1Y9cCa6xW+H8FF4JwUznJf0FADxCuLb8mWNPV89vKCu8G0RIGMoeKzjjxke7G
	 dunsj1VTAcH8EvRNBWIG7qzrdHL9p+EkxSA6R3SWu8VFFzGkO3/hlARRfuQo+EPZ6xZQe
	 jKrUD5qEOUx5DotVOxry3hoaQkbAgn70Se8Y0xrYOkr9/03GuJWjHhhxoTwLaaefzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEn4vtLn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE5D606A31C;
	Mon, 30 Nov 2026 09:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEn4vtLn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF47F1F00896;
	Mon, 30 Nov 2026 09:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030613;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VEn4vtLnx0P63Q5QPoULB9T9ZT6GsYy/Tg6+WTXnQzABeFC/aCBsdBMWh6KHD69uf
	 DGd8G19XIaxi2xpRYv3smL70ZSDQsprSqd1k7YZviy+xCWa+kr76Z+G/wABGsdSIhO
	 /hr5e4dsixAhCDpeVvPpgZbVPz+LmRvxHQzl+6/OTq03gZTgpEdsdJIMWAYRTydY5S
	 OBVpWMpCgE65dFdAaVfXjUoV2rEI0vCpc4UvJfCgpCThK6pXt46fPEQcPQ5oY1jTQH
	 JcyRc9WaernuSeC9paiqYhC4AC9vlY2KM5S01rwuqrGdDZpCPIKWHkuHDXBF+LVSyx
	 NBNxwPg1kxHmw==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de, stable@vger.kernel.org
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
Date: Mon, 30 Nov 2026 09:23:32 +0000
Message-ID: <179603061245.3305.11118471376964921928@kernel.org>
In-Reply-To: <20261130092003.1946901-2-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
 <20261130092003.1946901-2-mkl@pengutronix.de>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
