Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610659;
	b=n7FVfhIhNGT7DDNodLZBMmy3q7jrYp5qSgfjyHXDbOkQcMC3iSbpo2V1/SiFrYAETaRF
	 1vILjbhgKHKCtD7IwOwPKHRFRidJt/4jgHkwvy/7fi0WcbKO4tIlFe+/MGCcfDx7LlxMy
	 OfXJza+/7alSmtAvJdPfJAh/IunaA+Vf5QCzve1JLyv6T6lQS0dftpU8DJUxbMCBcRUDq
	 1wAGBwnDSEDLNWyXGp91z3GDXgG2gOHGS+M60rR7ZGUt/7HBgZMjj/BKyEyXMPluKBHuu
	 ObuLgKs7npCbozuT/TOUwS5AWEajbR/aeUmUcdwpXh3k0MsyZt5nAcp+pj8SRG+mv6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=dYx3qJ8EWkmRO1pCUc/9qNSG+Rjpjqn7FmQKp0bmgbOexPBACMIyF3HAN9bUL5DwkpFj
	 WBG3UCT0pYb3adF98j/mVvuuUjKubHTBAO2WCgRMkY6uEh/4IGAW+xjMFMEWVUeaRtSUV
	 hwDNXb+U14Px4HkzGx/gotB1YWRAnpTHrHe0bhW1aXL86xSHZ1RdiM+8SKMth80XcMfHa
	 ToOYDVcXmJhRWeg6eeT3xGIu3gppMKpDv8XVwaMu7hy7KpNY6GntYkEYb0rbhcZetUVVz
	 zk2Uk1HSHb71T+t+HBjop24mJ1KOfwvr5sGyJAVwI1AW/mdnd7y7+g2QXHHyBppvk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY48zdfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C06B606A32D;
	Fri, 18 Dec 2026 16:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY48zdfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE4E1F000DB;
	Fri, 18 Dec 2026 16:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610659;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RY48zdfX82WJ4q0CQu4poaM80V/vKwK2TTL6nFjNJlIUZXQllsaKnzjEckKDi3PEA
	 WXMEv8Qe0i69ZB1woxv+cEPBkODkZFIelrun6NI4scYvLudDr3cVXlWUADHlfod+F/
	 WBVJT2If8T9I2is/Y1u12aLUBPJSFRCp7+qIVVXdBOWY+ydt+bf3QBL1ygQvAFLGjn
	 ehWpYFRKyRyTKmXbiuK6HHKQXnbGbcdmVv55y2eamOr+vs5v9rl1jy3PP0NkWE32kt
	 5JP+/HVnCibABoGEw5CNqEnlL9Ub5v1LfJWo2WeKUm8Ui3dZEqoEzQaYt/vuN/bc/f
	 a247Hd/Tey61w==
From: netdev-bot+sinfo@kernel.org
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
 oss-drivers@corigine.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Fri, 18 Dec 2026 16:17:38 +0000
Message-ID: <179761065819.382569.7071826839439388289@kernel.org>
In-Reply-To: <20261218060909.55086-1-xyangxi5@gmail.com>
References: <20261218060909.55086-1-xyangxi5@gmail.com>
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
