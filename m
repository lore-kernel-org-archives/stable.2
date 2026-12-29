Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516186;
	b=vqb4syK/SQXSF3mDGTzAYPr1s18gaK8c6Kl4IZVGLUoFiVgW4u3gfB7WXO4aSjrhYORg
	 sbaVFh3NePBEvrjtXGfT9D6Ex6hzpAujnuooHSxbmSePbT616i04u8yl3UHhubxU6tb7x
	 KhhpkzBBVd6r1sy+Aej9adrcOud4yZbVGU9lVbJI7Q2Cd/tOtA2skD1CtJLkCBk7t6S8u
	 HPKUy7dAUfT9Aj8dGdljMaUGyGDoQeydgCC2b2fHGWZXPmBlWT7V95A5Soh2SSuzekELi
	 lk+YJgK9rPz+bM2Ss7+HP6wh3QxnK+bdI8UjG0Q4wWTU6HgGaydJjXF8y/vQFmSbwGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516186;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
	b=MXaCVi87V1nK1SUx+/9OXRa0/xWmyX0RRcRZJBiinD8aMIDCcdXkLy6+9feMWThLDBzj
	 tPQTzfhfsbmBfdpupAP0ne8zsEeYqm9WrFnY6R+SX01LUI5p14EsZOlzNvWtlhYw66Ptw
	 5vBIs8zCJMpK0Gtzowft4ixvzPDzS2bp6VtV0oMAfwaAEIQwXJJK3qHkx+OnHWtFK0Pct
	 UZ5R0WwsUYsGCEcGjHH7dettw5fMxnaOKpdYUAf4VKwIUQAlES4V7qSyOOzJZ1F4Ap6Q1
	 /Qrs5ay4q1leGlz6tSCk1c+8lBCYKMakVNN3jbRbvFaU8eZFn5R43ey5b1ZkztHrUew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TGxuooMh;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B528606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 03:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B528606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TGxuooMh
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so843198a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:49:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516185; x=1799120985;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
        b=EiiMCYkou5GMdc0TTzUlrFYramRmcYXSGkbV0QZrwT0hlLyEEPsEeqUxhNf1ImIRIf
         nxgkkujknRURUArQMhQKqDG1A2qx4pkUy8vQ1NrnQSFX6nP4Rzwez45C/tUjpTEbND2N
         YsTsVC+PCDCN1QaD/KCu00qfnFLqCNhPXMpUFCM7C91JWyyRnETs3KZWiPIQarMlTrV5
         HlRsm3zm+EhsnP985UX1na0wtlQq+4b+4FOEc8yRUhl7M8YFahqfWVkGGnQBTbgLi5uW
         DKW54ycR+K7+cDqp5mB8OE4iQNUvd+cZ9gAJic65rOyxXrjIbp/k1twqdNN4XIM81oDW
         xBFQ==
X-Forwarded-Encrypted: i=1; AL+hErHt6pBAj4mxsotLrTxu/0C0lfI30e8vjcS0Jq2jtAMrrjKCetGkaISbMDeGaGyVVja5kMES3rU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdo1gpa37WrkIkDQMxzW317qNyan+17uBzNZuL0Pqu4kEqD52P
	QodllEBUL6zJclQyRtvEx3y+L70j77yHtkj3Cr+RpZSDrlZFIxha8S+vkjvlRuwq4lKdGz8xsM1
	7FTEgGdLAC41lQ6WH5eZyPxu6LdXHPprsDCsPZUN8PNbyFsClz1ktN3SJ9c1h7On35887+cvSYe
	0eQ16BLQX92vNhUNDzXq6v4pX9zPZVzBW1LpKu7ScCL8ZYlVOc4ghEY37ZMJXmyq9zPkQrPSJzP
	OgzYYEKlucY1csg
X-Gm-Gg: AZFdTZf/h7jbrSvMY6DRHveRUoceNtbuqzUU34e/k1cjt7KkAII1gdn/f4gquhpPsyY
	v+PrZmETYlBixqPY+KosnpEGTHrxFE0vADUFDWII6kMukRnPhs2NAwMnyim/3rerpYxCOO7oDxv
	Fg7DzYOncEizgvkodF8Ivamnc+9bfCPS6b5BzZW1NPtofjqmNpipj+zVH/fbXbj6bm6Eg2kXq7f
	x+P9+TKaaYLCe5rNoCcckfkUVEQQy8wdSC6GgH95sA1q1S5xrrhjFlylu29Q8Y1Uzp4hJdUDDWb
	AkfUu06QDS9NH8ek12ypMSbv4OMgpjo8W4lt/GejPVnovKzAWJ9RYN+T2UVApG11bDCn6IGyaSt
	r1/qIf4oo9TSyrZ3+oKrsaX+QKeO+LXacNVlNl06ngCja6RRzs8JLlzf/UORhZR88On6GZoBa/B
	xOsIhDd5FStyEUqtez0MyhEbGsKRx995W4sFc/QdKeXl1w+JJP
X-Received: by 2002:a17:90b:4a46:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3bbbb48d143mr18398998a91.30.1798516184713;
        Mon, 28 Dec 2026 19:49:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb65770ff3sm9858361a91.3.2026.12.28.19.49.44
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:49:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so7070511eec.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798516183; x=1799120983; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
        b=TGxuooMh13rT8I5p6ga0Q7i6z6tsBk85hXXpj2kbZBaAezdG8d2i3F8cnu89GwTjXm
         sCHtElH3DN/C9qY0hJz+bWpzicmURqk+LgCe6ELprRip5JrnT6+4YmUvQf0lUiYsWADK
         C9a/ndh7dYr1/n4ySFg/w3DGNFebmard0PRZE=
X-Forwarded-Encrypted: i=1; AL+hErGGj7FLzd/o77KPF1TqX4Kcl6ORDxDvMOjGJXpZGqKCqHakDFys5hKArpZ4SCgVfrI/LLJj20I=@vger.kernel.org
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr32665224eec.1.1798516182805;
        Mon, 28 Dec 2026 19:49:42 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr32665192eec.1.1798516182102;
        Mon, 28 Dec 2026 19:49:42 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm52270264eec.11.2026.12.28.19.49.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:49:41 -0800 (PST)
Message-ID: <fa9f09e9-b989-415f-9e01-9e37de9ba0dd@broadcom.com>
Date: Mon, 28 Dec 2026 19:49:38 -0800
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
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
To: Stefan Wahren <wahrenst@gmx.net>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@debian.org>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Artem Martus <artemmartus2012@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org,
 Peter Robinson <pbrobinson@gmail.com>
References: <20261227142537.2488276-2-ukleinek@debian.org>
 <80bc0827-cd04-4843-bebf-b04da2539b59@gmx.net>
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
In-Reply-To: <80bc0827-cd04-4843-bebf-b04da2539b59@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/28/2026 9:03 AM, Stefan Wahren wrote:
> [Add Peter]
> 
> Am 27.12.26 um 15:25 schrieb Uwe Kleine-König:
>> Without brcm,bcm2712 the bootrom loader on my rpi5 logs
>>
>>     ...
>>      88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
>>      88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: 
>> brcm,bcm2712
>>      88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
>>      88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string 
>> brcm,bcm2712
>>      88.87
>>      88.88 The installed operating system (OS) does not indicate 
>> support for Raspberry Pi 5
>>      88.95 Update the OS or set os_check=0 in config.txt to skip this 
>> check.
>>
>> and then fails to boot. While some people report that os_check=0 makes
>> the machine boot, it doesn't for me. Instead of reverting the commit
>> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
>> fallback.
>>
>> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add 
>> compatible")
>> Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
>> ---
> Maybe the commit log needs a little update, after your EEPROM update.

That would be appreciated since this gives useful information for 
people. Uwe, do you mind resubmitting?

Thanks!
-- 
Florian

