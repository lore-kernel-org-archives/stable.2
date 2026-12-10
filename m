Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881686;
	b=wtqv2nlwq5cY8JZrS5cJhBYVIrkQwzFVOuTPaoSZPcOObkq0qIGqmXXjb50pYF+/igeB
	 ZukuooS3e2zIVDfzYnkLWCl64vbuJHQUfIl1m6DkA3q1FSPcwOx2CTg1PLX9ioHJdcLUC
	 yMT5yEmW2uW4R9fU8b7XffWXKv/Q72cZmKDkznunaS1pFfho46tfqyAwpQYZLfpY1h5Uw
	 qbR9lpAGQevlgGVq26Gs6A8As3aiSzkP9g4mkg7cLUPkQU5/9c2CVHdu7UrV9fWPphqVk
	 ITwFplDsyt7d5ZEfoaf60F8dYrNvU0Dy9ylyfeK47Epg3/CzgaBkYT7dbcBYDdNmq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
	b=Z2pNlCzqbNobl6h881w6a3enm8Dsw8A8nGnILeSDEN+mfg8jl8AcVF7j525EVllv6hP7
	 4d47XVeOCR94LyZoJsXQppQl3uI4SadBxch5SZtFVvJe4eGx+2OxTCIvvi/cfGuaXBbi1
	 ZlyFeH2kD4DQJombEqp49Q5sT5hR5q+e+DzaJS3BB4YbaC85VlR6PtFM9bo2NwzaUh8Ap
	 ZNhG7qXFVOqhhOn01/fQwuKucsZ3oxcyLfzLU0heiQs415zvCxMk4YIQKFrDWZKLtRzdz
	 HbaoL6wgQRMGWAi0cI4sikfJl5ngOSkx/Aahyb25zkr0Yo9n46jOGNmpBfDh6Lwq8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSB8Z6gY;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851D606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6851D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSB8Z6gY
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02ee04378so2259855ad.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881685; x=1797486485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=dSB8Z6gYLEfOJvQtuTUDBNvkkQibIrtsjSbuSjfRK8D+1MHQpSdxlCzxcyO2j77KLK
         /NeLVGj//kJgxDV40NRe+YUlHNU7CGdieNVE+ZdzZ0qa/A8IuXuzmalAsO44wKnzd7Xl
         byzEBZTtlhmj6cy1jDQmErJm/UquCdlbb7xXmN2svORgyU+z4Y6TiZLYMyL2u4XnyLcB
         d0bFuIIpEFS5oeEPTtx0vXZ+bQP3v4B8X/+Eb7rJioFcv/LpD5UWqnSkKwV+6tRORAKp
         zAueoC54q/mx6zQm5ZimFVmxhkBPsxs5G+/EUMKp9qlzc+cAwtsUYGoYkjeO0Nu9PMBe
         Bmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881685; x=1797486485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=J4gRN8+EI/FAxrzYh2h78zPfOHbBeg2Hyvqx/8ePQSJx/NFLHfQpvTbEDX+XGTxXlL
         AJIlm70ybxLaCQG+qEDl1YzUrTWjCXMWrAnjGaqEbBRz0FZy0/OAWv+30fCKW9cEfWT7
         PjNsGvIuV7R1xLvE4HVgAOfaSIQov/mwUnYNB2JQYMPr3sz+tjZJAeuEbAxeFQUV/7xt
         BLMRkdWQ7H9OaTL8cJCT0PZM2OwLQL8zfEnchCFE9x/tQhQyTMcDPJQURk7Tq1TFoU8u
         x3amdcLtz0fu7nApI10ys+xFZXkmse9by2+R+74eoRenF8ItwuM9K0CBw0GGOZeH+G1W
         eNwQ==
X-Forwarded-Encrypted: i=1; AL+hErEDOBZ9qyqNsb9H32nUrkO6EgiOKuIlVuDLj5q5CrxXpZmhF+MO2ofj8dOuH9aPTJXLU9+1F4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKuSmWBhSt8y11sRd8Wu0Z5INlyxQCVz8UwWIVoufXmrsmjniQ
	a8/8pLC9o5rr99GTNqlrO9Z/d2/9O7KGQVoW33LVDBMPzMu9un89xMZK
X-Gm-Gg: AZFdTZdNi4I0l8nupopJb1yT/mmmdn5KOAtaEJfG1svptBtsRcR7v5u7FiVO16YVHz5
	SB1EpcwQzucKvXUXDc5VvQEojr/wuYqvrq5D3kwiGPuvesBEOs/pgVsfm7isZYvOhFbG43GABfF
	Ij26Ak/VKOrx/+rmoqB0hdywVpNRDhSyXnTZgmWSKsWRfNBH2ptxyT6xmvlhuRlXzLNu2kzO4v9
	Vg/u6y4oEnfYekIULz+2+MjrLReASPRtbznLCafDMa45v9OoPO3LLBiaS/Rezsyh8IqlCdsIB9d
	SN39jTUux7Nr+1ae6DCE92KYnc+JWZDHADcT9h11Z+qHGvbgrPbFDEvaN+XQbqKvgmsIjIfQnUh
	7CxNliU0ozjXVPaNe2xVgp2U6fGXAcRQQX2lYpsmeZRulDvpRQREb5A1MJgnd4wXa2FBCCNxW2B
	G2H8Pt8Hms5VFAtf/VSZ5QV2dGUnkJ+GB2pxC4oz18slYXhxyq2QiHz7QeGmYwlvqJlipaq8bPy
	BriWmMQ83CLrhxwJNxH+h17/vfCuwjGHG6VkEcbpFsse7ATq5D6PnjAHkFQl+k9ak3HxSNKcorO
	00ZsBS53tiaZNc5z8s2LYYpBoGtcTNkf7Ji5RXDPSlPhRXm6Xf7AkLQ9HSX7I713tp7/BsbKuOg
	XQhJ6GVc1yv8=
X-Received: by 2002:a17:903:468d:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f42c438bffmr52645095ad.43.1796881684734;
        Wed, 09 Dec 2026 21:48:04 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm31014625ad.74.2026.12.09.21.47.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:48:03 -0800 (PST)
Message-ID: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
Date: Thu, 10 Dec 2026 13:47:56 +0800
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
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
 <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Andrew Jeffery 於 2026/12/10 上午 07:02 寫道:
> CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.
>
>
> On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
>> I am in possession of an MA35D1 NuMaker board. The SPI controller has
>> been contributed, but:
>> 1- it lacks a DT description
>> 2- it does not work with current clock driver
>>     [fixed]
>> 3- it can be improved
>>     [done]
>>
>> This series is addressing #1.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>> Changes in v3:
>> - No change, just resending the DT bits alone since the clock bits have
>>    been applied.
>> - Link to v2: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835527288%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=1fGPcjQdIdzUiFA8aY%2BFLuwjAW6MLpyVrw6SQ%2BsS%2B8I%3D&reserved=0
>>
>> Changes in v2:
>> - Edit the binding file to mention the new compatible.
>> - Add a model and a compatible for that board.
>> - Link to v1: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835542979%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=%2FIhVZ7TNgfLUueLPN3mBU93g2SC3FyXatmiBLnepG90%3D&reserved=0
>>
>> ---
>> Miquel Raynal (5):
>>        dt-bindings: nuvoton: Add NuMaker compatible
>>        arm64: dts: nuvoton: Add QSPI0 node
>>        arm64: dts: nuvoton: Add NuMaker board
>>        arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
>>        arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
> I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
> already provided tags for them. I've conservatively not applied 4 and 5
> for the moment, pending Jacky's review, though I have no concern with
> them myself.
>
> Thanks,
>
> Andrew

Hi Andrew and Miquel,

Andrew, thanks for picking up patches 1–3. Miquel, thanks for adding 
NuMaker support
and for working through the MA35D1 clock fixes.I appreciate the work 
you've put into
improving the platform.

I agree there's no need to respin just for the Fixes tag in patch 5.

I noticed one issue with the ordering of patches 4 and 5. With the 
updated clock driver
in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered 
clock name
"clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that 
output name
before patch 5 adds clock-names, so hxt_gate can be left without a 
parent at the
intermediate commit.

I'd suggest dropping patch 4 and applying patch 5 while keeping 
clock-output-names = "clk_hxt".
The controller can still find the crystal through its named "hxt" input; 
the output name doesn't
need to change.

Miquel, if you're fine with that, and Andrew, if you're happy to make 
the small adjustment
when applying patch 5, I'm happy for it to go in that way without a respin.

Thanks again,

Best regards,
Jacky Huang




