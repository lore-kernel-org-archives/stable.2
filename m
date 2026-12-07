Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647248;
	b=npWHHm+rSmJV4dYkl9H0A3xZjgQUwj0NymFxNdLhU+IfV0Wf8B8PkMZVHIJPYqT+Lac0
	 9xqLgiLt7W61CbsNV03AgEzCvHA2jtuwpFPylLnu49c9cbn2OGbL+p/SRRelRhWCVClr7
	 sPunJYkO0NNNKeDVG1ixaqTxz2Rn0HYTphuLn0Vq6g7U1UY8NE+TrsS+DZlv/FCrE3BiH
	 l3IQ22aMCCCri5loeIrVtARE7p5b2lJx68OcAe5oLabVPvwA/npdBqSoypfmWbV3ywTZf
	 HTeI/Vib24pLxo4UsngjboJe5x1vOr/dOuggqgdtj6zzsuXyirsjIbMDJkp7QnXvdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647248;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status;
	bh=EJjVSTm8n9alBxdjCL0IJG+Rxdqr2oYpoMnIIoUOjz0=;
	b=b6027DDJn5rDNsnLSU9yRHeetUPayqfASqIV7RVGARH9IG9QZyVMHu8CQtDPsdotHbLF
	 UqteK4/SKbTo51g3O3145+mTpFDX9D2/h/0eM1h0Us7XjARdbet4a6/ZLDt+ib6rBdLcg
	 2lJm4rKA0VltSnRiGTx01MXJK+9Fy/sJQUfHmuv+l2kY2xswr9TIihp9MDzE8QufvgGK1
	 Hwq4KjyRi9to/xmlclv38N3/ca/5GwK0MV0h7LfG1DJnzi4VJUWJzPfuT5oMnYsclYwW+
	 eK52V73V7FruHnX3OUtpDutl2wTvvCaFIyE/ApSc//LCz/HIW/QyurP1QbpJwPQyQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8904D606A6A4;
	Mon,  7 Dec 2026 12:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8904D606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.lan (unknown [IPV6:240e:3bc:2e87:2170:c4ca:1a14:dfed:cb12])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002f029c;
	Mon, 7 Dec 2026 20:40:34 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: praneethb2002@gmail.com
Cc: Frank.Sae@motor-comm.com,
	amadeus@jmu.edu.cn,
	andrew@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	hkallweit1@gmail.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shaojijie@huawei.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: motorcomm: Take the MDIO bus lock in the YT8521 LED callbacks
Date: Mon,  7 Dec 2026 20:40:30 +0800
Message-Id: <20261207124030.211165-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204184945.1687040-1-praneethb2002@gmail.com>
References: <20261204184945.1687040-1-praneethb2002@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa250852c6603a2kunm196e58a4f18e6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHRgYVklLGE5CSEtDH0NCT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUgZGEFJHkNMQUlKTEtBGE8YGkFKGkpPQR8dHh9BGB
	lKSVlXWRYaDxIVHRRZQVlPS0hVSktJQk1LSlVKS0tVS1kG

Hi,

> Another user of the bus, for example a WoL query through
> ytphy_read_ext_with_lock() or a register access from the MAC driver,
> can then change the selected extended register in between. The LED
> configuration is then written to a different register, or read from
> one.

Sorry, but I haven't been able to reproduce this issue on the
Radxa E20C (YT8531).

Execute the following in a window:

while true; do
	echo 0 > /sys/class/leds/stmmac-0:01:green:lan/link
	echo 1 > /sys/class/leds/stmmac-0:01:green:lan/link
done

Execute in another window:

while true; do
	ethtool -s eth0 wol g
	ethtool -s eth0 wol d
done

If my test is fine, then the issue might lie in the function's comments.

Thanks,
Chukun
