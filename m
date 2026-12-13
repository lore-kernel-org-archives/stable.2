Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182781;
	b=1KmG2U1MkEqG3wazkauSQFdDpcgJqQHmif3hRP/eyrFlsRB01Wfh02mnLSpA5lppv4uT
	 ywCN76UmNyYemAEWF6V6/52tRzfEBB4yfShbPGA0U/KmufloVDSDd6hNPawOjBtBhzvsV
	 uYc0yVsJXuYT3U5WQwCphIevjUq3IrZTr5Z4KnbNya7fApmzfFu/sr0aaI4AiBGhv5Ymq
	 oRs0hbeBAPN2Dy6zWdX8wty5u1pqqjIXNWHqBjF+RrrBBkpnyz2DgtHWzhh93KmY4n1/d
	 yeEZeH3pJSxh5eZVk7fvOfVaTb+pE2U5VHrmm+XG8i2w63EorqyonztevB1w4wpSdZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NGm/PP1HsVl5TBzC/qCp6pDI7MQxi5Sk1hXdGyRnHNY=;
	b=chINdwwtR+9Icwep+FVgq4et1mBaCkmdWF/7WKu9AGPfTBeee7vN/QwouiKUEbpRQ2/g
	 zX6cRwH3611HXtPlRpScbl8fhZKgiugOpEnWnW4DMOpSGozIkntdFsAiNH8qN0uze4eEt
	 PUtvd2BMX1LOMnvdI4UmLhHcVIAs3PolAr7ZGSOx+1c6p1kCsVkrkcgWJqg0wYZ+4sRAg
	 BUBpS3l+iMYJxjvCNECaSSybOY8sxtuxrmnLUy58UEsj3GSZiCUwllPF09ScEORxFEZiA
	 e3JPG9vydECJqMRM8Mr2NFJz0HUxHHU/x5xdeo584Hp2Vs6EKgJQGBTAi8pEcByl33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6eK9EZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9880A606A33E;
	Sun, 13 Dec 2026 17:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6eK9EZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD321F01565;
	Sun, 13 Dec 2026 17:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182781;
	bh=NGm/PP1HsVl5TBzC/qCp6pDI7MQxi5Sk1hXdGyRnHNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T6eK9EZo3ydlkiAOysf0AvZ514f8xjoSTauOMfSW3pTAuPK9K/s33etIC1zTwzabY
	 U1HT0tbznRelgHd4n7L6eWIG8WXj6TVmCfU3vwT0pZoxU/VDvYT9T6Tt0F4md8VE/r
	 CQgceXM4iprHQ3WpOSI1IgTxUBG/59o3tnP0NdIXmlm+Nzr/zKePGVOeemSTJ8YQ4P
	 wf32/ktwlhvKG/oWZxETVAdH7HzgyAAQBWzSsmfNI9rMh5azvknk5gTLrRcAe0Lom9
	 KjUUoSQojnOH9JHXs9a+XKn71ClQlVNeCTbIiERCmMQSzhIGiT0Wu9vS8Y7EKeyrmr
	 gaucWusc9cP1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.6.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 12:25:56 -0500
Message-ID: <2026-12-13-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181855.59396-1-ihopenre@gmail.com>
References: <20261212181855.59396-1-ihopenre@gmail.com>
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

> commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

Queued for 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
