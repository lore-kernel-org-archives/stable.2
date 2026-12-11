Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015407;
	b=v2H4dmgThdpqfi5h5boR4NB+mAfX0by6Xjjau2fX1SJUgKQFfWBMOU8hYL6jLiT3GIUl
	 RWDDCzaT6oquABldm0clpVZzYW9nonUrIkapSiMCs6tsxUsrI/SDrG0oB5TaiuWZeo3g9
	 Jco6RaJV6Ct+yCmOuKvLuatJSuga3eMcNO4xsKoDikFUPkJ/F2Z/FgXCxL/MQqgB+uE2T
	 AKAwLY2+teNRVj+KxrfnKCZ37JtCH8zh1xxTZ3Ii18mIE2YwmvlMZQO92TC3O6sllctMi
	 Hh51MRIMATyqY/h2QPJtoiOkPmanmg7pgW8tMeEF9gLqjbNu+SFXJjIR1ub09tf0Pyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QJmmDLT46VkJEHILe2uT1CSm4UnfP4/46MI66l3gTvw=;
	b=m/PBcgKku4Iua4RNQ+opZfnZ20r/oUhtsbNwV2lozO+Ko/PkOJZx3HPzKrCeOGolP3F4
	 i9oDzkOQESQXqFCc11CFinrIlYf30mnYDx3HrZ+6AksrAFcDEjMCdrmaESDjn7SvV6GJz
	 AA6udbDgx//uBvAhY2VhEyEjVm2+ezSYHsSF6QhEmlxRg0rwqo81fbiyPgf27KBZivEw4
	 n2J129GiI+tD6kPLbIWLW/Yn5fOrvtjoHKX3lgjFs4UKRcKpab7mLVW/RcKZPCdV7t9hF
	 c/vvaU47Ro+mPo/uiVxN1Sg73abWoAZltul66L+2eDFt9jmnQ+MkTGsE272b4Qa13pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpse45uI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E18606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpse45uI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952111F0156A;
	Fri, 11 Dec 2026 18:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015407;
	bh=QJmmDLT46VkJEHILe2uT1CSm4UnfP4/46MI66l3gTvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mpse45uIjvDBzuoHUSpolMbCwlcDmYSHuvk4dSBOXTEpoFGQs5ylNvM6YbXFNsrEm
	 zgzsF4XjBGp5ZOHtm0OfLAu2W6o1oeeEj57WSQoKglfAoWzZVXDlr3nhHCmgskeQLd
	 0ArMQ5gWXQmxPfouQflCo7Sb6jp7Uzpzr9d/ZMqqsBrcpvDNT1Hd/FDQC3OxSv94X1
	 37MGuGXvy/jq9si7cAnaZFApeqRJqeKy34W8kj82o2ByA6bfE3gh2PB7cnoIRzXRwA
	 dRFmQRTFF8xM6WfJxZGnqA1aVdhNNsUMzVoGRuzQ6Yw2jCBmMcS8fz/IsNdh+T4tPL
	 ZumfgTv/BjdLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Yongpeng Yang <yangyongpeng@xiaomi.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-f2fs-devel@lists.sourceforge.net,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] f2fs: fix incorrect FI_NO_EXTENT handling in __destroy_extent_node()
Date: Fri, 11 Dec 2026 13:56:20 -0500
Message-ID: <2026-12-11-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-f2fs-61-v1-1-116ebd509feb@certik.com>
References: <20261211-f2fs-61-v1-1-116ebd509feb@certik.com>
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

> [PATCH 6.1.y] f2fs: fix incorrect FI_NO_EXTENT handling in __destroy_extent_node()
>
> commit 1f70ddb28a3c71df124da5fa4040c808116d6bb9 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
