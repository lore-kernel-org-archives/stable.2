Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388856;
	b=ajsbzXSlkQTnog5SvzO/RzQiKflxaMdL+9HVnjPX7lfSvBOgMFrUKwBWoA5vv5Bocqpk
	 E7oQARn97g2HLf/wP5iJ+fqWgwk+0VwZmeX5tBOTq4f/SvLhTwsRZWEydxKr8XD4t3ZCQ
	 gz8oGfLMgxhmJrmk4i36oaBGSLoPdtVVYvZMT2dP1Qypwv52UVUtDP/0NGkx84wkCzAxX
	 T3P9xH544xRlcqrQmrY8TctiEmS83emVP+4d/96G0CrZBaWNyS7Wdk8ulbpUFXIZOOIzt
	 JL+WOmtOLOjBapHa1LQrbu0666AwVM8HaWdjOUhMjbkzoNKZqIeBg4sbnUyfyeHhEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=1HxAIghEWQoqoq5kCMd+gJv2jfjTxnvvWnKe+1sd57VgqV3k957xfsGSTKc2xi5iflaK
	 fgoi2h2qNKRkJA0bO1At3WKDUb8tRL6dNmtY0mN+lfLRqInvbz/M+q3kUqP7YOD1q03AQ
	 mik4RSAxIkBFXh8iaXpokj9oep43t3ZD7QIb8hMynNjUi87cmn7lIxm9I2a3npQ3K1lI/
	 8SSRxdGRvg3MkfY+/+KaJvgR724PMZ2obhcdVsA3D9LKUfDXl1dCwT8L1KEREH19KpZu5
	 2selsqSzBb2xuA8jgDU/8y0GeNJZNv/fy924pi82AhuxD2tcKw33J3QBv9OSzIr9Omg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcUEnS8Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B18606A33B;
	Wed, 16 Dec 2026 02:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcUEnS8Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FDB31F01565;
	Wed, 16 Dec 2026 02:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388856;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hcUEnS8Z8yQzbyEMNnlz48x2Qx374PstANW0U1ZJvW7qznCkH4ybKSJKAU5aMzzjf
	 /Uppju3oWlf5FrJ5tdGbDYl8shZdxWHr5xcVo7NoEfJ+tRi9xkKfxkQf2KW/kRgAXw
	 tJ9/f9RUiOakkYB5xhx7ngbpxHSBZwAcxp3xPfJutwIGHJbY+88ldErKd7EZtYsgbb
	 9p6K2JAtga5Kvx5tKJzewB+C/w+3acz9762wl/scV7C6RxZAmY0/yoNTL8OLmm02ZX
	 vFJYBwBpMiyw5Grc2qIfBanZvm4ia9dX7H4jlErrkfh87JkGu1yyV3p11b3Euo2PX3
	 sNTbZ0wepAwwA==
From: netdev-bot+sinfo@kernel.org
To: guohongyu <guohongyu@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, xuanzhuo@linux.alibaba.com,
 guwen@linux.alibaba.com, lulie@linux.alibaba.com, 13057616121@163.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v3] eea: do not credit TX completions without a matching
 descriptor
Date: Wed, 16 Dec 2026 02:40:55 +0000
Message-ID: <179738885587.3294.16809683903541693398@kernel.org>
In-Reply-To: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com>
References: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com>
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
