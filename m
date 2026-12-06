Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592264;
	b=OXQv/D+ckz0uXvCtQbSI7pIwK+XrfoFcjV9vj289/TR01B4p8i0jFsGRe0iCt5KsERCY
	 p2HcRDw1nqrQyiVmAuImse07viUVIcIMiYFUTp38R7gd/SpOC3wx/KFw2ntupbcjYyM9p
	 fC+hlHXs6pPrHlnzSvBnTLBkPMfGcn4KLyM4PTTlV/B/95UadXxoQNBn3nL0u4SIkX5be
	 w7v+shQQ4ubS6MIlGZXM62LwY5IeJQ1aiSaPaHHf8CdhzhYe62vIgeOM3AxeTnsDVCrAi
	 WS5pAkaPMwQ1URXxcJRZsK158Nl4/u19y0C34SgtDzVb9zIdbuAMPrSqzQTaAYDsbNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fl/e59+sJGQaaEqZDUDmTZ1treMZtfSik3BlnJ5uifE=;
	b=DuQgAGbnXAXQGMEGA4yFZILNeEuyJaf2nw/NvJYnWk+gtWaTGyPHFupU12O6blZCuYoz
	 6rEobjN9mdw7HcMjO97eVQHsMoq0+Bw6iejh7F9DeacUc+pWhyOuSikr/gCqP5gSIhBUv
	 OTIcIfiHSCyXDqt2Zyfy3H+BC0mJUl1Wzi2VyuZ++ni3PTIEXUIRJ5IXsD8377RLG5AA/
	 PmMAZKKthx5KoUn4Vr8c/Eg37J1pmEhiZpPEu/xx0gX9HrEMd3tX1UaWFLaSiFCWxQAoj
	 oLtuS1YKx+oIoL5gVr19BUgg6PeligUvyO8fY1f9XpKQRdHZOOyT6c7y4roGZiBYyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7K5s1oN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0B0606A333
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 21:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7K5s1oN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24BD41F00A14;
	Sun,  6 Dec 2026 21:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592264;
	bh=fl/e59+sJGQaaEqZDUDmTZ1treMZtfSik3BlnJ5uifE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c7K5s1oN9h8ZTTMJff96CtroBQ5zPRg4MxPJa4KOEiyzuzUohOTOR3+DBsdqCwNm1
	 yG3UTh/lmTLbE2jiZ3KBUoKghNN3wWBFLdmzOO5W65QyahcMd+YCPpWQX6X2LqlyXh
	 34cUutmjpgr5uQwL2epxIuNmRINFbOIlLq9o1QrEqY/wkqEM4edhyLf9qpaGWpSGdw
	 HjgFg8dCrvJwnj+BHcI2/Ed+9b1XUu2oMhCZ3d7e5B1EioMgXjRXX3seM7oIsG2L7y
	 Kh3pFPWwfoee9FXMaYSysbCkWAwucVDFewTl3UAXDjjy6vVmRmGpvPvx/Sd4fngzbt
	 A8ChkB8fkc2IA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] drm/pagemap: Fix folio allocation fallback and use-after-put
Date: Sun,  6 Dec 2026 16:24:01 -0500
Message-ID: <2026-12-06-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-drm-pagemap-618-v1-1-0a898655ff8f@certik.com>
References: <20261205-drm-pagemap-618-v1-1-0a898655ff8f@certik.com>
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

> 2. In the free_pages error path, order was computed via
>    folio_order(page_folio(page)) *after* put_page(page) had already
>    dropped the reference, resulting in a use-after-free/put when that
>    was the last reference on the page. Compute order before releasing
>    the page.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
