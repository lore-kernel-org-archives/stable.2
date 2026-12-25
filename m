Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237570;
	b=zhEl9fNtV/SH7cfHhl225l5FRyNo2ayM66wXx8Bc931YKsvPXfBl9MEXzjbd5X6KE4Vi
	 8qVgfvWTJg6PkBk7HWSorAw3WAcDfmzpGWfpAspkQ1BneQn8+fySfJyxGR87WpLtYCyeF
	 BGeubXH4bUUyHtR1cwNsbr1zEhJD3L96KxMrS0C4Kn+kDAIHBowY4BDcWX48Mmylexty7
	 s3lLSP3WBHijIhe0lXNZj3x5R58nBp6m3/x8I96Tp3/GNecetZXTAzR6ro3mdW4MNk3Mc
	 /Ezf+3+cXN+3qcbKM7ES58+C4X9WmIS4bAB/xRfeHGbjoUDainFsEA6rQeQBgES+J0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7HrV8nXWCatRNA+2CAwdXeVmYl/4J0fRlh9U8WXf/nI=;
	b=iLMWazE/g1nD2Lb/5yPI5tizC+59zF3WxAYSEpXNyree9OixODrdrHMkT13jODAsyXju
	 WX0c+zfICk+nyWw3mhFnh90NdFA84Y/Ui/c64eb1020EO8VHpKT3IezjNO0/Ch9liNLjL
	 lMi3aEAZ/Cp2x0pi38mvY0QlLOCPjpv+5vCved7oop6RxA3pgFAv/nAPb68V/najFOtzs
	 LlxhOZJh3oNINFkK2953JE8ass7k4gSoKaSgVReZAWoIcsNx5LzWEfwtn+oOqDghueyEe
	 NrBUbo4yCmbWgGGLyD7muVTvmSgbgKTBURWKG9pUiRtFff4fiepZor6IVt5AtjnCoRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUqzTg7k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E19606A329
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 22:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUqzTg7k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600DC1F000D9;
	Fri, 25 Dec 2026 22:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237570;
	bh=7HrV8nXWCatRNA+2CAwdXeVmYl/4J0fRlh9U8WXf/nI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DUqzTg7k4IEqnpN+66LttE2tdJ+j2t0lQ5vqCa9mP5KlelJnYTr0xeeEixUp2M8zB
	 6Dm8tF1eyk+7j7wbyh6wcWbWoPXPbsmhylFdQWvdBp29wzuUBq0XZIHd4oCFASgPne
	 rz3QACHoeN8n40yPU9qCw9Tea8dhxw2VJUzliP8eQlb1QbILOe6r3LG6VazaPGO/W/
	 FTk8rvNxB63ovecog1y2+Y32bJN4O05Kvjq5/ClcJ9nq3zRClis7qw2JFQAn7nLAM+
	 eVmpFDAkxpfDs2o2bjxfU3+1vaHhBlUv7Ia3N3aUz9DHNIs44e/m4HuBufklj/li3T
	 Ju5J2Eu43EJtg==
From: Sasha Levin <sashal@kernel.org>
To: Wentao Guan <guanwentao@uniontech.com>
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	mhiramat@kernel.org,
	raushan.jhon@gmail.com,
	stable@vger.kernel.org,
	wutengda@huaweicloud.com
Subject: Re: [PATCH 6.6.y] trace/probes: Fix memory leak in traceprobe_expand_meta_args() on $arg0 error path
Date: Fri, 25 Dec 2026 17:25:56 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <8A7116BF3C9E294C+20261225055149.2625635-2-guanwentao@uniontech.com>
References: <8A7116BF3C9E294C+20261225055149.2625635-2-guanwentao@uniontech.com>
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

On Fri, Dec 25, 2026 at 01:51:50PM +0800, Wentao Guan wrote:
> Fix this by jumping to the existing error label instead of returning
> directly.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
