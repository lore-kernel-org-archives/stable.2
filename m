Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851283;
	b=Av/44tEVkRlGK1ymg2v7VYe+B0TzVXvmVTJgP8byGmcVx4kegQZJNv5F9pLlUlI2Q8p0
	 2ZVynTA1+IMe5E1CrAQxjfgPo0N9Uz06lADTbCEGUDXA3vIXtjPFRTQ14cl3fGFIEC74m
	 Xuc6hk/sAudZtlvgWbzYeTPgLhqBOpRApj51WJUA2vbGCYDN2IbcJJ7a+kkAGCFmLznVO
	 ITSa3cscF8stJtccX6c4Ms2KIz5ZdWmyrxJmSJwekCWzT4oW9A243AwqbooQtJNRjIOrX
	 K39b8MmfROQfjnBt4+O8hG1qMmI6ac51BbQhjSitHbO3IoxsDLzKU1XElSjces/bbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JvsZgq3zhFpr3hUGCdtAfp5mrPRTfOMeSCiHwc1433o=;
	b=tttxcql+l/yulxZm6ECV4X6hhVxi/BoTgM/6Bp8O/vOOLQg3zfZv40V7e9VgSsha1zBA
	 t68K6mg/96wjsAy7UHvreCV/HHq4STwu3/NFiSbda5AEWlrc7SOFt9UGGYCSS4NYPG0+q
	 GRG+NTDp5IaLaNgVCeheF7aJ7l7WlOtvchW5nzzFPy/yLKhiaaPAd5QbBzW4LxccPbwJt
	 jaNgfgMAbAFADX4dTeiQDYKuZC+ZImR9axsOR6VGPCfUk1FUSZyy5BM5aBtxf7aOfzAgm
	 th3eh2MUwJvK+IJGrWdaAzQNKz0J6TbEkeWw+HvMvjGRIRRnLBSruyvM/v26S7vHA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DthLGI17;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCCD606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DthLGI17
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB541F00A04;
	Wed,  9 Dec 2026 21:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851283;
	bh=JvsZgq3zhFpr3hUGCdtAfp5mrPRTfOMeSCiHwc1433o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DthLGI17XvHu+pn0JdydmnlWFZhMlXL/vGPlSaR54XNHhkVfspmCBcOBcJylWdD+y
	 3WFBIATvaooiclAArH0PyvtxBV6gP+cJCW5bUnPcfYZ3PHnrWyjhsy+6gF1I1VefNw
	 Qek3PQBNDPPmVafLZpiUP3HoBLBNw7q0S5IAHnlyH5JE2+mTSLy1/pzYfMnALa5IFe
	 ktl16e7cGyu1NhfZiitViRoIIvv5nuNNgkShxn7Z0ckSxNCI0lYyZpdRV3UgUphbuB
	 MJKORqEc+DMMJS2493P7C6yGT6Oum5hy8K6nWvZzrfvkf/tSwpAYcwNWeVlfTW2S71
	 oOMkTS7g/Eomw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kuba@kernel.org,
	hramamurthy@google.com,
	joshwash@google.com,
	Pin-yen Lin <treapking@google.com>
Subject: Re: [PATCH 6.18.y 0/2] gve: backport fixes to 6.18.y
Date: Wed,  9 Dec 2026 16:21:05 -0500
Message-ID: <2026-12-09-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208200740.1470989-1-treapking@google.com>
References: <20261208200740.1470989-1-treapking@google.com>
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

> This series backports two gve fixes from mainline that did not apply
> cleanly to 6.18.y, in mainline order:

Queued for 6.18, thanks. Only patch 2 went in: patch 1 is the same backport
that was already queued for 6.18.

-- 
Thanks,
Sasha
