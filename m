Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820417;
	b=gLdriODO/wRfRjZG4SM+ss0nYYDoky1ROFHGdi6m/EpCduUMTCi/EYdgJwrEqGZMEfKS
	 GTZ63G/lQqHXC2CcTUCzIPM2qi+S6PUl2DGjRqI+Suf3umxvS2t+coL5IbIF6a0doBgvj
	 38BENLc7BeUHZ7Ms69jJpVUEmw6+FQ4VWjTsgmF2D9CU7+C36CHBAJCO+875a7cOAW8j3
	 Um0W63IIo0esKE2QvtyRHuGar8ePaVvVTR1J34ptBgXbJ69Udc7M3MsOhy6c2cz4Vdyy8
	 IvJyAhiddHvyF3QEVe3lzzVHlAx0W/pu+P5DWaVg6yDgD+JLc4+8U8pvaWJ+FOFX6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=KcqQfm8gjFiIU2IElcVHptgVEkDzLIo7lO61MyCN/FJtxwk9IGBqzybfEvgqVAFjPqLC
	 0lXYCFqjC1EQ3YorL2ESnG33xsW8X3Q2TA3FomQpbDDpfou/5qg95NhwJh2TCD2OsYgmz
	 Sq8CoucaKf4DXPopF8zG1wELOvOt5IvMnF25Y6Z+gDzYF+J+3fdyOuzfvfwE6zpL4U5el
	 W5g0G32Ug1fkK8oA8paM7eGeD8XFgLQpZfopXAqrR9tEF05iBcypHQWuIFEf47xdEwV6T
	 rtgbcZdBBDqW0N8UCCG/Z3FJettvJbLffcu53R6pHdj2gUeNBK+5wDZHIMld4QsSNnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdcLan4w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3937E606A31F;
	Fri,  1 Jan 2027 16:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdcLan4w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3457F1F000C4;
	Fri,  1 Jan 2027 16:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798820416;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gdcLan4wGn8/9TLUxWiBJPX8dmRb0jEpKK7p4/GAQItjCJC3wiT9EfkdleUIPoIvw
	 K4Q0TXY1YILFrMJzgrpp1a2QKXSJCgnRniqEB8Ozej4EUlTcQncC/SXbtJ6W5Mpo6J
	 FoQr+m+ujzZ0rHUkX/6/lhPooEByTy7LvrDBZ5NCRrd6FNKbGDMiXQS/P9gRX6HOxF
	 t9ICgkTZCArHhCMyp1StkKeq2YxBEA+Dy8m4yscF4ufwV3hS3gtzmduSPQSEhQtU5c
	 I4fpTRCUeAulNyCXSTZeWyPg+2f1meP/qun/emIqmkbgbO9hinN8ZOUJ6nilHyDt7R
	 0NXYB14RjeFjA==
From: netdev-bot+sinfo@kernel.org
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH net] xfrm: state: fix packet offload fast path bypassing
 state checks
Date: Fri, 01 Jan 2027 16:20:15 +0000
Message-ID: <179882041574.3287.11463778217879068518@kernel.org>
In-Reply-To: <20270101161631.92061-1-rc4d5a@protonmail.com>
References: <20270101161631.92061-1-rc4d5a@protonmail.com>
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
