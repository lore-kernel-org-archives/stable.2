Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655487;
	b=iy2buWkKneEvSPSTnliQfF6402W2+MmGSZLmuQciXIxBPAwO31PNG4RzMCKtT8CVhp0V
	 lA+PBdgY0EGFhrNGqvnrckfSKqBG+1/t4cr0DJ+FNIxBd3gCgxHyMh02pmX97YI7Jt2ma
	 9W4KohqZY04AgDU+/h3iZhuOzFFWXvHXpkMhwO+EIPG8py59va47XPS1fmQGJo/ecePiY
	 RXGOl32kCi93zguowRocmyN1LhdqoK/oKwoJih0viHWxNniPlx6Oz0nu5DdcHLNNTRjLa
	 ClbPYsAXjYi+h9d1SyznzrZFFLPEW5+XY/z9jI2ev5+V/4C3YwRM4mdcGzilXFvXjGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=pf4JGsW21TSi1rhCPwl9kqupl9uLl8mRJrvNojCWqMHUSNrI9+ucMfpRQNPNXp49Ux69
	 TJtD5UjNryE/F5Iz6ULYvdh9119IpqQYTMKXDFMelLG2Q7t5hSqi3szruqQNCIqCpPJEl
	 MyZIOSm2UUFoEOSDalFwgy+HYL+bxV7LsDx3l9v2ZjvkrC/tPZFisvoIm1QWwtP/RL6sF
	 xkRwbO5eTrdxPa2MUwVRs2C4Phcgy9u+ytZJY839SqZecHSKghgOeddUoc0qRpmM21ouK
	 MY+/Gb/l+ChS9fBFDLHlS3Oc5tySGsAS/OkWS0cfK7thQONCzpSEdXQ6r4pRhbB6oDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPzQLOgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031A6606A332;
	Sat, 19 Dec 2026 04:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPzQLOgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7EC1F000D9;
	Sat, 19 Dec 2026 04:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655486;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPzQLOgKEufd2G6QATzlcvUzlFaZIkWVw2SdF9KAzqn6wJnL1EMZ41+AyoddI+lgp
	 jjJq54ftIZOo6XKCnu2C44SryvcUvKaCGv7buf6ACH/WXRDaaf+jnMbyP68K4j1/aH
	 wmrGbQophehDHiW7EdtQPV5WwdNvO5bvwDrY7+QnQyJh9eCoSmCTmppkM/whpth3k7
	 ltYRY29oguB+SAxS77eEYo10HUFZaZ8k/XRJWvxGbLF+8Z5hoUbtsPUp/KPTo6HYil
	 k+8J2cJY1vhQKkyH6DDbiClieuo5GvnHi90Kk4O3T0H9o6YcTyZO2Mm4BXQoN1sEZC
	 lBUEqvpF8lYww==
From: netdev-bot+sinfo@kernel.org
To: l1za0.sec@gmail.com
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadim.fedorenko@linux.dev, horms@kernel.org, itzko@amazon.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable resets
Date: Sat, 19 Dec 2026 04:44:45 +0000
Message-ID: <179765548534.382735.11766589879776284597@kernel.org>
In-Reply-To: <20261219044056.3893997-1-l1za0.sec@gmail.com>
References: <20261219044056.3893997-1-l1za0.sec@gmail.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
