Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150503;
	b=lNJ9l8lFcQOdhU8JEJw/yokqfJonSY3ldOb4SvFkv08uzSPI1Js8CBgnNObdtYcz4TM0
	 C9EcPLBejiL3VhpvkK2+JplaQsknEZxOL2qWeDApi183Ml4NTXExu7pfT2WIoULom4pbl
	 sfJ7xjjfinKwEoWrVgBCyW5E16+oD181sAsv+jP78vlisZQsA59YpC4PHc+KsZwvFJu1w
	 wyyIgDdWXJCrSh5jy4HW7dGlEptslYzCLCWgg9askKNaoFehfOrRcPK6g1jyOe0A74SZQ
	 sRMopwaWC4auAzshRujIHu3Xnaz0uLNimhbaGFBOklU2P5JWOfRyeRMh/uPYgJv5ydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=PtlM/W2v/DLbtOzAA14h0nhd2oKDi/3WTfmr2MJOI1tgbuJMmNML+ZyQsZvVxYOpvixM
	 5QQk60qVVQ8Ft8iOZSeJgEQ4GsQtNISt8U6SSzOa505CjqphgNbQ6G6gsczAKGlmOF6WK
	 Mm9LwTz4DsIxHr5HvqWASY792AsLZGCEl0PHj8HjTl3iyLN+ehB7jJPeKqd3sDAsZvZ+A
	 bROKMYOMYeWPZPYe8MolEZaYJpGtX3BBZ0sZIt5L+gJgvz3DiGaQtHM4JLSIZU5N53BSt
	 BWFLdjMBUmrnQGfVDOhicsDjNRTCoDnURtFWib4dboxf9obEsjvkGw1sDtd4htofUgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQTYI8Xf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C90606A31D;
	Sun, 13 Dec 2026 08:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQTYI8Xf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371F91F01562;
	Sun, 13 Dec 2026 08:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150503;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UQTYI8XfO2fRd7Ofu8LR0fNNmJeB6GXf+sWlbxvicDb5mwWX5l4VJn9ImodOG2qcy
	 6EauW9lW9VGOPCKx741GJJ+DsNtMlG2vz1ohVnXOC/qld9ZYA8sm2KCAy1GOl+tTsd
	 vRe29WTPjrjtMOipx2EfRKjGKCvkiU1YDxwEE0xE0ia4GCReNxNcR9duzZUoZ7zaZf
	 UrYlBWV8Emwz6cfEY0NiM40IfFSdmPcdoPgK9u9YeLA0ylL2trNG/RoETInGH+1wlO
	 qMFrI1AL9OZKQukiNuqmqvn+Xt7snwA8fzYZxyEpFRJyYGTNm3SCkOmDayYrGBl3t2
	 Z2y7YqETkhaHw==
From: netdev-bot+sinfo@kernel.org
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Niklas =?utf-8?q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
 Sergey Shtylyov <s.shtylyov@omp.ru>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net v2] net: ravb: request the IRQ after driver state is ready
Date: Sun, 13 Dec 2026 08:28:21 +0000
Message-ID: <179715050169.3294.14621469609609113411@kernel.org>
In-Reply-To: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
References: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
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
