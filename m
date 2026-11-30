Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058783;
	b=GBIW7I7PIEaKUkg28echyW4rz12XJUjXAeJHfmUzLf1VD8EQeZtN7v/V4VNRTzIlB6on
	 0X6M1SyHotjd/aW11MRtY8GzNL9tFNP2KvViq1d3oLCLBw/sGF96VraIpgjZwE0+qwLzQ
	 s3fGNaxdsti5yuXZFAzT9xndd/EHtNEU9ybEf6ZooxJ5dd4m9HjAk0L60FcHXUb1HFr3K
	 adkPGHKgN+U00DrK7GzckLH90AQ4x0GU5m6PvzBT264GZEW3OU+Cr5uiT6kuXspsF/2Ig
	 SS93bVoCIFDOPfuhaPfw/tbNHdB3Y5mesvuvHndj9TbuznaAWqDtojs9HaAtcHFtBSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058783;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LIZiLzghnMX05X7ybNG/eEgWjIa6oec3kNW+5rmb7nk=;
	b=iZL8VwRkJw9Svrpd3fwmoIgwp2LTxkgoJwjszn77RifxKar+e+4Y+iJQDE0oHj8y96GG
	 V3JEbGECDN0wvZJxok1P/kSFjRPbhGY62sPk+1dH3u0yls7JzkCf3p2nnhSFQreyjtWu0
	 xF5T2MwIl7PM4mmRC67D3+Y1KMRVxM/hLJy2qKYdmlBysz6CbgGhUe/FzUbnxQs1NzQ1S
	 Yi/1oKkszfrcetkZ7K324klAXZI1IH0d/kAQ2qyeFbOrASInMOsQ12HQFdpBoXaYeEZ2M
	 rF0ZnKPnBumCKMalfyjt4XnwTv/nPMMEH8RV5j6oDv3gbeWYDomyFc5gHNCzBUPrmNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQKvG8Ef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3536B606A320;
	Mon, 30 Nov 2026 17:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQKvG8Ef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DF41F00896;
	Mon, 30 Nov 2026 17:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058783;
	bh=LIZiLzghnMX05X7ybNG/eEgWjIa6oec3kNW+5rmb7nk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gQKvG8EfOBSpZfNn4AJSkBm5sVr5xbcFUlokOZnkfeR8snN4RdR08phKzVaC9tnQk
	 F4mLOgp81cL6vWdu1NWK2WnMoLaRRLuVbrNZSfKDOiTaCp0AbygYr/kvqeBBPqEh86
	 TZ2RAILGxIzZaejv8GRMBwQ6jJRY57REV0tQcmA+7QGDGW7C8SCnNq4np4mjbgVHCS
	 6atjUIxM98wEFwUE2zIGnkNpuG/xf1oRKBGUjt0zFTOxE97jEhtV/ursZ30PtH5p8C
	 ueuHq0/IFMb0uU6Wk2q0v9Pc8vSTAMNO1ckgPUKm6VOYAAhB8+K3Go5gmYLoPh//NG
	 PK/ugCYASPrfA==
From: Brian Masney <masneyb@kernel.org>
To: Drew Fustini <fustini@kernel.org>, 
 Joel Stanley <jms@oss.tenstorrent.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-riscv@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261127132958.2714501-1-lee@kernel.org>
References: <20261127132958.2714501-1-lee@kernel.org>
Subject: Re: [PATCH v2] clk: tenstorrent: Use prepare/unprepare ops for
 Atlantis PLL
Message-Id: <179605877490.299249.13471450427265030237.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:12:54 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=320; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=Bm9+HITgJ2znaIoHPOrBggWUHFh5C7UxzM7vht7NKg8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ51838cFpQ69znn+Y5cx80Ki7q1tAL+3cgLX6S5Mync
 bZPXD//6ihlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiX+8xMszb31o4k/HLjC/6
 letk3e9uOr36wtIPtaxC55I0ZC8ydMUwMlw+YX1hWeffhZ9Xad6Zln5C9Tj/3Kn9RU8FEs/v3rk
 635cLAA==
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Fri, 27 Nov 2026 13:29:36 +0000, Lee Jones wrote:
> clk: tenstorrent: Use prepare/unprepare ops for Atlantis PLL

Applied, thanks!

[1/1] clk: tenstorrent: Use prepare/unprepare ops for Atlantis PLL
      https://git.kernel.org/clk/linux/c/beab724407a8

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

