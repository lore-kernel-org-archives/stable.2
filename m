Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927273;
	b=GEoVhpJeKN/R63qQ2rMYnPAh2yKAlE6qsCi3/X0LptuMANI9BXMfKGS/ICJ9SBPCZkyW
	 u42EdlSOLb5Zi7UjR9kvJAw3CZonBUmY5i+JHKLM74JC6lQY2CmhDNjthd+WHFibK2+07
	 +Y/l/oXUuUP8K90eKxRyo290xgMV1yBVLHkoDvGdpRS4ERZpBUZeYDJoMBI8oHmsS6yCg
	 RJ3lFxjupvUX+2y8fqyusC+Gv+AC3Xo/MEC/7d79iaxGQg1Ie5CoKg6DfvwvdrDiEKBzY
	 53ml+1pABO4L8wLHWwuXhy+uZVvNKmwX2aGFZyejEs+uCfvuI/qA35aXICw4GustUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 CC:In-Reply-To:References:Date:Message-ID:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=dq2EmepDDRSFrgIPNVpUZCdMtrfPPYVxmMF799T+o1U=;
	b=XUly46FBXnck20AXi0TBUBxV4tDNBdk6Mp7PiM1N3XmfARVem/YxDqLD8RcpEBnmFeNi
	 DV7epph1Z0ngOdtWDdXEtA1qP3wdCkD7GCEMkyRM9S2gLQXCl2JeVLnoUp0HOF27Y2WPy
	 +5Q17OIj4iE4SefKXTXkjG2TvnL+UxtalCSrEFCHmVYVY/VWNEl8HZfhsrU6M5IR9Q8FD
	 JAOaRUgjixyksIUq/VOTW3sqLUK2yVJAcqytYru5+MGI60oB+EGPkITOtWXFTcOp5rDbW
	 x3qqLJA0lWZ022OmH3ccrdxKopSr65PXH2SOBShIwanAm5DP4axVModPzea97MSBH/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="IQ6/+BLW";
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9981A606A689;
	Tue, 22 Dec 2026 08:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9981A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=IQ6/+BLW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797927268; x=1829463268;
  h=mime-version:content-transfer-encoding:subject:from:to:
   cc:in-reply-to:references:date:message-id;
  bh=dq2EmepDDRSFrgIPNVpUZCdMtrfPPYVxmMF799T+o1U=;
  b=IQ6/+BLW3G9OAc0/097Ui8nv2OoZq3GyLWon5GDv1pJ0If2i2NRvqAdd
   dPR3iahFjIrRQ6H87tUt3Xh2qSEAPr93cnmzZB9uR/0By9sQK072/i62u
   PWfiLXdblklsm6BezU5ZD2GIl8x+8VV5foI0jVTTigHlarhSbF8R20JFE
   ja5kHr7HwcnUdUkbLM1RqyMwwC0gjY+AlfAozlXv2nvpxY85//qC0xrp5
   GOPQmRWU6cUolE7GJ+ysvbb7/1Oq3C2WI7xcuoyIDkkrjDv7gDwpYDm+J
   KIkHJYqDd6+0qMBxrRXQMXh+35i1EhjD5rfo5dbQ6ViPWGHJlEKAG6CCq
   A==;
X-CSE-ConnectionGUID: qTVpkM77R/qgdsuwMAjGDA==
X-CSE-MsgGUID: dTwC/nuvS92S2RT3MZ16Tw==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37730423"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:14:26 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:28247]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 96ece614-bd92-4fcd-ba04-040c78e3d473; Tue, 22 Dec 2026 08:14:26 +0000 (UTC)
X-Farcaster-Flow-ID: 96ece614-bd92-4fcd-ba04-040c78e3d473
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 08:14:25 +0000
Received: from dev-dsk-giladben-1b-8ae09a52.eu-west-1.amazon.com (10.13.227.3)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 08:14:23 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable
 resets
From: Gilad Ben Yakov <giladben@amazon.com>
To: <l1za0.sec@gmail.com>
CC: <akiyano@amazon.com>, <darinzon@amazon.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <vadim.fedorenko@linux.dev>, <horms@kernel.org>,
	<itzko@amazon.com>, <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	Yihe Zhang <l1zao@zju.edu.cn>, <stable@vger.kernel.org>
In-Reply-To: <20261219044056.3893997-1-l1za0.sec@gmail.com>
References: <20261219044056.3893997-1-l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 08:14:21 +0000
Message-ID: <179792726131.28453.10068065467947831204.b4-review@b4>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

> The device control register has only four bits for a reset reason, but
> RX_DESCRIPTOR_MALFORMED is 16. Shifting and masking that value reports a
> normal reset to the device instead of an error.
> 
> Map reasons that do not fit the device field to the existing generic
> reset reason. This retains a distinct driver-side reason while avoiding
> an incorrect normal reset report, without inventing a device protocol
> value.
> 
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descriptors consistency")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
>
> diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/ethernet/amazon/ena/ena_com.c
> index 9b14cddf4432..9f644f29fe66 100644
> --- a/drivers/net/ethernet/amazon/ena/ena_com.c
> +++ b/drivers/net/ethernet/amazon/ena/ena_com.c
> @@ -2381,6 +2381,11 @@ int ena_com_dev_reset(struct ena_com_dev *ena_dev,
>  		return -EINVAL;
>  	}
>  
> +	/* The device reset reason field is only four bits wide. */
> +	if (reset_reason > (ENA_REGS_DEV_CTL_RESET_REASON_MASK >>
> +			    ENA_REGS_DEV_CTL_RESET_REASON_SHIFT))
> +		reset_reason = ENA_REGS_RESET_GENERIC;
> +
>  	/* start reset */
>  	reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
>  	reset_val |= (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &

Hi Haocheng, Yihe,

Thanks for the report and the patch.

Agreed, this is a real issue. Reason 16 is shifted out of the mask, so
the device receives 0 (normal reset).

The device does have a way to carry reasons above 15: an extended reason
field, advertised through a device capability. We already handle this in
our out-of-tree driver. The driver splits the reason into two parts and
writes the upper part to the extended field when the device advertises
the capability. Only when the device does not advertise it does the
driver fall back to ENA_REGS_RESET_GENERIC. The change is in our public
amzn-drivers repository:

  https://github.com/amzn/amzn-drivers/commit/7975b2ed3235b243d6d012c3ee49ce28f1a18381

With this patch, reason 16 is always reported as GENERIC, so the device
never learns the real reason, even on devices that could carry it.

Thank you for catching this and for sending a patch. We would prefer to
fix it with the complete encoding instead of the GENERIC fallback, so
that the device receives the real reason when it supports it. We are
preparing that change for upstream and will send it soon

Gilad

-- 
Gilad Ben Yakov <giladben@amazon.com>
