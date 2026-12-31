Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709941;
	b=bmdvw3y+9ASCK6kiUmRwj5BBexR9Z2q2bkg0gCeKDQt1BA9gViSg+UeES4Xn6Ww2xKGz
	 1vCmQWngNsBxDSD4J1xloGMmYwDqAEGDiv/6FYstf4h8JzYVccD654q4Kfvj73nZ87fEb
	 XzVvxVZFjJEcIQKRo9SO8UmLW+Kp7xwr6wa2g9P2GQqVbzu8JYRtGF8WBsxuBEiU/ylpz
	 I7k/U0XQmdBRKbsBVvTxL68Ohi7kZhSoSfL4iixpdFXStr87miRc6daqe+eT82evZLdmO
	 WNjKDgRwOMeUFza01XsZ8Y2vDtclW8m5aHv7ov9XIiA8pSCcKOeKFlW9uWKU7JXJZCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709941;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SSJUhd/vxXVYr3pq7hp6a/MAqtPh+bDYO8myh8R53WA=;
	b=xV6dAhK8FktMXIqBH5b61wQdEVNYyl91lTkFfakTw/DMS3CWWxBXuOe9qqJEPBQMf+Ml
	 hQcj91DxAPcYSMdtq/59R5vlCr4UbyCluMWd9l1Y1ajwRIMbk/EQDi/jZL8rpkm5Y614z
	 Nx+K9X1aWtH24OJCTv/uJP4WkmRIIyydeWSjbloQL63PI9AN7SZZTQJJyJmF6/G3MefeK
	 55xpQTn/r4Ycc/skV+zGgMYZqY2JIDacqq5VuX8SwZaTvJ5A+qNXpQexodBxJUwUZduPU
	 wcP183B7jnl1Mp7JLEYFytzHV7kRwHyvaZrXCZuFfcb+CLlCVPVlV+YIDlPp5PGrJxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XfIuRyvJ;
	arc=none smtp.remote-ip=95.215.58.65
Received: from out-65.mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF595606A68B
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF595606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XfIuRyvJ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SSJUhd/vxXVYr3pq7hp6a/MAqtPh+bDYO8myh8R53WA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798709938; v=1; x=1799314738;
 b=XfIuRyvJHn0uV86kAH5sa+PKEvuewvhPpBu6DP8mie4pmVKKw4NwQ3+Nmx/yubT7WUO817m+
 BceEJHKK9zq6ro6ajcAdbHkNJQlqI+l/cnA2PEtxul5ZqW/FjHLlyx/AWETM++KDxDGQGWsN6Dh
 HuFWFYYClBhTnWDcbqsBV0WM=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0d43a62ffe13d33b;
	Thu, 31 Dec 2026 09:38:58 +0000
X-Mizu-Trace-ID: 0d43a62ffe13d33b
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: xiang@kernel.org
Cc: chao@kernel.org,
	cui.tao@linux.dev,
	cuitao@kylinos.cn,
	dhavale@google.com,
	guochunhai@vivo.com,
	hongbohbli@tencent.com,
	jefflexu@163.com,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zbestahu@gmail.com
Subject: Re: [PATCH 1/2] erofs: reject invalid physical addresses in 4-byte extent records
Date: Thu, 31 Dec 2026 17:38:44 +0800
Message-ID: <20261231093844.1488792-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
References: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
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

On Thu, Dec 31, 2026 at 12:40:48AM +0800, Gao Xiang wrote:
> It seems
> https://lore.kernel.org/linux-erofs/20261230083850.696126-1-noiroao@gmail.com/
>
> describes the same issue, and I think that fix looks better.
>
> I will add you as Reported-by: instead, thank you for your report.

Agreed, dispatching by the record size is cleaner than validating
the sentinel value.

Thanks,
Tao
