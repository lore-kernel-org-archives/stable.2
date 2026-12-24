Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136709;
	b=13avrpRk5652SLk0SCtHt4US/qfN48IHFLQcZktlqoGJW+RPEA96RGliE0YqY/IwQld5
	 vLNdOAg+Fdr9Lgq9skoSrz2fvfdcrpZLMOD3KEqsW4THx3Nr+efoDcC0u31Vzv8wUHSqP
	 njvpSiPhTSsU3Go4TH9TUWafz8+toI5U16oW4KhOmXLcBaO645GpntCf/0i9FFdCcYkPF
	 TOPAhVKBQd72oB9U0ENSZDDWq06a6N/SYFtgeUrPbUG25G1fycmhyCNWX9eU4jqIrsUdN
	 /dUoANcnhu5QOyg6E4oDyzkWeYHOJ3CPni6Pnn2202TNKC0Mpb950h4nj7GGPuyhxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=gSfKyo4Y5cz2dF+Vdcfxv4SKBH4BeCeZbeH2cM5sKzbhWUw1Q5nK27crdQ9lht4j/0hR
	 VLCHpm0Fd1RryE4aupMhNma3ayUaaryKAqdLAKDHqDqxEz2WZB88EcNe7uoiI01N9bUa+
	 3659tKW/1xpFdwyTClnlkVEceYuIGixlI1epRuCqRHJmPPRD2/SAawzcoIs9KPA0wgqKc
	 O/5NrMvJ79KEt1ECOo/nQv8y1JqdFijWF3UPK2J4Ss1PvKw8mu3NpfCMXpjOi5SbieiTd
	 67fxvgPihWMHmqQ6uCaNx9ZpEw8Rvh4kgJOAUiV8OZAHSo+smr2gcBMsDi3DmraFTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahhIJnMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD298606A31A;
	Thu, 24 Dec 2026 18:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahhIJnMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC66D1F000D9;
	Thu, 24 Dec 2026 18:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798136709;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ahhIJnMG9Uukpe0N8/LeuIaonuXoRqoFsMqgSG53PIu9VWEPq8r01zJDs255mh4EU
	 Q3Q9bsJBb7Vp7S5LsmmYHVdTOHbBj/s1tvYNwWFxdbMqH1Zu4wrDdCpA4rNS5Pm/Le
	 gbnjr7ecaKyc3tLHrQw8enPR0JVNh3FiQ8gSb5rc/tWBcLJOaIszikDSk5OJbmCBBF
	 bhLuCHC72qh6qQqlcPmbz2KKvNWizJbX1wptAW4Pc2ALhdMs+PvRLSjWcq6fgivhG0
	 8McKgDHmC39U1rM8P/C0fumhg8VARo1TcYf0VE0BhIjhe+LTAoQKQIb3PfN0qspMbR
	 Y3istQaCE6fRw==
From: netdev-bot+sinfo@kernel.org
To: "Kushal Khemka (OpenSec)" <security@opensec.in>
Cc: netdev@vger.kernel.org, cel@kernel.org,
 kernel-tls-handshake@lists.linux.dev, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net/handshake: require CAP_NET_ADMIN to join the
 tlshd multicast group
Date: Thu, 24 Dec 2026 18:25:08 +0000
Message-ID: <179813670822.3287.15083004472988995752@kernel.org>
In-Reply-To: <20261224182148.3562938-1-security@opensec.in>
References: <20261224182148.3562938-1-security@opensec.in>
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
