Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332526;
	b=lwJ63sRxRmzTj/s/IB8IaCiAIV2akmFgTuCHlC3VLFip6TRbfIdA64KVVtHv9DhIXHX5
	 MpvsKh47R3TUCTJhMA2BLacSlE/NPkhdqN5v1dyt45GykGRn5FVCuAhR5ssVuag9GsLXP
	 UJmoPUkGkaVY2Le+u5Ao+IEDq1uVQmbLWEa6wRbUWvhm0vLdrH/R/HOIT422oWKjLG/lK
	 WvO/GRRHiiGb7J9YI4T/ED8a/HCxP95aq1fIZXeS6kh52+C0edoFHN3AyKwyjREmBuRCN
	 SkuGmMNmsUvAwnjEVFr1dkRyIYfT1sArD2mRip0aN0mSFZVxpQSoIU31HkZNQalgIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kxGdJi7RaBwzvvRgZ4b1yscuOhF+lou/b4NwV5LwEMc=;
	b=VNpqhR4Ti1RvyxUGikvZeXIRFkIgs3ZY/wJh8rdg0YrE+vfsI5zpJgCIAMjyzTUzhXey
	 c9hvlFJS2S5QQQeiCOzgnMha1snB2HuqGeW6DstPsnGsaUkUlkBCcUwD+abwwsITLvQzp
	 j5J3b5r3ZwlysRbdVxYYQgAffjyk3GllrXg8NHQxyX9DsLPHDbVkIu1PAFWSHbg+7tAwx
	 LeHqVnYZyFLzcDlx1gHmELWoDsxUCqHLsNEyBbmS0SZK41/xMRzX3zdSRALIo8i/rFu9D
	 s485t9tfOkotsDO5TbKExaBaZ3IXzW8wfIupEejVnSYsc2BHEUmhUX7lz/T25Vjgxsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUZJyjR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABBF606A337
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUZJyjR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22E41F000DB;
	Sun, 27 Dec 2026 00:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332526;
	bh=kxGdJi7RaBwzvvRgZ4b1yscuOhF+lou/b4NwV5LwEMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YUZJyjR33rnnf4BqBGeQ1RSlqLL/CXv2vlDq/sOsViNrI/rzv2PRJ7bDF4WgXG4bv
	 cU5kg20OoyYL1O4fWQmd4llPqohrryeUin6WraBWBLIIFPp0S4A9uhmQqtwsDJPyjz
	 TMu3wEzb3SawdMLWfPTVqoC0OCGdvkWw0L7xYGZxknnc4t9YjnNqSz7PByzo1iXEbt
	 1vmojA874U0Xn4be6qSitUQJYPf81BrWnIZHMhxZnPx59dsII8tsoVEHIa4/L9jZyR
	 kpuEeRVFFvBVmHeMTOAko1VuxWUFVz6enSHkSM4oDGHH0oe37jTOmcxOh28zPaF57K
	 fmuJtvLsJd98w==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Rodrigo=20Mart=C3=ADnez?= <rear097@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
Subject: Re: [BACKPORT REQUEST] efed63bc78ede446f8bdc3b7b1730882016d332d
Date: Sat, 26 Dec 2026 19:48:33 -0500
Message-ID: <2026-12-26-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAF1-=KdqkjCPuxL3+Sc02iuxom_+4Nwj1_roqaWn_8QPoKHE7Q@mail.gmail.com>
References: <CAF1-=KdqkjCPuxL3+Sc02iuxom_+4Nwj1_roqaWn_8QPoKHE7Q@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 25, 2026 at 03:13:37PM -0600, Rodrigo Martínez wrote:
> Could you please consider backporting the following commit to the
> active LTS branches (e.g., 6.12.x, 6.18.x and 7.3.x)?
>
> Commit: efed63bc78ede446f8bdc3b7b1730882016d332d
> Subject: ACPI: video: add backlight=native DMI quirk on Acer Nitro AN515-58

Queued for 7.3, 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
