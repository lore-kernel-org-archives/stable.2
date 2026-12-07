Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679788;
	b=dp+YKti5m0Y0bP9c4gMAVcPNF3M3h1ELV+INcbK4LQyGVwfZXdTPUvEMicw7n1ZUowv7
	 boajXUQ0wy8XBpF5oy3UZguK5A12yMET/Z9hugXmlWMPKOXaNyOVbWVp1fwA6ug3QEXg+
	 KBGi+PCY5vMzFPKM9xb5PGwoeAgmEYHK1u8rom5bizMUnasRCUdB053UQVSJ0Xc7hm1OA
	 BOSeUQ8Any61/AiknjTwQEDQM9r7ImUgPvMjA2+DSUx0hWJ5djVSyFWSeriyQVA+JFlO5
	 LwISnK5Ml2mx8kprVzuR1W//3Bbhri247vmP/GeoDzk8sBp+JqzF5YQO8iGe65CKocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=Z12dhtYGn4SoKvGRIudwPJQYvdKAviUZmte3tifcr14TFwZHUQLYfV6icGg1KSKPyGTp
	 6sfzVvAjwDTotL4Vp1MI5tVAlUXh4JMv+AyDeG32CriJCBRr5F/+hNL+iBeSmg7TyKCvG
	 yKxL5PU9+iDtrdUWRee0LCP3UHXgLsnGlkcAoMlDMSTh1Ak+l/2Vawvxf6kXzNGGiGkV/
	 TkDvchte+9bsfwFLWLNxmoxyMzeOpWH4/hnIoW0PieRC8NoaYQCOGwPIn+I52YSmRLDAG
	 mN2CyET6P6NUnXFBs0C7nDFJqL+hOX0akDjH4LU5IV7TUs4BTJnzd1E0cEVgxz3uXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfw3YYdS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADA7606A335;
	Mon,  7 Dec 2026 21:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfw3YYdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62DDF1F00936;
	Mon,  7 Dec 2026 21:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679787;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hfw3YYdSMKyrpfCBiqmZgr6oLLeDYL+bUJjKRaxLgVGarD4HqQdsdEyGGsIpBXn6D
	 fGd1exxt38n5nvenKHSePjmmPn980B2tbbYsSAK3yLF2i85tbe/TqbaLfc/FNnKmV8
	 fT45RQYJKh6flPPU966gYH5gh6SfhFvKiGgRaK4cLEml8FyyhtYN4HUz2Ix9RuPq4u
	 gUaYk7q/0IpKTok2FxB5rGFA881Bl67wpjNFh9+IA9sXG/gfcveeDNqlpdiZ+aex7k
	 3x2PX0tjSKKnwmqKAkP+zkOXG8s1IafKgN7yR9rGrd2O7xeD7Ccu5kWKdu6w4tK6oL
	 c/epzd9AkRRgA==
From: netdev-bot+sinfo@kernel.org
To: Xin Xie <xiexinet@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com,
 qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev,
 bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com,
 liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com,
 lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
Subject: Re: [PATCH net v11 0/3] net: hsr: fix super-packet forwarding
Date: Mon, 07 Dec 2026 21:43:05 +0000
Message-ID: <179667978591.3307.1766115082988706789@kernel.org>
In-Reply-To: <20261207213652.1989-1-xiexinet@gmail.com>
References: <20261207213652.1989-1-xiexinet@gmail.com>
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
