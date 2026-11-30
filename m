Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053052;
	b=s7FXJi9fZtJNKsG4Vct7qV9wfcEE7QaUYy56lgNVAPJxHL+6ybSmsOrzenFXFY5HNap1
	 drSryVx1/+u/HZoCvJSyO46qg1Tj1egjy5MZ7+IWQTNNfpO1yWo2Yx9nUtHOfgvGHR9VK
	 JVmjkxY2oWXViXTb5kK/BXrrjJCIVvK6I9xPKtq4eTfLBEqEfH9DPVWcXgCoCKqLzf2iK
	 VHVbEw03t6Rqyrf5tP6Sr+COkR0Nwd12/Xq36atzqql4S418K6guHnhYDIeYLk1vnToke
	 O37+mhVbciB2hWbOYmUU+CvW383zSeqSDVaVk3oQBofoa7i6OAYMhrR9MGLCZIvqvDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
	b=LLCAQ3EtqdLQopSl43N/x6pbnRpDRVxFGHEtbQ6OVTUHC2eRPJFnTyEsE9CFkcYVyobX
	 rL7+5SDm9z2oU213omTWbxaRO772u+oiYOmJ+lIUjXDdOajjNl8RCn1EkktlHlDlkoSdx
	 8qC3K00RQu/3McWF5sEc5+jGiy36SQpZUfXGaCJfedQUdd8/Rb+dWcOUeUqf4BT8q4W7J
	 nj+zmnMWuNJ6nyi2OxpEz5laKpsIdTWM/7fCQC5Ouj8EG2ZFO4aHZX55Jaqy8xGMHzQkz
	 3lnSxx1z7vTEfFPzhARljMTZ4YNvjJcbG1utxjmEJ5xXIcR1+9t/91bN4ncttfqkkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vABdmpbK;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BD2606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BD2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vABdmpbK
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so16070789a12.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796053049; x=1796657849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
        b=vABdmpbKjPE9zeXHzQQA1lq0yO8MHCFYs1ySO37yKQOM7pm+AP1yQLVNkPIF5CK17G
         3a6KJMmauF3egJQX4yZnenNUCFDnCpYadIHLNGecXSltWfqatkhzEzpc4uL5bc11kSHU
         CDygrh/tB5wFll58I4UzmnstUUyBn45m5JHWimtuhzmvBG4+o++6Th/Lx+zuJ2KNSh0k
         qjw1WrQc2+72y/Bb3b7T52R8Ax1SZESfCATxvSAHNz7N/4YR1YC42HYnp3rFNpEe/xkN
         2XLrNh7zyzc/fPaH3064d9Iqm0m/zoosVywSS4T1wleSFrLRkECOQ/BnDuNMCPQMphCo
         6cJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053049; x=1796657849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
        b=fHOfjiZuqkQE7TI86TtCZbGvobb2ZETMf3RBjxInOrHgly+zuFSlfnUCo6Os8G5Giy
         c8C9VvSOAr1wP6eZaO1+NRjSskdItALux0LmrOZl1fk+PqW9TZEjAR/kwoxzR4N89CY6
         Kxt3VfIf5kDc4MYcHKGzDJO38ry6oAhWNGjzlLYnzFZ9T4SOBmmjVsxug9PeD9k4vW1q
         SCCxKXjhKVlxyx8r93PwGS2bztCzssxw2ydRj1rBt4BzAwDhBJhUfC+rNgjzyqYRa42O
         dhVOMqZM0isu/xCCN4QmwD+lW2SbQ+tXBxmdbbY2FwRPSuflk+hRhGegWYCrVQ0yPxIW
         Rtkw==
X-Forwarded-Encrypted: i=1; AL+hErGq4esjrS9PDKnSP/LR/abF7cso4m0oEFne5ZzC5wIZwPe9oU43T6sqtVw9eOIA5WtVrENxBgc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uKXwVGK7CXN4tI78zNs6s36c3L197+Gzy8k1bVaYphLjYyasX
	bIkHz8Mi9rO1qT4Dz8vLZ8c7iCgs3OGBEcMfBpAGCd68XwMnf68ziEd1pwXjlBhv370=
X-Gm-Gg: AZFdTZcGacaGm86gHgySd2HpiSjqNCf9BcenJnadQCMCZ0utoekwa/hzP2IgU1FLCR6
	rVLr+qymdnK9+QNbOkx/MnnCCM/SUSuI2gl061JXzNb1OHWBpoHNgYCD/6A7oausB6x0eWOfRK8
	DeyU7vpbsTfEau4zem+sOnGBJX4mBRjUDzkKpgxM6gRYLpixPXQ1aLfpw11yAMcEzsqBkwO0WbJ
	dsr86/ubRvnlp4isyHk6IZVwanX+LqLYrPdQYiWtJlJPy5DHH9q4Byr0qIeGQHcYFBN+5mz5i63
	bLlHqx4epGmJ4X4MfRVPj8siRQt6D/w1YOTGRvICLMBDJ6euXo/MjKKlGTjhvVpd6Gti4VWNwSN
	Vjg73rFIhU6jB/8TCKAxKjqfupQnwixlm4c8+XhvHjSdrFQSBAaODLWyJH1pVbnlPVRxE2TMvTb
	24JZmArNpdDXtqCw584I/6tEDonJSpfg4sfLsTexd6puq5B93q2z0WAVguwRcl19JthLhm2j41h
	fZL4DxDTi9o0YB5A0B8SzfXwZ+6f5+AoRkMcEON9Nv4O9hmJCs+YjXzs24lwKWSf6zVt0kpCZ8G
	+Ztb8LbqkE0jsisTeUM8LdoQakl59gf5eiMUnZqI7xuWRid2hBkUfUHDUHxLxlK1ERLmHSBSHk2
	oHoVGRYW/3Ttht4/xheJt+xHO48QCR1877EckLD0gcbTs1rg=
X-Received: by 2002:aa7:d34a:0:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6ba1fb13207mr17174256a12.12.1796053049429;
        Mon, 30 Nov 2026 07:37:29 -0800 (PST)
Received: from [172.16.220.224] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba9b131d3bsm11573175a12.34.2026.11.30.07.37.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:37:29 -0800 (PST)
Message-ID: <0cbd841d-dbc0-4937-b9fe-9f6316cc48d3@fairphone.com>
Date: Mon, 30 Nov 2026 16:37:28 +0100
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
Subject: Re: [PATCH v4 1/3] dt-bindings: media: i2c: dw9800: Redocument
 DW9800K
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Andr=C3=A9_Apitzsch?=
 <git@apitzsch.eu>, Luca Weiss <luca.weiss@fairphone.com>,
 Daniel Scally <dan.scally@ideasonboard.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261119-b4-dw9800k_cleanup-v4-0-df26c431595e@fairphone.com>
 <20261119-b4-dw9800k_cleanup-v4-1-df26c431595e@fairphone.com>
 <20261121-judicious-vengeful-ant-f9bcb1@quoll>
Content-Language: en-US
From: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
In-Reply-To: <20261121-judicious-vengeful-ant-f9bcb1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krzysztof,
On 11/21/26 11:43, Krzysztof Kozlowski wrote:
> On Thu, Nov 19, 2026 at 10:51:23AM +0100, Griffin Kroah-Hartman wrote:
>> The DW9800K's properties are too different to justify sharing the same
>> bindings file as the dw9719, Create a separate bindings documentation
>> for the Dongwoon Anatech DW9800K with its updated properties.
>>
>> More specifically:
>>
>> The DW9800K did not share the SAC1 and SAC6 modes
>> that the DW9719 used.
>>
>> Description of vcm-prescale does not match the calculations labeled in
>> the DW9800K datasheet for how clock diving rate is computed.
>>
>> New property timing-control introduced to offer more fine-tuned dividing
>> options available to the DW9800K.
>>
>> Signed-off-by: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
>> ---
>>   .../bindings/media/i2c/dongwoon,dw9719.yaml        |  1 -
>>   .../bindings/media/i2c/dongwoon,dw9800k.yaml       | 91 ++++++++++++++++++++++
>>   2 files changed, 91 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> index 8e8d62436e0d0c4f9af9e52262b23881abd37cec..38db0764c0f70ad49295dcddc182b7e100a68b29 100644
>> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> @@ -21,7 +21,6 @@ properties:
>>         - dongwoon,dw9718s
>>         - dongwoon,dw9719
>>         - dongwoon,dw9761
>> -      - dongwoon,dw9800k
>>   
>>     reg:
>>       maxItems: 1
>> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..99f3b506cf12c63ddef1e3d18fd59179a5e7800c
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml
>> @@ -0,0 +1,91 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/i2c/dongwoon,dw9800k.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Dongwoon Anatech DW9800K Bi-Direction Voice Coil Motor (Bi-VCM) Controller
>> +
>> +maintainers:
>> +  - Luca Weiss <luca.weiss@fairphone.com>
>> +  - Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
>> +
>> +description:
>> +  The Dongwoon DW9800K is a single 10-bit digital-to-analog converter with
>> +  +-130 mA output current sink capability, designed for linear control of
>> +  bi-directional voice coil motors (Bi-VCM) in camera lenses. This chip
>> +  provides a Smart Actuator Control (SAC) mode intended for minimizing
>> +  mechanical vibration.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - dongwoon,dw9800k
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  vdd-supply:
>> +    description: VDD power supply, can range from 2.3V to 4.8V
>> +
>> +  dongwoon,sac-mode:
>> +    description: >
>> +      Slew Rate Control mode to use: direct, LSC (Linear Slope Control) or
>> +      SAC2-SAC5 (Smart Actuator Control).
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    enum:
>> +      - 0 # Direct mode
>> +      - 1 # LSC mode
>> +      - 2 # SAC2 mode (operation time# 0.48 x Tvib)
>> +      - 3 # SAC3 mode (operation time# 0.72 x Tvib)
>> +      - 4 # SAC4 mode (operation time# 1.20 x Tvib)
>> +      - 5 # SAC5 mode (operation time# 1.64 x Tvib)
> 
> That's ABI break, although you explained the reasons, but ABI was
> released and I think this can easily support older ABI while fixing
> things: simply use old values without SAC1 and SAC6.
> OTOH, how did DTS work with value =2 (so SAC1) and =7 (SAC6)?
> 
> 
>> +    default: 3
>> +
>> +  dongwoon,vcm-prescale:
>> +    description:
>> +      Indication of VCM internal clock dividing rate select, as one multiple
>> +      factor to calculate VCM ring periodic time Tvib.
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    enum:
>> +      - 0 #  Dividing Rate -  2
>> +      - 1 #  Dividing Rate -  1
>> +      - 2 #  Dividing Rate -  1/2
>> +      - 3 #  Dividing Rate -  1/4
>> +      - 4 #  Dividing Rate -  8
>> +      - 5 #  Dividing Rate -  4
>> +    default: 1
>> +
>> +  dongwoon,timing-control:
>> +    description:
>> +      In LSC mode (252 + value * 4) * divider value in microseconds
>> +      In SAC mode (6.3 + value * 0.1) * divider value in milliseconds
> 
> This should use property units, so microseconds.
> 
> Best regards,
> Krzysztof

I dont have time to finish the next revision yet, but is this updated
bindings more in line with your perspective?

   dongwoon,sac-scheme:
     description: >
       Slew Rate Control mode to use: direct, LSC (Linear Slope Control) or
       SAC2-SAC5 (Smart Actuator Control).
     $ref: /schemas/types.yaml#/definitions/string
     enum:
       - direct
       - lsc  # (operation time# Tvib)
       - sac2 # (operation time# 0.48 x Tvib)
       - sac3 # (operation time# 0.72 x Tvib)
       - sac4 # (operation time# 1.20 x Tvib)
       - sac5 # (operation time# 1.64 x Tvib)

   dongwoon,vibration-period-us:
     description:
       Vibration period of the actuator (Tvib).
     minimum: 1575
     maximum: 100800

Thanks,
Griffin
