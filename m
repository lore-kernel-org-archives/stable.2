Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793567;
	b=CHB3bk/kdmVt8yVgsIomEMOpxt1gAankgp1TGGhIFiGgKCyH10AHHcs/+hopZCf+4DNw
	 ckz6pLEeMkfytzDXGVd6GElnWF2SdpnjrPFehLDMPZP7DtcuwTKx8MO11yNwojZSyHeZ0
	 vnWdehsiqMsbeaxtguYQK93lyqiCMPS8V8nbw+5SB0jAZURLTkOcDUg4G2uOEddUOKNIy
	 cDEHx/i4peKf4RAzpuvELP/7t5Dp9hrn/eoYMt92FoLmT6r0I8tcN23C7jz+4huI75e28
	 +laB0TruyMQebAI0y2CAVaXolGvZGd53BS9+2EisolVGXzFaAXPbPI3BabwGfChVeyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793567;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Rspamd-Queue-Id;
	bh=xLCibPUQ0ykvdt+BmS5anTk8gwf6NGgzKxjORunJXPE=;
	b=rFqeSKDX3jDqbWWu4I1Bzhl4q8TWzfOADrrbslTYQSrU5OsKkphAxFxixXNRdLNEaMrw
	 2zXBFbA6T5LgGL/6ovygyj+D9whfGoP81dkT/u+vpt4b0nhBp43/+3ZspWvL0exxhsri7
	 rXt359vGMYOQAPTHnZoBKIhnl7EUmE/W1nfsVCOJEjl2xvZaRc4Kq20Lfzo1ld9dbFE4a
	 kwArlEqZb5r4ce3uI58IyBvT+h6XVxei0FJ4aPHl76oeJzbITCBVnRvQ8sdAPOrkKRc3K
	 N8GIvNyk7WqErY2fOjbl/jCpgdkLml+7ywAot+JF4z1C+yOu6Q7LwHTUVcUxxL3Gnyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=steffen.cc;
	spf=pass smtp.mailfrom=steffen.cc;
	dkim=pass header.d=steffen.cc header.i=@steffen.cc header.a=rsa-sha256 header.s=MBO0001 header.b=XibVxa8x;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA947606A31A;
	Sun, 20 Dec 2026 19:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA947606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=steffen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=steffen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=steffen.cc header.i=@steffen.cc header.a=rsa-sha256 header.s=MBO0001 header.b=XibVxa8x
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jsrT70VRJz8vk4;
	Sun, 20 Dec 2026 20:06:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=steffen.cc; s=MBO0001;
	t=1797793563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xLCibPUQ0ykvdt+BmS5anTk8gwf6NGgzKxjORunJXPE=;
	b=XibVxa8xdwdy7P+KlyQZdnmFfbmF+Bv7SSHX+MsrSVymN5O9WOjdw1HMwnOpZbS2blVL9O
	KH/N9VBklvJhFniKgGVHssGXT4lxeDgx+Z7aWqoYe20yvmAdBz4xh+UOtLBHcsp1yIcdu/
	cz/AMV4r1MXHM2K69k/d5VGTT3EDu3znZQjR2WxVh1Pl8+88ElP2vW51RAAWRve/dGDhzn
	2OObCXwTGmyidbVAaeHA3+fAeYSDXMdJnMMPPQJaZlZDh8/d/X6daoK9NLhJHp/b4f7VWv
	FCGTMnA9FFE49RHJE7s71LvrrlWj7/DXuzmVbR76s+ZZdGOTu8CISgOUx6wMgA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of lists@steffen.cc designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=lists@steffen.cc
Message-ID: <d2a044bd9f47e503ff3073c40af9338931171c75.camel@dirkwinkel.cc>
Subject: Re: [PATCH iwl-net 0/5] intel: fix a Tx hang at boot on I219 and Tx
 hang recovery
From: Steffen Dirkwinkel <lists@steffen.cc>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel	
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, David Ertman
 <david.m.ertman@intel.com>, Toke =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?=	
 <toke@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Curtis McBurney <cmcburney@telcobridges.com>, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Helge Deller <deller@kernel.org>, Kurt
 Kanzenbach	 <kurt@linutronix.de>, Steffen Dirkwinkel
 <s.dirkwinkel@beckhoff.com>, 	stable@vger.kernel.org
Date: Sun, 20 Dec 2026 20:05:30 +0100
In-Reply-To: <20261123-e1000e-tx-hang-v1-0-ecb4309942f1@beckhoff.com>
References: <20261123-e1000e-tx-hang-v1-0-ecb4309942f1@beckhoff.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jsrT70VRJz8vk4

On Mon, 2026-11-23 at 10:55 +0100, Steffen Dirkwinkel wrote:
> Patch 2 fixes why such a hang, or any other e1000e Tx hang, never
> recovers: since v6.12 every hang report refreshes trans_start, so
> dev_watchdog() never calls ndo_tx_timeout.
>
> Patches 3 to 5 make the same change in igb, igc and e1000, which stop
> the queue on every hang report too.

Curtis fixed this in the core in the meantime, with commit 593142f8baa5
("net: keep txq->trans_start on repeated netif_tx_stop_queue()")
So please ignore patches 2 to 5.

Patch 1 (I219 ignoring the global reset) is still relevant.
