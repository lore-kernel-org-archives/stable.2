Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424650;
	b=GATp50b/zdcttklB9LWgjAY+VqS0NvZ05Je8xg8FllPkpQ2xj1Rl+6+ig52zMhijM8UL
	 IN/K9eaZbZ0OHWS14LQyBrIUIdiIADUiVrC4s6QAaHY/lHs7uLjIL7ECATshQBH8Ie0FJ
	 lGv6Y79PIqNbYaLJPIMUuEbgGsyqUWOjTnLdh3JspQ3ffqa1WTxz0VZi65E7BpEflyGs1
	 1UemCC0RITeMtp1RvwdCO9/xTch6sHNk9zrepEMGdaEmC8T65qJgus5V4gmngtxvFdei2
	 T1C2eC0Ah7Oo2/3hwcqOAQdhScxF/KRphXsRr3IDanadgXKDsUphAtsYaCa5suArcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=BuSD2/3dMVy3uQgxzLrPxLQ/oQL+AKl5bCcp26xVZqGM9f55rfWRdQei3uAZYP9IK0/O
	 QdvdRMXdIQUZR8IFn/i3rknNdX9SdiCYMU6x7MJhREjL7xqEPeE4joHziH8TWgMlP7dLu
	 vX/wozQ3ZtxhLXQT3fIl05chTFw4jO9Sfnw76RZgm8yGUWdnf+OQQ406q/x1pbOKyJ4+g
	 taxhdzSQqFe520IR5v3mJjsZ7ruh20Z1HS9XMe1QpHP9pF+52xPJ8L3Od4VIQRUW9Yg4Q
	 TV+lH5YcM1o9SVWz+sDHjYDwj0WkJTGrhNuVinhJvS1P7m487i/mTz9R03kLurnZmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieMs5J8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BA0606A31D;
	Wed, 16 Dec 2026 12:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieMs5J8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6BC1F01562;
	Wed, 16 Dec 2026 12:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424649;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ieMs5J8SIYb89MTniRJnML+8PY/OhVYK0p1fVwNN+Nsdyz0TnColcOf/tOFMzr5cp
	 yCL4udkPJ8xp0qDjHp5PQpjfwt2iwH7sdktkCTWMNa5o3lysMbzFIOeFO3Bn65fjhX
	 HxlkW0/Q8ZslgmC/tIOjfOZTZZ+RXotOre/2pKSY+/IzRv8E6kvBwg0MtPe8UgY/tw
	 qVrmxluqouKNI5h9CDpV32nrkfGaIHUtRmfNUAJr1sICaM3RGwvpvw65p4O+R0vQiB
	 PGJ1ttVMh0+3854bFcw9x63ro8rX47Y8WQ2Y3Z3g++d1hRFbw/2XVvUqFzEbh9SIuI
	 yi4LwZVN4Ax7A==
From: netdev-bot+sinfo@kernel.org
To: Chenguang Zhao <chenguang.zhao@linux.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hmohsin@meta.com,
 p@1g4.org, jiri@resnulli.us, netdev@vger.kernel.org,
 Chenguang Zhao <zhaochenguang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH net] net: shaper: reset the node leaves count when
 deleting a node shaper
Date: Wed, 16 Dec 2026 12:37:28 +0000
Message-ID: <179742464837.3294.9813793553610459445@kernel.org>
In-Reply-To: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
References: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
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
