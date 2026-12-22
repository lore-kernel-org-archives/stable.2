Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929040;
	b=oftB/UrFIFluya0KDe3GlyrYV+AqAAzgBbfXExVVDeijlMl3xAIICiA0RyCEuNWZOeWp
	 fDyGjJzcDKLLHo5VLqAYarsuma1STc03PtCBD4eNCXsMmnDzBS2HP2hSHBG3hN3Ng1wTD
	 RUKUYB1RqnlsD2paFMS97094kPN3up4ZyxpRPDKuL/Q3+tCRkI5ebjwtXX7nFjBkTXK9i
	 mYbZl9vRKAH6ddEB0hwgyqf59xyhCf4f7FL2WIpXZH+es37Vfd7E241xvWgCQMKTFn1uS
	 Jf23D24IBWzkIo3DXllhjtfL2mCfg1b4CwWsi+ikGq2DkwgXsbW2RO0j4nzfbGjERUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=b5mfOn/OnGFLYVPwXC7NXtqdi3f0Z/vMIJqpn7JUlKDDgGIQOFKIp1lYeRcvDuoQvz6r
	 cYWizn6RkSfDQRQHemB18zNf4fF+niX0B5Ke5ZNfqAa8g/uNtf0cGfrHRl8JM8aZfk6gd
	 b1keOOypK+H9OmZGhvEWgNh3O4DeGp8kjE/LuiQR9y2ftpBLvHDZCyXW3xkqwEtv7/ecj
	 83OwTZREbz3e9VexofpU+6t6ll3T9Yu2I+qqe/Z1gYfNSgX5nlKXhFu4MT8lKPySVEsth
	 mm3z1MufPj3Slwm8/hnG8c7QR0apMe+8UDqO4h17x7U+CiLYJAMpkAU6t1TX7vLWe1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRpkmcTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23143606A31A;
	Tue, 22 Dec 2026 08:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRpkmcTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A051F000D9;
	Tue, 22 Dec 2026 08:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929039;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mRpkmcTmcRoz2SP3RDTLUGBMu6Kc30cIrHzOpYCqh/9gRFBomcEWwE4ixvLw1YNXs
	 KVX+QipzhwkCwVIP5K5WhRjmHbkeqAFeK2TgUKKL+SFKHq1l6ZSXoh8hzpnXk2j9HY
	 pDpiOsb2tpVMquYMnW/xbQNke1+DH0PVOlQMhRFWEjc8yGFoAX7TZV/mA6TSqqMxuE
	 Ge+vX/ovhB6UdC6fdDJi8TsF50E3DJ0Swuh3evDPfFfonNjJ/nV+TGdPwE6jKV9g97
	 g39C/BZGjaBRGuFyYk1NrH3JGnrocBFg56S+0GNBHd+BorElh584yBYZNXcnrXRA19
	 Bco1yMPGY3e4w==
From: netdev-bot+sinfo@kernel.org
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Vikas Gupta <vikas.gupta@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>,
 Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] net: bnge: reject an out-of-range HWRM response length
Date: Tue, 22 Dec 2026 08:43:58 +0000
Message-ID: <179792903875.3287.6541744169972301980@kernel.org>
In-Reply-To: <20261222084020.896514-1-liuwb@xiaopeng.com>
References: <20261222084020.896514-1-liuwb@xiaopeng.com>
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
