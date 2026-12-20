Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747290;
	b=L/XWn3leDywAv+4aFEhL9Urbnku+jVWskuxPZafAeN+wx02K4cAkErf4lIoK6Bk+lkMz
	 2SlWjkmt8T4vAEIz30OPflGakdBL+ERFdkyE8UHTEASSrqZNvTpvdxqz7nB7iwPs+a8+2
	 PNNNmZPZDjauCZxWXuCIUConf3OnwqvLVqMg/kkUoAwp96azU031AkAA+Ss1qq3+ASCb0
	 xoziUckI0oh3+0rMOFbqLtEb/WqdpdTK/uGCMIsQC2d5xG35b0hctk2ORjTO8vqPlL5Bf
	 L39dSOKuuGSZKdrVaGeUQsR0Lmj5RMtPguNymM7b2KGt2dEb1csRK1yMbIL931j/Dqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=qwW1M/i6Mh+fL9IdN2AnT3tI/JoNw06LSi5NL2CciBt87FU2/kGTgfLYScWLNru/LMDb
	 23nVFIQqLfegs74c2RtGW1xeoD5U/glB1XuBV1bKl5mPPOu3LbfPiHZ0oObIfAgPkCqK0
	 a+r2K+onKoWHnoR332qZywjVkvOxJkg7TANlevx8swJDaJ/NWEUbMtvUuNLaLx7tHLPnP
	 uusdYuf1o5Suth5Q8aMTTf/ZNRO7sTAq6xF0ft7gi9wMDJJgGLJmkmFfJQcJU1zEk1YBL
	 L5Y0R8nMVOjW6WCeD3/UWWQXHcAMSyWWyvEUhVE9cReiJ3e7oEbDSRcj5ZF2llM792Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgLNo3nT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64A1606A31A;
	Sun, 20 Dec 2026 06:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgLNo3nT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54711F000D9;
	Sun, 20 Dec 2026 06:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747290;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UgLNo3nTXQngroq8G5XwmE2qSS4AGK20i0udDnTIBEUyPXKJ854FMiBjd3A4gID2j
	 HL7KDgmv5szb9PEFtjVvDe/UT4GxmoOlljxqBv6mfNVFPF+0ehhjZa9fGWDiVjr9EO
	 es89cOzOC0/SaszAU3VT2qU5a9WwYpetV6bDUUIwKydGNfXH8pxUWcsBOCwaf4gM2z
	 TLtdSuZwOxWk7oGcOJiwjYf0uLGV9fB47tiA97ElYU88gaYmq77B69R/OxJhPpiwzH
	 jAwh+FFaGL8Wsv7hL19sYy5hfACEsp7/WRLf5PElzYnjQLES8LS0scZgIn0SJBS6s+
	 9EYxMGKWWO6Xg==
From: netdev-bot+sinfo@kernel.org
To: Liu Chao <liuc63@xiaopeng.com>
Cc: David Dillow <dave@thedillows.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Lin Qiaojie <linqj@xiaopeng.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: typhoon: validate the receive descriptors before
 using them
Date: Sun, 20 Dec 2026 06:14:49 +0000
Message-ID: <179774728932.382735.11154713627822901180@kernel.org>
In-Reply-To: <20261220060905.1692872-1-liuc63@xiaopeng.com>
References: <20261220060905.1692872-1-liuc63@xiaopeng.com>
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
