Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592267;
	b=0tHq5NQiKb/pfEsDe7TijvSb6M1m2Pt0DE2csOfoxjB87AcTkRrT+x3+ZFmxCQvVglkd
	 iSixJ4I+mMuBwHCY/TzUlkdMrLl7I42vnNGKKXQmeoUze+YANnDqbzq81yFn1lN/UsLoK
	 4i6rhAmnFfIX+/KjrCpHKvOHHzSln1w32HxFOyTgosjNm+zAEFQcSb0t+hBEVA70bv9gW
	 4AoXYt43PXp7RO8kvyAtNl442NvL/XJGxf0XdPhHQUUKaLEUAX2CPpWx0pJ9/o7hDjJpC
	 HugWnPDGCf+1AJrBkOwYZD3jp/wdmqyxLWTIOwqDk5u0VpRWYan3vvNX53ZQvDUrgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YRaf17heYzjXNxdSU6cvka4hTSJx72dQLnerijqA0hk=;
	b=rxvSsvupk4OfATy/j/0Ba1TY3ZdC0GqjLzQeU5i7LPDHR5gKdW55Qw2EfbC+I+9HUQj8
	 YX1c5EtpKlwxrP70h1IDAdhcwOVM9q6ybOdyLLJ4CcBrA+00GihQOwTVCfPB7u0s+AmbO
	 XWxWsPNglG9RZzNi/G381p9YCW60byft6OvDIWi4ukfUecjCr1/0Hf+dVSJOmmVW7p+DP
	 VjWu8lqbQ/BCu1O0LQdh2sdP2VWNu/FLhUPg1rjyMtAbmMdpNkj2YlP/NRm8E0Fdq+7uH
	 cCBq+hnvTvckAEyPbyONPfwiusEP2Tisvl9opGmQhatVxfKGftOHKYvfcSSsnHbojnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frZBRoZq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E66606A333;
	Sun,  6 Dec 2026 21:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frZBRoZq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389E01F00A07;
	Sun,  6 Dec 2026 21:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592267;
	bh=YRaf17heYzjXNxdSU6cvka4hTSJx72dQLnerijqA0hk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=frZBRoZqbXqsQPK16YjJX1ulATywH6mN8UcnDvUQW5tA6xe74+NbEdZpc/9wxtA2j
	 HQRMlU6M+mw4mn8ZPDgChqEdjHA0ZIkQWfq9wqcq3SLOXlmwQ0lfkXf9tDwre6NRaC
	 KEHLbnHUQtDWaycHKUk7anhleyw2ARmOkybifB/pzg4oEt5pd8w5nnOhjvPDmuXWVQ
	 ShYxF3Ikh5qYf83NcRjWy/BgQNl9jvkGqUfRlZEc4s9MZ8q0HSmGwIgb6hhveSdk1X
	 vQ2n24G+PKTqdskScRdd3Trp377kuvTFce0Oc6Y3XAGgDNZkH4emYvHH89gR26rIR5
	 Wsd/kbFVSwwAA==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	kuba@kernel.org,
	linux-hams@vger.kernel.org,
	ertanuj96@gmail.com,
	Bernard Pidoux <bernard.f6bvp@gmail.com>
Subject: Re: [stable request] ROSE memory-safety fixes for 7.0.y and earlier (merged out-of-tree in linux-netdev/mod-orphan)
Date: Sun,  6 Dec 2026 16:24:04 -0500
Message-ID: <2026-12-06-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFAa3YD-wgZPTJ6PbtNHwMG1TUwgnG91z1RT_SVas+zqPJYA5w@mail.gmail.com>
References: <CAFAa3YD-wgZPTJ6PbtNHwMG1TUwgnG91z1RT_SVas+zqPJYA5w@mail.gmail.com>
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

> Here are three more ROSE fixes merged in mod-orphan, for 6.12.y and
> 6.18.y.

Queued all three for 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
