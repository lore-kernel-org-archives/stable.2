Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564281;
	b=pC0XY8A2ksTGEjyVOisOh9/JpBj9UHjdfFSTq+KsB9Y4eHSukbY0zy369DkIdwo4DNiy
	 qY48evfLzG41GudCal9Tqkj3Q4SKBkDGm/jZhja5B7krELKTwT6JbAgA4KXJFg0K6xrkD
	 xRWPSW1E43zkM+PyPhH5a6OQqL7fhtrbTYFDFRNtM0LGaJmEGOJgyzrJk1AYF+nozAfF6
	 kTaW83NlXz8PST6vcToBdbMErReCZqVNdCWtIbpGQZvoWrpQxHXeA0K4Irrv/yEBmW6yI
	 dH6ehgnZo+dKSqqfxhVJOmU4pU0j6aA8oPE5YyGKfdXb3VZdFV2TQxi8ykHDejg4Nfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564281;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=XIR4eM/CEGY14P2cLepn/iVzzY0SiIX3qIzHzEXO+W4=;
	b=l+PJS14cOzJvRn2jKYYQzgO+VByZbiK2CE5lrJJ1Yi4fdu+q6ZSu0TiyGAgRUBXFCpqB
	 MSylWj8sM7/YAOqs1VIWR47Aa4Zi8GcLIwrKlrg+yXpfQFcNXpcFd9ci3lQILqZVbNHaF
	 wL+pEJ6ut0nC1IUS4l8a1+cfCDgt97WjC0IjdUJhTKc6yh75+Xcgzv2wIkI53hXzcArdS
	 afCupPY5SFXvwErdTZQrXsqycYqwnaT42giukBFNW1NPiRxvNan2iJBg6yUTlQcj9awWX
	 l07IBb9k9CLRN7ANlvjYeHgzEpAObqO6OrhsIagWD7S6rJ2B07sP9Q7f0I30Z2j0JlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QkWNfQgF;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DE3606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QkWNfQgF
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f7607efdb3so56476955ad.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:11:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564280; x=1799169080;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XIR4eM/CEGY14P2cLepn/iVzzY0SiIX3qIzHzEXO+W4=;
        b=cRTZSA0FmQUuxiJI83ry8vvWYmqK+OZUiu2NC+y8oRO6U56W57BFC5YkYihkeBJyYy
         my+wgg+57fPgnSmaChSsgVwe2xTowFJ9nNFaDDNOjtFRq/MlTt9CtHMxd9JujS9MbE7h
         Oyj2/3nRDdb0lXe7wevVheUKaFHql/xwOSznDEwImuOxjJD6bTaJ+zQzK1y4P2ti9wgT
         5Lytk5eYFoycTWHd4TEJ3Y5MGd7X5IYKQHq238NzltFIN7HaHKaICGFoQ9+e5Bmm7yWT
         7tWv6FBKhzcy2zmKr4mjwPuuLnvOwYxRI+vczx0A1j2hVsIiFWu2TiM3VJ8p+7nVEYoW
         zXZg==
X-Forwarded-Encrypted: i=1; AL+hErHxvP+Z1k3+qQEThwCzd5Ro1NC2PMzZMVzcqUhbLQiHVdInKeD5w9Tw7BVWe8uEFsPhYmj+9w8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG80+tHHOVZ04ARRDbrh2ziOD7YqxrnArT6tnkwdxM2PTcN9n5v
	UF9iI05KKtZhU6RhUHlbg/TCMwyRBPC+gD/02dDS6rSLKg1ubo6TnF9/zHjMOQUhjgcOJptg4uD
	GOsmVQvFzdQr6ZwUWRF/zmQOlYC32JL2CiARDaMkQLOhXThO3fPIRdf7fKH0WuzNUbgARCCCmdG
	KkXfB3IPQ6qlRfE8nF93PoZ/y7Fa96zpJUgXK+T9g19mVjpO1uujBzBgCan/HvnzcgOc2e94Rqe
	Gkx8xSd67Fh4B/D
X-Gm-Gg: AZFdTZdsuM4Xd73d0yEgU2/itbj0616DUy+4y6pIl01OsOghr/61GVNGcW2jkf0v4fs
	z3k7Fk2jtG1mwF7uTtAjxYAlk9NUNhXbhSa5STOVJqqRejbhvkpY2dIioummZfBsc1Z66TpBk6U
	d5I/+bcgBvv3SevAUBqKXx3RPbh21Vl3KvO7LnvKd8ykULpiVDjaNiilETnWMugZD6l6CARKB0S
	Pox+ti4LupFYRShJZsYyNEbbwQZmjpn9LmSvjph+ualN+HQ4whDoYn2gFKollo9O3Rhg1VYbON4
	LuYI9ivvrOIwNREz3D7YzJ44c/1/ovvRUMmNkrRb/ohnaTYIBGPrAXxn+qz5R+cux5gWgMGhsUC
	t6k6I7jDs7jxHcgZge7OsO0ztCH5Xz6Jv+yc6B4rSL9rilBsz6EfrEBO1WW4Jy/7PXvWmN3xixP
	SlZjjuoj6WFIKYaTILkfXMglHAnj4DlnJxEQFGmg2SQTqZg+zTItHEjA==
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr20039089a91.61.1798564279810;
        Tue, 29 Dec 2026 09:11:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb8155996asm19134506a91.8.2026.12.29.09.11.19
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:11:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1d46385cce2so3826340c88.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798564278; x=1799169078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XIR4eM/CEGY14P2cLepn/iVzzY0SiIX3qIzHzEXO+W4=;
        b=QkWNfQgFHbTYjx/FDofwE3YUMuHJJ+evBg4Ep6sAcrz2F9ngq1+EpkeSRu7zaG0xyN
         cgiqJkJz86yshNRJJtndHODPCCe/ndv7+imjwa+88CeS9VgkRC0GjoXAdwPfQb+Q3kcf
         k4FFM8K4ax+rhZoe8nJdqdiKYTp4MUpWh7V/M=
X-Forwarded-Encrypted: i=1; AL+hErGOvUj2DihkZhk8Fov7dvRSKjToVl9g/OuIErYjHg8OFozgIVReY23hE32Zwp8oe40innahDWA=@vger.kernel.org
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr21783267c88.0.1798564278009;
        Tue, 29 Dec 2026 09:11:18 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr21783224c88.0.1798564277175;
        Tue, 29 Dec 2026 09:11:17 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm90780519c88.13.2026.12.29.09.11.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:11:16 -0800 (PST)
Message-ID: <fe94e444-97c3-4fae-a773-009d729b303c@broadcom.com>
Date: Tue, 29 Dec 2026 09:11:12 -0800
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
Subject: Re: [PATCH v2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 Stefan Wahren <wahrenst@gmx.net>, Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Artem Martus <artemmartus2012@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org,
 James Clark <jjc@jclark.com>
References: <20261229162441.2715594-2-ukleinek@debian.org>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261229162441.2715594-2-ukleinek@debian.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/29/2026 8:24 AM, Uwe Kleine-König wrote:
> Without brcm,bcm2712 in the list of compatibles the bootrom loader on my
> rpi5 logs
> 
> 	...
> 	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> 	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
> 	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> 	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2712
> 	 88.87
> 	 88.88 The installed operating system (OS) does not indicate support for Raspberry Pi 5
> 	 88.95 Update the OS or set os_check=0 in config.txt to skip this check.
> 
> and then fails to boot. Setting os_check=0 didn't work on the bootrom
> version I initially used ("Fri 25 Sep 15:59:09 UTC 2026"), but works
> after an update (to version "Wed  2 Dec 07:14:07 UTC 2026").
> 
> To fix this issue without people having to be aware of that config
> switch (and having the right bootrom version), add a fallback compatible
> for brcm,bcm2712. This makes the rpi5 boot again irrespective of bootrom
> version and the os_check switch.
> 
> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible")
> Cc: stable@vger.kernel.org
> Tested-by: James Clark <jjc@jclark.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
> ---

Applied to devicetree-arm64/fixes, thanks Uwe!
-- 
Florian

