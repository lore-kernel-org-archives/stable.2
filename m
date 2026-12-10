Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923582;
	b=KBuiCn5+0090usOx5fAXj8IfKV+mdMbfpnDhjbcISGy8G29O4xThabkvg8U3kKXHpvSi
	 +eBo6f9/5KEKR5JrTR4spurWxySVsrwSIkTSU7p4NpW9Onv4LNEdTyxBeF3RbJOrBUkJB
	 wyFRQR1SainwDibqlfU0SepCItU4Yz6wGMlyzZF2yMegemSmoM8n94CQhtUMnOAt3Dz5Q
	 ncZqEvSG1p0r2lQY2CJs4IeJJADkx7myzkbJmGObb5ljYGivy48DNUXzZg4XSwuJI9mky
	 6XneA0MtbMH2IaweDWFe02indhj9UclRJqMqIMQwEwIMP6tB/ZtBIB2Dz6OUUbBKafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
	b=lVaTbf+7CtkG/ZvjEqiCBR371H7ASZUrlGGYyqX1jWby7hoakzGdI6gCkZXQRT3zYyu3
	 2ZQvGwEnfvSsXSZpkkngpMejXz7CjnrwL58gXa6EC2ykgDFI3x2FfxEhKxj/fYp8VcYnz
	 AlY5F+dfEBA5cW9ZRZPBWhefcTMH45uY6mxs85hUiqwY2e6GEvuk+KtG8Gd7KSI0Vf50x
	 DlLPBRwpCM3eEnR/PaU0SeXr1UVvPKUQuzsYrWKsXxGARWhlWtgetYLH/D1/l4HPGbK1F
	 zS6qXdSWZGsIjlI/vNHiGcHwei/SleBte35lsO99+1LvyIWu8tVfHBqKwjDlVqQ9RqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkWRQuS8;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A10606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkWRQuS8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc26abb0b0so797925e9.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923580; x=1797528380; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=FkWRQuS8mEoqnWb/p3s0wRo5oS21qJiQxhApGwLRWMhZnmpq98oY8j1b8DoonIjo2l
         vFmPcQULUSwfi8m3+IuYmBi8TsfiwCt9jzPwS71CbFQd4QPJNbqkKf/pvUNQfDiAUWoM
         +W8hmWeWBwJX9jXvd3Rn/OhWd9ZPc1xUznIqx+ae4BPpsCbvlw7VArCGLeTQpNCPEspY
         EwUAaR/hkXVUU8SgHdbf3773dkhf9xWqOLxQyBn/Or0SMXrrJpqPb91qifLPXoyd8IAD
         eVTuvt6iCse0xZILJFS4UcD/TsgrJFaV+kj9be06i2HQ8i+YGl/q6SvxOu82AG8uBYwy
         HFZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923580; x=1797528380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=GrHEm8E6bHy9b1h52zL4+NCvzsdIore4vvIO06pGG8eYuges+PgL7aFFsLecVaOZFP
         Ok0V12Cq79s83iRSViziwT9RB5y5oS8lRwjeXCKYE4pPqMJFZGNsjOboHeQZ+fFSP6h+
         gbwFJEtlHZteFb9LTOeG+NNhDez4/hMruUTvycabBiKl7IpH0vsaiBJz8FqLdFBN0Ua9
         bR1I9AVKpkELs7eL8zvZcMY832aYR1dmCYfRxBRKe5zr02IdxspOFP6oweVHhTucW5lV
         +i3R81AmUAiJsYO1PKIA7b5i1s6cAkrDd5NWIDxXfBxw1corW3PDEoqxv/wUAqmB+H6x
         LnDQ==
X-Forwarded-Encrypted: i=1; AL+hErHkjIjaH7btJcywqtGIdBnbR1SdnlwEvkH9FYXH5Nk+gY+DjlPnh58qJGTNpoylVg8XuJkDkhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z92qsRKOQ+pxIbK+wetejxZWOJ5ZJ/HQD3HBZfUA7keWvDIJSry
	P3c/NJtkxcZuC2CThM4WmgbLJ6Crh8sF6FI5zYH5/m9/vaEwO3lqB1Inrs/tzjN7P5Y=
X-Gm-Gg: AZFdTZc85Jt6xKThDMqlsypLlZ3raFBJQg811Uktuag28P69XgeFFFL3Pfd4h8+loDx
	WJcYJyeDQ1OYjbgdbX7Y2xqQZYUK3OcSt2hBEgWN0zZWJIX2Nshd1BpgySsUxzBdH0q75YkSiB1
	2zh6LG9vWQ5Ayj4hL1QKoryttgWAxuoQAxHmsau7HOpNnhdBkbBPUDY/veaillsdpxGgTErI1i8
	suwghBPA0OP6r9AQe+BXn8wTskF/cuGyUv8hMQtUWbHc/BUBMFh2GBANNVu9N44k2TLkCDh0FFW
	sr0J3N2Hsaek/UQkBBnB13NMJ/bg2yTN59pPe/uJXDEA5JNwrJFJnADlnY/4dH1Nvavc00dWpsK
	CCbFCqrJmiYQZhR5/VQm7n53/9pikoC2zfs8/RWGAydnD00hl9IWEX0RFQHSGHONImwOCUTe9fi
	XgFLj+d7xFVQJ7mM/iMAVzZ7BazJDXkvidHrSYhvc9Afavw8Ne6uPnCtiF22xVPe5rVL8HX1YbW
	WFq05dP/OKObPs9d8NK3vuq8ttk1C6NQBFtG1ntUILwL91z20nHfzu/t3JDDVv25yrmFon3F/Rb
	caPrn+VKEp6RZ2Rpi6Q3O6LwqaE2
X-Received: by 2002:a05:600c:19cc:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc27a40ea1mr321765e9.33.1796923579804;
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e192e12b29sm7988776f8f.8.2026.12.10.09.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:30:23 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for
 map cleanup
Message-ID: <axrhr41Qo7FNunww@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-3-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261210085905.3478639-3-wangxiaolei01@kaihong.com>

Hi,

On 08:59 Thu 10 Dec     , Xiaolei Wang wrote:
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

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index 1cc037e38eb4..c37a8eed2c4a 100644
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
>  
>  static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
> -- 
> 2.34.1
> 
