Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531790;
	b=I4k/vI4ZSZeupK17scpwHdbkhtHaIMef9zG6EMZ/34lwA6PvyunZfz6wx7gVrCjz74Z4
	 ArTo7XJ5nU4V8T/d+pAP9SJVf7QlSOg5U9gF2pETiO00VL5MO0p84waXUbpEqqSpXjlSe
	 4w8R9F9gNdfF6HjEd25pgL3SidZ5N7Vj0Q7yh5JuB9qaXQOtOeEmKhWahUr5PE5M8ktHi
	 5gXJZDs88vLc2tX6oXLIzZtM//zsyLPmLQu91eLa7iNqGbCnyU0MzV1RyKN+EFlRKQfwC
	 n62rMNlhM8KHWneU5av9Eo5VMlGFi5IdQnpwT+AcmSECngrGR1mXQOZNdfK/sl5MNYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7njp0Ily1vD7Q11ry1BWIs60f5pThO/QcclXZNNATsw=;
	b=EeUR2MD8vZiI2QXemzKqR1GJpWqQhkO6OMBv1szEcABD8S+W0A9xxfJ6PXqG6kgFi8K1
	 wv1f1jHhGWkrvjjOLUxqQuAp+SeXqF8+vVEzq7JSdH60EUCgQ72ppGSM8jfHs7UktinCo
	 D6sDF7BlWmcn8nNuHI+bU0/mTsEqd7OvtHvU6jM9Kn7dYBmg5uG2G8wcDxNh8LJs+uhkc
	 SgGLSfGaNfCTAlyUyfx6A8IvVU23HFunnr8r2tDiGIQEx/j+0dFb8XGehNWXm9pR4Vrsl
	 AjgmmST+UoaSBE8iLXTrPNe7a/x1X2CYk/ZQDwNeDzQJRCu/S0BNVpx4GmBUZAn6NRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGmzfyHn;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EC5606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 04:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGmzfyHn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso2199523eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 20:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796531790; x=1797136590; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7njp0Ily1vD7Q11ry1BWIs60f5pThO/QcclXZNNATsw=;
        b=kGmzfyHn1mj3W9hTHI+WCpvPh00XkmKoD1JYVCPx48j3BG3xgCTEiIsIIUfuEuulQ0
         SQoAuwjCC7D0WtVzf4LNOOiMZlVy9oDG6acuRCfAnhCKXMYn6TA6pPqpX4C0+Dar1PxR
         zuR3nxvGxWf3MbytJS8ttpU/AzIY9gl2qlQF8CNN9GUXXmlld4ti1Kap3sURIadSHdHx
         puIAFc0izGYVU1P9KPOzJj2+B+VUzfN67Yee3L6seBTY54V2fRPxkAtzFxZlw5kOr055
         mT4RDmfMO21sQ3obQ1RSvhbllwCgGCBNR5/IHwmYQiWkAvVu776OeAcnf0X6Hq/0p3IS
         xpYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796531790; x=1797136590;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7njp0Ily1vD7Q11ry1BWIs60f5pThO/QcclXZNNATsw=;
        b=zECEI3ishOu46kYVdI3EwDARVrgw9C0MaOh2f6zlvvSvs/j6VBofMCv2zSrwHbFlJc
         7r+aspgCslgVWDnUpzzLrpGkuJyscVsz/KIjcjQiyRTy/oFgGjhxvsjH8XLWysSlEvv9
         gpoN2z8mvpon+NEAUzgQlkJpuEfV1yczgav+lN8pBE14bH53VsDGCdYF0VDKAnoqbACz
         r5BZf9KsLXHhf+M96NobrIonAxBOLwsRxl4O840XBFnpQEnKhniaPeFGaU2aNNBILqq9
         7jK1NTbZphKiV9vDQV02tIA0NijUIz8pXhzY2z5s5XepoTsGD3Pn9MSRZeW+cZCVxVBU
         ZBcw==
X-Forwarded-Encrypted: i=1; AL+hErEsTaQezpqHbSRJXILCbYbcTc8vwhSlKdX35BSdyWg+PFxXJfyd1xxNlTRbOuatlGxIS0YY+r0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGksjFmJKIQPWZA4milCGTn6HjHAWCEgGfIoOmxJXjOvzxGRr1
	4pavlur1mthItqgYASrILzQM4WESXinlPMKrVrym8eirgo34rBDNLHh8
X-Gm-Gg: AZFdTZeaZWnSElRqg5QuPLTv9iy+0dbWGHVGITzNczHi/WoHqoG++sxXrNBQ6p/s8sc
	vgFgNN+pE8e5VSR3IKxlnpO5hl5peNNvED2d5DAW2jlPTLdxKtqY9DoiTIbG/op6tcELTV5gJMY
	r8nsZaI2bk908G3hyjfUYo8Pn1u93oo1hviEJyDTC+vOc4oQzSEBKTHjWrcyYF26CyQUg6WlZuT
	6wH7Ns/n78uhMAH/fqegmALkL5WruZRPYZPBLpw7fsQrKC0nW384ufd9Sq/7EAQd+xV0Y2BZbd2
	soO45MTF3gHq+Iy9m/Mrg/zd4NiAmLye7Jqw/I6Asg4DIxav0syog5M5VssQ8X+zRm+wiMdYo/c
	5iZQ2jYwYk/oCvgGkdX2/emwsMPrC8nV2vflk09QzFK0pVedEBewpAEq1UEEene9jjPBH0PwT7M
	NxPAuPNR+DcYjyVdxwsifjxnRc8mP/JXi9XCYgGt0E6HUKfyHkrAE21W9gLaVU2+Knljgk2VNfG
	7kDWnYxtKA3c4Ca72NIWPDOpJBO9zJPUNAg5bHR1vEHrgkLkyqOzR6gJ4rdYVNrNPzP3dNI1Zcn
	OZK0NTbwZw2lmC2tz1xd3tAjFQJYRqAVeiRDJ1/dgR5ys8iGL0n93SH8x5HD6ZjSm+K0dg==
X-Received: by 2002:a05:693c:8096:b0:386:a10b:f709 with SMTP id 5a478bee46e88-38742db7b14mr10125239eec.21.1796531789522;
        Sat, 05 Dec 2026 20:36:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm26477093eec.5.2026.12.05.20.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:36:28 -0800 (PST)
Date: Sat, 5 Dec 2026 20:36:26 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>, Rob Herring <robh@kernel.org>
Cc: linux-input@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: rotary_encoder - default steps to 24 to avoid
 divide by zero
Message-ID: <axTj7m91WwwDSFFr@google.com>
References: <20261205112855.18-1-shxzhaosr@163.com>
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
In-Reply-To: <20261205112855.18-1-shxzhaosr@163.com>

Hi Shirong,

On Sat, Dec 05, 2026 at 07:28:55PM +0800, Shirong Zhao wrote:
> The driver reads the device-tree property "rotary-encoder,steps" but
> ignores the return value and applies no default.  If the property is
> absent (or explicitly 0), steps stays 0 after the kzalloc'd structure is
> filled, and the IRQ handler does
> 
> 	if (encoder->rollover)
> 		pos %= encoder->steps;
> 
> i.e. a modulo by zero when "rotary-encoder,rollover" is set.  The binding
> documented a default of 24; honour it and also treat a failing read as
> using the default.

I can see using the default if the schema says its an optional property,
but if somebody trues to specify 0 why not reject it?

> 
> Fixes: 80c99bcd2861 ("Input: rotary-encoder - add DT bindings")
> Cc: stable@vger.kernel.org

In any case, I do not see the reason for this to be in stable. DT data
it is not an untrusted input.

I really am not sure how much we want to validate in kernel vs relying
on schema validation. Rob, anything from your side?

Thanks.

-- 
Dmitry
