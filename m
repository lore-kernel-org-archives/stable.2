Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648521;
	b=ftRDZfU0Q+yC7WAuCfDOmmUSX/UaGa8Mhx1kzDII0YsilhmXBrKMp4VJF7qYnGHPD6OE
	 5NEUSYMewFFEXOB5RmzYr59vPvKkO7LhXiHpjwBZYJ8O1r7iXIR+tso+WUcZfy2KDSIwU
	 nqHEkvyGm5Y4RM+LGduk1bIPlk2PoKBv9CKdjTvQaxoP4Ep5UVDrFg0nBHbif4FgDxa7O
	 1x1DHzcQSJ+YeUmHVgSyzDyyxP/sNXbY6RYu+tf15SEGuycwPAn6IN+M7bbFkpYLeO4Ec
	 ceFLstSBuMOeVNKWkXTqQ9BObMYmHBsbv1klXoCXTTnu4oUvF3n948SNGnh3BYmwijg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=gPj/+g71oBkVWhLVE9CVs0c8jIPabTAfQVxAAmM82I8durXM6jGEKMj01AzWq1pjARJq
	 cIckBbqCSJUA/8ngj+1LIPzBn7fsiidxyfOZqY9RJaq3py5sI3P/DwLxR7HnYCvpwg0bE
	 G2SnkwYGPRnOEaHLcbruVxtva/yEwE57l+T17B5AJw/qbRw4RzkmOEosiVK06x8gdbUyh
	 Z8gOC86m6k6MU8tVJu0Wy121a+PDjwBb+kBGZarMEoKSJHx7tLU2UYfTAhrhzfFW9+Vbc
	 YXfmAuq0ivzczOXbnbUrVDLr/QF/b5+D47SCd/ySJ35UeKcazA2IoAw3Lg86x5fxVlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TraD8Kj0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DEB606A32D;
	Sat, 19 Dec 2026 02:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TraD8Kj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8BB1F000D9;
	Sat, 19 Dec 2026 02:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797648520;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TraD8Kj0ykRDvZzoE/KB1p3XGiFJfyCu+ZLyUFMtSqovZqMa/U0x1g/1SFXEx0Qom
	 irjIZstkhpz6jVI1+vvHywKgAmcavvHUvTLxwwnxdYWLI78hCAzSyyoLBAJ1J7RiPH
	 wx2mOvyR1uOgTZjQ7un5agREo2unEti94NkwSXAnkE6LFvN8yHWF+Sr1zRbzn436Fd
	 8P442+1GlBxjyZEQryQug6FvdN0BX5Z0I+F45l1qkAavkixKG+HiGKgEGqEumv2vxz
	 0EPQR1DDANb10u1QM3sE98ow2xQ+Ro883lFVZD7aWhYWe1iSD1me8rLPkQxzp3+yWs
	 APn32RsI4yeSQ==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear
 tx_buffer_info
Date: Sat, 19 Dec 2026 02:48:39 +0000
Message-ID: <179764851966.382735.3896111902551740399@kernel.org>
In-Reply-To: <20261219024331.2242918-1-0xbeac@gmail.com>
References: <20261219024331.2242918-1-0xbeac@gmail.com>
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
