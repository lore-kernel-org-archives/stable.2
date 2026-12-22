Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962395;
	b=OqUtWMMCBHtK7a5VBRvbzxAcUWoVq6y1iYReVRHMCP5PJajVv71gUzjFH2uP1b8+OO4x
	 KupWiIYZHb0m+SbSrVVYmoXQ+uP/PP5q4Wmpl17jfAhPeZp2FN6CBQpsT8Gbmdm8+dCuy
	 QXPjnrKYvhMOMFoO1iAPYEXHeFU6TXX7d1Aa7OVAbgvII24y3CRcbYhwIrWOIJLhnkjLK
	 4RyvEKPaYacLVSTGx+pwns3OqnSzH8+Kc9V03pajT/5CeZtnkzfBkR+FxPfyVIQgxb+xf
	 RXbg3JP1sey4pRmcX7vKKzfncPlxxTV1aDUE4yrs/BPQe/BA2N704Drn3Elir8KKeTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v/5VkNox4rw7JbqyUbj4INi/RlKJpiIBHayLB6yot7o=;
	b=j7fLhEt6kSjMugQxCWHvOy2NRBTNEY2JYGMJD3AZ1KhsYdSbj8rprc8gHYpw2ysPGZou
	 kIUDcQMrN7dscB1tY9wcS9rQbsZROlFZmVJKhnaAU2uAbU4DrCGztNzNj7T1R5DhVg3Yz
	 1HR/munRtmcipjsTuPS+QybH4ICZE4S8pB21HdK7SxQ89JB2I0z9crxN1YamsMHkmMZBY
	 jMrV89wMdV4UXwAMIdkZ7ZnYS75XDTpGpJ1B2ci3QGPCbJNm44Jw9cePeI+vCJyRm5wdU
	 TQgR6RX3UX3ufGf082B9169TZKysfwid3z5+GOIDBGSZJGEWZwchM0rRRLnz23kZzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JR8uY1hS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17368606A31A;
	Tue, 22 Dec 2026 17:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JR8uY1hS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BECB1F000DB;
	Tue, 22 Dec 2026 17:59:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962394;
	bh=v/5VkNox4rw7JbqyUbj4INi/RlKJpiIBHayLB6yot7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JR8uY1hSqlg0c2yGT7A1pfD9VfsEBIEfyQarFQTIEwKLHLhFfMZRquLO6DpA/yPmI
	 Fg+AKTaIj6iqjpyBK9IHeN2ReiztJ14Ad9+zVmPA6kzIHUpB5px5v6jwvgJp7u10fJ
	 d1wNadDcf4eabbFnnXs/ujOPjfTGUjdrC5p8JqtwCZLSMYIuRBjBAmI+6YBDSo/6Cy
	 w6SMUNHR0KeHHzP/gyDBE96cyIq7+cp/dzHu3RCdq9j1un7STPFNGWa1NNH738BWlh
	 E3DG0YhIN2pfQRWSstl74MIog6rbLDJ3QGWXUzdGJ9O+OAkq6V8oMlyKK82tK4xF/M
	 RLp2a/P7DcetA==
From: Sasha Levin <sashal@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	regressions@lists.linux.dev,
	Daniel Suchy <danny@danysek.cz>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH 6.18.y] net: always set reason in sk_filter_trim_cap()
Date: Tue, 22 Dec 2026 12:59:38 -0500
Message-ID: <2026-12-22-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220144814.1154-1-ndokutovich@gmail.com>
References: <20261220144814.1154-1-ndokutovich@gmail.com>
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

On Sun, Dec 20, 2026 at 02:48:14PM +0000, Nikolai Dokutovich wrote:
> [ 6.18.69 backported c78bcbd51976 as aef506d0978d ("net: change
>   sk_filter_reason() to return the reason by value") without this
>   prerequisite.  sk_filter_reason() then returns an uninitialized
>   drop_reason on success; sock_queue_rcv_skb_reason() can drop accepted
>   packets, breaking RAW ICMP/ICMPv6 receive.

Queued for 6.18, thanks.

c78bcbd51976 ("net: change sk_filter_reason() to return the reason by
value") is queued for 6.18 again, and this patch now goes in ahead of it.

-- 
Thanks,
Sasha
