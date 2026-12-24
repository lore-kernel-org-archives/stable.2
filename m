Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149069;
	b=nO3OzddbTeOBUgToJ5uXm9/ijGJIRhe9KVHQ/YkEfWyTuLTQivuQ6gjAnwf9YtJDAxnt
	 cjIf/t9i8To2ESRA7X4gucGyXzWQL4B/TErr6+1H3YJlNDZq989M1+LiAomj77IRLcJIt
	 6IVoKDIGN7y0q5SlUT+zG0fWUzWS1G3fXBXVB7vFt6AivBmERzC0qRdtAd238HLWuAjIi
	 hIcSTs07NDgX4s8fZCw/btlyZuMUPaqvh9S64ukgzg+5F6u9q/Pk7HHTFWKc0OZAP02PJ
	 efzNFKEdmdAzRVigNzO48FI4lyAfs71ntGi9KbqYZJMjk7mICies5m18B1VvTjpxpgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=P9nIp8xC4KtFna+nMhzYgabrpPqO4VGPB9lugsgJU0w=;
	b=dOigslA7YzR2qk/0Wi6phE+Btz7WSBodi81LzTTyORLJQALog2ZngP7IYvV2Jp5tDqQ+
	 lVRI2+T/5UrNaHdtbw513VfrS2cZapHd8g5NGuCT6ZtgVYobOekHnJccU/SPzLw7WM5qM
	 VpB01m98Ro/eKwQ4tcxStFpZne6AbA9KYTy6HiT7PcBntbqmEb4l4LAxwoOjOGtSBnwx9
	 6apDp4BqLHiffEtwBRxwX9fyZ1zGFgrQQoG/OUuZhKFbAwrO43m2LER870CX848IHAtmK
	 IAj0g5wgurzYlhBMlUXxfPy0286b861hI5NM/H2kyBuNzLEwefxD+Pord8WrnFYekcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdUKOb8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF73606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdUKOb8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80C31F000DA;
	Thu, 24 Dec 2026 21:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149069;
	bh=P9nIp8xC4KtFna+nMhzYgabrpPqO4VGPB9lugsgJU0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdUKOb8CI6lZcWjOcAT6NNMCZo7kBkd+nx3yDyTPPHFigKtR9OYKReZ9mIirQ8emD
	 jLjB6RNNWLzIxnUDLp7c2R3lp0l4OAx25HTaW0CAhN8WLmn0Nq9xee/FC4w3PCzCyx
	 ZNolacshNcJw+GSAAHgK+xMg7/NCk+bC6nj/0b01a63cY5TfmcJP/r9SLJBs+xHzxe
	 UPvaVJzO0OXH1Q9w7k57iWegt8vbiISaF2dB2nQZiXqr6R2yRLQMUA5tgQ8Z/PqqbT
	 HuKoyOV2xk80CFFdoyAnNh4v/7AApp+Ro5uvOuO7V7NiMUuUZoEyuQ4gChTnUOmVN2
	 Ku+JvLXozKQSg==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Usama Arif <usama.arif@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: Re: [PATCH 6.1.y] xfrm: move policy_bydst RCU sync from per-netns .exit to .pre_exit
Date: Thu, 24 Dec 2026 16:51:00 -0500
Message-ID: <2026-12-24-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223155139.216726-1-mkbund@amazon.com>
References: <20261223155139.216726-1-mkbund@amazon.com>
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

On Wed, Dec 23, 2026 at 03:51:40PM +0000, Mark Bundschuh wrote:
> [ 6.1 5850bc4e1d0a ("xfrm: prevent policy_hthresh.work from racing with
>   netns teardown") on this branch uses a work_disabled flag and
>   cancel_work_sync() for disable_work_sync(), and that block moves into
>   xfrm_net_pre_exit() unchanged. ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
