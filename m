Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305679;
	b=fg6ilt3fwXiKgjE9sH5ejZDbD+ofg67df7ItC9ApOIxCFLZIOyLeAeoUKFAXnZ9WInkQ
	 UZca7HhyagSvmc/JwVGCZxSIcdOOpLVRvsrKD680RNZoSPW1lH0xzmLUq0NhfTd1bupVP
	 pnfxLOXUTvTGkYyO1VxkB8NAqnpWgawHJo2R7DcMS8YUwavWO3pYA+8LqVuuCafLpkKhV
	 1Wr9FxE8aoKsM7m1XYfFBdRUr0MbdIsxaFGsr7BZ7kcee4SK+1Ht3BhIVk2B4LjUHJJlX
	 IELtCA4cJAqc6Cdyzl+fy1iJI3MVUPG43cFDRBE/ObbNMfttSy9cK/otuwGIUzE9KZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ph56sQ10Mw12z/o6JE5GB0kXG/0nw23JKwubStOGTNM=;
	b=fPauLIymQVnfTq+NrpkHfarCJ6hO0UIeGt/DM8LfBlnQ3+heUHPXLua1NcLC4biy2NCt
	 lt7wJWM/bFR4j60tElAbHVW47489qlWDquT6iinCkYDzufpfFpDZ7LWroQRN7k/BQh82f
	 GGcRCkjQlDQCkDvLANwyLXe8WGLqYWCVRxYUecpjFv3A8J6Hhn1HiVZy7F5jkQEFSAiC0
	 KvihmQHIleAJI88oAxAHOep7lRTL6rUXfGotBtTJhQ7PptcGQf0zwf7REZ3LPgiBQLCRX
	 AsQUi9Twp6GK9Fp/XEvatbdRFAycXNzzSzC5S3BcdJKp6OuQL/El+Exv/ogXEXhJ13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxXOQOJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F062B606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxXOQOJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3BF11F00896;
	Thu,  3 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305678;
	bh=ph56sQ10Mw12z/o6JE5GB0kXG/0nw23JKwubStOGTNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxXOQOJyYmzccPf+erzXBtTfpPXmZVA0LpzLscmVfn7Zhhp1AoShpLW11GRuYq4pM
	 FNVrtBwqk8wZ+BEXmAJFhyOWBUFoFD+Qsrh2WJmhpGhVD1tSOKqfEh8XM9IZmHPfyt
	 3qcoGVmzozqoB/v4Tu9JnsP9V1yL/cRgttZXcHhy+lt5ZawXa/mThGNw78JME4qB78
	 3RyZEP8doNepqVvyLbBrgCtnUzwrD3dLZMGOr4M4WaSUV/1rUiqpHNR7F4W1m3ZqM6
	 Q/m2w8rbDMMAlzXvy3VbYLG1GumO3yEhZqmQUpNj0ztF0nU3QfUjhu2v26ETgFjUKr
	 nINn+qAGoUA+g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Gyeyoung Baek <gye976@gmail.com>
Subject: Re: [PATCH 7.3.y 1/2] accel/rocket: put IOMMU domain on BO creation failure
Date: Thu,  3 Dec 2026 08:47:32 -0500
Message-ID: <2026-12-03-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202143107.620649-1-gye976@gmail.com>
References: <20261202143107.620649-1-gye976@gmail.com>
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

> Drop the domain reference explicitly on the BO creation error path before
> freeing the shmem object.

Queued both patches for 7.3 and 6.18, thanks.

-- 
Thanks,
Sasha
