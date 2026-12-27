Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332525;
	b=eG8X7fGcxDXdu2VnficE945sOY+pkJW0nMdVc1xhFEaBSl8x+UZ4rgmarspDc80GUhiS
	 zzjrNCDlNQsOPHgOCkGbCquSb6YtqSvI5/1o3qTQUlZ1AnpX0O6IgsAsl89aCYsvIJYrs
	 gZC8MJYAkx7WGOTiEAPYIspzyXFaBfWiNxia0XbIdEmUhpQ8s5Lm4gKq3pxvN/2/XEIcW
	 OF8wFLC1L7+dXaZiDFtueGnmU/BUELon3QLRKULS2qZ3Fa932SjvQq6gJOx1zRBDo0zeM
	 4ouN6KLDoICxndN5QsXbEbWVOu6uP18lpB5EGxOUivkwU34zxvkX7uWzt5lvdwOJ8TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wrC5cJ0ut/wEh36szPFg367i+nLusDTkgdJ8V4BeOqY=;
	b=uIlcNMoJKCHjvSWxeTSwKQu4GqavZ7m9M5RCVIss5VPiAsGGkPjuWWHflXY1s1Cj9SRH
	 W7CUI1onwiRWG4XU9VZ+lAjIY/n3aXLOZ3FK9Fqm/8chgQ2SaVJ45iom4MEIAOYxumL0s
	 BTmAzphQ7nM0cOa0ktvaUFWFe2zKPYR4rIkByYA+CB6weQVE6O6MEjehQ2AnayCRzztnr
	 SW1CXhi6r68xbdoaJbhaadJ7shhNDQ+7csshfBuUNH0q+GgPVcU28jBBCFs+dyLlJLSfo
	 p2RI9Fu8iOSL6IXtYJfI6AzCQETqW0X2TOsumSJnTurT6D+QRia/ogNG7Eq0E6gj65g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEhxXu2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C300D606A320;
	Sun, 27 Dec 2026 00:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEhxXu2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E631F000DC;
	Sun, 27 Dec 2026 00:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332525;
	bh=wrC5cJ0ut/wEh36szPFg367i+nLusDTkgdJ8V4BeOqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NEhxXu2uKja+B2HGaKWAaG+2vppxyU0O4t6C1OQvGuhjTBOpadpWT4ayWCYsGhxbP
	 4OkJZgFXbuO9ptcsd5eQsdohpCiGK/jJ+rNJ6aLMKeUU7QWaw05W4qFAnkkOjOXHA4
	 elsMNHusYxal++DHJI5chfwEU8UoFjVPRr7Nb4UOWSm4F+F/2RJKFHpDvtNYHUiHng
	 Z+V5YPEQhRu+dM+QnvtU4uIHWKsH9JqU+4RO9dLtzKFBuWP2ILtDJqLKczciso3hMU
	 VfCymbGs5ewjB1TQj2HwNlcpVPz4H0kvKD3AUnBJhNnP4XYts7UHKskrpqsA4fm5/t
	 szPc1gbglAfyA==
From: Sasha Levin <sashal@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: Re: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Sat, 26 Dec 2026 19:48:32 -0500
Message-ID: <2026-12-26-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

On Fri, Dec 25, 2026 at 03:38:09PM +0100, Josef Schlehofer wrote:
> Patch 3 fixes it. It reuses the buffers and tries again later when an
> allocation fails. It needs patches 1 and 2, which come from the same
> series. Patch 4 fixes an out-of-bounds read in patch 1 and is already
> marked for stable.

I queued the upstream commit of patch 4 ("wifi: rtw88: usb: reject
oversized RX packets") for 7.4, 7.3 and 6.18, thanks. Those trees have
had the commit of patch 1 since their base release.

> Run-tested on my router since 25 December with patches 1, 3 and 4. Its
> 6.6 kernel has no WQ_BH, so the RX work stays on the old workqueue there.
> The whole series is build-tested on 6.12.123 for arm and arm64.

The 6.12 series is not taken yet.

Mehmet, thanks for the test and the Tested-by. It ran on your own
backports of the four commits though, not on the series as posted.

What is still missing is a run of the series as posted on a 6.12.y
kernel, or an ack from Ping-Ke Shih or Bitterblue Smith.

-- 
Thanks,
Sasha
