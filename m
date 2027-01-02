Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884920;
	b=ub9OTdwQJtDBuEhFaGJEKhXROsc6IYTKRkvKQuAJcKA8ZB6t0m4SVUlsgzYhbAs+D1gi
	 Cxd2QZ37+lEc/fC6SsE0DAmhq2Abk/sErYilYAv5eXhWlx8bwIJ8iDXfHoqq/YJPprslx
	 UQVzUG2/BA0HaYLx47yjcYdxcpjD6nCE45sdMpjKfic2yrAB6ia4y/OwSuGHUU+tdNPfM
	 KgU686jqkYwRD2Gdaw1bzOoNQItDmxaqQhLNXVOTJiwLvZXRbuAosGkkk/nOQcm5KZ6Lu
	 oLrYBTuHJa8o00V1WAn6hsahSVf/57+X3VvMYcdrTcF+5Mb5vp23r9p0ewAfe+NtdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=odbKmF90vM9D3+EJEE+pl79WFqxFl/LAPZz0Kjf003c6PYEjipmFGqBbZkSIruFqpFkZ
	 Xou9Ai9B6ouI6+R4N+LDmGHcyxIjCiWhCISLRg+eQiRw57UsVGFbHynYK4UvM/w1BGZJQ
	 LpLiWUaBcFmcq3XPcMso/UxKQb4pUHFKOGFRadJIu+uYJILZ2nRap1/Z9kmgus88lvzos
	 FdgCKH1+DUlGZQ/5+nQ5sz3ZHoeIuMwjKeGVK/NgjqEDhf1X+fp92+257I9KIMVV4dkj+
	 Mugmk+XxnaE+Fn+yWtNJezIIfZMuCp9R0e/7o7Jke6/lid2TvlN1xQgn2T+a85SgaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYjFW2Za;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2198D606A31F;
	Sat,  2 Jan 2027 10:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYjFW2Za
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26AF11F000C4;
	Sat,  2 Jan 2027 10:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884919;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MYjFW2ZaxMIHfXubDeDJwxo9mUk1MWwqIJ8M3jf7gyhSC/fp0z3j3epuPSuWvku+q
	 hXpatwXkNZE4FR/+qS5B6qwtBNcf/RT+mHSLrRN1Pt+uRyqPHRibPYEgrePq0Wl2lJ
	 M0TgICZC8HsCVcq1228feJIxGHohVCubyoxcwELlvHolsdsGjK8Cww22sutXDn3KcL
	 wB5JFZdwAA1Pval9oBQoH6wBX/OpxfyiRASlb4TA5I2SnbCW1HdSR+5szn9UV0WFJf
	 TqqiFaste0gf5zJIuYscaBVDF3y5Vbe1ioQu2egAb94vvTRM0Amg/yUIs/5+YSWmq8
	 c2k57GhkTL74g==
From: netdev-bot+sinfo@kernel.org
To: Jingyi Sun <1045704958@qq.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] devlink: region: use min_t(u64, ...) in
 devlink_nl_region_read_fill()
Date: Sat, 02 Jan 2027 10:15:18 +0000
Message-ID: <179888491871.3287.4576981564205197560@kernel.org>
In-Reply-To: <tencent_FF67428FF0E2686D2D6BA74FEEACBA261508@qq.com>
References: <tencent_FF67428FF0E2686D2D6BA74FEEACBA261508@qq.com>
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
