Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918617;
	b=y4fneNU+0QRhpKcud79vS4k2ky9nLVyI9AaUa0wAHhQG/SMlzMcia4wQezsDaoklmOWT
	 1fKoZyi4tlRZxsCzMZcr9ZNVKFOPZzYUe8FHsrG74+IFU8Um+Pzy+wLh9rkh9u08sqauj
	 K6Qy3ArD+pJoQsyJmlRY0X8igco9RdPdyfQfMAaFHP1O4O0rLWsTMBYIn1FeQ/jS6f45I
	 ZuADwozZvsfT8OyG0FzDmCc5wp2mb/BEJNwhHV+AzDNKJ8S2J/+rUCstm7gPGDAeEm+Xx
	 hidbwa57LdkcVjaJpJ2llaghgon8Z+OUL57ozMHcy2PNcWMni0azsdcesa/Cd/JdFbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=vAREJEbXbIDf0tA63noZOZEJLbDC+ujvOgvipjXayd5upgvm83uquMpKSNU+8MkEBs2w
	 Wuyd15zTZW4atVTEdkTbdgTtlib9YZ9cVOdmJW575mL4yQKp08/80Hab0unTK+SDip9bP
	 EXQNsBCeDPp521Uk5T8joQGHYVmGnUrVoaz+QofF7nRKb1KvqhD3UoeJ3A40eUz1/dQdA
	 +SYLVzuq+poNnOQBqQS11Ox1d9Yozj4yFxGR6nr/sIIBRCeKyheyDdj6xGBtvonxgGT5H
	 8qrawEGmfa4MC0RD4SpuCjm++56WX4yMONkfU0WMYdw9wfcx98pSgQJWaMP9Tr6z6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFkUZavI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC733606A31D;
	Thu, 10 Dec 2026 16:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFkUZavI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EF91F0092B;
	Thu, 10 Dec 2026 16:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918617;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mFkUZavI8FW8sSvlO5EPrDY7e2QQ7PAiaHydUmcwx/vgd22RntiVv36hVFfMVPvqk
	 0YFdJaMw+Lhq4BLHc9Mev6tL9eAGh1q8C0g9PfjUF2LuNxtZAhDgLiyDxca/qpPfxe
	 Ha3zOKi6LdY2Pkmhi468Y0Lt7y2Rr3Uq5VeZyYOhXxlGD/39RCFBpNvWAq8vNCeStQ
	 T3JpXiRB4tF9X4ioqp5CxZINEqh8LH3zpzchl5GhAVIqGa1JwrtHgG26YjiLFNIqwp
	 wJArvUO4CQXVHUsXiE6R8z8qck+5ESdLP/TeA2u9U1yu4MqI1A2KPxIj+8FA8myM2B
	 U/NWZMYVcX0cw==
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
 stable@vger.kernel.org, Sashiko AI <sashiko-bot@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v3] net: wwan: core: don't expose ports before their
 driver is ready
Date: Thu, 10 Dec 2026 16:03:35 +0000
Message-ID: <179691861560.3307.4375938458931876462@kernel.org>
In-Reply-To: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
References: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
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
