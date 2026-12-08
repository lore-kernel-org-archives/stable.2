Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749316;
	b=zU0d1R8GiELvDqZCdul79hqjbiu9jOk2goHOPrfvmeFylrLC7hdpqATluPGdvhgTPf0s
	 1iKNXwmNyhXsE9x23DBhJNXaO5hrd8h+Ya2UpHqg6lfohR/FT6f3jSY7cRay9Rtol5JRI
	 PEFIMQT8/xhqT9YJfot2mNBK66pPHq+gaJjrVL79e9kH0WMRfeo+ltXp3ymJ5NGxvYo8c
	 y04C/rthxZmVHIlDJrpgIF1paEJZgI04pwzFp85aHWp6JHUVz4l7fy5h8NXWBUtnz1dJz
	 29y0xyWaMSvFXYfpnG2uhDNIhemkRc5SZbbCRBPDcvvkhrWbDDD5AIq/bbmmwS3VDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SVrYIvYTIo8/oA0LdCnlHBc8aigWigIz/0Ed2GDasKw=;
	b=XNU5P6i24MCQKVwrgvfQC+2iY1K6sRZ5HVtQrLu+f7DwsuI+gjECmXFMZqF1Px99tjU4
	 3yUZVc98ausz7fcb2MI1MBaP2pGwRxF3Bw+MwOfMpYj0oaefyxHF7epx0oRh04Bi5WcNl
	 tJw2v6dfE4ba7ALG3Ek9u+dQH5YVTRrc9qX3GYUMk9jtZTJAKMnYwigYWNE3F/R7JyCsl
	 861UdSEXQBBa2g23ESwvZo+OLWCPUMQAgmb1Vhg1IWJxbHzFYjmDhyciHPyMq9BbolUGI
	 Z4hnFhlg4Xw9QcvHY2pXflo5IfZfUGe5MtgMrcMzbrqeqOnDxPDCWmjrdW2PVSjKXOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g22xbnrP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1F9606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g22xbnrP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7A01F00A11;
	Tue,  8 Dec 2026 17:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749316;
	bh=SVrYIvYTIo8/oA0LdCnlHBc8aigWigIz/0Ed2GDasKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g22xbnrPyAiIre09NzGvPa+AaSH+JnX+ttIQZiv6qggKWDT7bB4TRgMM0fI/+PjFY
	 vkT4nv2kb1cZSpARio5QnUU/jmqaShtw7RZV3lKgOXkKky1r/zApXbe1VJLMNLQMcX
	 ZZew8YJbG/XyfncgdSu+6SVaJY3Txom/QoqJLGiJFRHt+C085DgEcI/6VCbPW1Tth9
	 oY7qdHxJOBbPqlXoupQzy5yaPPnTusK8+vV4V1wnJ7o+wwSm5CBCZIyJEGKAAmJBJp
	 BV79cEtFm0fC4WWptH9k80AtPKDQwvZSREhCqaaWf3BTwJrntB6kUnxzgJVajCXSHv
	 zakwJtEtNTC5Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	zhiyuanzhang912@gmail.com
Subject: Re: [PATCH 6.1.y v2] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails
Date: Tue,  8 Dec 2026 12:01:26 -0500
Message-ID: <2026-12-08-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAPzyDVAi-yLd3BO-c1qTMhLA0RB2Ah9hJ3mBhXt2Ovqk=end7Q@mail.gmail.com>
References: <CAPzyDVAi-yLd3BO-c1qTMhLA0RB2Ah9hJ3mBhXt2Ovqk=end7Q@mail.gmail.com>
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

> commit 5158f371faceb185235ba42882e67a840cfd7f48 upstream.

Thanks for the resend. The same backport is already queued for 6.6 and
6.1, line for line, so there's nothing more to apply from this one or
from the 6.6.y v2.

-- 
Thanks,
Sasha
