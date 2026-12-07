Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643845;
	b=gs1v+rceVruKKUoissiapwtwYq+blfSfkJaKojDRbi8rHlpooxQsn7p4qsGrvFwbDcPw
	 8yztPCGJOwHfd3Lf4zmjszO8toKHpk8nYWs0IJwQmjhIYtJB8Gyi45N0wpMrFJzl9IXVT
	 B7jOWeII/nE9ivhMVoUAO9ATSBrMkXwzka0RxbwHB8Uv8wktJ6ap5YOdUSblnoJJl68mU
	 xdH+FeiLqBOer3Cwty5gJrv5hWMHH0jVBPjytYdL7SbuI/AcgzOY89n1Ob9UQ6thLSir8
	 7R682d3j9oCsE7evTiezrNurnhgTkYilFeUGCvugk//ttDHxLv12+2906RtAdd6cEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
	b=fr6fbv9AXDgX1BOXqAzoRfx10le4oIh+Rb2BLlefp2r8AdGhklgvBHaqWn4yBc6juiP5
	 rAvgbingbYtoNctffI0abQOWfy+r3cjDd9P4UQtghdKBMCU3Uf43PrQQ8MLcWOjrgxi9d
	 x6iRQDZh7CmKwYzo74yMjLjNlAvhXHpVX1AQGaHRdf5AaO9+ux6W8TlohMrWBDpSkeZET
	 ZLN+YQ20mbqxeTGC40AzW7TZ6PeJIvhH8rEROMLcS56+BFCGd9VWzNJZoqQ825Unv0lqN
	 0i3CrhF+k1VxdROwW7pQpC9qp73EvzuKR01LmFiPUfBmtKflJXhMIrBsSJGnBih2BkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QVPby8hN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DDC606A32F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 11:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DDC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QVPby8hN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso36836205e9.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 03:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643843; x=1797248643; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
        b=QVPby8hNvkgF69IzakXzsSaK5F5wW0y19mL3y86JMHUSppbqEpsUk2tuecXq6FZzWr
         IrnNFslng0p2x/orejDd6Nqi3lcXu178IADTpFq+3r1L4qcPtFhZIWWeBHk5DOSkUjgI
         WpVGWwCrckHTDg1hbNknS4gJpLUcQL9urhhYcUfycoOppCKZ0D2XTHcAt+zU+xdoEfWB
         jmoNJm6w/MlL+s6z/lCvFb2xJpCNPh9PhOVE+xjtNLHNdhfwJ915BJAqq+ydLC+6y8J7
         /SXjo1PQ9FKSh7oQWMngzx7W2Hx+HGaKouHIFZaENnZJRQmvcuIILAgMhzLZQLYRanMT
         rriw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643843; x=1797248643;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
        b=hr5M0Td6bLUpAAC8BbSfx6L3I9Aawmlu0Zd1JbgjC6uyPsjCWCPgMu9htDYH/4fNai
         4Ugc859AT1JqFBgzrNjiCCcEbJVHTWAW2MEVRUiWZ03vl9DMqg8oztwf0FvRJQOkQh1/
         HkvpIYc3EJDyyY9u/yLlyEIi9vYCKqDAxU2p9fBTPqawmGfKFz5uatotP42B2g9DVkkA
         UTgxPrruGCsbMGw1/OOMK7I5e6uCdirPZj90BvywKukfB18keQZokQYDnKPXWhFPw0Bl
         QcxtSQ+3AVrwJt0S33p4+4EuDlqf8gWezqx0Lq53/LUK4bCWRhwzaX2Q2KiCcBbzrOzH
         faPA==
X-Forwarded-Encrypted: i=1; AL+hErG7HY+TtLweD86XNwXVSGlkEOyBj0zESYvpqBnwFexkS9ao1SFRDyE6LjV7zJ9zxWW2F5LczT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yE51w0CeLstH1selfG/QNtLf+iujCP8vRb0G9QV5/jKhkcyyH
	CTbeapznIFKXqEd8wLNojm4NigSdXViRY4aVrZo9EiB967oNJRrCJrdgETFplMLnB1s=
X-Gm-Gg: AZFdTZdAa9IN5m0+GKN1x1aUBc+Zt29cZq0GQgezqMo38MU8DC0jFd+wxumDog8U8uG
	/xzuR8CsuJBkTQo09JZJw4bNL3XoyDsYgSs7sSKc/q7luCapzKaQLwL1aoWtkjgLtBww4WPsoFz
	A2VwRge4muYQ5smT9tUadQsrESRGi7ZrvtQcJxrlG6QasvpmlzRuzvs2TKhxf0r845srTq6UOYb
	TqWb2752Ipipe6yannZJKySTlH3Fc9C1rAa5Dbyyr+VsdoO4bfB61M7jNrq/yPPXx+T2EGA5a/I
	+8RpLLUxHSKDCuyqVgtx/+4Bj2g8Rrc+RiizYBStt/nDKlqbs1W78aZGULj6t6pMBO8VSLX+7fv
	keYtD3l98O1GRCC//ZrquIVdBzxMJzntiExfokyrJKW8JpR+Rp3y7e9ubFwgSIt+5ruJzPcloYm
	zZJvEaMvrQBNlKlKfUrF0Bf043IIGU0chp9vSl6WEphEMfao5pPIzTpiHFwCAhErdRp//Crzs4u
	UbH6tP3hIq1Hzh31rS+dLrSqfrRAr2hBSjTEGQXrxidJ42dWaOHJmVYU20oDydW6dlu3B3GXoSP
	ryl6w+rvuIw5KG5N1PoJ6X1rchA=
X-Received: by 2002:a05:600c:6b6e:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bbeb8bb055mr160970065e9.15.1796643843333;
        Mon, 07 Dec 2026 03:44:03 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm150858375e9.0.2026.12.07.03.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:02 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 12:48:05 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	iivanov@suse.de, andrea.porta@suse.com, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for
 map cleanup
Message-ID: <axac9ZBMP38EKTxX@apocalypse>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
 <20261201090717.2470936-3-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261201090717.2470936-3-wangxiaolei01@kaihong.com>

Hi,

On 09:07 Tue 01 Dec     , Xiaolei Wang wrote:
> The rp1 driver open-codes a dt_free_map callback that frees the config
> arrays of pinctrl maps and the map array itself.  This duplicates
> pinctrl_utils_free_map(), which the pinctrl core already provides for
> exactly this purpose.
> 
> The local copy only handles CONFIGS_PIN maps.  Because the driver can
> delegate map creation to the generic pinconf DT parser, CONFIGS_GROUP
> maps may also be produced, and their config arrays would be leaked by
> the open-coded version.  The core helper handles both types, so using
> it removes the duplicate code and closes that leak at the same time.
> 
> Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index 99566a25ecb4..bf2c300eef29 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1089,18 +1089,6 @@ static void rp1_pctl_pin_dbg_show(struct pinctrl_dev *pctldev,
>  		   irq, irq_type_names[pin->irq_type]);
>  }
>  
> -static void rp1_pctl_dt_free_map(struct pinctrl_dev *pctldev,
> -				 struct pinctrl_map *maps, unsigned int num_maps)
> -{
> -	int i;
> -
> -	for (i = 0; i < num_maps; i++)
> -		if (maps[i].type == PIN_MAP_TYPE_CONFIGS_PIN)
> -			kfree(maps[i].data.configs.configs);
> -
> -	kfree(maps);
> -}
> -
>  static int rp1_pctl_legacy_map_func(struct rp1_pinctrl *pc,
>  				    struct device_node *np, u32 pin, u32 fnum,
>  				    struct pinctrl_map *maps,
> @@ -1286,7 +1274,7 @@ static int rp1_pctl_dt_node_to_map(struct pinctrl_dev *pctldev,
>  	return 0;
>  
>  out:
> -	rp1_pctl_dt_free_map(pctldev, maps, reserved_maps);
> +	pinctrl_utils_free_map(pctldev, maps, reserved_maps);
>  	return err;
>  }
>  
> @@ -1296,7 +1284,7 @@ static const struct pinctrl_ops rp1_pctl_ops = {
>  	.get_group_pins = rp1_pctl_get_group_pins,
>  	.pin_dbg_show = rp1_pctl_pin_dbg_show,
>  	.dt_node_to_map = rp1_pctl_dt_node_to_map,
> -	.dt_free_map = rp1_pctl_dt_free_map,
> +	.dt_free_map = pinctrl_utils_free_map,
>  };


Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

>  
>  static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
> -- 
> 2.34.1
> 
