Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390782;
	b=jkPYPTdDjBu4u2mqTMQVuv0w9ZtV6478F3gyGWFFylsOzjoNS5Iy9COHNbHUNWSuQENq
	 iFxAJD8ZAI5Kbavconbf+cLNxwoVPMjdydio2Nmi/qwxWmyF5TSUqHlA/SXUjemas7lJL
	 SUg+CsK+wDqdfxXnfQvsy+iwpJD07kN0Ibx/LN0ZsFoSJkS3Rd76Wnp517R2I6rj9s1jR
	 hIugHblZX/YlAzqKEjmpomiVOr9LQUT8xlcyVTO9XBuLeWonTYAvCVvt3CWwbmaU3iYGv
	 bIx3h/HJhXIvs4t/2AjG+VB6eWzCVVe2E458EYcruDYcLiIMruOfB8/KWEjHwlLq4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=ZSbXKAa6iRjXCI6yXdZv38Sp40u796c1OZF4ELf2LSO6pdCl0JjCFULVhtybo1rqzXss
	 VQR5swr1BrwX3QM1UCKQZDus46gruHsgyf3bx/JvvLyNe902wFSUESBAQWSl/yveMJeSp
	 WmcEZ6V3XrXkUTlO03gVjUvgD1Uv98lt4XX6FbIY3cahST8AP37IPPWRTCr7TTHoO6eTd
	 SZqyyEh/VNp/oWzrL98iR4jr6ZG6W6b6EWH9WANhejeLElVKvxKCyS+jomd6KjFlQvRIq
	 B4GbgBzrpSp3tLtk7ZfnyDkymVNps/Eix7yyUY4ZgLaeZinCSLgekpVrV0reOtvjGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0YQ0JE0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5E1606A336;
	Wed, 16 Dec 2026 03:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0YQ0JE0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEFDF1F01567;
	Wed, 16 Dec 2026 03:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390782;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F0YQ0JE04U+DS4MKZSOsrF9paT5l1eQ2LSNvehfJ4QETa3EVznWV381NW2iTJt+S2
	 zKGiAJHDc3jGtmioCFRv1B5Y/EFAgoEoW7LnThwGwNnKSIJ6CeYa4KAbjjRTDr1RuD
	 bR6/2Cfy8d6Ybb/9DUakrtkirDcsr6d290cnua86j32/yBg/t2xHOYhowWbKqCOram
	 jDqFrp0K8sfrKRb5DR1olX3r2x/urebCDKte6srPGSFj1wkk+a6wdenJays2gC43Gg
	 Vlsujp6cUmVtouTJD3oj6fsm+3XX/9dwj0F3DIX65yxrlIH7giFGK8cQopP91OYPpb
	 KcMnL235yzLaQ==
From: netdev-bot+sinfo@kernel.org
To: luob87709@gmail.com
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v5 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
Date: Wed, 16 Dec 2026 03:13:01 +0000
Message-ID: <179739078120.3294.15420568449257995063@kernel.org>
In-Reply-To: <20261216031039.478-1-luob87709@gmail.com>
References: <20261216031039.478-1-luob87709@gmail.com>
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
