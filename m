Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928046;
	b=w2fVrtq4i/nHiiQMbQdqGubrntdO8EUxh7jQBYz2n0ejDO7cVY4VmAaC9NJn4Enp+Ilg
	 HQ4DanuH10YjOp5USx1cLdbYuX0tN0mS4vSfDVHCesEW1iUFMHz+eDVlLADkeHPe6qWU3
	 rnGLLuvtEk4rjzaCYDvNq5dSDtkJyiF6Vm6/TN1XBB6lD3ELHmIFAHNaxN6pnvDffsLrD
	 tPO/iZ+Madg1Rfyuhk+U8V56Y0zpgrVAro2kfMV4U6Nuy04dh+yDzCvsc73cgtfggOfPE
	 TOvqERJTe0lBnnK/c6aY+HAmUvGBREuN+KG0xgZJq8hvMTfFYSQdFkhUHSNK1N1EJcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=guWrrvZFF9DmMmV1pCtGKZ9WfKvCTnhhCg98qJJsV90=;
	b=Yls9O+oMMSS+KYFKC2FnzHXtVgpe1f8Y0UjmE1xwtgKJsTLIkGk2Pqun+YvTKToWlcju
	 YygImF0HdgRZJeRSEaKYGsDg0IeOjwA/T7kIEUe/HDyrUZAHW2aPPZ4naKjgtiAiOYlLc
	 b6Wh8OT+TB9KA+Bv6VdYS35YmnucbH+Y80Lnx+urcPB60bKYOOT06IfSrlcPz/M55JidK
	 U1wdZglH0tOBZ6bkFWmteVxOgtVzDipClYo19xrhTsU7X1tXiqbVUS8IWqLyvbrZULTt7
	 5QNibPIZLmIxq426MM52tY4/NbMUNf9GO9obD55YMTl0qLRp47BqPEvj3Tu9iTBdSPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NtK/SOsr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C1C606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtK/SOsr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9F61F00A11;
	Thu, 10 Dec 2026 18:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928045;
	bh=guWrrvZFF9DmMmV1pCtGKZ9WfKvCTnhhCg98qJJsV90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NtK/SOsr7QtKVCbLEmMu0j9hJQfnGWeGNLaCzW2m3enzt/gCdO4IeKUfuG/IzNi7t
	 RgeRahl3uMhgyQSiYpfrIlIbGKWItqj8WXFqynYyoIQxUPdLv2SJqll/8opPJs3L3s
	 KdI2MvlJISt/7KcHM1D8vsQF0JEOxUD655UUl+rEA0WBjYF2ndBPIVv+rPwUL3+h1t
	 T3Xar2WAavKsiet8dAn4SQG/z3ZMvxzs4Buv5qyebO+3nDWHGjC98gnI7RlmZ83LMO
	 KyQMKoxjB+SpbPdZvl3m4AjoRQV1lXI11KyvkdUk+Rk30up97gJgkGXy92/8CrgxWX
	 RxVp6c2OD+C7A==
From: Sasha Levin <sashal@kernel.org>
To: kernelci-results@groups.io
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	KernelCI bot <bot@kernelci.org>
Subject: =?UTF-8?q?Re=3A=20=5BREGRESSION=5D=20stable-rc/linux-6=2E6=2Ey=3A=20=28build=29implicit=20declaration=20of=20function=20=E2=80=98kzalloc=5Fobj=E2=80=99=3B=20did=20you=20mean=20=E2=80=98kzall=2E=2E=2E?=
Date: Thu, 10 Dec 2026 13:40:31 -0500
Message-ID: <2026-12-10-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179690394752.33866.8895648695269674300@kernelci.org>
References: <179690394752.33866.8895648695269674300@kernelci.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /tmp/kci/linux/arch/s390/kernel/cert_store.c:434:23: error: implicit declaration of function ‘kzalloc_obj’; did you mean ‘kzalloc_node’? [-Wimplicit-function-declaration]
>   434 |         restriction = kzalloc_obj(*restriction);

Dropped "s390/cert_store: Allocate keyring with link restriction" from
the 6.6 queue again: 6.6 doesn't have kzalloc_obj(). Thanks.

-- 
Thanks,
Sasha
