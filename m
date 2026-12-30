Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645279;
	b=vgkz466xVN3nNAUxV5GuH8NlU+5ekHYwGiFp8ylUqP2GS29Ely977YlDkqBDOgXvPy11
	 fnvtKjNCU+Or1PgGxyVR5P4IiCP8OXu4FJbR40TW2wxCFnJAqqacFCDhMcOsrruzozWbY
	 adGSuymncscKP08RYumZrCAmnueH8jTon9ER0kMU2J+AbSlWNvCzcoQEd09vwa1OjJhtw
	 YPoAooDLy5Dhne/x4MU567QA0CtOyXbhKC/PGMs8ThsP3GgPnUJg2YQSWa0Q9siUMvrqJ
	 /fP9uy3QmfMsap68HUbSxKOaMdOVppZa6k0MwYeHWa7b0arwm3zv9AiltERqj+CFyNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=23rIsbXvUv8+miLWQFPgDBNIhZTVwA8pCA1u2m2gmJg26kj3qLsPOSSoVHqmTG8XYQSR
	 2u52A4O+UK961IHrlkrEiKZAPwLC6tXY5nd6B+AR7NJ8ELy4y3AQ1TopDIVJxywx5jYxG
	 2J8q4nAh2lZiVCPWpcQrXEtQHVs+1rtdix4k+MCxyoWrr4SmIwkXEmbthNemFgaMFuxee
	 uhobo+T0o++sE1wH0I0pDowvthdF0ymZbYnfkX4XnXDwyvJ42cO4ejpb3axA3HAaEovVe
	 FByIORsLIygDYTuj8/67PmfEpME8bgmwxuAxBz69siaCQMo2u8sPRcbTBz6w5qlBJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb9e9dIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58957606A31F;
	Wed, 30 Dec 2026 15:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb9e9dIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0F01F000DB;
	Wed, 30 Dec 2026 15:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645279;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jb9e9dIM5sONlJ3Bmsfx3zFye/9xmUAjd6kLhqkBO54zbvbgwpz4cHebm7i4PyhkQ
	 hJlClmlvWWsQGyBNppPBEG2mNPdesAVbGwKyuXESsZo1ExmNE2vYfbpxaw6FcbAvOZ
	 YikMkuAdSBAIUdzeQ3G6xvABK2zX/Xk9lzQYJPf37L3XwPSQLWnKYgmarlxHSBtDB+
	 tpyQu6Bw8lv8i3YEPWRw0xVF7zOyLKN2f2XBmioeCInzk39xpjf19EiZWxjRa2gIUf
	 Sr4ZuKdHm5V/s8Kh+UIf2pBS3DSlrhyo9NuFER6sWruKaRGhGSiMGj4s9EioA80Q+U
	 NN8s+3LHrS07Q==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Andreas =?utf-8?q?F=C3=A4rber?= <afaerber@suse.de>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Cristian Ciocaltea <cristian.ciocaltea@gmail.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net] net: ethernet: actions: fix remove drvdata and teardown order
Date: Wed, 30 Dec 2026 15:41:18 +0000
Message-ID: <179864527800.3287.1547228444116096768@kernel.org>
In-Reply-To: <20261230153421.1756984-1-0xbeac@gmail.com>
References: <20261230153421.1756984-1-0xbeac@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
