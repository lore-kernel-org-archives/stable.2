Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749295;
	b=SnY/wrGhOmtRuhi13Qbv432CPV5Ht0nySoBKVIr44yw4GfOi4umgQcWaWD8N3XJ37ZNo
	 F4kDrnnvCohD07wnbXgEjML5r9CY2KNli0Cz7uktY8a3C/tFriU3k+kZC4tqQnuwxEF6H
	 F90H34nnvkIObRfCZ7bTv7WM9iEQdj/zACp/LAyzc07yF11blzN+gKWXbwDbBlzaxBZhU
	 eYX92Z4QmtH0p1VEehrJUiOb0ChCOQooQe4n/Iu+TM33NpN2hQhfY5FIpUxQbxPAitX+v
	 PJjanSyepttHg+MOzoFGWoV79qwVOAk83egGTkMtnmvPRVE3qobxFKc0dUsxF1SvksQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2lJiXL7lYiFUFeOYiU2PIZ04CPvbE/mxMutGNcTGWwg=;
	b=CbRTGeG0vUQbezPWsjG38mBxyciaAM8dduClBtDLAD0VBjrC+kclyA677F5CU89QXDVz
	 n5oRxq1TzyvkSGMk7EHuVSz8R/BvMCfF4t65A/Ff1pxHQCBm/JmSAEsTTkClO88F6Vwm/
	 kb8/eWvWJyj0Zc3Dqs0XRwTPWww6TyOnUavGLZFSrhWPx5XUlix2cW3UcTPyRB3jghmxY
	 bHhmyAF8+PsZcEfrpi5AqbDJH4dv3upN0X1qGuusQhSZ4HRbFijYpU9JfFXhVBZiOj0fg
	 9RKyzMLv0G0dTXvw/T3a6ss2dij7hKVgaNtYmbmgAwHqqZ3+kOSPTByvEZ3IBdl7hzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyqI1WaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BFA606A681
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyqI1WaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2061F00A06;
	Tue,  8 Dec 2026 17:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749295;
	bh=2lJiXL7lYiFUFeOYiU2PIZ04CPvbE/mxMutGNcTGWwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RyqI1WaZP074nfPLsdbBia9i6teMqrO/ma8HuCJ/0dRDha/qKl4Gmlbhfst+47qr6
	 bX3Pt3SplrcZ28qEzeboKgzQ4TVUs2CRfBR4LfkfYy3gW8KHDU0Yha4DFnFX/ELKTY
	 h3qhZ5hkCUx3TlILt2fQiNHphkfchI3qAndI1v64ew05HXQfguDYJPmlcR/uEpCK+z
	 ybZap+r+tPGfB3aWrLrgQ6QMs+shrqs+jKh/T5YRm4xT+uCRcpjXWwQsfSkN9LRGrT
	 pxcXi6ufLajSmGMG9Tq4ZOavAFyMJiU8SGI7SsA6JqiY3xqgnWFVa43RWO2AzqLqqV
	 jm7Kl/FqtbuMg==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH 7.3] serial: 8250: Make uart_match_port() a 8250 specific function
Date: Tue,  8 Dec 2026 12:01:07 -0500
Message-ID: <2026-12-08-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208001755.2636890-2-nathan@kernel.org>
References: <20261208001755.2636890-2-nathan@kernel.org>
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

> commit a0ffa28e874683cea74518936634155e89c27762 upstream.

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
