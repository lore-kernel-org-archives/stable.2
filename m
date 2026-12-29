Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505426;
	b=VpvjPlz1w6v6Wel6GjaI6dDEdyh6OVr4PBq8MjtSuFotrAYAEvvdcwBkIiDpysbiBmr+
	 k/NJC0wV6s3uNro6QaUR9g0Dn3GWdpyjYFXXTHZgzovn7IR1iCwU93q6pvV3l7ziiQOU2
	 0viMiXSLwMBzeqhYH9oTT65U5ECiu8ItvaQr3/ueqg87IKOBoyN+40v+VO8flDqEbUqzP
	 BhDEiNNttfoZofsRblxJF7BtazkIMAgIqtl5XI4//BIKkUtLP2lPuudWj64CPqA0Uwf0k
	 UbdkNidYcBIVtdWE3k7odM2yJ/jz6gsX1shGQkuHUTT4QzsLlLoBYFQecOAjZFyew2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505426;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=biGM/c32IB71jlqQhqukEUMQXEbCUEsddMRzI6HPpas=;
	b=av/pJT7zQ4aMjhMgLMuAGSgGRSIN/cNkKTKHIhvxo6Qnf8w88EYbfX1iV0UBblrOOTdw
	 /y/NSIOvieyjs6F4KXzWRU+awlPPo5BgMEixInlSUEQpMb8uwrBrhL+Qqv7EQubKCvUZU
	 PVUwds5Jx7n+Wo/8baOYz1eBMi6saQHwLytGhCNBaH96sTwovkFTBDnDLPluaz1B7PWUq
	 XPiNNW97oRbAgcMWCXBfs+UzhWCRsG5s4yFQLX6ixBitggEdFuM3BdaXgXB0NsKJ5b0OV
	 1eShgU7w4yUz80htNWflaIzM08ommbn387vzcXEhi3MtX58Dt1sgHUUiO03Sg/Eqlcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEbHHijg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C470606A31F;
	Tue, 29 Dec 2026 00:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEbHHijg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F95A1F000DA;
	Tue, 29 Dec 2026 00:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505426;
	bh=biGM/c32IB71jlqQhqukEUMQXEbCUEsddMRzI6HPpas=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MEbHHijg6LPGVYCId605/HeJLOgc1VRmaaYnsQ+vG39ekiQXS4cnHaukdrh6VYIsh
	 0KydgzMriFnT9ADT31ZzVq8bKCxjSw9Zd3uDZ3xwN1A+CWAxdDJhiQzfnWmXJp+vFW
	 Jo+JPJsEXE9O2BpGrK86mS3RGmTGDObHGFq4ggifNJww6a7VzzLHrXzOIWV0q9Nmdy
	 rHk8cM69rOI8omvhw7kD40VhWa3cOtdJogcrkb4cLQmY2t/vBpkHuDpuHmSpb5n/R6
	 l2dEziqCisk+wTPeBUWgcaxgzCq68bsWIOp4ZAQj7X6Lbt9n97OFN5WzaHTAxM4br8
	 WtnuEg90piARg==
Date: Mon, 28 Dec 2026 16:50:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: netdev@vger.kernel.org, Russell King <linux@armlinux.org.uk>, Andrew
 Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, stable@vger.kernel.org, Jiacheng Zheng
 <jc.zheng@seu.edu.cn>, Jianhao Xu <jianhao.xu@seu.edu.cn>
Subject: Re: [PATCH net] net: phylink: Stop PCS polling synchronously during
 reconfiguration
Message-ID: <20261228165025.7d80ab5e@kernel.org>
In-Reply-To: <20261217072748.2026120-1-runyu.xiao@seu.edu.cn>
References: <20261217072748.2026120-1-runyu.xiao@seu.edu.cn>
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

On Thu, 17 Dec 2026 16:27:48 +0900 Runyu Xiao wrote:
> A test module switched virtual MDIO, PHY and PCS devices from polled
> SGMII to non-polled 2500BASEX in QEMU/KVM. A one-shot 160 ms delay in
> phylink_fixed_poll() widened the race window. In the 2.4 seconds
> starting 200 ms after the switch, the new PCS received two
> pcs_get_state() calls before the fix and none afterwards. No physical
> hardware was tested. No kernel selftests were run.

I'm not a PCS / phylink expert but it's far from obvious to me why
this extra pcs_get_state() call is a bug. Please explain in the commit
msg.

Otherwise I think not waiting for the timer is intentional.
-- 
pw-bot: cr
