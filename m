Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646772;
	b=K3+1ikzEoqXittxln5WPYydKZH7DenU9i/PW/YiPd98Ifcaj3V2/rk5I88AvOgNvPium
	 yewkYtTt6wZoemYlQLCxVC19anNvWy91cT79dUKS5psg0TGJ88plxFzR+NDXSz7hH5XDc
	 ziAheNgzUcbOjtiCwYSXkbpZb4ZHnKKaRbjC5XVesTzNXjcZXhkSpy7bCTDxtUV02ZGVf
	 Quo0dx65Qs5AEKg60/MN7l8AqMClthJbCghUT4dh3fe6DmhFW/xR8ZTAaMQNMrfsHKEqP
	 BPlb4if0/19spZyb1/Y5ZpQXM1189GwFJM83poQdyfZJ1cEYv2Kvq5IsW4TcKXrIlhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lzSRVYvX7hRJdGEaCYvcyrKQ1GwBkl0mFpPaYtKPLFc=;
	b=wjnKZZtQwI4yugfffuW38vudp2KUTlNZih5mxa2sP2/6M/MOvuh8rx3hOTGCOHFn7TUd
	 r6gquoEXz+efr73PYp6S2wHBsMKc0+K2WZC0y/RFl4Kj2S4a1QL3agE9Wosu340Z7Rw7+
	 +xHwA/CQwdzPc3mCyB+JXhBgIKavIgj0B7lmB8UpoIDDI3NJ7sPEeUjGgXcBOeDXeBixZ
	 12K9vzWHqvHi2BYc4FCfTooFMwK1hDjEUBRmN+9dEL0QO+YWMmnsDHG+p/zPNzVD5XEJL
	 yMNat25RLU2q7BEMVbXh5rEPvURq4exY12xPRWkk4x68hDPZkabc1/ETm+fYAO9PVnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Nqghf0VZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541A7606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Nqghf0VZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so47978125e9.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798646771; x=1799251571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lzSRVYvX7hRJdGEaCYvcyrKQ1GwBkl0mFpPaYtKPLFc=;
        b=Nqghf0VZjiKs+wiuP9QWHM7vzwZPpQE+tm/0x0KcgHD5t3E3pmlKR8fR36QKL0aBTG
         R/rIRIp8xgVFlG92Tw7PRri6zHMI0Rv724rMCurKH5t7GbMTIFkTJgC8kSzPNee2uqBH
         ysa76leaQK74mmaB7E3M0yczWjVTLIKPEcGWQEQZjUHmP+w9IgPX+Bh8xqbR4q+EQG1B
         mDBbdiLc0Oc1WJrbU6mq+twEBxgzrWRXsXYUbTDylmHus0h5JFxvw2s20YVjNkecQDDY
         8fX7UkohAUBe01nb4lGBTu9WzoisnXblsoA/Jcas7e9kuwQVm/Dsru51Xo+OpfGDR1py
         4HvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646771; x=1799251571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzSRVYvX7hRJdGEaCYvcyrKQ1GwBkl0mFpPaYtKPLFc=;
        b=xxzEjV81khlRM8reX16ptD7wqko/2JAq/Nh1kcsB9B6qaL273ybBXhnQMm2gFdZeAY
         W4f5rvvWskD+N7nN4UtZuvWUBoqake5fzZ4nVpyjtPPQ19qO8U8Zh4EwecQZ1qn3pa6R
         Z+aqpdhAwwIYhA4HWj4v3wYVQDz4FUeE8D93Hay8EJ+XmcukGkH4hos0hw3FS6DC4vac
         egfeMvtaoVmevSfjgXE8TAqXWa86WlLBg6XOZJE5OReMqqZxPJA36Mnh1CWf3HuLpeM7
         HhAGv5UA8IdrahN9XfL81kVrC8odUaadx7pD3qdtUkwDqZL1SK5WXs4pHWwGoftoEKf2
         KPRA==
X-Forwarded-Encrypted: i=1; AL+hErGRhoKMHRUZ5PpPMg2lD8aT52fqmxyUGHPlXQSfMv68HodkomhUfiBiXo8J6cX8AZhik5qE9f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsn7e5/MzgC2L0cmiyYMmVdz2XEANkWwIN15snHa6pJFjFQ93n
	IiG9NAgMFM/Aa4IIM/fZNSjZBuW79rDChG3gfht80EsuD9mI3egKnBV7YdLtxNBKrs0=
X-Gm-Gg: AZFdTZfxUxX1Yquvhg/8TPT7nV4MS2VkVvljYvLJpYGs0Weh+czfcA2zPgtTPtLoFgm
	3r9BtLC4yLmu2iHDIR4u5jnoYnEni7PtRtL7qexU/tEkjtrHLjTtECWMwLbW/t6jIG8th5rVkuA
	KEWxE0DYfhWccPz7NEL5YMNgUzLdN13qkQFVnv8o2TadF0WAi42n6DWgUtcdw/IzSZBMuueFdyI
	WeVVL5iedbHJWn2rObmttITUbDok1SBF9AOJeaCeJWZA6o78qyT4/g3W4H8eUKEH9v/7ca3d4uL
	Cy/dQyQxtZBZ1Rh21ZCY7jwZJTRAzLw8GFzI5T6HLhgocKQTbu2eoZPhCltiexZNKsvy35iRDNm
	QSyUp+ci14/PXZudnEfeClGUcZtVyWYNErr4c+CsKuLW9pSwOxNYFr/vix+uUQLf+A0R2OQfelI
	OQl1yvdpn7xCTpJzNE5tRYKVNUk9bEWlAzJfrKTXMIPQCxE7Pya5bkbVDL1jazakoPjkp4XO+jF
	bv09c8/tWdSrYY/G7VjhGo1cxbM0r9X0INCkykWXvu+6CuLfU6xSo9zn4rqsBwMcJxTncmphpRF
	q0g6i6mddgtkN7/YqOSOFidUlr2UH8iDPWpCxHgl076G7stPKnPXG3nYf/xhgeG5qFm/LcuVsWr
	uPG/kpm/Q9/+SKM4=
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bdcf8b02camr438102755e9.21.1798646770594;
        Wed, 30 Dec 2026 08:06:10 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1112575395e9.8.2026.12.30.08.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:06:10 -0800 (PST)
Message-ID: <f0e23a48-fa9a-42a6-91f0-de8b24569a68@suse.com>
Date: Wed, 30 Dec 2026 17:06:01 +0100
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
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
To: Hafidh Musyafa <j5musyaf@gmail.com>,
 Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
 stable@vger.kernel.org
References: <20261221104316.7654-1-j5musyaf@gmail.com>
 <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22.12.26 01:57, Hafidh Musyafa wrote:
>> It's not clear why this should be solved with an unususal_devs entry,
>> given that the USB-SATA bridge works with some drives and not with
>> others.
> 
> Fair point, thanks for explaining. Since the problem only shows up with
> this particular drive, a quirk on the bridge isn't the right fix. I'll
> keep using usb-storage.quirks=13fd:3961:u locally, so please drop the
> patch.
> 
> If it would help to look into why plain READ(10) commands stall with
> this drive under UAS, I can capture a usbmon trace.
Hi,

at present we are looking at two issues

a) there are devices that cannot stand the full range of tags
being used. We have a new quirk that restricts usage to 75%

b) there seem to be firmwares out there that have a race
condition between READ_10 and TEST_UNIT_READY.
Could you test disable polling for media change?

	Regards
		Oliver

