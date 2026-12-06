Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592255;
	b=nlWDcV/ETAwBXCXuvyxGGJIvLcaffSfU37EH5n8u0HQivtMryDigWjmAwt0/w9tRq1nf
	 jCdK6Uoxrnl1R7x9d9FR8gt4JXv0SOltBYENppWdywpdVAsbrjuS8kL4TkaN1klirM7zp
	 7PsTI0LmzfiDUH9kzWEx0xswq1AvsKcC7IfaMY84EDo8Nl+AhKyVNTcFdah3zZnR55Y+r
	 SOaNVNpryZzbTv1gxjKWw84cgWTM7KzGn9y9v4cCnyU/UBzv3WyyhhEIW6WjB3BpkjzOC
	 tbjR06LfaQd3aXU7BKtjUb7W8nzTQVXnbsBbtWoikdRXY4Z7gAlBA5uAEUUN2T+SyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ygkj5IE3gkfMJ37pel2mxW80gduZLkEn1z9a4WSOo+8=;
	b=5cAe+bOF2/9hCkp2eXC39+BkeZQKS3e8jfGWzmdVgsYSSBUyj8Oe4rUfMTpZFouiNEvD
	 BgwSO2pWUg8eY1ww1bxA8KhDalNGFPE/4VJmNFYwv75qUSOtqQAo8euyZzhqmbBYGqfY0
	 /ruFgCO3fax91fTzbSJv7y2ll7anGrtw3Y42WT40cLUn/huaWTGo/ZwgfrRoyaYcpq/y3
	 bjV3c0qyT9o65p2nxct7uh19LShdSb0EcNAjLEj+1cYmPvy1rdcYjHS5JdgCAHUKAMsQP
	 6jfpA1OdPANSHHUa0nN0h9f5fN7wjMKLbWe/0Hc9EfgpnlgNmUAcsLhUcJh1y9FLPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSBeBpKa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B261D606A31F;
	Sun,  6 Dec 2026 21:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSBeBpKa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51DD1F00A18;
	Sun,  6 Dec 2026 21:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592255;
	bh=Ygkj5IE3gkfMJ37pel2mxW80gduZLkEn1z9a4WSOo+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OSBeBpKa2JLl1uPzqHt6+YWS+T9xd4n5U3+XraDoNzOZa3V5ukSHypi6N2M+klLR+
	 01Xl3njAZvJPeR6YekU8vQ8adzFQsmsaQhnSmfj2ycAB4YPlSMMeuuwT8fgbwtL/Ix
	 KiTQR5T4LsKpuBvcfqwyFqjwEpscYvmsJ5iTEAAWJ47N/t/2eTQvVGqN3UHm4TZpDp
	 LMSvoXuQ9lup/R6sRS5m4YWPgmIxLe+Xzvrcbhov0jLTNxoXM4GALiNfhfzq7qv8Yc
	 EGyQDziHjbRegOP5dJgDuEIhaaQ+FRVain4YcXVZY49RUJJXrsRIoPWbAqk4EWG8q7
	 lNg2l+/2v2ICQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 6.1.y 0/9] io_uring fixes for 6.1-stable
Date: Sun,  6 Dec 2026 16:23:55 -0500
Message-ID: <2026-12-06-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205231012.3977993-1-axboe@kernel.dk>
References: <20261205231012.3977993-1-axboe@kernel.dk>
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

> Here are 9 io_uring patches for 6.1-stable.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
