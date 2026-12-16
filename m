Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413239;
	b=2x6Gl0i1odhTJV9J2MjuJZT3EG8kC5jiEjkfx9cD/2KyQzU6sdE7EXKNKipPTqLcl3Ml
	 qxtxYXkkZV5tmzzvQ5ZN35dhF25Ponb0XhS0TTYqL968ngU3jOEQj2oC3fcerjTOdqppe
	 0Slpgbo9U5zXFkRS5qGixHLFp/VzvjzTbRvlqC/aELEOySdJ2ZSthhMFwcSzyUt0IJFrj
	 CQ27GJQgNCSTLf0br5Y87zMNec2+tSmTh5kqM5a6GeLhLug3KG30zg2ICEboPw634WQYR
	 A1I+fhLVgPwXfLrhZs0qpfCorkLkPu84HdzO/6Swm/TW9XwgUwPoDr25oFv6h+WDjPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=cGc7rxv10BIj/y6VetiWsFif5Uq3VXIO4Vp7rhT/mnA+9qRWTqwME3rPrJuBy9zsmqwO
	 JtFvdm9TsW7n+J+4b+jzLKIdIwGaxXLDEiqmES1xEXOSVOsCKKSVt9Y0vEtdFookJSB/n
	 vHTcbeXITI1LwGi9SvXPqvXdwqIZKCrBJ8yaT+ExHiCrYmgxNpRMEDM2m/w16tMwSKqYe
	 VW7DRnJaMtJ/OEuO64kuO5cAYr7oOhRpzC9qnSvGIOZTLr0rLABHVsFKAXAVfhbYJ9Zov
	 ffMJosk3wmKV8HppoDwTKULD5UWtlXWFjvG50VXS0ca9oHQlL1k9i+iE8GrBOhVNrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Re+7Iqu5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4065606A320;
	Wed, 16 Dec 2026 09:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Re+7Iqu5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99BC01F01562;
	Wed, 16 Dec 2026 09:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413239;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Re+7Iqu59NLV6iyQc+Mihs9ljcbhWFXGYgsEkTJSy5ky1zu1oQ75e0VDHo0ABRwe3
	 NkuNEwedbkBRPH7qwQKq2ubUMBhf2iPT6wd4X4inUXXourXCtY7QqG8aTiqVhj45fb
	 A6ymkGZus8NUWNUbZXH4D3MGRqXxWI6E2kUAdl6zoiH48O7zZ0RTCXHJ9NuDjW1NlN
	 zk+UoHy9sy0LMefyLM5qHoAZVaZvcQ+C+LDmhI77b693a1xXmEsb5XjMiqFUmsYUs9
	 wb1ktREd8yPwHJGfH2idak9CVhvoAe9Yy8URdQG5xVuCYLp+uUrUbEzxR/EVnU74d5
	 VqhdBbXQMxwiw==
From: netdev-bot+sinfo@kernel.org
To: Lee Jones <lee@kernel.org>
Cc: Jon Maloy <jmaloy@redhat.com>,
 Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Ying Xue <ying.xue@windriver.com>,
 Parthasarathy Bhuvaragan <parthasarathy.bhuvaragan@ericsson.com>,
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] tipc: Defer purging cong_links to tipc_sock_destruct()
Date: Wed, 16 Dec 2026 09:27:18 +0000
Message-ID: <179741323812.3294.11394312710040690258@kernel.org>
In-Reply-To: <20261216092222.1355846-1-lee@kernel.org>
References: <20261216092222.1355846-1-lee@kernel.org>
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
