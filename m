Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705430;
	b=yHLJxJvnHwEwippUwttcWeeg53HouYhgiIYTlL7SUlBrtOXPxVFpHO3AOgZDjcnGiMX+
	 a9uOc/WfM/yQ/rsJZqA8+kbS7F3KR7hkSf7xuRSppaQ/sosRcK4zsluIWCXbW3h1Li/lV
	 d4e4hiAfntH3qVnuClPoVDxk7qMJACOPOG4RXTlHfrfOxJL1lGjUW8qS+jpP41J8ViBFT
	 rB2MpPcT3o8ubi78x7RFsCzbWQEEijGjF5j5GtLXdrqfZhdYdPfPgJuABAUn9oz7eMDoG
	 aoR6gGQu2/ZUHf26+cpMh2TxR/6VxcJNovB8Jj4Wu0huJjLA8l4P/TxgslXvt/8dQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705430;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p+pAm/h4ihS/2P+flXeQQ6+yGdlForAlcDmmXEKByNY=;
	b=GuM9zzETPtCMvwt2qGJoUUdBuG55uCHnFN4Y3KDKvKUZ8yvEHm1kbnBkn4UqtBfNIrr9
	 I9eOO3LqsqH03blw2sv0iAq5/G/GmzNuqbqTM1t16xWiUDeeSEaBYjmgAogueQyLJpJ4n
	 9j3rihdIgRf1nyIQwjQtzBjKxesgJB2FI6qVMRp1yx+AgTr962p3KAdljo1xBOKV1ViSa
	 PPiJjQj/+3VCwbyl2IqAjZXert7wEG54SkoQZQLcK0btFClO7WjofDmLgsJ20/dzthpPc
	 8dc6v6NfmDwmZIX48RVBxAw8RGM0Yb9BDAO6XH9jDrpXwoJUodaDg/X2yOphZ6LQdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhiHD69r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B2A606A32F;
	Sat, 19 Dec 2026 18:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhiHD69r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ED541F000D9;
	Sat, 19 Dec 2026 18:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797705429;
	bh=p+pAm/h4ihS/2P+flXeQQ6+yGdlForAlcDmmXEKByNY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LhiHD69rgQS6GC3oJWlO1yJu0NSgtpred5IlMUE33wunt9p5+fuGV+jkE9MGjBrSF
	 0xPcOV3L/UsusqiJURzEhhJgDiTs60q9Ir17nTRWyRahMBHYZW94jYv/j91+zRe5iS
	 /xAnbF928sXuL4uZmZUkNuB5qM1oFN+zzbTmItze6T6K5MvBtKvpas/gyObwwrf488
	 Vzp6QuuHan8y+7CcQYqHDMroshF+UzxJU0MEltSAX7OlZdFtpGRGEwscd9KzhSr1iX
	 opKWhiEGwbddwCjUhE+4BdKz0+0IFkm0WycHK0Q4bHkTCvlhiPJY0i3WQXnnApEzxP
	 oX2udM5dlcGpw==
Date: Sat, 19 Dec 2026 10:37:08 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH net] net: natsemi: fix slab-out-of-bounds in
 dspcfg_workaround
Message-ID: <20261219103708.12bda462@kernel.org>
In-Reply-To: <20261214084320.519512-1-26031212453@stu.xidian.edu.cn>
References: <20261214084320.519512-1-26031212453@stu.xidian.edu.cn>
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

On Mon, 14 Dec 2026 16:43:20 +0800 Xincheng Wang wrote:
> The dspcfg_workaround sysfs attribute is attached to the PCI device via
> NATSEMI_CREATE_FILE(pdev, dspcfg_workaround), so the struct device
> passed to natsemi_show_dspcfg_workaround() and
> natsemi_set_dspcfg_workaround() is &pdev->dev rather than &netdev->dev.
> Both callbacks call netdev_priv(to_net_dev(dev)), interpreting a
> struct pci_dev as a struct net_device and triggering KASAN
> slab-out-of-bounds accesses:
> 
>   BUG: KASAN: slab-out-of-bounds in natsemi_show_dspcfg_workaround+0x86/0x90
>   Read of size 4 at addr ffff88800d32cdf8
>   Call Trace:
>    natsemi_show_dspcfg_workaround+0x86/0x90 [natsemi]
>    dev_attr_show+0x5b/0xe0
>    sysfs_kf_seq_show+0x1fa/0x410
> 
>   BUG: KASAN: slab-out-of-bounds in _raw_spin_lock_irqsave+0x4b/0x70
>   Read of size 1 at addr ffff88800d0f8e20
>   Call Trace:
>    _raw_spin_lock_irqsave+0x4b/0x70
>    natsemi_set_dspcfg_workaround+0x8d/0x150 [natsemi]
>    dev_attr_store+0x5c/0x90
> 
> Use dev_get_drvdata(dev) to retrieve the struct net_device stored via
> pci_set_drvdata() in natsemi_probe1() before calling netdev_priv().
> 
> Observed via KASAN reports on reading and writing dspcfg_workaround and
> confirmed by code inspection; compile-tested (W=1) without physical
> hardware.
> 
> Fixes: 1a1478096088 ("Subject: natsemi: Allow users to disable workaround for DspCfg reset")

Looks like the feature is completely broken then, and always has been.
Please delete it instead.
-- 
pw-bot: cr
