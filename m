Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536930;
	b=IT5MjamAvJv/8bt5i1JMFUYbORSmpnewPNCFT7dMKSZr6MRkwKXkKYTGp2RyvEYq5q0k
	 l6WmltiXkiDfghwAcSnvcOrMiyhQ5lWtgJWDnpVCYG+suynpK8W9Sy9JWorxAkx4gujhy
	 +HKHj4YgX0Bz+cqRYCwdoVUyPVcW9Gu1/hrEcPDPL2IgFdif+GzMfMq+Z6YcoJySCn6px
	 kpPib1gbn07BYljbTL+r4axJll9M/BOF6ga1B5YJ722Vj1bk8QzhIwG7uWOktkpfWjDhp
	 +A3x+uAQ2INzAjHenU292o/JpY1R90ipuDfvzUarqUyov3NcUU3pReRngbu82zia4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536930;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=UOwB042ma2epJkvDsnNvLE0bLydY99Njnk+cMeHOPAM=;
	b=bmZmpD1myjb8N4gHWDZKtos4s0cYf8Y2kHKbdHjPi7hSHgrlfO6Cg2kXFjt6AGBpdA4Q
	 +8kbzyTltLKDl4SNQ6UHyZHd4XGi8YsTyVZdi8e8TaRg8W0v5NaB8N8/mF5oVpfDXm51L
	 aflAGlirvpS9LuMf7QcPBry0vsGTrqms2gu4WhKW8cdFXSPJOMB1I/m4vdQuzdTqCeHxD
	 /UmnYEoVjwTyVPBzDsb/Xl8xUGbgNc+sofJZg3jkmHyUkWSREc0zCQjnU5DjVBEyLWlAn
	 RkqhOhnFKtN+Q3khtSKuW1oJuNtHQ9/Amx9palnV2PSIAPinDIO7tGvAXJZHgzW2u8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QSefHbfp;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B481606A31D;
	Thu, 17 Dec 2026 19:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B481606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QSefHbfp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=UOwB042ma2epJkvDsnNvLE0bLydY99Njnk+cMeHOPAM=; b=QSefHbfpGlQaYW1oAaelYiI7fp
	88Y11FXW2noRCivKbEGDcCpYh5Tuf6sTiT4fYExDkNhgyNfJXbY4FAx/R27VWWAYmeI+WnGwwThi0
	o689OqYX0O+k52U+KRgpXPjMp6X1Qq5xDkzMDMt0gJDxBZC1BO7LceCBuONlZCXJ+3kE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeHSv-005kYW-R9; Thu, 17 Dec 2026 20:48:37 +0100
Date: Thu, 17 Dec 2026 20:48:37 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Russell King <linux@armlinux.org.uk>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, git@amd.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: xilinx: axienet: Check device reset
 result in ndo_open
Message-ID: <acda4968-1d5e-4924-bfc8-a4bf7de2cf38@lunn.ch>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-3-suraj.gupta2@amd.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217122704.3807004-3-suraj.gupta2@amd.com>

On Thu, Dec 17, 2026 at 05:57:03PM +0530, Suraj Gupta wrote:
> axienet_open() stores the axienet_device_reset() return value in ret and
> then overwrites it with the phylink_fwnode_phy_connect() result without
> checking it. On the non-dmaengine path, a DMA reset or PhyRstCmplt
> timeout, or a failed descriptor ring allocation, goes unnoticed. The
> rings are then NULL, but open carries on and the first transmit
> dereferences the NULL TX ring.
> 
> The check was dropped together with the MDIO re-enable in commit
> 253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC").
> Restore it. axienet_device_reset() releases the rings itself when their
> allocation fails, so there is nothing to unwind.
> 
> Fixes: 253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
