Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565988;
	b=mtYA7S9MVSXJBGrX+DHUGbOi2UEQO4Wo5zAaCyRJbI234jg0oCDUcTCWrfPzZptfMokI
	 sQRoJLD48RXYCUgNidqfu+RBBPhukbQDvAzYXhUfwNei1eSlcJp/z+VQekRqGEwUC3C1u
	 Uks+RwCJh6I1HWOU6W4nefGDe5UjISayeoyuH94qAoz3uZh1nFW6FVmZKVD9Ia9nauY6x
	 uFFgSCHKPBfKLQOmo01mAVO+SISq0gXtKfxereR43APE/kKfgvsoJUXX81zZZYCElERoG
	 S5mHtoDZtbtH7+9/UkuwO3wzmNiS3AkYQIXejB/7WH8i6JR8szt6n0HOn1gfhUaWeBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565988;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
	b=L6Yh5ETldFcIO7KmzFavTFr9yQk9UY1n9fTu05oD/QSna3kRswSL8fmry5w8Io3Zkoy/
	 BA59exHPoKsT4Sdf/VIftf5XMKWqAnKo5yxcR9rq8/DMRWmhJ2nCqfIVppXoPdUc4NnWi
	 kMU342JhiHAolh4ZpPYkg9BxVvOs2tdaFetoO9VDFlkoRgXo/6mcoHXnGDRMCgZenGnot
	 WhOCEG7BK6BAVh4a3QAdYqPlaPb/0My79HNNWDC4kon+ERrqT0YEhdbp4bUIewes07zNn
	 jsFK4yUXaUNp9OOWB0hChmV3AanefP2pOYxmwo3vBVyKQfV1dr78WipMvLZFw+9pCmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CSUeV4Qj;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00181606A691
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00181606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CSUeV4Qj
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1474462a91.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:39:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565985; x=1799170785;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
        b=jqhMPJ850sqa1BnjtZAwx6Vvjplse9SEQSwQQdg2B5rqb5gK302bK4e/2PEPB9aa7W
         f6RnqMDu+pvCSIZWUe4GbeJYpj2idOz24MKQgV8AbdmpL7NhqwvEA+dPlHZv7xN/9KHU
         HuaVLwhH4qipQqmCTiIDw16rBdQLZG6BokLgLqRKIczsD8pZJ89fgAX9TnWfAeFlQwQg
         VpwmJVSFwCG/3udJfsZozIXsPOegIi4NirX0DU7AqemkIV1VrfK34MdGhjp9CyZrFFve
         O68YtIbrZdRBIZhGr5nJYFrdLokP5F/akD2fgeHJSiAqk+b+BuaGkncQuzEZaXco/KiK
         ycRg==
X-Forwarded-Encrypted: i=1; AL+hErEM31/L+1SmDdHEIY1OFd1+niUP2VMJAsu7AGSEoORdCXBr0V7NHEmZ5BoApilEoaVnBvif7aY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVcOVlC67EIRe7k+yKbv9sf2n2rKPbEWPiCfLBwIc3RmFXantW
	ch5S4jEa2mGtHMJqKDKLpkF/r8UFgKSPfZAxloJu9vEMG3KyS2ykm4Nvr6H10DCWAJRTemMJZ1Z
	3F2dVsQU8UlbDeVDAyYZYyaG3PIoeaiZf4g3inJiuqQbboFMV96X1G6p3y7yGcOdlXGCi7RIABk
	lL9EvHWd7PTQlGuwFU1DOY5UmZnnuucGpawrP3Iw6x5GwLjQuoLIJxXtX1rqh0RC5CbLjM1HNtI
	pPq/w+InJO0bMPM
X-Gm-Gg: AZFdTZdHZWaPTc1aH3DOkyr1ttTE86jhwXcR7g1xLFkR5q0xSiU+8DR2bveH3ZXQ7FE
	CgZIeRegwfafN6qAH9OTawhm8IH1HOx2quweGA0fIygmAJJB4y4Frsx917+Qz1pMcL66tAtilKO
	TOqXVOTvU0Bit5iJqJrkM81Gbe5ZN3bzoTg+TRZVVVe3bjZ0kpJ5DICNBHqVFcHzePra/kDM8Dt
	UA/TlwreP7zDog96CVZy9BI4u/eoXx9VfyUXq4qskrQqAKROnNp5CPYBBy7kxUuDuXNa0eTSinC
	5TYaRPeCStwpW8j2S16X71ogDTMl0+/BbWNf7CDggQG2gSYfqPBIfzW/4zEs9UgJDDrIT0zZ/9z
	MTn15PXVMDF9VwUzMqHnFJ6uISk6ArlbY+kN+rE7k9xNZOE1Brj6U/fEOdD5WU8YvBbkS1NRtIf
	iMKm0sei/Zb8CEnCgLSipfbHnokB0DIbZ3G/dG0TkfjK6cf71zt40=
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr16410103a91.47.1798565985263;
        Tue, 29 Dec 2026 09:39:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc91864d4asm2765819a91.4.2026.12.29.09.39.44
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:39:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so6670964c88.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565983; x=1799170783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
        b=CSUeV4QjEfr5hLW2M8+3eie0roBfgZi/CpkJoUHVY/3ko9b//NDZfMGvZrWHsFCmx1
         Qtb7qPFKWyZ2TkvBEdguAkyi4AJETQIvPyl1R0jCxcPu2g/zK0WJKLeN4R8YZG8376Gj
         fHeqO1Q7YWKl/rSeO/dAdYfv+o32uCUARdBms=
X-Forwarded-Encrypted: i=1; AL+hErFrh9BD7MGxUjR8zpEaH8Ic/Ke0J1SDliX2XnO6zc0MkInP5vPoEeYsLpsvWvib6HaUTYou0NY=@vger.kernel.org
X-Received: by 2002:a05:7023:e47:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c9b731b829mr21403400c88.16.1798565983443;
        Tue, 29 Dec 2026 09:39:43 -0800 (PST)
X-Received: by 2002:a05:7023:e47:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c9b731b829mr21403372c88.16.1798565982761;
        Tue, 29 Dec 2026 09:39:42 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm105820436c88.11.2026.12.29.09.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:39:42 -0800 (PST)
Message-ID: <6f1caf32-4813-4b5d-ac0a-d0ab604cff11@broadcom.com>
Date: Tue, 29 Dec 2026 09:39:38 -0800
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
Subject: Re: [PATCH] phy: broadcom: brcm-usb: reject phandle arguments without
 a phy type
To: Liu Chao <liuc63@xiaopeng.com>, Justin Chen <justin.chen@broadcom.com>,
 Al Cooper <alcooperx@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: Lin Qiaojie <linqj@xiaopeng.com>,
 Kishon Vijay Abraham I <kishon@kernel.org>, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261220061217.1720847-1-liuc63@xiaopeng.com>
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
In-Reply-To: <20261220061217.1720847-1-liuc63@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/19/2026 10:12 PM, Liu Chao wrote:
> brcm_usb_phy_xlate() switches on args->args[0] without checking that the
> consumer passed an argument at all.  When the PHY provider node declares
> "#phy-cells = <0>", of_parse_phandle_with_args() succeeds with
> args_count == 0 and never writes args[], so the switch tests an
> uninitialized stack value from _of_phy_get().  Depending on that value
> the caller may get the USB2 PHY, the USB3 PHY or -ENODEV, instead of a
> clean error for the invalid binding.
> 
> Reject the phandle before looking at the argument.
> 
> Fixes: 49859e55e364 ("phy: usb: phy-brcm-usb: Add Broadcom STB USB phy driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

