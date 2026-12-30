Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663519;
	b=UnumgJYIfwLT7pqIi3K0Jky/CTloeYKNbdh14p+tB8j1R5D2s8ZJQdhFHV6NbUknDTQO
	 YM56lbS8+cFoS/WqkRD1J0oGDigzG7PZ3EoHE9leb4PJvOjabXA6ZydCXsolqlwWA96c0
	 2qssXJsmuTWpPuvEFfMDFd4Uhj7ob12hdJ6szWOeVpmvmRFH3BHgRrxIxeriaZskgUNdf
	 I/nEn0wD3/xsVkOwVOVKNHhoEy2OgME+hh/fAIkTRasdH5SfqU34fVPZqOoOGDAj1OYxT
	 ausLll5jSvtwq7GRxdLdiVdIDjwEl1/GEuJbG3trkI/+ikxCK8jLQJt6Vbra4LGzWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=691ye1m8iuf4pEdKTE5m42z2oP5g5VR2bVSyvkBc1fw=;
	b=jazU0/e1Y5EuIPDcjmLwRaV1vavcHuOC4mSwtxzYUYn091egRfQReGV+ZzT2SSV+7zGU
	 FqCeMFAP+ip2B8zn2rNNS/eDt9oqPkhpgs/RqUWi2YgBBsmSW0mHQCDFDmFTiWGMn5jbd
	 aKisO8RoSKjM/PW55+bHo/CQx+UKbeW4CUzz/A6luzuIhU6MupVa+pGXVjlspMu78njZe
	 7YLcueACzVH38B0xM1r7hWQ8H672TnEGpMrMcBOLSo/EDFgYxaJJgxqhL5l5DGG10Hvw0
	 9/xKBvgn4Dpc333xZt27pU2YW48Z1FIpiujVyQCidrB6n9aIjWlv1N4jmy0YZYyDyhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrgoZrXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382AC606A697
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrgoZrXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552D81F000DE;
	Wed, 30 Dec 2026 20:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663519;
	bh=691ye1m8iuf4pEdKTE5m42z2oP5g5VR2bVSyvkBc1fw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VrgoZrXTfLD9b2y+bPdXbiQz+zBUcA5ZZY1cZDmSyQhaB42aWcPaNJiGjcG1GYAmT
	 L1sQ0hXeh2z9cfAP5NeR6Eo5tzcQ3w4HNNWYDpYfwp/3qol2ptFCjNZpRQ2VeufkQ+
	 xdN5HvBiSQwDor5VDTCbkJ/lKDP/PkcYIdvgNgkk4xuhjWfWevmnHkgYkpKnBHxyqo
	 YQVfhJMtEpAK0jB7bV/AAEeVA4GUczdaCGbmOJjWJ4W1G/nD5JR4PZUkBp5WGXMNeL
	 i1bSRGhsJ1Mo6eysEXGiWR+Mf9ooMsLonMHtLvIjE5PYmutp8dDlZuBE2iS7uiZnK0
	 n6ychg5XXAFBg==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Diego Oliva <diego@bynar.io>,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: Re: [PATCH 6.12.y] smb: client: reject short or out-of-range FIND response parameters
Date: Wed, 30 Dec 2026 15:44:46 -0500
Message-ID: <2026-12-30-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228182254.440981-1-mkbund@amazon.com>
References: <20261228182254.440981-1-mkbund@amazon.com>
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

On Mon, Dec 28, 2026 at 06:22:56PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 531aa4239b0d80d7146b102b98f7aa7da989ccdd ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
