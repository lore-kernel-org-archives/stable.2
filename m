Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733154;
	b=gOQcItT1mZnzQ/+NC6eCW91bBMsf0oixCTEVD+dff7YsZsyXSM8PcGCgLWe5/uJ9mlto
	 bpeydCDrhLyUN5n9AVH1DqbFCV8b1viBYTCS4mqyVQEUVqdrlw8/2vxKGcS4a1su1lda3
	 DMLkoIhopUEKQbD3emvDhUXA5xlr9TndCXq/560Nun0nZQlFg/8IZDsws8VEVedBtZ3ab
	 wIFVmxmpVVvcPHmLncJuJYiEV1gtJCWamis8F1Hf2wwX6DNd4FmU2v06zNxvn+tAeQzJW
	 +IJPHSuaETvNIa3m5/9/YJm8v0gWcXbF8PxJxssEr6B2Ozy/sHmNPtqgGbKmkNL/gKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u23UB3nFGBi0nt0wEztE/iRRAESKNlreH4GsR/9Mltg=;
	b=mnIdLjwqJMnkOkWOAziiTiVVrLlN36vBNVdUCuezKKxAbvric9r/x8vNC7yNqeW/RT5g
	 5I7G7tq/cgBIGw7PqNPE5MH02R4uKwitlb8qFxhP6g/2Djc0wGlR9KQKUx1owvbasJSh9
	 Jbi7v7kb9X465n0iX2VXCunrzgc1+5IAx5CQ0+iwQSA3pA4AcJeeCE0AS0AibyJGWNop0
	 WltG6agcBdskEkow79jw7wxBFTmRTBhgekUCglg4Kim+uOFUDGqtNYwlQP3zkLXk/iEO2
	 2DQCSDLJr2pIpGVJa+2hqjBTohvodAAw8Vb1JmivUP46TEG+PefRSgLbctns83XFzqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGHQAxS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9A1606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGHQAxS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3FEE1F000DB;
	Sun, 20 Dec 2026 02:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733154;
	bh=u23UB3nFGBi0nt0wEztE/iRRAESKNlreH4GsR/9Mltg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UGHQAxS6OU568SQbq6Boegsj/Ph56Qv0UA9qYtWWJm9KGRmVVXV8nqr7o61k/aOBK
	 eypdKjRRHFooiQC2yi4tO7hqcQV/ASn3dSzDn7kOljdXS7s7WF8e9Th2HO21eOo12l
	 JT7crrCAO8jla5NyO8nZ3Qpd7Hhy4XTScq1/sJriPtsBPxn5sY+StkR+FIvSCMMwAt
	 z8PI7Elj9jgV/uC5cjwmk3BrTiLgdJ9H+nPuh5nY+1CizNBWE+LD0CyMhwvK5MYVxW
	 M+/4ZVH1twfe910msfB6GlV2olx8eWxBOLOWid4ergt/RmaJdzy3nTcCeq8x4lKHye
	 Yt+TnJ/LD9fKQ==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	mkl@pengutronix.de,
	Oliver Hartkopp <socketcan@hartkopp.net>
Subject: Re: FAILED: patch "[PATCH] can: bcm: do not remove the procfs entry in bcm_notify()" failed to apply to 6.12-stable tree
Date: Sat, 19 Dec 2026 21:18:41 -0500
Message-ID: <2026-12-19-1-daily-reply-0028@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d5752fc9-8512-416c-b33e-cd0a4b0bb16b@hartkopp.net>
References: <d5752fc9-8512-416c-b33e-cd0a4b0bb16b@hartkopp.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 11:22:28AM +0000, Oliver Hartkopp wrote:
> Would you like to create the three missing backports once all these CAN
> patches have landed in the stable trees - or should I take care of them
> then?

I did them now: the three backports are queued for 6.12, 6.6 and 6.1,
on top of the CAN patches in flight, with the same adaptation as the
6.18 copy (the existing sprintf() with %lu stays). Thanks for checking
the others!

-- 
Thanks,
Sasha
