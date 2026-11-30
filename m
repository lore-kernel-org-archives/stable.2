Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078967;
	b=qDMzaqW+XQR9TldJtMZ0D366wJjvL5/eIVgV5B/rBR/RFbLCjh8I7XYn8xYiUR4PnftJ
	 NH8SPFcIUSs7w63I95il1TW8GozTX485Tx6mpocc4MLlKe9S4Af41boEtXUaJli1mYlnk
	 8u/eOQiNBCSOhNBirLowdAC3CQ6Ms8IwTsS9xovxHCUj/J3QnuJ4XDF12RfXFeuuCzBU9
	 gAuadL8L9na7ySXFzNIdQC/BJgzZ1sq4C/i3GVorjwpDT5lUNPZPgilmf5hLngeeHnu/4
	 fIgcLrywxyz5kTT+7elUy7OvbIp5CFqUEOD/TV6NhHtNDfJ+es0I/zFp1NmRE6sijig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
	b=Y0TOnXv4kg6HzRuTSL5zn8gTWV9G0BelhaGtjS1S63IQPt46+toXPXVDe5EycmjzegzS
	 5i2AVYKwgMrL4cyRU17nueef6joTD2Ei7uYMhHyeS6mfhBlzGfMsY7iG968t65Bv6xJl9
	 jO1qM5k4Ua/PL0EJ+3NzSesN1c7N6KuXGnWXk5TUrimsgt6C1ydxS5Xfp952y5UY2Z53i
	 wiqogW2l9tQNOZ8MfpEbja9KRDJVnX435F3O/+56e9WOJkTb+GrVM/oKiiM+blQGc1OwY
	 JQHiXNbtghzLASPVcf740DRh51DwOkM0dQ+Q/AxLS1AI7A3l8jlpSUth9AN9k2Je6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fazdOPgP;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E546606A31A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E546606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fazdOPgP
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1975852a91.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796078966; x=1796683766; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=fazdOPgPLRTRXYa1Q1RjO96G+yZCq75yC2u86A977/HAW87lkQrazYXiS0avJx77sJ
         EFrcoehbuJTvqZa92XSqKp2jZmuzv7dLv9Sy/AZj4uGIZ08buCiRkf3adohBA/fcW21j
         DnR1L2juHzemaik51nJZ/zVnp8mNOVYq6lpnn4f97DkXABQw4c4zwYPQLn0+cAai4dN/
         XiMgje8VIpsbr+g4tvYE1ld3B1iMK7rkXQ5IjDcRWpkMduRW05GtfhuE4YYXIczqB0mB
         8FPv2ANC2ziWEkIBIAz0B9kgTzws1ASVWhF3Eu4u2ck66nA5m9BSirmmsYcVncYKxAr/
         kyQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078966; x=1796683766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=W8k1hSloghLGurjKpY3B1vS5oYHUCLdHfSeSjOR+/ojU2uSVsO5v/NYxQ926Sv1PUI
         GAh4NpJYx0AJmyMXpHzqi5QkoYmQQp5lQTudagA8qoG0ruWXSEc2ChVWJVBwnLoaI0b2
         C/4i6BZFypuSKBW8y5vKWw1ijTYk9CU2IpPEbzm4yN+UOLx8SSg4H4Mm7vn3opWhVtdV
         PJBRv/0FzatRFIjd8NmAbkQ1zepQWMteC6xfqWHu9d79PR7xqWifiuEXYEpMP+2ErlO/
         p9TWzJJHiOXg+P7Tp9GdL1rYPF9XImd7gP2GAZG205lJEyHHTWxNerac4NEZCPyIWHWX
         06sw==
X-Forwarded-Encrypted: i=1; AL+hErGPmGS4Ic/nsth57fBoRgPeZz6tcn63xRc77u8gfRTNHyUjk5mPn3crUAD3PWDj/dXsHm5R5i0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JCfsfl39Z0DIdKbKCPpXNC/czeUd/Zh97HqzlA38CMK5gNUWl
	goxinVNu6At3PYqjZIVUduFcjQVTQCdSikBDW1qfscdD2svVvj1JGChq
X-Gm-Gg: AZFdTZcSAD574XBwbxulWJWHLNyNvIshY0OYaSFZrrkLWJu42zjtNshfmON3eUIg4/g
	K7IGnOq61GCxUqyMP517lPmXYr/8hwLKAFuKpidMD+C3DcEC28j+vSOF2sHJKLJHrPr8WqdhX+4
	l8Pw/cWT7wHixikBhtLT7YeNw0EN/8aKOwi2wnLrYHVtZpqtAIeXlflB7gonpR97MMa4sc2SrDv
	JCalagp9BqficBD/mho3HD3/PKPINI/j80QGxmpdpS5EA2SjAI4iR16S3aaj/xOn8hAIXaODgH9
	oHeEq4wF0Y8U9K8DSAb4E9DVDmpEUuKS0Z5JaTtbZDaCOLt+X7+hTIOSPR/rRwD0CuncTqxUBZa
	cIkIk8DWhF+Q4cPE4Ypyfajb+T59NwBODPKAhdnJS0cNUcaATgLOTjveQfqInERS1SLlebhpM+/
	nTeID9AYeBQCJ0ETN0yxomJgdAzr2TuIEdWMNgf0obKSnTArPue3M17WziJiw8F9Qaohu/gIdkF
	rKqDWKlxpyKRR9F6pu6x8ifTsvZ4+aegUbEPpaZJRj7O1ueOJjTGk55VK/AELHREIlgus1hBTXL
	YAUlNMYeuJ8e5oAqCIMbq/TkeQ==
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b55c8aa5f7mr5993576a91.63.1796078965940;
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm57200007a91.16.2026.11.30.14.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Date: Tue, 1 Dec 2026 06:49:12 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Han Gao <gaohan@iscas.ac.cn>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
	devicetree@vger.kernel.org, sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset
 deassert delay
Message-ID: <aw39YRJIS0Z9AZQQ@inochi.infowork>
References: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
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
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>

On Tue, Dec 01, 2026 at 05:21:35AM +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> Fixes: 2c7ef3dc129f ("riscv: dts: sophgo: sg2044: Add ethernet control device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
> Give the YT8531 PHY on SRD3-10 50 ms after reset deassertion so that
> phylib can reliably program its RGMII delays.
> ---
>  arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> index 88ddc8e793f62b4119b2df92ba6357c8e6e75c46..f80e703356e4df13aa1e755f6fc4dcf3984bd832 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> +++ b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> @@ -47,7 +47,7 @@ phy0: phy@0 {
>  			reg = <0>;
>  			reset-gpios = <&porta 28 GPIO_ACTIVE_LOW>;
>  			reset-assert-us = <10000>;
> -			reset-deassert-us = <10000>;
> +			reset-deassert-us = <50000>;
>  			rx-internal-delay-ps = <2050>;
>  		};
>  	};
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261201-srd3-10-phy-reset-5abcc7829d95
> 
> Best regards,
> -- 
> Han Gao <gaohan@iscas.ac.cn>
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

Regards,
Inochi
