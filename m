Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219347;
	b=S3cDDBpiZM/6aUjilDCyMvlFvj8GSfgnbHP+ZqZ7eo4BRK9qmSFak+8iFLJ12zAg2bfN
	 TlMlL7LbmVX+nYaK5WCVtpNiXimR2t0xxFZLX8ikCYoKMh5vuH0LiU1aQMFyWHjzVlQRe
	 1KLUvbF6LHtNa0dtW/yBxbjwPrArOk1FG7bpiTdTCp1SDeWY88Kqfdzl1vLM+qv/Qljjm
	 QV8BuksSPggScK0GfpqFgUO/QYySXTFugaawfJ/eKE1QzWRjwQIlmWBqM9IkoOp68OB/2
	 t7kwm6ZqgDhQO07yhdevLD6v5CDls+jAvNBApdRuIQLQ6xQuo7XRcFvdHt9TJCN/MgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1GrNmIvpJRI8Qmb59H5IxQRkDCdjIEzDbs0H7eBBt3I=;
	b=4QDHQ3K60l02GisoDJ7vt54F0N8ZP2bZVEfcsoDRySKuN8p8nGHeCNMaSbxSGSbA2RWt
	 tRfSw2YoDL37EQrqiXlQty6fvO4OqozWb1cACjHVGP2flNf0prfIu5Tl+XlqL6pk8Fymk
	 oWBgukmezoceCQzyX+U1ra8wbeT6W2Tmj4ygwyXQtnBAVC2I6iZnBKALmtneuVYCNlJnJ
	 3IwDVssqabIarPUhlIqQGrUz5inNz1TTEYwB+7G4txYKCOkxtpTAAT7xshzZkEK+TunKv
	 yhxqbWAefbSQ4tY2Hrkj1NLtHyLmALugmpjh4tNpVG9liCvxyucbMuBZBjEc9lB+08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCWLUsAj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1DC606A330
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCWLUsAj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 906361F00896;
	Wed,  2 Dec 2026 13:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219347;
	bh=1GrNmIvpJRI8Qmb59H5IxQRkDCdjIEzDbs0H7eBBt3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aCWLUsAjcgH+L4AMFV7d6Y7FLQLDpZo0FOX8pZKXjA7tMhApXwur9JBxBdzS4QeJM
	 VOuwdW1ehAc9uJlcZ8kcvSMzR33C1BCGmta3cm4nEBvC3gpDllJH8fln0/ShpRd2Cb
	 SwK65hxjrGKyd6RKtP1MIZX6Ln6578pJ3/CTOulve1Gc7TcEdV9P9WEuIWwqFhTaGz
	 eDDugjomWuPSYzlF8E+vdhNwR6Q0eOhvFWQ/sq8eRmt2r1mSx1mARFaYvP0SziidsQ
	 NznvySIDP9Ll6vdRyoV4lXwnpGKxM9kKOsl9gSHfqM/lMtCr4RZYRpjq7Z85Cx6Shp
	 tfoD1frZ+tsLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y 0/5] Backport of "mm: limit pagecache folio refcount"
Date: Wed,  2 Dec 2026 08:48:25 -0500
Message-ID: <2026-12-01-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130130628.389952-1-pfalcato@suse.de>
References: <20261130130628.389952-1-pfalcato@suse.de>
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

> here's the backport of the "mm: limit pagecache folio refcount" (or part of
> it) to v6.18.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
