Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128302;
	b=rgVMeDPiQgRVDwQqqpZYwitfr0Rzf17enMvgDHfKqp1Z5aTL/KsT8f0LoqE8zOuU+OVz
	 3xokmFkV0jUnoPxohS4WlZnAA/cQGNpOu2SkRQNV950r6AM86B+A03b5AUDXDPcWPkls2
	 81lTzPEDhX5vfgvbQZync8v/rC1Dh0YQqp9XQwpDcBEHAb4ik7TeafB9hOkNdjuipEAmt
	 nZIGzoBv+04OhBCaLvlKV/5FOE37/Z7BqC/yC3fqWo8RJptqunoKAUNDZRLQXQtatcO98
	 SNJrutyDIoIbLPn6TuQW0GxSC2qEqKCbBMmI3yWUrsqOuAMOeYA/QSpwehRpdsP/aTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=zQ68njHQngli2hhrjN/7k42C+682DyHl9Q+VGNtK89v3szNqAHO6BX1p86heZzepTJYh
	 fH9qW8y4aI50ti7sO3TlcbyIAYrrEmB5/gRoXCXDRFkPKtIna8DV3MiBDfts6pxfl/oDJ
	 jBtLIOWf7U1CJpGa2llPOcmdb6fIIvsuMLGn0WZLvKw6mpcZSY8RgrLVTHsCOKgVuQuxP
	 /Cqoeo0xq/va/bwa4EOlpMkc4LpczDIlsaQCgGrDNB0c3nZjpOxYv8UIdjMC54LgSISjm
	 kVt4TQ3rOYbj70BpPE65xEXEE8Cb6fK9t/yp2EcHJ4xjBzWsacHa/m7psLtSDtS6YRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTw3OLtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C32F606A31A;
	Thu, 24 Dec 2026 16:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTw3OLtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451D11F000DA;
	Thu, 24 Dec 2026 16:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128301;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KTw3OLtzj3VlygXbrEyUjTLtmvhN8//EM5aIKfGe/3/NrVu2GNwSAtLUbS71Pa/1B
	 7zP8LIxmNuiWcPL3wjMRCqZCM4jLhOxYF4ExEbeXYHop1FqigF1wGBnsnDrrzI+W0M
	 fhi7a8zWuqqxCuR5Qs6xMTRyoxbDSX2MvAzApUmGhqFmzUprL2ESWdA2bulHHcSWyn
	 fIHknqWNpCVRYLEhzBZRU2VZObGUmHhdAYtQU31WA6u2TEm19Bsn+HMmhQclS4Vhea
	 oajRnNl0DB2JV5MYdJqfwAOp+RsOQqnk9p3uXVu2H+7ZFaM/t6A7KWp6M8VWue5IwJ
	 0CClcd8Xne5DQ==
From: netdev-bot+sinfo@kernel.org
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Vikas Gupta <vikas.gupta@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>,
 Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] net: bnge: reject an out-of-range HWRM response length
Date: Thu, 24 Dec 2026 16:05:00 +0000
Message-ID: <179812830083.3287.8404471010311347727@kernel.org>
In-Reply-To: <20261224160036.3257551-1-liuwb@xiaopeng.com>
References: <20261224160036.3257551-1-liuwb@xiaopeng.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
