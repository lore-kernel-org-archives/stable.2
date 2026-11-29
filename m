Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978804;
	b=gu4Ic4CnT1XLpT2v/dcTZj9PZ2uZ1UVUM/hmwJPCRkFlRxtFJdfPOYzkoinhQoBrCRGk
	 Xho5iksKyj8P77q/lp27GiC46kaOnK3qL7sCB5FXAqMXevQkt+BR4jyXmLcr7qY0fJW2p
	 zEPiew5HEWfstam0eXRbYNEgIIIFq9APJ2VIf8c1bldWlsxH0AFw+Bi+UKr+SSDE8qHGn
	 5Su4m2whtJWE3lCbvnJg//femsW8+mDB5Y+Fol0mq3irv7QTSAfDB731a1bRFrPAfavjW
	 SnwX6W/vaOPyZ/daykfedlnu9PzejmLI818sGdDXBg3m4M1dtVH12E8HQicFCELlPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TKYC1SB/OTuM6s+n9LLC/wDT1iJDTLG0t2rXe9ZkB2g=;
	b=MVFEjYSdu/zNCvajD0SJ45oIIOLLlwkC8+tn8HFrcHgq076rA6unJukl2C24cY666KK4
	 mKRPH/T8zyUAZNTo0faBObYQc3A3Qq4IC2MSH6yOC65PaaSNzxnOsnN7eWMsRVKtpjpHR
	 tFAgwPPhDdbQdhIiSGjFnvybCauSdFqiCayZkpklyAC7mba9zvgZUTZpmFmZrHezSmR3x
	 YLPSMqxIbKDmHG2M0U/1KzJAC79Ct+ttcgE4DWS1v1A1KPF2wM2MRC6MApGIeW+w28e2l
	 xgBpw2EOxc4Z4qZ8uPYcjGZfNzsUYL45N4ST1tL1b4y8Yq1jhj2xpAcDnigeDYQ9S4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AQT/Xkbi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBF9606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQT/Xkbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003911F00896;
	Sun, 29 Nov 2026 19:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978803;
	bh=TKYC1SB/OTuM6s+n9LLC/wDT1iJDTLG0t2rXe9ZkB2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AQT/XkbiqiSre2M6nX7frxisRHexcpL4setX2y3EsxR2KNkFBXDYcCed5nYoWohwJ
	 2Qan6gWQgFZY2TyAUXLGDn4xY6s0OGIwTlj6cqpQeP90FtxVQA9KR1aKPx/UzWqNZp
	 hwvJil/viD7fLOMnxdh/9/rXUuM/TSBbke9SGEsUtxDSREw7bmhGsR976poMFIuEL0
	 jmC8igu9IEqyz6RWMw9CLdeCa7bqhL4A0VeyAgO/62BdhF6nN+ZozyPuSc2n8Aq+SV
	 bQmAsaIvt/sJLkllfel0lNi85tOeoWxkxUpBJ9qSMPfLCZ61qKqPl4DQUYIM4Z9TH7
	 Ov0LGkxDHEOTg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Josh Yorko <joshua.yorko@gmail.com>
Subject: Re: [stable request] btrfs: fix the fsverity callback where unexpected range is verified
Date: Sun, 29 Nov 2026 13:59:28 -0500
Message-ID: <2026-11-28-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAE3f5j2600y76AyOVvCCHC1FbsSGDkF+JRDYpaPj2R0vO6hoLQ@mail.gmail.com>
References: <CAE3f5j2600y76AyOVvCCHC1FbsSGDkF+JRDYpaPj2R0vO6hoLQ@mail.gmail.com>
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

> Please consider upstream commit
> 254e15591ee4590064e0c55285cdcb4f4519133c (btrfs: fix the fsverity
> callback where unexpected range is verified) for 7.3.y.

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
