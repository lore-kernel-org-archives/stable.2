Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413808;
	b=vXQZXXibh6nN4yfXIFw4A8GxpmS4EQa96KiOQrBL5EY563d3tC0w3jBUzTrbqHOlwg0L
	 M8MciurZj2NHDNk7saAFj0LaO+B4L/qL2qZjVX95oVtx2EV5oHIfM+JukUg8Mn50ua505
	 qw+bx0HsB6N+OXuPiAxdiDb9seXfnqisBK7XOfvt54tSMUfIk2eSVmvYmb0cGBMn58Nz8
	 oHSQujATi0q4EeaacfqebHP7YROQF92xzFl9AY71OJ3mzh4kTjkgYCYUAWK4XjZkAQEAa
	 RYm9u+BbYa9kbEC8wVcvQ1IUjzRCeDeoQdwFdSI1Y62y2NlOaqkmYAH5lcKW2LujYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MkQRuX/FP5Ur6Ql33J5oR4Q57U1V6LEDH84KxcXATdw=;
	b=pMcX+K8vD3YOpUyH8y3RERskV3e+d5oCSHXLC+3jMTQdrQU8jdpaD4GJM2mnvHsSHiRB
	 nvP0xT33x84832m3VzLKxywyi9yOKFrzmNqmErfNT4XFCgxskOKmpXhB4tcN3g5tfXhdb
	 EZ+d8dffsZ7ccAWcD35FX6ST+4WB2f+gKqGm25pNk0P2dvEcU3RbNscbw99V2rEfwbBSx
	 sSSrhPHCz1e62H+rLDxaOG07ps+R+lkpi0qWe1ZIV8S7KmRpGhFKXIpUKMzP8HiYun7NB
	 ls2W4G9rwuKP0HET7NbBSFqRKE80y5KPBc+acEdHvVxevP+EYaZlFFb3rxsE0SVq/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmp8g1Bf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F43606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmp8g1Bf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65EAD1F0093B;
	Fri,  4 Dec 2026 19:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413808;
	bh=MkQRuX/FP5Ur6Ql33J5oR4Q57U1V6LEDH84KxcXATdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fmp8g1BfALg4+7zuh3u+s/G6tB1kL6O17n1RuuPbsBWFeXuSIKiDlINOwE/4OAbkm
	 xWdpwaCX5iBjs0BmUvnaFKJwmChtmZkegUQDicY6vsTX7PrQPldD/VwP+LQeBtcdFU
	 ksleW62sxqrwKwYEMer+ZL5Vv85olDFzBz7+rS9sC8M7ssWsbf3jrSXP4T+UvMMAOl
	 IXPeNdlStmR7qpLLsKFkIa9zOXhxLqEf4MRdl9w7Yc+QYj3bZAk9FhiPdJyZbuBeEL
	 hQsrFikbr2deiAlfFiN9W8cq7vz/F+nmORqSpIETJ6D3Fm/5CVV4w6xNOkKsLFujDP
	 eys1e62A3hs6A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Li Zhe <lizhe.67@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.1.y] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Fri,  4 Dec 2026 14:49:48 -0500
Message-ID: <2026-12-04-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
References: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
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

> This is a stable-only fix for a 6.1.y build failure, mainline is not
> affected.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
