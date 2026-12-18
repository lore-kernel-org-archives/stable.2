Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610729;
	b=CcZQR12IrAkq4MhWZE2FjqdvtKAyqZ89d8HHup8PsUB+82+JCUtYvYtDopd2fTPTOXp2
	 MniGm3U6H1pWX2e1UkE6YmpafMzgZAVQAGLVkbNCruTOKhAzIDG8qlwzPs3ChtJn3zd+T
	 aHKAmDhO8kHtTA/uweGGmAgl+K3g/nk+vH3HuLXskm1k5XXVabBIS7GGD3Hlh7Vk5YDxz
	 AMN7JOT6r2UZnLZFwaw8NnhLrKnfLlt0jkxlvK1GyOLl3qcb5WacxRwhvGcxHSb3DAgXB
	 ZhRGjx9HHGuQnRmRJiy2zLtUgAR6oqEufK4iDDtbqfvQeD3oweoOvRVQeTisTd9dVjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=LxZioVJ0Gpu4xswyn6+5dBFKS8gzEqooOnAoLg6hcvnluDFjagRuftNad/HNiN6/mgUk
	 2XtXovsC4qEkhTFHv12o/oRzWTgMges+PCyoXWCFZrDTc1kMqjKTHSGrTyphmVsnnEUvE
	 g2GEpgTuZgrrqNOlSgJ9BuXs5Os8aAMmrMrOe9eF0PPDSJ6xp+jlYDiBBYOKpPf3DUoA2
	 d0IlA8qykdUJKDUP0znM2hTyZf1kanXP459O3Y2cq6SGxK3UZnnivQFIHw8nCdmwDXv4Q
	 1gHSkuN/4oU09LyIqR5ujXBqdCSyP3/fYxE4m4ll9qZ1wYAGEsdWYX5OkiiCWT/vBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYTujHjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838D8606A32D;
	Fri, 18 Dec 2026 16:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYTujHjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1381F000DB;
	Fri, 18 Dec 2026 16:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610729;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FYTujHjdrP0E+lVHdX2hEssBLmjnj1k3iBgHczfBoug1NTrWLnaOVeShvxR9W3WwS
	 yVX5xOMDow4K4ptrJkkQlfy6OYzvdwB3+UdCx0z8U0AA7LokPTRQi/qncXjNbZhdJp
	 LtL7ireKF9SraPoEG3Qj/V/Yl296UzTqRGalAPO55hRRPQj7+foiVwak5SBdGns+y7
	 49Zg2ehd2d0Cm/aBOGbHx2c35flWHpuR78/6RxCdIbcPhWpIFuyy8HnnorX+1kBCQo
	 GuqqGNDXndp47q0O0mVMRoOxzq52x5l2pTCj6bP9R9NIWzV8Mic2Q543NQFQEH4oI4
	 x7+w3lfu3hwfA==
From: netdev-bot+sinfo@kernel.org
To: David Carlier <devnexen@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
Date: Fri, 18 Dec 2026 16:18:48 +0000
Message-ID: <179761072804.382569.4123226321979704572@kernel.org>
In-Reply-To: <20261218072605.64955-1-devnexen@gmail.com>
References: <20261218072605.64955-1-devnexen@gmail.com>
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
