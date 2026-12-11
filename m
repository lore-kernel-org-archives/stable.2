Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015402;
	b=nJp8PEPKcL1rxeTFErKBMooUKRNHcVuVAoJW2fdT7VP0EHGmXaR3sKdcLLxdUPt1Bhnb
	 34HFnYbXJOHFsv4R9xkCmjp/jGXUoISKvelGUyxjyUNQcZc8HZdEkyhbgA9YKHUzspkt5
	 ZGywzWgXgS520sk2wiHNHGXpuGdj2FTZEUS0c6Wmin2bXDfKnsYsFZs/CXHlC1kd1sjkZ
	 eVlIIA+qNQ9+R1amaMcM9wcKBShhe2OMSePmWvJg1bomdJuc7BUMYhBTkbXWnx7seDDMX
	 IEyHWIaXV7kqoWs6mlxONcQG+xJ128vhGcjkd6RSHM86e36Ejc4KfKP5ZipqfWu30tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ktcx7e7glJFIcpnA655va5zIjLgqLQNF/u0OGiMqydQ=;
	b=Fa5m6JMoB9fyZn29R/mR1yMG97Q/0B5rXDD/UOr9OX8Q+AZfoWYHsn+LcpJavkrasrFB
	 PFGdAyi6QanGYQyHj6Oj2LPBt6tRyCI/kVRpnuMcJW7dGSmyCv9XEz9depsMrnPFQkeUB
	 QZTq1iLA0yVyC+JUcPNnBtF2iF/h3I+tt+ETw3K11w4JWkzuDOPOeWrEB03uIng/5vhYk
	 jeIWO8zaeQnH+nBptbCuJ0Jh5QVeMg+sW4SIo15AqJd7S8AL2JMWU1Lmr8vrsUwWHUcLA
	 HYtAK6Me+SJGdb4APGbsuTfSk+pY1njW3yHJJCFU67wvYOEZ7tYwYp8a7ITkoI+xc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7aPWIxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D51606A330
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7aPWIxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3EE61F01564;
	Fri, 11 Dec 2026 18:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015402;
	bh=Ktcx7e7glJFIcpnA655va5zIjLgqLQNF/u0OGiMqydQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B7aPWIxWi057FG2CArCJvdZHHxKqLThiq70A2q1Ys/4mFHcuoFkHIGcDasNWChVkK
	 Q14lqvaVjVXDN4sPkmvSxHYkUHj/fN3UTT5sarFDEyAykK/UTZV5s/WUuGkLXUym/C
	 E3pH/qKqGC/MWPY6UQCu7It9hypC7RDBMLU/5IbFjrDfD/jkSajEC06tCVGv+LKEsk
	 DfJ7fWOTmY1E0dEyhlayHFlXSW4/iw88DYTp33qRgUrF9JTIXbNwEOY8KGn8g0thMl
	 kDg1Ha/CTQ0/V/I2PPsnErOZOfX29w1G2eQfGnmTZVfwQd/5okFDtGFJdKrFNZg2gC
	 eflhR9vKq/dhA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Yao Sang <sangyao@kylinos.cn>,
	inux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: Re: [PATCH 6.6] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Fri, 11 Dec 2026 13:56:16 -0500
Message-ID: <2026-12-11-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210213718.92823-1-d.kandybka@gmail.com>
References: <20261210213718.92823-1-d.kandybka@gmail.com>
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

> [ Upstream commit 72ece656abd4de8645a421fb482d7a11e6533a45 ]

Queued for 6.18, 6.12 and 6.6, thanks. I dropped the CVE id from the
subject so it matches upstream.

-- 
Thanks,
Sasha
