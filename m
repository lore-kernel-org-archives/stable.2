Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136717;
	b=mCvKgp+tGAdvV2HN3voa4K88KFgLSinoGet3rWy1HPdh1qQMadMSM2CXOhr/g1pw6988
	 krq89i6+3vK9sbYYDjb+sgfwtlqEGv2AvCZp1lIklJh0M+pa6doNY+BVsMKIUn/msM7L/
	 dPaZRJOnNkxkHzXdRoI6k57w5x/QwHCIjXPri9xG0UIin1HaSap5I4UiTON5iDPRUOuMJ
	 9T+ms+1TXGDKkX4iK7dnnoiVR4bcPVZC1q5LdZ9NTzxbWtFsx5+tsbE8keGzFGGFMexWb
	 lAR2AXeF3QD4RVQm56wSDqqfSo9yzhSQc0YBkXxKPvPRaarU5Q3I+KEPvFS6ZPseenQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=lRAFfK35W3seett+bw1YSTSdyIYhF3gOxDjr9TYWtwUDSyX5j+8Q+mfM3VMkXxyjG8mp
	 Cssq9eorWaxxtCCsPnHvZqY1JE8ezSNWtk0Fkr8W9VzmAy3pK9wILW+7Ewl6zDuOLb+AC
	 UH8TQ2PTqYouDalpdaugiA/2lg98qyzg11jRCHhBtvdeccYMfazJmV0FiBmQvG/4Cc8jB
	 wxIcRdXnhHBVeQwlfZVcsj6f1OSzTBDcZEhGR4OCHEMlQhChUUQtf0oinVF1N2NYYiuvg
	 Q+0SWMFNxL/jNmy8/LZqoZavMT0d/B42xehrnIIYvxzCYEVMhfrRkuKPOJSSxDyxVSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJnc8dW8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FFE606A31A;
	Thu, 24 Dec 2026 18:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJnc8dW8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802C61F000D9;
	Thu, 24 Dec 2026 18:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798136717;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJnc8dW8ZbDWovrBpwBv6FxZ8Qv5+Eo3q7oF2YRHg+sGgS/0lDPjD56r7fCkSjTLV
	 fp/OOpvRmZQz3X4/5tZiOWNJs9OywD6Vhm243cwmajOZQvXAe9V3e5WzlhnNEMsuFA
	 tbF81TPgXK236KEvOnx/aougH80KXeuLKdUzXAgiEWf+r9hhIlHTePBrp/dMvbnnCM
	 +8A6m7z+TSzzJXDt9OX1aHUKuEsNkyjwoNXw/FGfLfzpZmHI2aPbmsbw0DlDeZtKPh
	 /7T9JSJK8kPWcVy91+emiF/9zw0cbtvk6+AO0l2YlajS9jXeMRQpviWpXd4mnDdVDN
	 KFyB5n8zL4+Cw==
From: netdev-bot+sinfo@kernel.org
To: "Kushal Khemka (OpenSec)" <security@opensec.in>
Cc: netdev@vger.kernel.org, cel@kernel.org,
 kernel-tls-handshake@lists.linux.dev, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] net/handshake: keep a copy of the peer name in the request
Date: Thu, 24 Dec 2026 18:25:16 +0000
Message-ID: <179813671608.3287.4612384809400631863@kernel.org>
In-Reply-To: <20261224182148.3562938-2-security@opensec.in>
References: <20261224182148.3562938-2-security@opensec.in>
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
