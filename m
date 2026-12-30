Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663533;
	b=C6b6QbAZ7IstXm0s+Xd8V0uoTq44bCorfTb2CPCN4shITQchf1w16Y7r2JEJH6dZwG70
	 r81/fwskeUUSr5DoiZuAkTuwdCwm5yxCKMmyY5jQD0lCsYSMnWTF56X4R/VbFuYRnTbVq
	 8uXuMXkvwOpzWtaoC8hheDVF3KjGm8FXIc3RUfWsCVPCfaf0ZrVHQZZy3LMXn5O6iD5ij
	 VJdj5SmlJW5KeGvZNNZbJ7dDXpOOTrxKxclXU9IdBRjENCIe2hP5ZE2wl26UqFUk0ZMwG
	 oVwXOjXXrWSd7nk5P3QuWUxkuMFJLgQExTQmkQM+7irQJPmmCr1czI+jVMVuryfgCEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aV6cIdnZlCgroBvRiIgjihHKdcdbAr4tiYvKn6W4xgA=;
	b=ijbi1faajXwX8haoFA88THze9BVBNxEhD3MWODahhrp1OGaWTFmgjX4a+kzKbFCU6t8z
	 oknZaLPyiM9KuUV8VBEfVxhDTn1VPolJ7+gzqI46snsxcpbqze0VWRhmqvaH6B4e6+jDM
	 wPt4VPqu/OShjojrlkwbkg75duaRGDq0IhDkV1AayC2lvLW8FHuuKST5FDintA+gjzFgI
	 ulu/z5b1v4HddzPlqqAo8UUa0zpU7N9X3yqbmZL+CSvB9GPRLJiZWZ9SFCpBtysPQzIvR
	 +9LC6OER1ck5/6PqZNpcjEpBNt7lgWg7erCY7016zU50igjkPbDVeuUPny/YfmLwc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB8BuEhd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0506F606A6A8
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB8BuEhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2E11F000DE;
	Wed, 30 Dec 2026 20:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663532;
	bh=aV6cIdnZlCgroBvRiIgjihHKdcdbAr4tiYvKn6W4xgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gB8BuEhdWeOEFzu72PfD3ITVpvmz4lQVhdfvUn66+z0oVLmMkaHHT7tCLD2kdivui
	 3koAG6ge2vTGUEy72YgwzwN+cbJkjaIOjJc6g0YwZpwWJZlAChzcYBrgWn8rgZIdWK
	 Sklxe2QjGBTsxkdYp2URWdpJJMVuT3ME9I+F7q1QbkMavOoJF6oU0a9GyACXZdpv7m
	 luaniglnkeyeTrkAe4rUiD2JJ6EXsnUy6SYkfmWPrsquWsQebDvO8yYyR8lgQC1Cs5
	 ePOBZYrvCwDCFtRcfHpjHRElLljf2SvMDnaYYb/g9RX3ov4u/B8iKq+XwEniwJY6xz
	 auYx+EloRt3xA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH 6.6.y] seg6: ensure packet data is writable before modifying SRH and IPv6 DA
Date: Wed, 30 Dec 2026 15:44:57 -0500
Message-ID: <2026-12-30-1-daily-reply-0025@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228183015.629978-1-mkbund@amazon.com>
References: <20261228183015.629978-1-mkbund@amazon.com>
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

On Mon, Dec 28, 2026 at 06:30:22PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 8ae3f4067ba4ae3a15581392f6dac422e3d3def0 ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
