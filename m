Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095042;
	b=4iiCsKPBpznKSpNhzEeIQSveOJkqWMJ0d0i87GkKn6XjHj3i+WWW7pluS90NbkZhOcGn
	 YJ8gkyT+eugjo77V1zjfAYEPdMaxRzhztBaRJWEI0azPmGKr0vsIqMCaoeMjx6COTR3ws
	 4EBFlhqDd/r8k1hoKfol4GaPasYlXWaCe5n8XPfE8GX1dUrlAaT9hyJxjHWFCNKD31TsA
	 vqROj9hqhctlyfWdxKVnRVCfE2BDe8nlC2B1apzmy2fywqpvrjXIzPrpY/BSZhuXFPRBt
	 SXSFZ+wTQrlUh96szkP9GAKXP/812xmUt6D00DyDFj/0o8jrIHS0gsEL/E2CBJCRiKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
	b=mJQizEMY+DtCjn6+VNoUM1kdf9oMnVUye1D7U+tNRIUiyn/dpIHEPsYaxrmR6obl01Ok
	 MriWk4Bb6P+YB5Ttp8Fudz7D0nZOn9kX4+BKK5Hs7Mm3GZBhgFIivQ815V4t0vvmFxIpe
	 CwZOgggP1PjlAJSj28UJua9posVxPk6RAEO2ig4jFeIoFNO/H/OaSeST1OH/NR/KByUCQ
	 1Fg/OdFGvjxPnEHwbNjUuqO66vVHhNWxVtV7GYTdESXx/bzI/trEWnr1wsiASkb9xCPLH
	 AOTKNlSAXSgVNC8u5w3dtemHn6ONQgqYiyT+SiBzITezin1M8+HzQ03OLSCLpQYYuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pmst9XAD;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EF9606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 17:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86EF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pmst9XAD
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1237126f8f.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095041; x=1797699841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=Pmst9XADD/22BgiJdtH0whtGLxNBthoO1GnLPUPHLWbCayPLe+L/rdlp5IpEOB4vCm
         1sei4ryYkIQwjyZCbzB/NwL5xE100vu4ZBuyLO6piKqD9zhZ+sIWAo81EuHrRD2zi7AD
         icepEkYBjRE/dSIo9Xgjy2fe7bPB3nSX61JWe4YbK+TpSNL5QHNMrvuKLO9ASRWfrcBW
         aucJgbIOjHIO05uO/zANOXxvapbvHxpaqwhK4zNdKxxqyCKqjS33CBXNFe1OWVDJuhui
         eT6IPSaIx4BU4wuRXNq2RQSbQ3W6lG3bK1DfDnXAwVPBnDL0XVZmsr64RAl6L40DTHlx
         QfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095041; x=1797699841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=K1DM7LpAB/A3fR11FBsBqp2fOJavl2gMj1ABdVfYfB5f02hSlpE8XfKI7HnTYs8/do
         +a1jaJacPTPLbRO2VbOMCt+iTSrf8K/NZ9XKm6K+aDgzJdcI3PG78qjgaWTqkk8uUkY4
         +QsNMKhdLtD4l/SzuCByS6nFqJXx7GOkfJniKu9WUM9q2U4HJKKGEuMgXWwarTJGYNdu
         wQB8479r/OihCByDDVKeijfScaoYVOwOVLxz/y9S2M3tnFEGnJfLv+p0/PUjg7xAUeCx
         pKCSfBdBKl/x+IZ/i2KHfKkVYtxk1cz0uJ5uHTKaAn8FXZ6O1PcuhA4FHzZtGbu9Y9eH
         qI/w==
X-Forwarded-Encrypted: i=1; AL+hErEsYCcn3DwfOmoPmT2+eDg/+YnYPZIK7fCHr9nULzbRtnrGFgA7O4vLutD1B7jjiLeQqWHorDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMCOBeVXbj/+6zcF7QBUhjZLBEN4BNEMme4LEtnLO7ImFbJtZk
	Jc7VAUPK76nJVotLBT0DWCVdYawWH5bPh/Js1AkEpcE9ZnI7SQQ7P/uX
X-Gm-Gg: AZFdTZfVyJscsaDRfR62KpC57HyuzOicZB7jiJfL2vCygTFFPtpHqQhUNo1uvJAVbSY
	3kyTTgdhFv8xsfl8PxPAXk4lJsKXypd1jetz2XdHt4Ynsdi1u2dnGHWJJE6F8E2muo4uveP8wyj
	ZCw/vj9hdBhmRACMSlbxDi77bsgq8LxU4E3vpZymeMMVcKbsGXzLSLqupidrxwKinnWsUNnTj4R
	NxXJX7Dp69BVanpoHCv7nIsmor6MyiSzZtGQvoBNxvnshzrQB7eStcCz80qE9HtCfSJ2CulEtK/
	2E2zncjSUqnflzo6T5z9Q2vc32Y/mj7OPQd0O8BjwW7Hj4JcA8BkKBlYpjP3HXpMjOJjJWsl9ZH
	i02jzVCaTqt2T/K03+nW64i/RFmXmNVKHCiXqBbpg45Ztyjho+Lk0Rr92J8GgC+gxg+HR5zZwQk
	mlIidUw3ju3tsTK2z4YenS1WWZpeufqWlQE3TXnqkp07M/yoDNzqm84uo9xK5RdJo7yheuW+9Hs
	tpe8747m+MetPtcsoq3D0LaKUJQ2pV8hEofMaoIBo3n6478NdhroPnJ6A1X6HeV/y3XFaJziehY
	KWxvSMVV2puXZ/SZ//irWoaMQhDlJXQry+yRsr21mYqU/SRdEuQ3u6Rp5hLK5g==
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr4105014f8f.17.1797095040778;
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm13869243f8f.9.2026.12.12.09.03.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Message-ID: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
Date: Sat, 12 Dec 2026 22:03:57 +0500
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
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
To: Greg KH <gregkh@linuxfoundation.org>
Cc: dennis@dsine.de, mathias.nyman@linux.intel.com, patches@lists.linux.dev,
 sashal@kernel.org, stable@kernel.org, stable@vger.kernel.org,
 yiyu@yiyuzhou.io, linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
 <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
 <2026121226-rifling-princess-ba0b@gregkh>
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <2026121226-rifling-princess-ba0b@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 9:09 PM, Greg KH wrote:
> On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:
>> Adding linux-usb, the regressions list, and Michal Pecio, who I
>> missed on the original report. The full report is here:
>>
>> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/
> 
> Always properly quote emails, otherwise we know this is just a
> LLM-generated report :(

I am sorry and I'll be transparent about the report being LLM generated
(this email however, isn't) but not properly quoting the email was my
mistake as I used the mailto link without knowing that I was supposed
to quote because this is my first time using this system.

I read the whole report before sending it myself and did the testing
(switching between both versions) manually too. This regression
definitely exists and I have currently worked around it by downgrading
to 7.3.7.

Thanks for all the hard-work you're doing. I'll be writing every single
email in this thread myself from now on and make sure to read the
guidelines more thoroughly.
