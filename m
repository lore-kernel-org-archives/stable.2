Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219352;
	b=oLUzxepN4Ppk6aLR5AU27Dm5gJfOWDdqTawA/kyNYvyEZdVqay3wOiW2Qw+CI/4F1JS+
	 uJb9Ou1whH+uZ5042LafZHEoPT3A66WTxzq5ebxGksAgxKGwHEhTF+vVKUmVC3vTiuLOM
	 OQY4un8IvCAT9Wkogl9l97+WGz8Xrzamjaq4rYFW8KHcp4ifM6IG731+BwpcO/ymVYZ93
	 2vJhzNPo0D9GOmozMj+cu5VpJrO0Sj2Pq0ZyTWnkfek2L7E+xEJ+wY3+2EGyzoZb/5SZK
	 g29LqX9456Ou2FLpYNYHmEIg1bjgfsCVjPkq+LMVBOel2tRFe61/j+43pLjmnI8YZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8sDi/XTLe3sDYUYF5ZAFhJCwApy6m2LjxGKVUEdyb3M=;
	b=rQyim9sttkk/lt22JzJBH6jAivkvzsIPW3Sd9iXOuDFyaAYtzeiKzE5/x4/G1jSeqrZt
	 aYAdzsl2RCUUv8Yfl2y3uvwFpk3JmoD/6VB6i1Gf9yyN8Y+ol5Z5EYyWvNxSuw8W4wPoG
	 U+WoeuBUFuKoTrKvHtNSksTdF165fDLAksZdNxbDrFy9rDpMuXJ5o2U1I5oaYVpdk9oZO
	 T9knt1LVG6uodV6ts2ZtSqgMKEoGmd2AyMM8Dp0st1ajKOylEpGDxnFm6xt/sjpgy5Qyx
	 Nj1uSfbdyFIFlQHrcsADrZbEZBl6+lADhsz65S5bXOS7DdVeSFQSSmvZ+EYgvyBXlyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjOOLj7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D62D606A681;
	Wed,  2 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjOOLj7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9D341F0089C;
	Wed,  2 Dec 2026 13:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219351;
	bh=8sDi/XTLe3sDYUYF5ZAFhJCwApy6m2LjxGKVUEdyb3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CjOOLj7x5gAbtn9q76wOc8amu0A4exyZhG2usAgWYvgK5pYe0dYhxpJGbUdY/pzIq
	 qn5j/WvFLU0cYEbZJFqCl5CQPYUYrqiDD5e6rNkDlWqO4HMlekH9nYIpq1ZVa1m6Y4
	 LTaBZRW97sBiQVI4u1c7OHBty5AJC0W/yez2/Nqb65iTBzUc+daELcE8j/KRgxUxIS
	 E7u4teaEeV8gRZ9xj4pbnX1xAEgkwnVt1jgxcXHmLqOpnzYPPc/sw4k5jYx/RGa99k
	 euTptikFORXw08PZjYuTK4nJ496MEiwQHp8pl0U2hnwYHE9c0ClRRBn+XpNRF/vC/f
	 It8Pl9Bp3FT1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	jjohnson@kernel.org,
	quic_lingbok@quicinc.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: Re: [STABLE REQUEST] wifi: ath11k: signal strength fixes for 6.6.y and 6.1.y
Date: Wed,  2 Dec 2026 08:48:28 -0500
Message-ID: <2026-12-01-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CANTW0ypcrw2+BAqVKWQ6BOY2eUDK+D47aXuO1zuwZ1VaYwyvVw@mail.gmail.com>
References: <CANTW0ypcrw2+BAqVKWQ6BOY2eUDK+D47aXuO1zuwZ1VaYwyvVw@mail.gmail.com>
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

> Please consider these two mainline commits for 6.6.y and 6.1.y:

Queued both series you sent for 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
