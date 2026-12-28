Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470038;
	b=kJ6PYpDPyf1Sr+dYYXALkzLJ/6BQ/YrihMrdld7Ui2f9+MZAjlPBybeqrbTybudZ3irJ
	 RM0Qcmo+Adf5DvNNZdEUVIWtkzRYZ/L1G+ml8eAGRF7fnp7+NIxHkWa1AdQrEfZDACUvq
	 JQUW9Q8+1ybvbA4Hb6slSg331AzKOHRG/RP2OWzEWuOeD8vTm+QFi8829G8z4x9dPNzp4
	 z8+YorV82UTfZUWUJTr70N4/BZL+9LAE+c43FKsgAE1Zyr2WotbA4bR5lCxLkH6eDy0A+
	 qPzFlgXPxe9ubzGHTJyMxc0RYmPLHUcHlwY45g1GKsvDuc4uDQvzb5ujScPIRUTey0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ZWLFuu4aZLP6c++ZWiyso0iNzrVN4f3ZYjFKoUD9NWSBJ8vuXhtD0LEzH7PznYJI3z3/
	 ikroYqLzOOUKdBk60ptTYhXVwGDPFoknq5kMUkty87g2tHO/uqlD7Pwm/ziMlbSR5bsut
	 yC2d0mP79Kzi4dKBkxs1Th6LLPNxvxesYvFACw3tVKHzD9d80chTspo20FM2vbacTLK45
	 37nVL7N7CnDWtm+Ft0w/YS5DEoID1BGfMVJcP71y6/De0xQQOWmb3gS+5PBUoh4caY8Td
	 T2yU3h2+zdNERa3rk3AXw/7YaEQYQiz5/IttRk5bRhGZEM9+BHvpndkf8NEFwo0d30w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpBUIEun;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACB6606A685;
	Mon, 28 Dec 2026 15:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpBUIEun
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345831F000DA;
	Mon, 28 Dec 2026 15:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470037;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DpBUIEunk4FVh1nyq3x11o9QQbESlQ2Y/K/JO4fPz2ojDEqX/6jpwJCFJ5oC3zYw1
	 eRSYH5pD3x8v6tCHwfWCM/iMyZ3av3saLjrcKZcTedo/lcU/BO7qCsEuc6OvocZr94
	 QP29IveWlSp6RIs+HObAMxuXqUca4D9p0BfOwmSRg43bZJemPygnQomVYQ2RW262jx
	 iH8CqazKy5oEvpsgwjv36DvFQ+xvpLmg5ZAVqqKyyHE5C9bWHJK8vsfWK9yyW4m8bo
	 jCVd+C3lkum/hUES5jQfF3T7WWtvlOuoI7Ni0fNgpXs+MgXZkjHLy+jHa5DTkRngSR
	 lFlCtl+qiV3dg==
From: netdev-bot+sinfo@kernel.org
To: Atharva Vartak <atharva.a.vartak@gmail.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH ipsec v2 0/2] xfrm: fix UAF in xfrm_dev_resume() during
 async ESP crypto
Date: Mon, 28 Dec 2026 15:00:36 +0000
Message-ID: <179847003672.3287.17123904439544338194@kernel.org>
In-Reply-To: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
References: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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
