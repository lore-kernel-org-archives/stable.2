Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043643;
	b=OMbvGTil1VCFhEB7iMUFRKJTd201wBm1fsrnS8WjSLb2ZIkLO+KuoVkIJzEMWydlFhTO
	 mQQx4u6835SpkWCBvaAkaPIszxza2g3WiuCX1JT+kkSFe+8Tp8lLD2UF87bj9x7k4L6d4
	 Gs7YNT8FxyLRdrCtD5oNE17x1P72EnecVyM6rrZ5LU9azIJBCpzlVtL+h4BGTc9PvrU9U
	 8ysPIUCXEo5P1f2JFXZLKqYWn1tHM4zuRupC48cQkavUotwCJDr+Dl1qpQnrjXR6LL+rd
	 b6xkTGEHUvGLX+CiTShSD7TynhT1hs6XFpoS8TSrTYkarPFfUVpfu98tG5eAR4FgDAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=NRt5z+XZTj3WrlvjvMh5YE7yE7g5XC3yBkcaXq+b7xaXIUJIPhhwLDvOC6Fwij+7Mpkj
	 9rnNOJRqvJjpFthyT7/pADH9ijFazRcWuZyOz8UNKdiJqi11mMbGFcPRACJIsPxFsoK+Q
	 gA0U26DtJSJwQ8MUOX9c8jYNX+n1hXmXo+9XLNz0FWbjIR7aqi90PcM7v8DvQ2maL8Rfp
	 WDZ9aJbvKVsPdRH+diaz47XOi7Iz5ZJyZslZb1GPM+Nu7fSjSdxy5SE02B8t2ZazUxh7D
	 aqf3EdS0N3nJM1W8RlLHKD/z+3daWZJqbBghcNJ0WFwirQAqeUBP/K4YvbSYymDcjTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWH2WMgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C14606A31A;
	Sat, 12 Dec 2026 02:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWH2WMgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88C711F00936;
	Sat, 12 Dec 2026 02:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043643;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KWH2WMgpgvWd+VYYL5fbzrtwKppGrTLmO7EcufsxY2f+wiXPrMfLTzZAToInYkwJK
	 7LfBqU8KbtuINK1XrgFqDJ24+dlPJaMUykV4keCF9DUv4mT5R1fh3WT1h3nqM7R9rD
	 6NEnF39ha337PvvRswH/0XV9F3Tnh+XyGHUyIScn67agz/QZeQyLTSZn3BiB2BwLkd
	 v2enmo1qVA41cO05Q+gO27Y7SPjBwPme9JTuppeoFSidPpteM6pYUpxIIvazI1FjnQ
	 Vmq8FYeF1geeh/dvWST21BigT6Tbpa4hb2uRxhRg8EK0itr9G/sa+dpC8gyQ7Vr12N
	 0lWwInmEdVeRQ==
From: netdev-bot+sinfo@kernel.org
To: Ziheng Wei <zihengw03@163.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: slip: require CAP_NET_ADMIN for SIOCSKEEPALIVE
 and SIOCSOUTFILL
Date: Sat, 12 Dec 2026 02:47:22 +0000
Message-ID: <179704364203.3307.15513333354931904950@kernel.org>
In-Reply-To: <20261212024306.8691-1-zihengw03@163.com>
References: <20261212024306.8691-1-zihengw03@163.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
