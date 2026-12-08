Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765897;
	b=nMQXELZhwpwIB6aia09deypASN/RE2tnb7L2ehDVaaD3371rmpKolZMRSjEi1KCAJAHC
	 Efz9y6LLqoQKvn9LiyQBbPoXATHH1XuZjvK+OHq4ug/kSwebZPaiHgb3eKGwc9lz9tonB
	 BgJrRgwbXa4JC7qp3FxsK8J/3kWCQw//GIqBcKKDTboytaNj7ybSoDXqZwho66UB6LRq8
	 CK2nDtSnLGIx90FqKr4jOOux1KY0QIjjk+DRrqWePg8AEHfKNGET3IT8f87+N5usdlmte
	 NNfho+oPdnme1R/8o0UyI4iF9V6BtI9KUAPe6d2JrdoPuy8/BjetKXmdcI34cGkV80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nP73r8b+W4Q0+BgwjlO0AkLmlZLpA3D0xfTkcGSGn2Q=;
	b=vslUYzfQcvWH2P4vACnUcg+oRJP4BtMVWgwd3q+kAjIu1ZohLG/Mhn+bPxMz33RV3ns/
	 5w4t73pAQxdgOK+1O8nA+H/tfI/1P04G8N9wpfGUfAGt51npXn+A1ecUFBT0woK/6km96
	 Ted3ZjYWke+Oo3gatXFhkkEUJxtzfIuOWqLq+IhqRAgr3j3+9l9TI0oqXG52mOEfwFcEu
	 HYDay6oWfpeyYlOgdR1IuwvxAn1izs6mmYI8I6wKA+qM4oEimmd+l0v5j65WtQMvoDOzo
	 n7VFX4W60Liql4yl1EndQV/LnyUtCeZyrXrfHykXro5fd/wkd24OkZw1CKU1Iyk5r7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Fsf4P8Hp;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD12606A68B
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD12606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Fsf4P8Hp
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57f86354295so129118b6e.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796765895; x=1797370695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nP73r8b+W4Q0+BgwjlO0AkLmlZLpA3D0xfTkcGSGn2Q=;
        b=Fsf4P8Hpwo69/BuqGMzecBPFqM/yXIyC8sdwQhmHzr6CwoqKVTHFYxbZavA/mAXyFI
         TTqfdgW615+KXnWRCGV+UXfnqY4Npso8Hqe8etqoafQwLdGrBj9n2dyYiFtetW7RYT2D
         gP5XcDRrvL8n7OkR3WdGqZDVFfmIAviOmbRgE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765895; x=1797370695;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nP73r8b+W4Q0+BgwjlO0AkLmlZLpA3D0xfTkcGSGn2Q=;
        b=g99irmt+hfh6dMkfuH0lTtoo5/Sw9oZYQ2eOtsWpIuzQ52AbcUa3tAD/4GDENdrzIa
         v4nG5RMRmVSH/02g4qLJo+G5XnOc2ohIOM7GUaxAu460wPjKi5YNHaoGoUDDes7X5sk3
         jBCpmi22q58NFtgbMOUyxnEuuzjARKntjI3ZB13CSaI9/Vx0afeCzQPKIRN8UPQFRm+m
         /LYFRs3wotV1A+q7ieCKAMaLBWqe/iChxU4iBHcJhLljz8iTH+gGnGmB+aeCcHwOoBq6
         IgxH0XJ3HWwx8VgIvtMdT6FshZ2pAag7wcn5DoOSl/ypskZ/kpN1vu5OfH3m/g1eme0T
         vAwg==
X-Forwarded-Encrypted: i=1; AL+hErFyNDXRomy6ujersdF8O6/X/FwG8L+6VsfUVci15ER7c+dC8hTe7bXO4uXUwL4SwpAN1YsWdyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g5coNYGCiP4Ho20psE9qmwx2e0UM5gXHY04Jyqqr4Ek057CzF
	w7/Bf6iF8naMzox5edj2VE9XSX6utolQ6M3hCAuRZr9i9d0Fqa+S87Lbp3prcivP9wQ=
X-Gm-Gg: AZFdTZdVf1vqXOW+glzxTBmA89dsw/X80xue1M4H7V6JzJZJQj9vsp27r6qYeQ3fcn8
	c61WA0WrNTJ9ocQkv2T7WMfch9Imw1kLblzfhfQAg0dji8hFm9kChJH8BQx4Kf4F2tCrKvNKY3H
	KvF5ZnPa4WNIhcyXJVYh66tdfcAd/I9M5BzRLhLDttqZ0NG9CwGfaqU/j6qAZn2mVVfyrTbaefa
	xTmbDIjYbyRx/aazZLZH1W9E5twV3GND0qP83vQfaIMtK4gtan8qJz0K2BRWOPfK5M589W7QQwg
	nFmzby+wDPHFqfGc6KoqvMlzq7w7ZvS4fKwBbegOIsmU6SzZQCbcNl7kOXPrFqye47KL+2RXOVf
	EbDKWEdk8RRJZQ1lwHcr/ygR18zFxai9GSfL2pw81zOxBYMAOyGVtBrU1vpUzs0jvjkNQi/n3sb
	PcKIExfpXgCGFnujWBAl1zqE+1ebP9Q24FWJJI4+2mScR7ZIYmNj+wUlKvp+RHTCIehfxaL9zp7
	0DIXdf41Yb3oLJV19GwfYnRYwlH/e6LgDQmJAv7XvUkPglpyrUzAjJkg+W/DSx26JAszy1iyJLx
	QTIprUqRLdDLqSX2Uuf0DqAIbwGaccOZDXZUbYcBpLpTm+idUFNdXheHYQ==
X-Received: by 2002:a05:6808:10d3:b0:573:6ee8:23b0 with SMTP id 5614622812f47-57f93d9dcf2mr671128b6e.34.1796765895629;
        Tue, 08 Dec 2026 13:38:15 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm248167b6e.14.2026.12.08.13.38.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:38:14 -0800 (PST)
Message-ID: <563da14e-6409-4d8c-8b54-4eacbe762b65@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:38:11 -0700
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
Subject: Re: [PATCH v3] usbip: Stop tracking work context in event_handler()
To: John Ernberg <j@j-ernberg.se>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Nobuo Iwata <nobuo.iwata@fujixerox.co.jp>, linux-usb@vger.kernel.org,
 John Ernberg <john.ernberg@actia.se>, stable@vger.kernel.org,
 Wiliam Puranen <wiliam.puranen@actia.se>,
 Michael Grzeschik <grzeschik@puzzle.ch>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261208212209.3537871-1-j@j-ernberg.se>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261208212209.3537871-1-j@j-ernberg.se>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 14:22, John Ernberg wrote:
> From: John Ernberg <john.ernberg@actia.se>
> 
> From: Wiliam Puranen <wiliam.puranen@actia.se>
> 
> The work queue used by usbip is not pinned to a specific context.
> 
> When usbip_in_eh() evaluates if the call comes from the event handler
> it doesn't actually check if the call comes from the event handler but
> if the call comes from the same context as the event handler was first
> called from.
> 
> This can result in "sticky" devices on the client side, due to the
> teardown path in stub_disconnect() being lied to, and thus skipping
> the teardown when it shouldn't, or vice versa.
> 
> Fixes: bb7871ad99ea ("usbip: event handler as one thread")
> Cc: stable@vger.kernel.org # v4.6+
> Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
> Signed-off-by: John Ernberg <john.ernberg@actia.se>
> Signed-off-by: John Ernberg <j@j-ernberg.se>
> Reviewed-by: Michael Grzeschik <grzeschik@puzzle.ch>
> 
> ---
> 
> Fixes an issue we've seen in our CI where USB devices remain in the client
> after the server side has been suspended, even after the USB device having
> been removed from the server.
> 
> AI was used to help us track down the issue and fix drafting. All testing,
> verification, and final patch was done by humans.

Did you test for regressions if any in a normal use-cases or was the testing
specific to the issue when the server side was suspended?

thanks,
-- Shuah
