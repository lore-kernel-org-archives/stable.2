Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284933;
	b=l0cLdyoIc7tXG+dffV5P/HHRnnP4sRh+mKkpzc1yGZ3Xk1onx1QVY5Yl/idu7hF08Hng
	 h9zj7zsU76ek9whgf82OUfSj895aJ0yTbjrnFD6rXEgWjm3KxTab1l0oOPUrDibM9SpWP
	 Pnbf3v++s94oiDrdntBqPzVsXzYlZkxBKOcebrlYuLkxxMdYTola9nvSxaVWVmQvOvgyw
	 oGpz+mJTDkuvV3lU5yacurz+4urQB/aN/d282kAWyYNCoTdcqKblRSVMgmiIfkDuxAE0r
	 q6dG+5FM1RaSrBvUVJ5YdvHgR6rrUYc0s0pBFwSy/sciykYkuxqFGHKQ/cazewOFT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=gDwc9a2etvNUbjG7QL4ueTyLncmxy4/dlbHFOlCqD36OCwzhiSP1Uu3Wzp+j6pf9gk3o
	 klhCFosp/lPBga1Pzv+waBHBD+KcoCksa1bBHidLETSCa8B6hmtcQUNn8r/rfJ1E/RJj8
	 jvKS9IT5lxib6sMK4B/I3ulGbhumrn8HelGVa9PmVhFWo4IF2VC1Mrgf4ujCUEyV8nQje
	 YwSdPHaTWxQJbsiQsITkrXeWnU34w11xgI4vjK9YWvI+qZFdccGPjNyK6hdJDBWcBeqRN
	 Vp5YFi4XB7xkDxLYM61/bGjFf5SWi5ilM1/2Fsj8v0dI2+Jos29UrvrrCaG6pjWnzFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRx339bM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEE4606A31A;
	Sat, 26 Dec 2026 11:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRx339bM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6BC31F000D9;
	Sat, 26 Dec 2026 11:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798284933;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QRx339bMsTw2x/hYRdnCeqPLxA5A9Y9UOH1X9H02s0xyY1RkKxX9OUuz0ZdTcoZzy
	 eehnK3f41Fgs9b9iZKKpmY9n06wVm5fSHVaPeEWGrhIspa0GSGLLFux4K0CJ33rGE7
	 tQQB2rptxUILYO6ijmI+Fea6RXAxU0bljTMsgsRomdH94uNa+PG0zHV1T4ra7gzKDg
	 IqYdR+DXVbnopNl06ljsqX/+QN8wGv4QpC9BCoi7yp7HS6H7OLwt92clckui3RCplX
	 fgm7L1dkEaMipvRNwKWITV1HkuR2xhs9AC5caxsXNdnZZPVXvWI441cSx2HPBpQNw3
	 mVteTqwtzz0uQ==
From: netdev-bot+sinfo@kernel.org
To: Bin Luo <luob87709@gmail.com>
Cc: Antonio Quartulli <antonio@openvpn.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Neal Cardwell <ncardwell@google.com>,
 Ralf Lici <ralf@mandelbit.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] ovpn: disallow TCP ULP stacking on ovpn sockets
Date: Sat, 26 Dec 2026 11:35:32 +0000
Message-ID: <179828493221.3287.13577670663713795617@kernel.org>
In-Reply-To: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4>
References: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4>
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
