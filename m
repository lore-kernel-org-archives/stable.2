Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256929;
	b=SStnx5TX1yQd/UBIKsyEHUlGbwtUpkGyh85DLXTimERKxF5HYGcNUxt0WNTxmiQPBZEj
	 S9H4B4jyXc5DW4X81y0v6eKZUF7fHj2nqACllAzCjB2yvl4gPqgxoplnWtqy2TKEv60h3
	 0y2W7WI46V2rbbV/Bgph1xJOWBoZRQrS7GbeKnKPlvIWGHPYDzr/4XzRW6pk6VJf1HDVN
	 FbZKwZsyytiLxyeEiG/xE/z8evfS5MnmbSYIe63qM2Bd4UGm3q31Yis+/DzRZ5JEa3eqS
	 iASUI+Rm3bIlQhznl70M27hXjRbPC+beWW28GYedLweAAb2Xtl6BE7O+pFdy190xeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=QLkmAGvfCpiFvqMDV+EplMb3HNVx7wtHCqomQDyna+Ui0KOoMuIG1+4zCemZiWVph3S6
	 HdgIl9JVD5pxmGC73j7zl14laav7WTUu6E/PXTH/lzYepR5g6ZCWY2sPg48WpH4PS45He
	 2UFa+cwF3KZpOuvmBg3kCGpruDaTI+IMB8AHD42XwyDDmUj0j5rIMJlkFcYajOW3qudDc
	 ySDcgYbnStIF8jP72QNVWxPV1as0wL1enrz3LeSjr04aMJBZNCnCqhqiFoEE2+rxoRwjv
	 1Jdv6y6qVO8v8Si6ol6hUvyyICMmCeQ/Raf5dKYBbs84dyoQmEY/6D3Em0B5R+diLUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H980YtOz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2869C606A31D;
	Mon, 14 Dec 2026 14:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H980YtOz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156221F01563;
	Mon, 14 Dec 2026 14:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256928;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H980YtOzNlLNyXvwIsNVy0MQoeyxKiRgy/XtWvMR14Aikqj4VToWzGGTb2yoL731j
	 5dEQqKs+st01wBTLzaDYLVFbFwMLjz1S0ZToriwLK1tOaFCUTJ+AKrAcBEx64A8ewV
	 kNAXcnN/EJMy3mD10da7y+YNhMbGlwOsrHeveKhOhYArZp/NCsKNX/YlFQf8qKVQ0p
	 dBpklNZx3uVyJPOSeF8MGkat5T6i4BFXJJ1R0GbiZbiIXG2IxCIaMdMOD4oQ0Qx2/w
	 N0K9C+MA1dP9DiXURvSHEHLNO13jVQIjHtBVTafyy+oMUV+a0P16bNWh8ECBb5+j8Z
	 PEhJufJtO024g==
From: netdev-bot+sinfo@kernel.org
To: Antonio Quartulli <antonio@openvpn.net>
Cc: netdev@vger.kernel.org, Sabrina Dubroca <sd@queasysnail.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Ralf Lici <ralf@mandelbit.com>,
 stable@vger.kernel.org, Ji WANG <jiwangcdi@gmail.com>,
 Bernhard Schmidt <berni@birkenwald.de>
Subject: Re: [PATCH net 1/4] ovpn: avoid nesting TCP transport socket locks
Date: Mon, 14 Dec 2026 14:02:07 +0000
Message-ID: <179725692758.3294.8815172479724182781@kernel.org>
In-Reply-To: <20261214135827.1480856-2-antonio@openvpn.net>
References: <20261214135827.1480856-1-antonio@openvpn.net>
 <20261214135827.1480856-2-antonio@openvpn.net>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
