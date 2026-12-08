Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732882;
	b=Jk7ZhFJDtSLECBBPkzHCsZMEL9iCFLufF5h8PblJQX70gVBSfbl5XPClrVVrphOpCT32
	 lddygxzwmLJI2tKTnryS5Tlp1wFblXaD26GeiHCT7WJpa27ipqZVtiNBPAmpiXAHkdAeM
	 0KvPELnrlddO88pPR5duaS8JO8QCve09/N1S5aBCMwTuxzN2SSwO08L615JnZIhSZMVUL
	 4FhEaI5Km2gOClUaYqAhzy9uRpN0pm/sswf0T6/RJHiwdusrXd12/PeAZFkhehb5T0nkC
	 6nHjMJO0Y7OFR7nj7MYKzpbawTtyqys0+Z6aIqfo0gTheib2yAloWhN8199hbfhxyog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=hmsumbio92+zu8dkEB7BaHypnnAwNwAy+rDS9Ls8NwoIGPPFMjXBL4FAEJlaVNkEuiye
	 +yi9HIwoLguFqOeIi5ZLCR2mAZWBn/IRJxW8UFegUErvzdAFqUjxua1cx/VkiyjNazkdc
	 s9geQa7YuPtfVjzN0NpgSS2z0AwanJjRshEIfG5kSHWRDyjgUFo0SWv+93Xz3IG9tPBOC
	 f4VKxSzx7gXv8lAb7jipDVvO1n/bV2pECpIb92paHo5Sa4AuVEQycrcFiGPVEF1kp406m
	 RnVF0EtyMohrLcdbn4LgpITuoRIp2BLFq81gDLX1C8xq5PoJkLstIi0L+v4xTVshIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g4BNw3/w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF00606A32F;
	Tue,  8 Dec 2026 12:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4BNw3/w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A591F00A13;
	Tue,  8 Dec 2026 12:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732882;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g4BNw3/w2rZDhpK/k6baFCJV9PAmVvT11J4HwSKxRTxiAmeN/VoRZ75Qn46+qL+Dr
	 pcdHqnv1nC2Ssqh3v28if2DXbMeQVGf+NulpKsqUnZEmPQPaN+FDV2tpwwHRXTRgBR
	 DjMNMSspwu+Kv4GQgWB3Pv82S3Yh7Xp64Bp+G3wtlsnRI7OUql3hcnjdmV31HpW2K0
	 IoUWrvKtAiTe8zqXynxgz/MVKb/mHollNXqTtzlVWFMZsE5yDUyxEBWAVsSpM/Snia
	 C9LQMNQSZVqZqxuJZZxKCQR6Aqpias0zV65s9Zf5qDvkrRsfgdCJbnCSLSOAbc2Odz
	 PLXLfIDol2TKw==
From: netdev-bot+sinfo@kernel.org
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Horatiu Vultur <horatiu.vultur@microchip.com>,
 Richard Cochran <richardcochran@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: micrel: avoid 32-bit truncation in
 lan8841_rxtstamp()
Date: Tue, 08 Dec 2026 12:28:01 +0000
Message-ID: <179673288126.3307.9618638140150927789@kernel.org>
In-Reply-To: <tencent_17089CC2B99FE8CE57580A21C0C7A2B1B60A@qq.com>
References: <tencent_17089CC2B99FE8CE57580A21C0C7A2B1B60A@qq.com>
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
