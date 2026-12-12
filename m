Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105734;
	b=mrGvn2tb1lORyW4zKpXAF05O7FbhOwZ4VAFeDUMIMSysG4N8lX6RcqgXU2FXgRo7qzSW
	 VQ9FrSTEsKKgkZyOo03Db4A5qB9LnQKSGh7U65896BF7k6OpKYwNpU7EkEI0pt5Cx9X93
	 rEgH5broZt6GipsjsrM/XSq4vtRxZSPYRR7/I4q55FraFQzzQgihfvQ1DgBQiaZSPBKSf
	 eOmLOHnRv6PhitF4jAmheen3C5HI0iJGqwO9IDt5X8J5beKW5VZozRjVuXnXQclgf0ovI
	 AhD8t4x8U5LhhDrajxHHiBUF1gibziZ2yspsdjKJGgkldGe15CK9DIpfwdIoQ38Bazg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q/DvsCG7Bq4YSn+D+piJ1WO9dJIQ70RIZpKDI0XEsA8=;
	b=UGTmMlUncTP99VARsTdS/0Bbu020adfMVliPDliXTsdOcLYHVM7d6DYieLXKrzVHm+k7
	 6EA0UrmtrHSptL0xvfAYTJl4qrJuVSeVQwGKb5USD8Ei8a3zvyAIhC+CxYZ/muj7kgdDM
	 zSR+iBh2bxvCHEB6rL40LcdZSqArOmWrOqIJKkZr8Im0K2TnBEAvdFN7ppeb68Ckldc1G
	 a1FGlSutxwc8cVBgkgA8eFNWPCaFT6QCLjdEgY6FjIVhMKjiCH/JRZ9f5OlumbDqFjJxB
	 BD2dtMX0mkKKVr1Fo4WcJJBr0SBjIHsuLjDfEOJ+v3M2BXKOTCkAe90jWjSBxGROWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHuY1ve1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91E5606A681;
	Sat, 12 Dec 2026 20:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHuY1ve1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C027F1F00936;
	Sat, 12 Dec 2026 20:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105733;
	bh=q/DvsCG7Bq4YSn+D+piJ1WO9dJIQ70RIZpKDI0XEsA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YHuY1ve1dA6NSulUW8N3D1vGdzFi8K4Cy0SrSkvrRg/4KEoUC2GyY2/nV1SPrUoR/
	 sTBgquzowIpUJNkyzDRxAOCBME9hJa6XKcH8DDbPg2G+O9SjZhGdPeoEJkCuy/U2/s
	 5kGi2lmtWLq3YMAavCHSK4dN8jZbQDL2azttmvoRtHypfcmB2Ii/sS3erkDE7UbmjT
	 ZeQcrfjCPqSqbm1NR/Ren/M8oQb19Y2Eu52VYR/lC0NhyHBOhf86ZZHijB/y33rTo3
	 SRzzE2qoDK2MXjbFFXOYjE69QmzQzET0Zc7NiG5tA1nFekbMiT42CkK6KJzXc+c6YP
	 6+WFkKbIwAH2Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kyle Zeng <kylebot@openai.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] netlink: reset skb headers before unicast and multicast filtering
Date: Sat, 12 Dec 2026 15:01:47 -0500
Message-ID: <2026-12-12-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-netlink-filter-61-v1-1-fa758a05c754@certik.com>
References: <20261211-netlink-filter-61-v1-1-fa758a05c754@certik.com>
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

> [PATCH 6.1.y] netlink: reset skb headers before unicast and multicast filtering
>
> commit 8bf659bd54e1f00e34cf5244b1d289c506fa47c0 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
