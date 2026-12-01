Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106884;
	b=oNBZwJ8LHi2MUFVJQwYTqcSx+zDkWQiC++6Y1aHN8LcHvGTISHhP60Y1hEIsWAeAsMXG
	 YIFqPylGM7MzhTaAANgO+ceM8aPjITqaIsunAObheeFcc2fIEh5g8Lbi8qtSx1GMqkURp
	 vERArwhFQSmpCps3zGcrq/WplxS3ygUJBCYIa1l5/rATckgzrB/NRce1ilD7A1Yv1+7zi
	 6MDN/h6jhzoZgqvP9cYHP0gv6MRIjXEPVCRn3V4Tyfcik04QskC6rN/zZ0vvmxo5m5scf
	 lk9jNAbNlzLeMbZ58ukcqr9fh7J1lyXZ+ggMJkRQ3iOXkkEUe5bIFnQPCgfSSUNYZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=bWphHXIVbn51puYHOfwn3HzCGF+U1toAk1mA8tJpIuqOGqLrdLmwveEc9GnaxyYQdBnm
	 IeZWxFwndbg7QFA6Jyc3VNd3rDvCcrkUhlCmoQlGVB+nmAM1yiP7g0ezAhykEJS6MIXbC
	 Tv4py3i0AdaiYG0vyH5shh0YrqICY85QIkrj33MK0PUfRbK8LKIbcBWnD1Bg+gT1T5ei8
	 fmO+QJW/pFpg2K1HtCBDqJCyrNfWflQmhP324UVWM5eIMuXylSIPp9utx2KU7Op41E9A8
	 KG0ofkJ4xD8SO6XOr082ImJoa6fvH67LQ1d+9UZAEhHK9DvJzmEZ5yjDPufJCUZNf7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ5rFcRt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE938606A31A;
	Tue,  1 Dec 2026 06:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ5rFcRt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D141F000C1;
	Tue,  1 Dec 2026 06:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796106884;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQ5rFcRtHe3VBGTiPRpXmEzts7SgwJAhBmBPTb/meNw/NxQPAeqBHUw/oMWgpTUN5
	 we4RdOM4QL19NP3W2ZMWrhyvgbJLG4lzVpMLZeptMl7BmN8iKFee3jn9c82ECdi5wg
	 kvgZz2QMM7IjWhtsvrH44YD8wkgKwCnj/bZl2RtureuEJxgS1fEsxkBM3aa07wtd8u
	 UTZZ05vMyGxYeqysRVe/2QZHOBg/v4PbxuoU1amWw7zZJc+1gCPNE8WOzr+lf3SqHZ
	 nyfJsy5z4QAWuQ5HXB1rCvGdyBUaKgvWv8nYXU8TbdfY9KXxVXtVHuAsumSGYbO24N
	 LYfNYf/grDZMg==
From: netdev-bot+sinfo@kernel.org
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Tonghao Zhang <tonghao@bamaicloud.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Shuah Khan <shuah@kernel.org>,
 "jiangjiehua (A)" <jiangjiehua1@huawei.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] bonding: ignore updelay when no active links
 for broadcast mode
Date: Tue, 01 Dec 2026 06:34:43 +0000
Message-ID: <179610688311.3305.7238715495391461982@kernel.org>
In-Reply-To: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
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
