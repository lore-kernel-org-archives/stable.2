Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660565;
	b=sNJaHtfZq7m/vMAlXpkL/tOH9kFVfnw11aRU162jz/d1aC8jQo7xVu8p4T9UzOjPgS7c
	 d/+txLU0sClC9LvB9uotPT8jTV54HfGGwwsk4bGxzuimv3Ic5Y4Gaw7qfwWrjdlFTMkSY
	 QE948bky/yquMxn1K90k5SIzWzM9PZrJwcSPX3jx9w1c6kzyK29UDmcm+zgCtkMBRyBKS
	 tOHxQqwvxJHrFE90BAIOk6GN23y4ftJsOJjgxy6NQliKus4Xl1nvv+yUfwVDVAqV/cmhA
	 GFBGRxwFAatsXaKbZIYYRiU9Qr06c2ocVJmBKaR1SxYTkruKn73ob3NnIcVPnT26Tkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=zYhyiQpbY8QRmSgx7BaZu6QkXvdNdyDdqCk2XLG1DpgUEXZ5CdpAkWNw2ctTgZDGGEFt
	 yoMhx2G72CggcNbOZze3h+UTfCMIrLJtgUptyopxABIgEcPMBoVNY7gMFl1vgqw/yE3Kw
	 EfXY+DdPztBQQ8y5tE5mRpB19AHqiu5RnNDNJs4lRKbXALVBwyLyAmgmrPLKh5Nscwx7M
	 HaCjBwsCtesqaovV8414orNnnZHPND4aVilO468AuIMYMfQnD2XFLe+EBxZy2IhuzLM2X
	 Qfq36WgpR/nzwJ3dVD3GZxvP9Ho2nbF0lBcAn14QIVhzyvOZlX4sYXRI3zdAYMZhbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PP1XHP1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C36C606A31D;
	Mon,  7 Dec 2026 16:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PP1XHP1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C581F00936;
	Mon,  7 Dec 2026 16:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660565;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PP1XHP1OGJvYK55WTP8B3xMAM9iUrrJDSJftAJ/eQ7bO9Z0gD6tSVXo3xnWnhBbUh
	 6j8zGXr4WIPRpjXVl9giH0Q1ZjG+3WSzmA6b+5u/ADjXw6qyJpZ6qZTRQsQn7XJ+Av
	 jVQ16V8xLouX8z1vn7XKlS1DAygsOgjp2l/gSABkg3BfJjeTvrBkX1fBLxy/0+ej3I
	 CLdnvEou2XxGX2XXIDdOdvw/3uCDjZLbo6bCfwoDdLHb74JwUXXcBZDuT+mhFz972M
	 32B4LcxbTynJAQRlM7a2II3VnBojNnefcGwCMK+F+IwHFWXLoxFoLt6l5GiK0B7eLc
	 O/+u6q6dViLAg==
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
Subject: 
 Re: [PATCH] net: wwan: core: don't expose ports before their driver is ready
Date: Mon, 07 Dec 2026 16:22:43 +0000
Message-ID: <179666056374.3307.2360580433101810584@kernel.org>
In-Reply-To: <20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com>
References: <20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com>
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
