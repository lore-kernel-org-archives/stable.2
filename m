Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766199;
	b=RCVpO4/qsOR91n4LvtwyABlrHueArl8SzrhLWasYQWDc1peZgNw7FW8eTbAmcxwLuIdn
	 BkhbOSSU2GQLNFkstgjoBN4/R0m6tnb8P/D+Rn5yVpqwzzObu30rdd8GmeS8mgPvlQR8H
	 7auq8WgOfYRQ/RIORyyxaQbr4AiOoYxLgNfQasTX0O9hmWe/2dgzRpeIKkdQ1kdzZwc1A
	 EUA6jvT3LagYESJiKvybdNsu2pAuoWXkf6DYM3eH+/XThQDiW+VhiDaFK1OqMSYGovNLJ
	 t0XUL4vAqk7Daq/A1pj3e3E7NLVrv+fsSUYmblGiVPQy4JTVHtQ3qWzh20ObdKHF/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
	b=bA62IXDvmrCqVM7RPZAzzv5ZXMuriNQQfEABO2F5RcdJPDj1GkkLSPnkwQH81doOiVDn
	 9171XxprU/DN7+dm1ohcbhFkZQy2yrrKISOXNBCFlaIJQwIrl249y7fEqGhkd+B2/xIfv
	 rOQjikz6duHIkz6hGRdi1dFARvlzGsdjE05TKrjZHd+SX2DHqQ6B/EsxnX22zT048xY9m
	 8sdsCs1mZW8WCRo0nMR7W/g0kP5Qwyj6FgFeyJo0XniMGSM/zeUo2SNl2FGUJDVgX7+zM
	 hRFCmjfpPSe6did3g0JFMXUvPWxuFcbSSZwjr1r1spExLA6lKuJ0PMr6UKlgcDXkOhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VVhpuycn;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71ACC606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71ACC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VVhpuycn
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862a5b64755so160828a34.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796766197; x=1797370997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
        b=VVhpuycnJftBWuH+6s0wPi2BbVwhfWezUZF077X9kp8yGRQEQ/adaA7zP4kaZSoCRV
         HdCaOOsHppiugqiwwZDNde2kmC5MXIgY5AD2NVZrvvoNltwJC5MZ7PA9tIllxhPuqbPf
         zKYYTSObEEVF6sonCz2d6mndFhLekjPQlDikY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766197; x=1797370997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
        b=rJRPYIlsqtnEn4xKaNTacO8hqT7iblcCvhxw43iCD9pPRAII//hUcyELNWzD9JOpM7
         H4smIhpNfRulMshUS2Acx0n50oc3YqAgnn94GV30QWafk2Uz7tawLdlhsc60/rwGJfqv
         RC7YmxN7iL30bO/TPflILM46HmqtLc8f+D1VzC6MaEeaTe2OO33TMYoy1t4tbUdZXfnM
         vuy6ji4+wQYKAih+krHlJBQDTX9+I6qjsNJbNbwt/XqudQUR1AILDvGlgZQb1Ezj4Zod
         0DoRFVn7S6AEEQW5f5ivlHhsLcn4fNWBOEn4yPZ4AtpMKdJDJSTupPWgliGGWKwz4fHa
         NpLg==
X-Forwarded-Encrypted: i=1; AL+hErHIHzTCSVmKwA+kLfm5tKf0Baw0NPotfeX+rOnNEaLg1fM5zAEoCp3DlqxRQQduVX1acuj4f1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lDNNwR/+7+nMTZAuWXOsa7LXGyGeAjf2z0xh9lKCgbW0dv9kj
	yI/QB9L2TD3t4xGNOT1E4FqlKr4eMJ1xABI/nFStdLRTkG4SooWihHzUYtzSx5DfLGI=
X-Gm-Gg: AZFdTZdsiEs7hqVFe+NDLimtMohwPos6RJXAiGK3D9BIbapWRDxa2m6wiv854/G/f3t
	2jNJhwanQhyGRqVpzGA4tzIbt9zkBdkHQvQxihQBir4AZEfd7o9ZVomCqwldaDsgWevzUEthKIT
	npNsOzbySsAS6yi6MA1ZyBtUOElTligxqnVCLXzDVDXwjigo2+d1xeFWgSAWko28cH8aKXcYr4Y
	XNi9tSY3tiCL1T1d+OhNddyRKvFVM3+DKdsxqmeimJLDgY7xhJTYIjGhe/QmGXNYFSM1iu4sArm
	L0eMGyNeJqiNEtkH3MaLUr4tgwtmI13gxDt8pH41rgEQdNCrck/HxKUJzk5HKGOS9so0idhiYyK
	f8krhLHRWqNH2WnzZlj9ovpYv57tPI8HEdhtdtIbL4xReyRjWIlCLlMVxdLt5rpxscisTjNcGFO
	Dy40lnyqGGtL2F8j1qwvLDQD62PMisuEJwH34sManLou2w+9DBqke8JiJUHkM/+OdRhVdyJ7CH+
	NEl+4K3+qhSTfdwrqForU+y1NJVb/MOqDFUJjgncmgjR8c4aNmaNGYw7cSoby1EwRFU4MqQGw3K
	dwqsT6EDuz5ITfC3dgfNIuTCfEWK9zBmzAWb8g==
X-Received: by 2002:a05:6830:3499:b0:862:8364:7962 with SMTP id 46e09a7af769-8643c46c2a9mr524137a34.23.1796766197422;
        Tue, 08 Dec 2026 13:43:17 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm375750a34.1.2026.12.08.13.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:43:16 -0800 (PST)
Message-ID: <21fefc4f-ce71-4363-99fe-2f1a8fb6e03e@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:43:15 -0700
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
Subject: Re: [PATCH v3 0/2] usbip: usbip_host: remove legacy rebind_store in
 favor of drivers_probe
To: Lucas Pascal <lucas.pascal@pqshield.com>
Cc: jeffinphilip14@gmail.com, gregkh@linuxfoundation.org, i@zenithal.me,
 shuah@kernel.org, valentina.manea.m@gmail.com, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 syzbot+af76b01c9a0f0ab60fb0@syzkaller.appspotmail.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <eeb557fb-7ae5-42f6-8167-83c3828169ef@linuxfoundation.org>
 <20261127151513.356045-1-lucas.pascal@pqshield.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261127151513.356045-1-lucas.pascal@pqshield.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 08:15, Lucas Pascal wrote:
> On 9/26/26 13:49, Shuah Khan wrote:
>> I want to know your test setup. Can you reproduce this with usbip host and
>> running bind command from the tool?
>>
>> Also send me the error messages.

> 
> Hi Shuah, Jeffin,
> 
> We hit a crash in do_rebind() on production servers, with the usbip
> tool and no fuzzing involved. In our case the pointer is not NULL but
> dangling: stub_probe() saves the usb_device in busid_priv->udev without
> a reference, and nothing clears it when the device is disconnected.
> 
> Our servers export USB debug probes with usbip, each probe connected
> through external powered USB hubs. When a probe stops responding while
> exported, closing its usbip connection makes usbip-host reset it; the
> reset fails and the hub driver disconnects it. The "usbip unbind" that
> follows writes the busid to "rebind", and do_rebind() passes the freed
> usb_device to device_attach().
> 
> Kernel log, trimmed ("usbip detach", then "usbip unbind -b 1-3.3.4"
> started at 08:24:36.9; 3-2 is the vhci_hcd side, on the same host):

I no longer have your patches in my inbox. Please resend them describing
the problem and your proposed fix in your own words. Please include how
you found the problem, how to reproduce this.

thanks,
-- Shuah
