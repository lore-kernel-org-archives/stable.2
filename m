Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931435;
	b=bqJO22RzPB99UMgBm9zHArJ6RTf9pq10fCy94xpI//ah/4dT1EOvD9VVSeg55WficZmT
	 ZXwa9XFTEf0uCyphu4GVnSokI6i/mwwCMNRyNfpb39h+VG+R7iiXkJUuKopj0b+r35nwf
	 Vr+ExXqr3m5INF27Q+XmXJGGaB6+ok/Tq//VECkCRqS6lX1Pbif2VDKcLHIrQg14yG5jA
	 bqB5J62K9dLK6eHKILSt7axCHIpsXh+2teKOs02NciizzB9jq8JK3j79S1G2paLT/151C
	 VC2uCbCf4vI7n12SK7CLqGCayRZcUSoKFyty+/WjGjPNUGdur4JTeKzAN/6RczSGzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=rRGrG1UaxfGzva+IF6/d9Nu5ZJHH1otqnIq9tSVfwwfCmn0MJLTNXQdFBgUnBcsPRpcE
	 yAlWbquiiMSm+DO+D9l1LwyjxRfSRG3R2kRyOq/8ZJhMGH4T5gV0TWu+ZOLE57oKZgUjp
	 Hf+li6LbCSyoSMZa4MkgKfyGiYqgxgGOyqP36lYi5GmZ7IEoV5G9OroiqM3K/XruzuuoL
	 sin9nM+qJSzy6etRN+QAR8JilbA2v6kzLKEO6iX8lLS0HmoX/sQzrh827qzWDpQBqo+0i
	 Q9+sJ7VD1ImRS5ECfVC4mTaSKiTY2rwQXOFffPiHXHMjZ12GA/+6U9fV+YTJqRVIllw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUK9PRi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00496606A31A;
	Tue, 22 Dec 2026 09:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUK9PRi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F190D1F000D9;
	Tue, 22 Dec 2026 09:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931434;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SUK9PRi54i8hzIdS1FdQN7NRCj0y02aBlyUdIc/8wp7KWR3Nn/mWn8vKhsjCvk2tl
	 KPFBIRaD6rrJVjvWVz8KyC/hGtb/rBSaeJOzQpxUVEHZGVkHyrCOV7KhMl7E482EUF
	 8uWVPBmnth+4Ae9tGMEeqD5JYH+9zunk3jhXLVfErlg32nWVdTr7GbQiUF0NeiPNFV
	 peh6MIQpRpGksNUX9el7yGM6do8LU83yRwJ4+CZI9udfGiK5oMsTenVKsbSF412E8K
	 CXVZq7lhROphPaZZjDQwtNBqcCNvVmG4Mi4RK8f2NDQgj5EruGPjA8IkdgLVslfC5W
	 Xvh7eZnQn2pmg==
From: netdev-bot+sinfo@kernel.org
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Sudarsana Kalluru <skalluru@marvell.com>,
 Manish Chopra <manishc@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Yaniv Rosner <yanivr@broadcom.com>, Vladislav Zolotarov <vladz@broadcom.com>,
 Eilon Greenstein <eilong@broadcom.com>, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH] net: bnx2x: split SFP eeprom reads at 16-byte block boundaries
Date: Tue, 22 Dec 2026 09:23:53 +0000
Message-ID: <179793143348.3287.2619105145348287401@kernel.org>
In-Reply-To: <20261222091826.1279787-1-liuwb@xiaopeng.com>
References: <20261222091826.1279787-1-liuwb@xiaopeng.com>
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
