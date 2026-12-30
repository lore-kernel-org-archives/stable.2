Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662480;
	b=ss4nurTNOKymsksJLmy3g7Jj/1WPDHdoueUVhXSREN6hr+GgLUEjHZXzcaBMlnt6bYGo
	 h++OD1q1MP5td+DIefHc4F0svUkcTpwhUjylqJsZKiNOG+V5p7YHqrcQe1ZRYm/K6O4nh
	 Q0sohWkCifkeFT24NhsqPAHK8JW+tHpFD5nfpyYOO18073liYUmuwsoTm79GNuRcC2zpq
	 sj4bPYNC0W34ShfdYC8Z4YPr9MMqt7VNpil16c6YyTR+FsK97KCdKxuXxchK/cM59gLcp
	 SFx5zNRcXMbSXIFbQ19Oei897S6eqzB5wzThxwsj28fJyFzdA83xztOVgQAh61llmOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=h7xpaCczGvVfjOreQ8WI+iH+CUL+9+4VKKuXZbKCR1c=;
	b=uh1Bl7WCLS+jcHkw2ely+ZcfZk0ir85Wniu6rXO1qbSz1rhSM1E6Xbx8+jdZqAn9Vxzg
	 8zScIanMLm/7TPzIaSz8CxqOxPOWtoFEFDRBuRo7ie22xN/S8ykgpKaQOB6d5Mpk5uv/0
	 rgO9kt+SsZ3x7ToQ9Cwt20SP03Y8Bpyr5svEMZMgC4c/bI7cfkHl1HWk7FctDX2OFKKNU
	 Y322gfP+YohNIvnN3snt9BRV2BhDko7DXuLa4Z6zhpnJvHkGjvDTYhe7wsMOzSIDIdk4v
	 3oRvLbKLzQp36Qr1Q3sHtG2iSsuLv5taMfkG/GaFHmaLlAWuC1BQzjcULtXtAWReOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YO8tKm/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4E6606A31F;
	Wed, 30 Dec 2026 20:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO8tKm/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F174F1F000DA;
	Wed, 30 Dec 2026 20:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662480;
	bh=h7xpaCczGvVfjOreQ8WI+iH+CUL+9+4VKKuXZbKCR1c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YO8tKm/OG6ygAFN2588jJ6R8C4RK6A87vcGsngCYwso0oioM2WYiRpbUHpPxfLQzf
	 SdegrnCpy0lStJ/OiddhuBe+R4HBz0iryepHl0tQonboB0XrwZ3I7neaXV6eQYqijQ
	 PZJhpjtKYOnrz+u0isD0kxAzWZKEHDUekvDOsi+JyoV02QDGhZt+X58pi5M5XxbeMK
	 9piyoTszTUP3tQgZSk5UrYlveoWd7rFiMcRJkUghYno5yJGx4nf5nRgJBG6nWOF7XW
	 NJyWACMoDMP5TNPGBtIdwJb5WDzAKl+7FTiMayWr78ZbmrrS+j3c9KTGV3j5rf2CYs
	 cZaP3DMgRTIJQ==
Date: Wed, 30 Dec 2026 12:27:59 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Nikhil P. Rao" <nikhil.rao@amd.com>
Cc: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
 <eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, Breno Leitao <leitao@debian.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH net v4 0/4] ionic: fix register reads racing the BAR
 unmap on PCI reset
Message-ID: <20261230122759.3a7f2f44@kernel.org>
In-Reply-To: <20261223-b4-pr60-v4-0-63aac19e6326@amd.com>
References: <20261223-b4-pr60-v4-0-63aac19e6326@amd.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 11:09:24 +0000 Nikhil P. Rao wrote:
> A PCI reset of an ionic device runs ionic_reset_prepare(), which ends in
> ionic_clear_pci(): it clears the driver's pointers into BAR0 and unmaps
> it. Several readers test one of those pointers and then read through it
> without synchronizing with that teardown, so a reset that lands between
> the test and the read makes them access the unmapped BAR. Patches 1-3
> close those windows, and patch 4 fixes ethtool -C updates that race the
> queue teardown and BAR unmap of a reset in the same way.

Dunno, this complicates the code a lot for a PCIe reset
which is rare and probably fatal 90% of the time.

Can we not unregister all the interfaces on PCIe reset
and re-register them back?  I feel like we used to
try to recover without unregistering the netdev because
hotplug was unreliable and unit scripts wouldn't run
again to configure the interfaces. Systemd solved that.

Either way, the finding on the last patch looks new
and needs to be addressed or answered so:
pw-bot: cr
