Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237569;
	b=o3maG0sBggpJbpY6iPM28GKfXnv5YL/zyaOAfeIhYCTwIAD2OAbMsPnWHaWESgpiE39u
	 hTuEuEz1mV8pnxjNFWc+pUJPaRVwMQPYzEp5YCll0mme6PJjG/b0Yn+tHLDjYOhvuaKey
	 nCAIW2GVO+SnSMdGaOdToiNrFXCEpDNe9untePbdyT/QVWWZqmtUDArczeZVvSffocZfd
	 PTaeKP9cdDoI5tGEB3DMuE65ezRN3ri/K0nMPTQgDBp3yxobE1PXbiPbOW/E0Tr2HhgT1
	 YN5fuNO1Zb2L5zgnnqSNaD96vctnpmE17jWvrR4apM/Ezc875sgKZ1OzuFiMIns/Gkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=42PMZ8BjPKodltX3ElupeEMI+CS/p4XaWL3oFT7EOME=;
	b=t10Jc8+XzEzm7i7+Hw5ElMjR5IJ4JWi8uKn2ngKqDte3z2oGLE8gL24vBUtR2h/aAbkT
	 HHBFRxeu3qwcUcIKYv1GY/mnGfm2gMrbdddEFPhSn9hMdBZ7hFQw1p6XspT6roSDcaMm4
	 y2nJUlgVcIuKnC5Uv4kWOFtyUCQQ51QwND3qA9VOiIhDKhim2xiMgOxvB75Hkw2hkACWZ
	 c/AORGSn+LU1VC+ugyzlf7WdJwRYxMwTqOc/eUhQ2MTpwAJwJ44DKJkTGdnj3YRerSydQ
	 fMx3BVYWiTuvkTcFn4OkfYgKU0OR3Lfy5KPGf5wXlRDx0dnei8ntWMCVEKOgj6N1aFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgICJnGH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73473606A329
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 22:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgICJnGH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7C41F008B0;
	Fri, 25 Dec 2026 22:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237569;
	bh=42PMZ8BjPKodltX3ElupeEMI+CS/p4XaWL3oFT7EOME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OgICJnGHK8oGeHt5k93oUBet+UhHwuWSulSSRZE1M5sBPm39mtd/HQZh+mIXyaAVv
	 NlZLB8rUDVwoYoeVSkKZw6KrlQYwwcj1006DXPuq+SqZPGtVO6B2daOEz1dB7rieim
	 /XmUx0sooYqNA5yQryMJWTgM1ks0FFTPKJwPswsw4LDTKUdiz3qHzTWAMrxYceKqjp
	 ZtXzj+OBqC1h5Uldb0Dphd7IDefoxUfzRGJEwSQg9jJkNyJRCg4uuG75ElUFzorC8k
	 O1gKpabRsuRQGhifqQcoNoktuY8BYucroBwpgoGc7YSOyYsyufLriqFinz9KN/oVUn
	 L8ZcyZclakTHw==
From: Sasha Levin <sashal@kernel.org>
To: Wentao Guan <guanwentao@uniontech.com>,
	wutengda@huaweicloud.com
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	mhiramat@kernel.org,
	raushan.jhon@gmail.com,
	stable@vger.kernel.org,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>
Subject: Re: [PATCH 6.12.y] tracing: Use __free() in trace_probe for cleanup
Date: Fri, 25 Dec 2026 17:25:55 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <45CB58E26CF78B41+20261225054602.2623703-2-guanwentao@uniontech.com>
References: <45CB58E26CF78B41+20261225054602.2623703-2-guanwentao@uniontech.com>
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

On Fri, Dec 25, 2026 at 01:46:03PM +0800, Wentao Guan wrote:
> Fixes: a30d991b3dcf ("tracing/probes: Reject $arg0 in meta argument expansion") # v6.12.103
> (cherry picked from commit 4af0532a0f4799d5944ea966c10890dcb4390d19)
> Signed-off-by: Wentao Guan <guanwentao@uniontech.com>

Queued for 6.12, thanks. I added the usual "commit <sha> upstream." line
at the top of the message.

-- 
Thanks,
Sasha
