Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366571;
	b=VFAFUz6fYeX6cFFwGrrjEO6/PTqwyAwifFTcftebvenvJINPAl+xGqJbKxw3un4aJao8
	 4UhHx8eoIqlNx/H3AxGnSvNa+sQdTdds0uI8uAhXAwQvxG3BR7YUsmcc6sfvG+RvE/AxC
	 2uz/uPRkT9FSr4ZNcdIYsZGdModuqsTiS4GmTyfPfxx1gaNMEi4JZbsq+zhd48r/U69gO
	 NGD1096tNla0YHAkDnQsd9/IhM39oTurZ79ohdza1r0ZsUVHcxWmQ/DfR49+vjr11hRVC
	 FsffGmyRN4em8nGAiAsuZC/En9H2qdrM4Fa8lb/eEfG/XZKLzT3B2S4oex7RCLXuUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=h4TtnMRSuSW2100iG/oPBFMoOokBy2Ty8RUUfCQ2tB3HLVuKAaf2KKv0yThpMQZvGJiw
	 PgkThIioNeHOPVRAPlsJthu3y5FHEXBHZJO/1OFPH5wdnTjOhllGLGh2QXwEjhlGfIoZR
	 BzB5b1BJRtIZc0BSOLszfjmvG8W3vQ9OcE1ApW8kcCIRw30HcHEJhGgHLXO3pfET8reU1
	 f700g/Ly38ffkyVZHfxizQjsnvsZZX/JFLiYz1rVNtXwCd/dDU8dwCqGX/z3oWoqq+Npz
	 xJwy0H2grsSVIp0Tc16iWaXaQE7gLIDC9V3s47uuAMcV4zHi2Vcl2DP4BOu6S4K0BBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh1YP6eq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DB1606A322;
	Fri,  4 Dec 2026 06:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh1YP6eq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DB331F000C2;
	Fri,  4 Dec 2026 06:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366570;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vh1YP6eqXU/8HISqKWpY7/N4ssSEAxgB5TMkFDPPGFKsjJ75HjQ/MsSuSURANlHE0
	 r0lwDbV83YwNX+zeYfBIkXCB1UXHylFs+GDNczHPIVzcBRnPlodxnkeXSC0+jywM0y
	 JVU/ZsYc8mojWINMXU58fcWvcwLKXRvd8O29ukPPs+I2YAT8IyzEzKVv7WfKChYyq4
	 73EGY+9/cA/0BVR2ExPyJngKJC4WwmxrBID5hz3PxFpBJj3RxNiSaVHpBY4sLekF6T
	 JAX078KDA56T5h0fETQWAPDi6D4BfzkBj8+qGVKBMIMmvsVJrtKLVoloaUK4I2dLeW
	 xS2mAwsFBoMDQ==
From: netdev-bot+sinfo@kernel.org
To: Hongyu Guo <guohongyu@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>,
 stable@vger.kernel.org, 13057616121@163.com
Subject: 
 Re: [PATCH] eea: do not credit TX completions without a matching descriptor
Date: Fri, 04 Dec 2026 06:42:50 +0000
Message-ID: <179636657003.3305.15898421567218826693@kernel.org>
In-Reply-To: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com>
References: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
