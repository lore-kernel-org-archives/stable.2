Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592263;
	b=o6APvULnAiD1HfuX444awr8vWsHOars69OTb8IBr5evLxIr0MYdloxR3TEDmbsXfmaO/
	 E+4fyn9joFdbIb+F1jZjWQ1qXTq0hSAjoKT3M6TNe+ywe8vjic8rLzcPSuqGbUNNb1Fzk
	 cOi8h6ULwuU+Sz1+tdollsrXezK5UTltEnjo/57NyGTdKuOCknlaTJjkfLOMiSiVLSW3K
	 yru3F9TA1TwVBSNPj4W69GPEYgfbpVfDzWhKOpp+XGInITQogW/VXBDiaVDsckO1CDdtd
	 bjYSXjZ98jVaKhwG35w671O86QcxPysVgwXwEnRYucAQ1L1pLZcEzZT036LaDxCuA8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yBKHm6Tm6EreJQ9jWGtXmFPXZrTPltGaBOAZdSB90WE=;
	b=Vjhlvhi0KtWBqmpahHCiV/hwNfUPtxRoIijrsiEQ7tZoNIZKnbGq6Wy+iByd4eWqcB5T
	 5Ru1INAzykMfbuPJZVXLKz0px60wqJ4gn3Ec1ueEMCKXREtGwiLAXB/DI4w7nK1Y6+cDn
	 V2Zfn5ENTZb8bl4H2KxP6QGQ4E7HutCx+t4YzLbNJPExMAF9afkDSZmSSw08mLAwYh2b4
	 958a5S5blG/8wVvfY1Tol/TwXVqklOoIESrOluNLYEvEuiFzcYnxZe2zhBQ7xR6ijEBpK
	 jCp6+z603QxQmRbXCk2lqF+5E7138Oq0u0pQRm6vcspJz7gR08uaTY40VPf/Ifqi68w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvPI7829;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D61606A321;
	Sun,  6 Dec 2026 21:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvPI7829
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3CFB1F00A07;
	Sun,  6 Dec 2026 21:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592262;
	bh=yBKHm6Tm6EreJQ9jWGtXmFPXZrTPltGaBOAZdSB90WE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZvPI7829olVz/P56GmXARztZhqtFKlBT73BXvsAiaCUQxp/GnqbudgsGrvXXSJ5Ue
	 GPgZxQMTZpW/443Pi2GerQCds01sHvaUpW7e+Q1wcd8z+yiLCYsDpsPaRfYTWAPBea
	 +Jfss1RzJ0qp3xJmk92e/sA1xJcLaGnHyHAC8k+7BDpDvDJnuQknmvGFcRrZTtc7Pq
	 LZHl5FPC4HmwtaXF44vUl7qCq+0ryDw9NUCeqdz21tQ9QV4IlUhkPpVlA7UxNuByj1
	 z8pQ3R39yh9o0d2Lqf4wxqoPydwKvlzkemHCRucKU1WapYnb//pwTWd2+KZlxFuRNH
	 Bd3En42g1nwdA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	maoyi.xie@ntu.edu.sg,
	kuba@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y 0/2] ipv6: flowlabel: enforce the flowlabel budget per network namespace
Date: Sun,  6 Dec 2026 16:24:00 -0500
Message-ID: <2026-12-06-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-flowlabel-618b-v1-0-d81e833c0c60@certik.com>
References: <20261205-flowlabel-618b-v1-0-d81e833c0c60@certik.com>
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

> These two fixes failed to apply to 6.18.y. 7.3.y has both.

Queued both for 6.18, thanks.

-- 
Thanks,
Sasha
