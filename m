Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.43.8.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032410;
	b=HyoRCZWj6YClTGBZ05IyaWFQIAYdHkJOWMhL4Q4cLiovs60sjnHeBzzBmRh/lcU9/wL8
	 vWJdTRv7xWhto2j04d4Bc3k0AhfMhirm5CIHKJkDB9h+MnMfP7ytFno6UW/4WI9aps4dg
	 NuYbAxzLb2SFbs2xgE1fE4vA/+Obwznkff46AiDCg/oO9oPqpNQNB4ettS8/kCq6MgunZ
	 GqLotF5kWHhBpMXanBUXwIlJwHFPN597aKdbSLYnbcphEKeRB5ZWm+y2LrbPDPyRTg1qa
	 z+BaZWBu4nIFqjrHJBJLC67YKMHxWlianxHWrfzJcRHfYlyoEDmVgshmZOClIYW4qNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032410;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ywReddggXP3uZcoNIpcoIQHzYgss9gxf3n/iyx+zDM=;
	b=qi1Ckx37k+P4vq7McK04hi2ZtiL2xuwuqMJIcm0LKvHtuQ7hmWW9NuE/5JGhCeFZoXV2
	 aZlMII46g8JEBqhMhi8f5FAvPvzF48ipgxGnjPN7u3DHoPWrbicHFLCY0EcFpSV1b8VjG
	 Hp+vuYBo+XvFAsoBoCeyLqpd2ZMbYY8aXxV/1oCmq3b5X8qHjptfCviUAZLP7IVPcxeLA
	 kCN8TO5KuqHN3+wX4b6d+KhYJl/c4nve+HkhMZhq5L9qMLcP+qSXdgsxnP8pQ0+O0uyKP
	 K8HgvzCXYxQLbPp83MUUxxfTN1myfEyAY/+7xoak8+BcQ5qTe47holaXGh2AXSQWZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=altlinux.org;
	spf=pass smtp.mailfrom=altlinux.org;
	arc=none smtp.remote-ip=193.43.8.18
Received: from air.basealt.ru (air.basealt.ru [193.43.8.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04872606A6AE;
	Wed, 23 Dec 2026 13:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04872606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=altlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altlinux.org
Received: from workstation.malta.altlinux.ru (obninsk.basealt.ru [217.15.195.17])
	(Authenticated sender: petrykinpa)
	by air.basealt.ru (Postfix) with ESMTPSA id 940AC2336E;
	Wed, 23 Dec 2026 16:26:39 +0300 (MSK)
From: silverducks@altlinux.org
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Subject: Request backport of commit 3dc2a17efc5f to 6.12.x and 6.18.x
Date: Wed, 23 Dec 2026 16:24:57 +0300
Message-ID: <20261223132456.331290-2-silverducks@altlinux.org>
X-Mailer: git-send-email 2.50.1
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

Greetings!

Please consider backporting the following mainline commit to the 6.12.x
and 6.18.x stable trees:
"r8169: reconfigure rx unconditionally before chip reset when resuming"
Upstream commit hash: 3dc2a17efc5f9d0a51caa9f63600e6f02e0feba4

This commit was merged into mainline (present in version 6.19 and higher).
It was not yet considered for stable.

I've hit a bug that this commit fixes on kernel 6.12.123:
On a Realtek RTL8168G/8111G RX is corrupted after waking from S4 sleep,
which causes the ethernet connection to fail.
Link restart clears the error state.
The host in question is Gigabyte A320M.

Bug reproduces with vanilla 6.12.x and 6.18.x kernels and does not
reproduce with 6.19+ - matching where 3dc2a17efc5f is absent/present
respectively.
Applying the commit fixes the bug on both affected stable versions.

Narrower version of commit 3dc2a17efc5f for specific devices is already in
6.12.x (commits ef9da46ddef0 and 70f92ab97042) but RTL8168G/8111G is not
covered by them.

Thanks.

