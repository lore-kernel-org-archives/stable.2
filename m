Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566635;
	b=gsmSHb/4VglZB9EwxCh8pTZ/SA9k7RfldhdpznXnvHy88M6afI+sJjOfKtj11qU7Uvc8
	 5BeiALMo1U8w1NzvP0nSkZp4F/WP5iQwazPvYS6D185f37cNLt5iDhKAjCgkMw7AYVuNU
	 N0BwRzN0iabyBihKuTJscDehXFoPydGlIuWWAxF8yaTauJcPjZ8D0ABxCA3U7dwC6KNuZ
	 SpYm3PmM7P7SoiruvnHvecEl5IaQ6G1o/T/xwtQjTBWBdEd3YtIMonLxKoQDmtkfL6Ofb
	 WDRXD1yLLU7dh0e7CAt8XlH15cEx9EFLtlxLkYSgc9SwVBiYnqY5hoqx9RF8TQMKnpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=BvvC1LlADeII5FajloonZww3TqWgPnI2807HfNlSsZRfG9VCaQSGci7R5Ikalf9KgUWC
	 t0UWldPPyyDabD2DGOw+9RmWFiEnV4VWNZs7CH/9HRNEexTLZ9O6aTGf3iEMI3/SenCaH
	 rgxabHzgrAw0D5gmRrW/dk7PUZTNFbyyQPCQAnWokqPycTNLBmpbocLEDG8nfvxtpVac3
	 m9UZpVjQBH6XIxTcixHiWs3yphsPLvINmPdBCGxTxa2wyOsYia3EQaeiRArDpNPFcGXvu
	 MgNses7IRSvqoPxrzvsDCrt8RuHdONfMrckvmqjw7ZHzT8Zv1XoooQucwRy8PGEvyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYJdmptC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBA2606A330;
	Sun,  6 Dec 2026 14:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYJdmptC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252D61F00A10;
	Sun,  6 Dec 2026 14:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566635;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dYJdmptCQCXlAa85WWmEr5LTf95fvwjDG6/EwE+qyZTvmVOVbUO81uExlveVpSuLF
	 sf7VptM5Uo6RrdJZ1FoaiS6BrjylHtxmCE+WyQ6HQgKlnAJHK+S41T004xp2RHjfkN
	 i2UA74ScXDura/cHZd7RpNQqJa6y98YAarVdyR0iRcHyFtzfwDvCa8ob64CbPFrBwy
	 ibqgsabJTubojbeEOwmEy0pHPCd2fFQmuciSwidBFG33bcomkjQLVJ4FfTuCZcOBy2
	 GajilK/rvoYsR5qRg2OzGJC5ghc/+2CR4r4/XRqvMhWSbUAFxJKKdbHryb4ybyR+xt
	 qyHI+E4Juj3cg==
From: netdev-bot+sinfo@kernel.org
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Cong Wang <cong.wang@bytedance.com>,
 Peilin Ye <peilin.ye@bytedance.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
Date: Sun, 06 Dec 2026 14:17:14 +0000
Message-ID: <179656663468.3307.11499309691064967391@kernel.org>
In-Reply-To: <20261206141144.713822-1-r772577952@gmail.com>
References: <20261206141144.713822-1-r772577952@gmail.com>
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
