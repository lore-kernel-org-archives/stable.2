Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105922;
	b=Xp3B1oIb82YqUruT2rxj1MOm2BiM0fdfjOJYvwjiCLIGsvTpa8tIx0gLpnWjaWrRwJ/+
	 Mqpvgqw36OHz2q5nRYhSiPFoUFxzPHZqohM5KeGOY2YBAOC0H9Zc0msybCiR10MK+HmPI
	 DujLKcqlx98aVFoDrqmeRQJGWVy/OJw/8b6mVqpG+BPmRF1t0dw01RM2f4LZBJWuFph4f
	 AT7S1rvW+/dqZNkN9JSUc6BSOwSDJKzCJ3Qtk6iJFomA5svcRRrFx1lLTM+4kC+6IQnDR
	 Fgh/7wo4ZEAvCgkx0vnWuykOCyq/5JAXzqFwlSCacgY2lI/X3fo7vOjXY+M4q4xttnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=m2vVucO2o2d21mGMzJ1wAr+FvoqNJaFRjvBuSXamECzpQ0sm959mj0bkebD5DOxHCWyG
	 6yWXWS3Y5WFZd8icE0FAk3ixD77bn4TyVQ0LNKc5M5OZ/GFflOKtuKVG+JRNrncumqQfP
	 hJ+Bc/qaORsiwVYLTP3rtr4ykdWxVsk7y0aKm/UZUbfly0MYpFai08LEhyZc2OTruFzus
	 WBKxZvZqoXQAz3h/l78EeFBzz/ifCO7ERU83dfkT1wKtt/WPl1GvbTsuZch3Al1g2Rrf4
	 3xZgGDqEGwsrArE85A17hRiukP7gqVKvJjkCYZXS5LiU9BE5I9vr3sT4VPCeh7SWagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjhanySj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F6B606A31A;
	Tue,  1 Dec 2026 06:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjhanySj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036F61F000C1;
	Tue,  1 Dec 2026 06:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796105921;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjhanySjyZys36f3TzHXHOc5dmXdWQT+vH1LWncPaMx2yoOddkIo6C2TU+buP7r2W
	 0G8+sTKOut97ccve3cjYXyRRE2YDR/ILKNG57gd3GfDRrwxzGOfDqNekGHmaH0t+AF
	 JPdQrvltDzi7tJTr2thXwxg378OyPVJbddLDPTofSia72izvbU2Z0QsVBYY+XNcyas
	 h+04Gx1WXNH800SeQxSD/ZhFRnUrD5PqS07eVFGWLlkIn6Fpf50TrLcB+b0D/BuNnb
	 UjHuyn37RdaldtowttvqeuHaBsCeEC7qGDRU91CBbW69ne7zZPMe5GANICdZ7Y7tJN
	 t6PuFhrzlc/rQ==
From: netdev-bot+sinfo@kernel.org
To: faicker.mo@gmail.com
Cc: stable@vger.kernel.org, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Louis Peens <louis.peens@netronome.com>,
 Baowen Zheng <baowen.zheng@corigine.com>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH] net/sched: act_police: fix false drops of pps-only policers
Date: Tue, 01 Dec 2026 06:18:40 +0000
Message-ID: <179610592048.3305.15828133581338928987@kernel.org>
In-Reply-To: <20261201061300.3321513-1-faicker.mo@gmail.com>
References: <20261201061300.3321513-1-faicker.mo@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
