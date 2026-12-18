Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598389;
	b=MSsIf4FUvPkcfOOXaRGEVuzqNjPnSAVpomDZTar8piF59lfpdgN5sbL3Mu39NHU3lVw+
	 MIx/iCmTsPJEQRjlLDYqDN4jJNQfENrzKDIgdy89DUPl6Nd2V4OwnpjfTTJYDA56aFY+w
	 hJYW7SMCLbgw5U9HVeo+TF1Lh6ikdeyMRRO7EbS61N+nvar1qmsq1+Alw2UlyZn/R+2eY
	 9cn1t6jv2fCQOs5G5LwEZHp8prLosfHoaH8ikHFosWgu+C+lsJwbaa/T3BZ0LuCgw3s3t
	 YP2smDwABqR+qOuBXgPb7tdqdhH9E988XfwYx5yT6/YcBgw42jb5q1yHdmCldtK7bwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kux9H8VSnyWCHDVr/u28d+iHYa5hvUYw+R147kD/HHk=;
	b=DeuRqmVInpElz+TJXuC48sywTcLiXEsfnorXq3xwOsSTkECR+tf5Q0Ckqejhz/PUvKij
	 Faa3QbKKqxnwuKFwan8p/DD2ZF/nB+n9oCqjEBrblOb3FoDI0W57hukFf3wrDvSxmqCVb
	 7TLCdZW8DU3Xuruh/9VlGgffZETFagxIbdHjAkuTE5Gvjf/DE3bPdvoSdBtxQ+VhlR+sf
	 4TwCVV5BeMWsBALvz8mqgnkx7TwwbWu4c0lcBw1W0Z/TBs9zMhjJfdzlmvykgJxDHyhZs
	 AcO9eeOb5IPeb1CM4hxR265M3DKHTqPAbNXeL+EJ50JKYyh1ILXBou46sMfpNDApsZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N31JZV1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EA6606A68E;
	Fri, 18 Dec 2026 12:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N31JZV1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D641F000E7;
	Fri, 18 Dec 2026 12:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598388;
	bh=Kux9H8VSnyWCHDVr/u28d+iHYa5hvUYw+R147kD/HHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N31JZV1WMxLdEuKT9T/bJUIqC0OHAJ9OuVzCnVez4Y+4QtjdN5J2wXerH2Jxig9wr
	 tJM7pyW16faUn9djCL1ngfR6wy0MuVmq2cMg/e0nCO0H0hUvNwIoIAzbksqfk0z/7K
	 XfWRuqQ+MpYo/AH0nplRlJvTFPQZYllF20jh0VSwDnAD9csnoJS2qwKxSOfJ8jzx+j
	 7tHbOOKWBOPU/Mw2u4qPy/Q4Le509z9XaDeEMS94NWbIgiPaaOuG+tycEKPzG35sb5
	 b+0RJMrG1ivcAq04JgvVKVqq2/3an5bXcBKSriXJifR94CqfITu2BVKYPPAn2H4i5E
	 Iis8XHFvXT+LA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	netdev@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	gregkh@linuxfoundation.org,
	Pedro Falcato <pfalcato@suse.de>,
	Bjoern Doebel <doebel@amazon.de>
Subject: Re: [PATCH 7.3] net: skbuff: limit folio refcount when rearranging skb frags
Date: Fri, 18 Dec 2026 07:52:24 -0500
Message-ID: <2026-12-17-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151620.811621-1-doebel@amazon.de>
References: <20261216151620.811621-1-doebel@amazon.de>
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

> [PATCH 7.3] net: skbuff: limit folio refcount when rearranging skb frags

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
