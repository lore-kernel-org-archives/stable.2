Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824337;
	b=mpp2R3u+9Jhgm+fenAvOEBqpKV1GrnYzf3iENMMLVdFSIFHuUIaMIscMOo6Uooaan/TN
	 yeqR/IczH1JSXA1BrOeNIbm9mE348QKqtKcrfsvc/ZFy5GcMyT50pHmpW+5voKq37iLts
	 KZNM8KdHQU2Z06glz4AEdbruhjMSU8f0KMwewDId2gKwcQOnx0FPhWBwFikormfpHhuOn
	 3ZAfX//VUsTm+nyDlxa8lqZiJBV4N2fW9Louvsb7x1yyGdq71mBND2nxl8ZY0Ban9VjTp
	 PqLMhQer82f+o0xm/XUu9JHtMUKaFCrSD2yoeb3F/UufStNf0WKIjakas64Ji0q0m4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824337;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=UAHRxtShsz6UwCmT2nFbwR/YkB70Gm7CBCSUL2F+Lfc=;
	b=bZn7GdIqOXp+3UiJ0w4gmO78bfEp2oV1h4TW+keVaYs2UoHbDb6E2qwF6G0b4y1nXKhe
	 z649q17ufkYE9akVxUbXrsbaGroYqFKVTHsEIOLdK1kuf1FrNj7MMWnUKSpxA5quNv4XH
	 ea1aHzBUPeTf3nF9VswVZsOo6RCX6AemMtE0HrrRD51ZW+dgNVBCgkPJXDvuwTQf6DXMS
	 bHnhMzUJCEJMLZPuqpzsaXwyltoU01bzmULI46H5X8lGpyyQ+y188h6eyId5eDPTP6vsw
	 p65a57Thd+d8+j6wZQtBTF9t6nsnqdWgdyrmFdOwAS6cPO7NYKo8WfUelPCDLuK0pTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HKHH9nJN;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C4F606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HKHH9nJN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E53E61A19E0;
	Wed,  9 Dec 2026 13:52:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B851C601DE;
	Wed,  9 Dec 2026 13:52:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4397011ED1852;
	Wed, 09 Dec 2026 14:52:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824330; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=UAHRxtShsz6UwCmT2nFbwR/YkB70Gm7CBCSUL2F+Lfc=;
	b=HKHH9nJN2f/gA8oWu99uI7TZhLzZK+VoDRY/IUNfBMeB8WBV57cvD/4JEpoCG39QaFPTrs
	haKz6aKY9BUE3T8i7R55KZxFhaPXin72fvnhP+JAdroQYQhqGD4fC3+jIPl/OrfgFJoAcb
	nJ5LGoYg9zcle/GOKDj07zHEwwDcSmQ7mtJhqzNjoIrYeOUZbW8SA7ns/OSRyZ9YIu8V7E
	Dzcua7HSihwsbvQ3kvuW/jAuKGvo3XzRPRTI8MLi+NrTR/5lp/y4aqBRbTkgGL7X97sij3
	A1AeI+C/CP9LgVwxm5QTDjg52rbXh4QFEGbkPZ/TYAElcXyk9Pqtu8By9SBpjg==
Message-ID: <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
Date: Wed, 9 Dec 2026 14:52:02 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Alexey Charkov <alchark@flipper.net>, Heiko Stuebner <heiko@sntech.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 stable@vger.kernel.org
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Alexey,

On 12/9/26 12:07, Alexey Charkov wrote:
> Close a running interface on shutdown, so that the GMAC stops its
> receive DMA before kexec hands its memory to the next kernel. Do it in
> the glue driver, as it lacks a .shutdown callback and nothing else on
> the platform bus stops the controller: received frames otherwise keep
> landing in buffers the old kernel had posted, until the next kernel
> probes the GMAC and resets it.
> 
> Don't rely on userspace taking the interface down first, as kexec-tools
> does by default but not with --no-ifdown, nor an initramfs loader that
> issues the kexec syscalls itself: on an RK3576 board with the link up
> and LAN traffic flowing, the next kernel then fails to unpack its
> initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> frames sent after the handover found in its memory.

I'm wondering if we should generalize that for other platform glues
in stmmac, this is generic enough to consider putting that into
stmmac_platform.c. Let's leave the other bus types alone, dwmac-motorcomm
does its own thing for example, but it's on PCI.

sun8i has a shutdown, it would call the new helper + do its own shutdown
thing.

Can you implement it that way ?

Maxime

