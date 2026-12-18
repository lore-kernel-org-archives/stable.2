Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598418;
	b=Brnh43hSA9tpYiUAyoFQKtL6m79ktquacsb4Uq3js2TuBMkRnhqfncYfSprzdwQVcKuW
	 hPl2ETkWeAueAXPIKeT5VUak6LCG3e+l0/U7wa5GaW/CfjkIcfEvH5ggeAJ1F/8r0mAyl
	 vQNDS6u7euCIirId4tPg83mIJ0Dndn6/ekvWJr6RM6dBplg0j5DdzVKcvC19qRFe2d1/S
	 MGO6lsecjj2W9nFc4o/8dtEL27+9YWzuQAd3ChxOHu603L6iQgZ7G5B+klYygDMhl2S7a
	 fNfuKH36ZMmd85sCj8vngOmoh4tGURaIemK9e8mZXNjleMwOTlyLw4Emu0GRqj3BFSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8f5kUEMBdRAK2Al/tkr+VT4tBNAA9F/q/L9HTIt6WFM=;
	b=bubqDE//r0/4xQfvsUVlww5coTop8aMrOnhg9w5+R8D27A+Qgbz6REoyvMJiRHU9kruu
	 MOCzSQznQ5TaREB0fQXRHAg973zfqtU4s4ue0iVwjT74v3AA9cTOnUy65tlyid5aAxcSd
	 X/dFhbdat+X6EXka34H+AF8UEuhjTuys3okMjJwmsH0iL7AWGG2UNN8MDuuHC168AhnvZ
	 5MHMhm3JcXJpn5XoFemgJ9ide2dLnH3BpolGCSKIudG5mnk0NeL78qskhAIxHr5oLK/7g
	 zeEyquA/GNn36fxGiQjUbD3u/yWfEnWUM696I6kOnF1O4V5e4k6bDzegjD1nOYZFQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gmckjp/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE4360A260A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gmckjp/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19151F000DB;
	Fri, 18 Dec 2026 12:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598418;
	bh=8f5kUEMBdRAK2Al/tkr+VT4tBNAA9F/q/L9HTIt6WFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gmckjp/4tP9KNmnl75ry2HjOXYLVM6oeCX4wYWoWFiLUSU7LRq+/lj9TUsJmW8esz
	 z4nypwbPnSQQ6D6UAZ0hmdIGi9MhqCDLLP2OtOoH/s6RCMC9c+P4Wq7d4T++kmzmr2
	 b3ZGhNW2oPvg8k3Y5Jll32EoGx6isC4WTRY9nd6shJznHG+NveluCl8/H1lX+sRJ1o
	 O0vRD+Obu9M2JH94goYt2lR4ufHJtKL7rtXLYwemySvQRWduxJjmFSDLjE7G47WoX/
	 WQiOufnHjBbB1cj7P7ji58st4d7DTwgFQMzWecXId+sySU4GgKg7LPwrWvnG1Y6VsA
	 AVHrYLxaZj9dg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Mahdi Yari <m.yary16@gmail.com>
Subject: Re: [PATCH 6.12.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Fri, 18 Dec 2026 07:52:52 -0500
Message-ID: <2026-12-17-1-daily-reply-0034@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215183503.1388823-1-m.yary16@gmail.com>
References: <20261215183503.1388823-1-m.yary16@gmail.com>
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

> [PATCH 6.12.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
