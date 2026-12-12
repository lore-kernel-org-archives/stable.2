Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097939;
	b=klbYB740naOdYzER52Ggpqy4540Nw3BdXpVxCojSpSGE9BrUusZWyoAp04EIMgPJE27K
	 xNiMucNb1jnVmwphuvEjGcROrK5heHNkxYACcG6CHNaK35HFLJGQ9KYY34nKC7P117BP1
	 2z39XwqV3VX1+60fYLnQjbV5RMTjvNYXeGUXW7sIpQfwNbSPHCgowPTI0XKOdfdG5LqMv
	 I/FD2cP2XQ6JZB3wr6Hs1w30ku/yEfrPtke8DBcuUAj9Iyqd14hh18i7zrKTMpCztfv+I
	 jEVNWYrTsZdZic0gStn0X/Sw0BOpoebCd/c5a6L1W9lBLj0B92dCnDoucl7WJvDRuog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=CQQ2kpFXj6Lv2VBHwaz2TKEtcW4l8ojK+5vH135tGEgH6yFOJoec4GzVOUJe1cLGH5l3
	 tfihC4yGAwGOwBhigd3ubZ5pzxQCUkUrbgoxe/P2r/H2X22GVwXxX4fDkaLbzRJhjyCQI
	 jT7adDbG7uzjczZ4sT8x/kAtYmCUNgfjAXSZLd5mUQW0F8+VJCRjJe4Z/B6LUIY9dfJKf
	 yX8r/3iSto/4myo+0PkCm4P5rvwt0XwdZrfYBRewLOulF1f5JOloN9496mkw83wOgvvJ4
	 HLqbEQhkyqHsrIyeuHO3mUadtH4hKNxQwgrsw6kKQ+EtKWouBfCwNn3HOHZzWl4ybYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpYCK2U3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286BF606A31A;
	Sat, 12 Dec 2026 17:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpYCK2U3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C281F00936;
	Sat, 12 Dec 2026 17:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097938;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EpYCK2U30KVftKr/0YaX2PGQMTSnoFHK+bTNJ1Uz6InHarIWM4Nj8tPEzk1XwldNF
	 XZDpE7LqdbOxljrLkPei33xjyraEZEha4NkmOB9rwaaL0j7fhK3Def7x5D1L6iD3IZ
	 zLuTiZB6YaMItqL6XhsnfPcbzO8qL8oSF06GUGRGkm01+zmrbzKXZe7Eqz/WjS+9mM
	 6lmzfVBDAAnlJC8YtXezweZy+y0gL6ArcKi88q/cRw8DrAqfBsPAFD9Kqowh0HviA5
	 1kyBPaWcH9ma1C6p6nN6bVa9OcbMu5DhqxUIsMiBfHGhHgTwNim1YACAo6vBnm8nv0
	 fHm/0DJ4tE93Q==
From: netdev-bot+sinfo@kernel.org
To: Joshua Warren <joshua.s.warren@gmail.com>
Cc: sukhdeeps@marvell.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: atlantic: drop redundant PCI state restore in
 atl_resume_common
Date: Sat, 12 Dec 2026 17:52:17 +0000
Message-ID: <179709793764.3307.5687951273471598645@kernel.org>
In-Reply-To:
 <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
References:
 <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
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
