Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219373;
	b=ECqgzuECDQdpdOJHTsyJB2dyswmohJWuM3YyUBmtIFXJNu2Dehr0U78sXjFCV4sID8EM
	 BI9Zn7yxGGTCTeMVA1O8fr3fu6V8HobXREOII1WZgu2cJniXBRKNg1tU42qnUy40FzEUx
	 3LmU8DttFVEs1EDxfhknwBqonX6ltbf1SEWKg563pDBD2y+LmdXBZuhJlZhfhJzTF3gRZ
	 S+rIQHSl3SajTNGYtLRb9xIQYrYsMwA/er7OoPuximgJo7ZIBAkXKeTFZud76dEZV3nsx
	 ll2NHYQ1ewvlGAojBrW2Eh9fofPuGo6q13k2EOOcSNvFaBhMIcn5s95RU7L2ZhNAlLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=k5oIpbnEgApRpqzYvo6ff4Wo7WYgq0nJmB/qWKYEP44=;
	b=iXC2E+XBdJlIV1s7doojEqrJpLDG5hGLMjTrvnvgqd36lqt/xC1q+h1MDsD4+yUtLWXc
	 2bwiqtU/qE7QTwPfRbG3KzHGJBntcTlQBwj+UC/VeE3oSPfsumHH7L1+y/1H9MvsokINj
	 hrNBrj3TcICLy94fUKEF5SJ3Snv34l8aL01EYGzVDl9/5b7cMv4dt2YmMsu8FmSR5UpbB
	 Iq+F71SL5l23+fLntTSSYHRPKC/vbw6N9UlNCQ3BO7cf0W9+3jsLiAnesEFAmKXkHEZgv
	 BDR9RQzU43n5BrAz8kYNIgQdOD849JGMgjmYsA76ZqKD8UBj1My/poJmX73ECdNlZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9vmP0EC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF8B606A6B3
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9vmP0EC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3524F1F00A28;
	Wed,  2 Dec 2026 13:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219373;
	bh=k5oIpbnEgApRpqzYvo6ff4Wo7WYgq0nJmB/qWKYEP44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b9vmP0ECM9vJo71n4DaeIcKaUrL3XHwC98QocNnh3uB4e5QgTrPvt3DR9gjbS868S
	 A6L/0l5rsXCQcvc/v81Ala7WdlbJO7/+8M8gBbUw8K4fd17xEzeBrv+iwDEpejpPAL
	 TqeOqusWcATeJrGrr82IKxMv/IZcsSAdzO3EdCYcspZ1bZGAbxtnYKkYITU8lDopj+
	 mRy0lk4HyZ5J+vfhvqRKxoeaa4Amm6FWGx+33abtJUZg2weg9XoUsDGAGVbxfYHnW2
	 DOHVqCUM66Ms1q2wV6PXFnBCtFCd2Cv79kq/gqCGB0QL/BiusnGwg1qH+AFYcBZ93R
	 HDooCFQVmcQyA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Brajesh Gupta <brajesh.gupta@imgtec.com>,
	Alessio Belle <alessio.belle@imgtec.com>,
	Frank Binns <frank.binns@imgtec.com>,
	Matt Coster <matt.coster@imgtec.com>,
	dri-devel@lists.freedesktop.org,
	Jacob George <jacob@by-ai-for-ai.com>,
	"Claude (AI) for by-ai-for-ai" <claude@by-ai-for-ai.com>
Subject: Re: [6.18.y] drm/imagination: Set scheduler timeout period higher than Firmware timeout
Date: Wed,  2 Dec 2026 08:48:40 -0500
Message-ID: <2026-12-01-1-daily-reply-0027@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105557.1adff2f59bf0@by-ai-for-ai.com>
References: <20261201105557.1adff2f59bf0@by-ai-for-ai.com>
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

> Please consider this mainline commit for 6.18.y:
>
>   2224d6642136 ("drm/imagination: Set scheduler timeout period higher than Firmware timeout")

Queued for 6.18, and for 6.12 as well, which has the same 500 ms
timeout, thanks.

-- 
Thanks,
Sasha
