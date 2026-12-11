Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006194;
	b=gFsJJpnJ0s/UmSBr21Ml+ZLLxXxwkn6Mnxm/XNUec5ts7hYXTUQ0aTadweMJQOngAhDY
	 XEit/mQSscnZOEM7fn7kA4Xe3eN9CY+Yl/7R6niAchxQ0Vm0p8I1DtbaNuYXLoMTnH/OL
	 KOeJDQ/R/RICF0t1hf4IDnheomASG4P0eUb0xMeXBARgeiCPMrF91iYNW8lvL9GstNPXt
	 6yU1SR/SwBn2zSGcff9J8Hssv2gBXgJvWSY8RZsdfh2zuJ9ptb0iPZusabLgRGVTF8WXt
	 U/2FGnOoB3dMM1GkjGWI8u6iOfGZEvo2cqO7qb4if/QixbqWlW3bElpqK0y8O2evx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
	b=Js2tKRzANaNE5028pdNpu6TXdX7suRmZFXVBfnH6iY0rwp779aBGJK5lOGc7hBman+PK
	 0Tj138LzY8nJ31KQkQKmr/3za+PWf/t1FdKH9jrPZGLqE+vSy2hPcE0bFwVQkcgFB9dZ1
	 Kttq61RGIQmfkzmZgXHeF3wQdXMLJq4jdMtSpBxovrheYO4BnF0JeZ2LBw3LBzNXY4u0z
	 8XD0gyOFno/qNdGCQBdw7fcA8LlZdUbX/N+RICFqtnN1EDRgb0NaRRO3dpFxDhuCM87eD
	 wTXhVsSW4sfFL3MkUyOQDVZByGy87Az+E5/NfQUG2aDreaeU6us9E8WNPbUnokBdGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PasASJxM;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B708606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B708606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PasASJxM
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8535345e9.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006193; x=1797610993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
        b=PasASJxMo5vjFYdT2XcjeAv0kScY2y/OSsztSoXaJzFopVoFRqASyfxtdnkZsru337
         sTMLnS0Ta2fxmSM0YqRSno9Sf4dmnJfe9HGMUmVT5T+Pto2j561P68WNs2GFOjhdRioq
         nQ7CFsY3CCERfuYWQX+ACL4Uf1onS0UL4uqi8HXccGpZUWPxamoZg7T4q/ihpjH2dPLj
         yYmvMX+WX+fbojNC18VA1ijnUZhppczwhwW2FS9LaCIdcV9yv/JVYICjfVJ1U9ZV47cy
         0WT0++HIECOvhnjN2rmAAhaY0vt+CEhJ247jfS5lar7dT5vdmtblKJPq5auQBsuFbket
         aVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006193; x=1797610993;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
        b=P7nXhYDuTzobhayK3uoFB+QgLAVQ45Sc3B425lotD3lhdMLN2+n9E3WRfNJ/ff+tFb
         R8Yx1Ng1DkKLbCcrVmeQfLHb+iiSKlRfo/FNkPJxfRxBWWDhqk3us7RHdAfK+AU+Zqlq
         FUpE+Hmr6VtS5Ko5qeqFFJbTWsYHh86nqxzOsDt+TfiAYo3i1VGWFFtfHypPsM5zKFlN
         cWWBmBcad3P6M2MevriDRjyQ7se/4ug9ga32bIOk6hwNFtxmul5L+Q4/hOVfaiZuWDv7
         QW8QIoWAEzjPK32O1tElTJs3sUQHyqRrI6hrdV98InPPxmNztK8Z6cQWm0gjTr/ZhmDA
         DB+Q==
X-Forwarded-Encrypted: i=1; AL+hErHKxxQnBrh5gsLeJ8mJhK8iXRXkcS62tCut0IQLP7H/i1GAIrwd8KJ3QWxqIHTFaBmicR8yqNM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SWaJxLyWGBiE5ml8kgS71WTg7WGgCh+iMRSGPwOx7vpj+CDU/
	hh0PqQ2sNTUOmd3gY6RnJ1OOKbaL7ZceY78RWfFLCXJK28RC0DiQEmvXeEL2qU8yIsSFxl9JMV8
	V5TgO
X-Gm-Gg: AZFdTZfoKW5oEPdwra1PeMBoLWf3KWEuiYlvjamSgm3VZDocg9GW4+l8eby/ihqtN5U
	w/y5nWWKADgQVOYJSx6Ic6Ny5O+7YNMvhmmWeVVPOaNBUZds2vy8mO+A4DUrzypAe4M5zlrlsgr
	bOL7L/sR8dTCYb/kjFDKTEqr0a0iBoFaMNeCLnNgDD9SDcyDFG7ffA4/XzWYi6J1H7JM2jpNnwM
	oa/tPN5x1Z0r6H1Bx2Xsfm9uH2NWjPM/tmnqsjW78A6mPHBWVKnZIthmSpiidGTpHa5vDKHOJnj
	1dnnzd+OjIC/pbWdiBun9RWQenwu2XHFCpK7cRPne3GyCwuKGfM77dx1v+PgFvnfskZFgoqmr7J
	mRUuKJWJNqur0amaaJFoMKq4WgMCr4CrHJTMptS8+rV1Jut85Jjsv6WlUnAsObnnp23ry85YWHo
	luUSjdY3c+Rv9XYIpoyh3Lv+spUdBwj8fswF71Ov04aeI19dtmmdoDBeTu0bgY1+LWu3gLiWOB4
	4rPhsEhJTMXIwWgP7QSmMHd7LvenQT6yg/ni4tStFlGciqdlblEJfQ1HPLtqGX5VNnqEn+/XfR7
	N/f/SDlKUMPfmPHtr4hLWDt3oQwkuskESw==
X-Received: by 2002:a05:600c:870e:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bc279abd25mr62896165e9.2.1797006192826;
        Fri, 11 Dec 2026 08:23:12 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab670sm58834105e9.12.2026.12.11.08.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:23:12 -0800 (PST)
Message-ID: <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
Date: Fri, 11 Dec 2026 16:23:11 +0000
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
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
To: Eric Chan <ericchancf@google.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Mike Leach <mike.leach@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>
References: <20261211155614.730489-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211155614.730489-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 15:56, Eric Chan wrote:
> When ACPI or MMIO platform driver support was added for TMC, CATU, and
> ETM4x, runtime PM support was hooked up for their platform drivers via
> respective dev_pm_ops, but setting the .pm pointer in their AMBA drivers
> was missed.
> 
> As a result, when these devices are probed via the AMBA bus, runtime
> power management does not invoke their runtime suspend/resume callbacks,
> leaving device clocks (such as atclk and pclk) unmanaged during runtime
> PM transitions.
> 
> Move the AMBA drivers next to their platform drivers and hook up
> dev_pm_ops to their drv.pm pointers across TMC, CATU, and ETM4x.
> 
> Fixes: 70750e257aab ("coresight: tmc: Move ACPI support from AMBA driver to platform driver")
> Fixes: 23567323857d ("coresight: catu: Move ACPI support from AMBA driver to platform driver")
> Fixes: 73d779a03a76 ("coresight: etm4x: Change etm4_platform_driver driver for MMIO devices")

Probably makes sense to do this as 3 separate commits if it's for 
different drivers and targeting different fix commits.

Also I think the fixes commits are slightly wrong. The amba bus already 
enables and disables pclk, and atclk was only added in:

8a79026926b3 ("coresight: tmc: Support atclk")
5483624effea ("coresight: catu: Support atclk")
40c0cdc9cbbe ("coresight: etm4x: Support atclk")

With those changes:

Reviewed-by: James Clark <james.clark@linaro.org>

