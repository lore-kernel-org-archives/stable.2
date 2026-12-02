Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219350;
	b=r2SZ4E0QQDPR8JPPRTdPc0P6Rhs8+/vdoEQRY4owoucLQw9m2nS2wBXn5oEMojt0kXlC
	 F8fZpM9Po/puhJyXRaUaQLInSrTxitQPe0/j4QTqmkseO6KxbM4QvltW2y+ySzPO3/jbR
	 HS60Ar/3q9t+1k1unQHARCGILDliZV+nhuCvNixfMyE5rrVYKNV7nWlU0D6ChCG1ZNjGX
	 ZmAa7w65eYNnoih1pCBgXYGSeF+76JwWz06EC6tXY1ZbULg82HGTXMcWrhpeCCeATBSjD
	 T5bZzlxi/hQT3bKSO4tJTTHIHBh28dj8K6ZP/QSkETaGsftGvQYpCupTNcjS3PcFDtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4IR0NqVwWaLhv+eLMfsAdJEDWUt9ieldr7TahBVP/Hg=;
	b=GjEWoEpRnr9ppFnBGnvAyvgRyUVaw3iXs6x1D+/vfUJgoPcT3Ya/kxTrbs+AxaOxy5zo
	 qqTEckPqWtj4dhTj5ApUde6BDIw7jA4oH22+fYr/Lv0wA569mL9NDkirxXC+cMlqDcxuq
	 llkNcIGawXutOrEbF7fZnywvvcQKNcRZc6nVQLX3oDd/SBX51QiTN1M8aIibUmrEIrinb
	 G0gqmUEB5tlVk+LHYEQIq1zEh0XP3jiCy3p13yxr7lJCldqsfY7wSnZ+oVDZ2WmUGcogx
	 0eaEb8RDbWiJePD3lpXpv+lzo6sjclf/aGYoMT3BNLsfzKFom9BMb18rLiCvJpR/xXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLhnP3Jf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56A1606A322;
	Wed,  2 Dec 2026 13:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLhnP3Jf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EF01F0089B;
	Wed,  2 Dec 2026 13:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219350;
	bh=4IR0NqVwWaLhv+eLMfsAdJEDWUt9ieldr7TahBVP/Hg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BLhnP3JfddNwo1JIuTnflw6n3FT2LBEzzyFoo4IrrFBKBi6nhGAhPrlaZYpX7RCp1
	 eWnyyrUCy2SUg8L3QdGgMR7VgkshW+CkCnYtjs+veABcNKUEUwNIpc+6ZCrMqnAYt6
	 23U0u40cnVvs+HKCmz44a8YYHg/bmdHN/EB172dqqi1x46L88jFrGrCU3QRjO9u2F9
	 VoYy1DLJWSezAvZuGlryR7LZkAr3vLRIePgpxDs1TiQqQRalqJ/h30CkH9+rWtje+f
	 qUCl4dszyZ3y5BmiQ0cGzi154bP8gumMxyXR30Rbqx7DpLt80N3Tdhx4+/8h6wEv5t
	 Wb4wCJk0wORbg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	jhs@mojatatu.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	toke@toke.dk,
	victor@mojatatu.com,
	Artem Dinaburg <artem@trailofbits.com>
Subject: Re: [PATCH 6.12.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Wed,  2 Dec 2026 08:48:27 -0500
Message-ID: <2026-12-01-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130182220.37645-1-artem@trailofbits.com>
References: <20261130182220.37645-1-artem@trailofbits.com>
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

> [ Backport to 6.12.y: context adjusted in codel_dequeue(); 6.12.y lacks
>   the upstream WRITE_ONCE() annotations of the codel state. The added
>   code is unchanged. ]

Queued this for 6.12, and the 6.6 and 6.1 versions as well, thanks.

-- 
Thanks,
Sasha
