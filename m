Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598415;
	b=4HsgM/8tEwukhHrUKwWMJalBWMQLtjKE7N4VBODn8YUrMPTQF71Ovo6CRIn0ZQsQMCpp
	 v0cICkSrhUvXu/1h4tyD3XHAm1bEfZCPqlPAET3geEZHwqW+2TKFUxdNqaKq6lhF6YKg/
	 r9Hx4vsrJCsExhm8MvfFkBr/W9ZCXxK3G46wn46ISfqXOhja5l3L61O4NH9PQ56/S0Mdr
	 09hB33nvCOiXBOTBIqOzJaRchyYHvz8/K2CM+eASI1jcUggVm4am3KZlkEyFnF/h6aL0g
	 99s/Z+Zffi8xZTbpbl5moGzSYqIRV5RfuQtJDpQM1xbxuXuIJ/1ZhoSzQctKUf/hWoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m4D9J8f3NKU0nIPZJno++Ty+8FzRTdORN7Ww/LFz8Ko=;
	b=2tvJZCrLDPdqqrl+71KFV9vckDxMZa5+SQDsPPndF+Hu0ZPsyXVL3b6cNlcYsV0bZbqB
	 ZUCmkjwCIyRG+TvM0MUJLr6xLbrOl0fMbrztOoAmrPRF031yPRkuBKAal0MR8xvCywYlH
	 Wxs2p/UYy0oXH+Po8Q2GdrNiqxx/amlsFbs70NpsZrxod/B5bmzRRIBjpb4kCya5/BqMr
	 pOnVp3oVFhrpt5LGj7WKK9fRq72oVzMxnmYPcTKUKC8fWGP/2YiBIigLHLZoJappvTxIx
	 sL/yCBbgBQHMXKy9frTVJ55SWi4mZLBxVTtRBuYN7mKDrRAC6ClbyL2IYs/vq3n1u2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1gpQ11u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6E5606A6B5
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1gpQ11u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 165151F00AE8;
	Fri, 18 Dec 2026 12:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598415;
	bh=m4D9J8f3NKU0nIPZJno++Ty+8FzRTdORN7Ww/LFz8Ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A1gpQ11uhmI7wg9/9jxfRgHY9icK3yDx9JCg0lvTCjgTAggTAEuM2HO3iPmpxsYSj
	 A3T+v5j4onXArvhBW6vURW4WsuPmM9ihvd0XIEol89KQmdrPV9TnuCfH1tVqovAM+R
	 nttJqdbK38req7Sk6apy+WfJfTkccJbrPlAhJUlMa09Heq3uqVncz6p9uFbnSJQEYB
	 t/I81b5rCoG/RaQ/k8Qh2yiSomR4NNviuqUw+O7BohEVo5/L4eVrVc2hdol4crlnj4
	 /dWDZDgPpdNiRGo6Yi0kNt7QjEw5uV1Zd/zVR1bGFQXz5ru3SW2SXpf6GqHCviyk9l
	 AaVN62ELSXKSQ==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	arighi@nvidia.com,
	maghasi@disroot.org,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: Re: [PATCH 6.12.y] sched_ext: Fix unbounded format string reads in the bstr kfuncs
Date: Fri, 18 Dec 2026 07:52:49 -0500
Message-ID: <2026-12-17-1-daily-reply-0031@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215170640.27429-1-cheng-yang.chou@linux.dev>
References: <20261215170640.27429-1-cheng-yang.chou@linux.dev>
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

> [PATCH 6.12.y] sched_ext: Fix unbounded format string reads in the bstr kfuncs

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
