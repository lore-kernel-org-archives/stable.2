Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851286;
	b=We0cNtTMIM+4EdGvAY16TVIO+eC0B+qHnSiNZM86xFLDPsbI5d11byrK3zzUuf5RZBpk
	 NDMon+ZAsLV3P/2mGhUrXOmHux1md2CDvgSmSKjkzxYm7Jcjqg7Yhf0y9M6oamoG2w+qv
	 GKV8HbGL2Hgp/OSZKdudVS4IeUidQSqJ9RNP+kY8TW0ecHlSKmDAoekgCqput5+Y1eQt8
	 biQNdHEwYQ3wEpp80kONIYDvc/BzbwELKbAmYsmjoamQ5tmhdZYWYzKZGRi7S424Lt+GT
	 BUsCBYmoV1h9eoX2Nr0WshVMDckJSpVfoWYDtukEZQYE/m0kfBtSZo1hCQe/J4NQ9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hnt0bWCW6pVyzWkg/PtX7gM4BL2HPecNHvhDexydmVs=;
	b=w6iZdVTXjoccjw9WL7JQKFdQd/KrOythnqAcjrYbFfQ0kCWj2ZUeFBPC0BBFzcJtJU0Y
	 fkjk6vJnhsAAb2GjV4YQ0iB92K+Zjn+5J05Z0EtoAil+UmM5aOjX06LhSDSujwu43aLL3
	 FnQmFi9nsfeFqM2bCTeIMA45jqn+49s7SumA+qGu63FYeu9VKsSNdBd1oL+D1aDUi9TOi
	 XNmWgxSzYo3gxKDb0PrpkGPYNX7s0mv6aeWesdOlOjEQjhq8NGToTsOyRGg5EuhTZOdTJ
	 +loC4PdSCj5pqBtlu49fonx8u0tBiwSNJbmA5K5ag9oAW9K/fDSKGl/ScHanpvY5WRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aX41aS9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1964606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aX41aS9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3441F0092B;
	Wed,  9 Dec 2026 21:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851285;
	bh=hnt0bWCW6pVyzWkg/PtX7gM4BL2HPecNHvhDexydmVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aX41aS9NCdOfAcZHUf+iTtGMsBYwpMiMkOmqGnLGR675tKrMMVsi1rxWRF9NJVGBk
	 Q/kffJ8y11SAWyy+DhDsof5S6j7k6FOg6tsgYLZBdE4f7RhB7cm/OK4X4huViCij5o
	 81Jtd4jlpBigJ6JCx+Z5DnMzHBiPy/ZpzCWS8h/HWGHyCXCaw/6KRH+mohwjhJ5NNE
	 rt2jO+3xq/kPQ0WG0BtF83WHZXd+Yrv+Mwf4UCOSluKdTJbVEZaZ4dFIQD2Zdwwrgw
	 D+0fAbvvYbp1fHfb7W42i1uGCzd5FU1kgA3kxEZGGdj3bGWPkYRakI5QsHI1dLCP+C
	 OAGr6B5SSOuTw==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>,
	Borislav Petkov <bp@alien8.de>,
	Nick Desaulniers <ndesaulniers@google.com>
Subject: Re: [PATCH 6.6.y] kbuild: move gcc's -Wconstant-logical-operand to W=2
Date: Wed,  9 Dec 2026 16:21:07 -0500
Message-ID: <2026-12-09-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208211451.GC3637963@ax162>
References: <20261208211451.GC3637963@ax162>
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

> I only see 550ccb178de2 in 6.12 (it first appeared in 6.16). I've
> attached a backport of 550ccb178de2 for 6.6 and 6.1 that works for me.

Queued both patches for 6.6 and 6.1, thanks. The 6.6 patch above then goes
in on top of them as is.

-- 
Thanks,
Sasha
