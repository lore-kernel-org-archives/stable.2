Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851276;
	b=fR/rFRiQQsl+FLdcDYWu4zrPUlOGA3WwnG3jg4vpe3flX75WTnoFeivGx6ajp95GXI+m
	 I7PtDytaRoUS3SV6V/fW/Rs/fnLJdedyUAqRSiNIF+t/PAWreUacaOqg59ydh3+Zm6Gd2
	 Cc8qm2+5Qo4mhmRd5XcZHO2+GH3DHpz3SbpiZmy5Up9BxcdufQMZ9MIneA4AwVRfENtrm
	 dE7Jvh/HEJaWErJVeTfrGe28KNJWRylb8raBUz2kUgRNCiD8kv2P4LZWb38myRKa83Seo
	 IMFueU5iGZr6jfqksIaw0phAh35GFKef/4uOI/WcWHlmRFcmWQThA+EhNuPNKJmmIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Dmtrivzo6L9X5H9UiwARIVdKZZvSdGwnSD69SB4Ssk4=;
	b=w+X3CvJ+N2WKDrFvtEP5hikhxO+N4aGT8XHAoaI8BEZw0XH7Pox1hh+W2E8j7dT9Gs/f
	 XsyR+BuxPTYoFRupfQ2a9Q/T8M+ddSfyAe12p2zYMQLHTz7kEnN6S7zqGNHZCTR/NmndF
	 FjpMuQNKJd2jB7SSY8LKsKYSOPUYJu5UmmVgy14eIV6ZlDFRvscEMrE6g6YHjXM/5s4DM
	 19KDFp+pTvv9+T/UAegrp6zpLdqIHtdYxotWwj4MvdHKwxLOjOgI4bLkfa1nhDNMhhwhQ
	 nE0xSqUoNTlB6u4nDEePXvB7SFdOrfVUd/xkZu/Jqep09isuMhNP8Kihm4jTzvpzcQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUWPb7EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602E5606A327;
	Wed,  9 Dec 2026 21:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUWPb7EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5661F00A07;
	Wed,  9 Dec 2026 21:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851276;
	bh=Dmtrivzo6L9X5H9UiwARIVdKZZvSdGwnSD69SB4Ssk4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jUWPb7EKg5seyTSfsJXUBD8c7BkPxrYn4s9d6r3OUg5AyiJn1e/Sy0FIf8fX30k/K
	 RK1wHrNBXwJPSxu40Vgr5ftaYVhEWME9eXWAu0i1qtjSvUXPErCqhmriPZEBgHPJw6
	 WUj4RolsmkQ4933F6vNv5BWKd+gQO+tWlK9xgShS5jFwqKJo30fa4L4R01A950+ymU
	 UdHoW/Deoa6SuaASYoyb6jsI8bDSNDJD/GYufuGq6dkoYNFZoj9+L/ZhCP6EX+1VA9
	 OUn4flKVH027TWsmQ0rZXk9HikimS3Ymv+7TY8k/GbI1JP4qJq7NnmoJ1qhVI/TGrd
	 RJbD3pvmtwjxw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Mark H Weaver <mhw@netris.org>,
	"Wysocki, Rafael J" <rafael.j.wysocki@intel.com>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling acpi_bus_init_power() early"
Date: Wed,  9 Dec 2026 16:20:58 -0500
Message-ID: <2026-12-09-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c3d35829-a4ae-47d2-a4eb-4f541c2f35c6@intel.com>
References: <c3d35829-a4ae-47d2-a4eb-4f541c2f35c6@intel.com>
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

> I think that dropping both 4c20b872f666 and b91ad39f29ce from 6.12.y is
> the way to go as they turn out to depend on additional changes in
> behavior present in the mainline.

Queued reverts of both for 6.12, and for 6.6 and 6.1, which carry the same
pair, thanks.

-- 
Thanks,
Sasha
