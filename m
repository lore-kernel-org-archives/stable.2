Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821404;
	b=J8Jb4j59BswC6v/aXGlFwG9t3ODFdFcqc/igtDcX60OMs+jCVcc50exSFZxvXnRPghxb
	 1Hsvf4+zY03EKjwZW6ncXxsSGQJtDiB8BqPoWdAY5/9lSvS32w1/B5RSgEojH3sYyOjmk
	 /rdI+uVat8MpOrSGDSkRtzZiWh/uYJa2jRCgEwNyTMsBEkdMzvniVpnEp41CsnsyBL4hd
	 GLGcv5B+oxB73QUvkZRuugqCH2f+oXVOkWEVWwNtMsWR+gg3kfs6VEqTprDgKAbju/Z6i
	 JSBUrW3nC8S8+Wa3TC79RFWUu+s35DKWTsT0QDUz7VIQPodkhuvozJPpm4DhJ/YrFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=n0jr3WVySOKYO07gMX52zVE+Z6hpvTNL8Va4JxDy+IU4rWeYND+UJI1AYi6FTygOwbP0
	 yhIu4Vkk/VCFk9kgN4p1yi5Z2GGl46VHOtgR8M/iE9puo1AFOaga0SZbpcrdx5FUWREo0
	 arSGHcUeSVKrj/62E8MMcabjmCcefZr0rKfxW2FUDDuGCJLV7iqnxVEPAKUpm88ptH0mk
	 /wncLnPgxj9CEB6wVzW+qv0FwWZsXEqZIMw3rgvinqZjPK4VVZHr9sRPXdDL1BFOa17S8
	 scvNNZVUOvJFws22r3QsfO534dNmZuWHzgiiW7PZLw5VZnuT1MvYWfNqptdM3edRPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHkQTxcX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9AF606A32D;
	Wed,  9 Dec 2026 13:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHkQTxcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F361F0092B;
	Wed,  9 Dec 2026 13:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821403;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YHkQTxcXcz/FFJJcDUaieyx7gElsnBTMnrUB+O+0a94JKG1gA+kl8KVkb86FWWpTb
	 BcVI4KMv+D8bwlWqdVpAL4MRFZ6xzyBk2kNlCgQZ067F9EBls5B5i4j0dI3VQHafiE
	 Bt4vp2gr/QZe0zLowF2n+1TgouqJwkWnSlViD67LEmfDuNEHK1Qcrv7WYqGTLyo37u
	 hEFCJzyYcmgElZ23fiVun2k5mfUhT8M2Xa1p7mKc+bIwJslfwh3MRHRJTaCXavUAY/
	 /VR7p658HJgRTFaHBzHu2oxwMg4qUFJogW07WjJqRZIS0FnfmEEjTxvwLK9ArStfkL
	 Dt/NC+KU2H5xQ==
From: netdev-bot+sinfo@kernel.org
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Stephan Gerhold <stephan@gerhold.net>,
 Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
 Liu Haijun <haijun.liu@mediatek.com>,
 Ricardo Martinez <ricardo.martinez@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, netdev@vger.kernel.org,
 linux-remoteproc@vger.kernel.org, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, Sashiko AI <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2] net: wwan: core: don't expose ports before their
 driver is ready
Date: Wed, 09 Dec 2026 13:03:22 +0000
Message-ID: <179682140216.3307.16719124857878717741@kernel.org>
In-Reply-To: <20261209-wwan-port-ready-v2-1-82cea1f50547@oss.qualcomm.com>
References: <20261209-wwan-port-ready-v2-1-82cea1f50547@oss.qualcomm.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
