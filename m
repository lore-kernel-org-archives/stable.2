Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445161;
	b=cOWS0hrSn/Cg6YpXxmkDZBPtuyY23jo9dqnLVPcxVyx/eSepO29uOkGIeEbtmRpMWUDX
	 fg9rRjeWW9JkiUusDiGvBcL5m1aApRCO4CSLYMv/P5F6JPr/SttR9QQiKFJoNG/EXaM9u
	 vs4EwLOny5q5EFzYT6f+XPA8V1UZLnsat/ZaoElKT/TEGlKuh5gRRVVoXI8cvwyi7CBTS
	 taFrFiDEuXOVi0VQd1YS+xNJFAmb0Kcv23TBgsKIzBRpiGflILywEMCzsUX4rXVU46CzE
	 gHlJN4i3VRizNzEmTUwducPpELkMsdpgwVEMoThgzCpJMcmNpW27G2kd1aEZ8s2RRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cv5ec/0Z7zQwiBuzt+KeZiAhjiGtSAiT7qDIzzlrvgk=;
	b=qQEGMZP7Eo42ENwNnhp8Mx+pGoHMKHmiqEGbC6okPf2ZE3kLTZGUjjXOoCO5bXfgfWIo
	 fW9NZ5NOPrjtTUxM9Rl/5qO4hiUeLgXQqiFqLDIZgUwW66lSbuTulxf62ZTIfXVHU5TpZ
	 ruzjkvkwdFnODxNFP9EJNOHCIPycusfakovoN41Wn5WoSJOvF/gRlafnTakBwcSL/BJwh
	 p+agpF4/G3r7B37AXHwgGKBwAjSRoRIxeuCB9QgGtnRGBBtrYK9gM2rsQ1GPn1Y0oGH/n
	 EmS9yFzCD8AbUAvDRZLLbqc8DAK5EZFXwV40LLwMeoXjLyWK6coLxKYPGwJP1BYGxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI+oq92z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC585606A320;
	Wed, 16 Dec 2026 18:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI+oq92z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DC1E1F01562;
	Wed, 16 Dec 2026 18:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445161;
	bh=cv5ec/0Z7zQwiBuzt+KeZiAhjiGtSAiT7qDIzzlrvgk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DI+oq92zB9qPgjyKo9iEb6ONJVQnbhUS9GhSVPUiBV25QenGUIoVI/9gP1ewr3Qyp
	 gEil2dM17JB9q99t2++RoIHZYlljITziREaDxgY/AKLpShyM/AaIb/C5xHugZdQHbm
	 v6xsi55ZXJK4zhONrD90vdiITuxvdE4z1NdVIsHqJ+UVRoxY4TTLk06y2AWTg9zbM8
	 90FrXVRIqdkvXrNjafKVePv+EZ+u6zUJPJbSt/JH8paEs9hMDXYnCWyLkSEUEhcAp2
	 o69ZlShlKnQE15Pma2G84Y/wM2LK6tZV6JYn8AJaDDFMl2lu5att89EspyLJVJWt1l
	 aIAS5zNH/0l0w==
Date: Wed, 16 Dec 2026 10:19:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Chas Williams <3chas3@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Willem de Bruijn <willemb@google.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH net] atm: Fix atm_dev reference leak on VCC close for
 built-in drivers
Message-ID: <20261216101920.2f733c92@kernel.org>
In-Reply-To: <rc-b1-20261110-vc-164-2a437f3c5ecd@gmail.com>
References: <rc-b1-20261110-vc-164-2a437f3c5ecd@gmail.com>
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

On Thu, 26 Nov 2026 21:42:16 +0800 Yige Jiang wrote:
> vcc_connect() takes a reference on the atm_dev, and __vcc_connect()
> stores the device in vcc->dev together with a reference on
> dev->ops->owner. vcc_destroy_socket() drops both only when
> dev->ops->owner is non-NULL. usbatm and solos-pci set .owner to
> THIS_MODULE, which is NULL when they are built in, so in that
> configuration every connected PVC leaks one atm_dev reference on close.
> After atm_dev_deregister() the count then never reaches zero, so
> ->dev_close() is not called and the atm_dev, and for usbatm the driver  
> instance, are never freed.

Applied, thanks.
