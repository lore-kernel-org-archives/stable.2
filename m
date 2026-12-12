Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085170;
	b=0BZZiZQkVB7lhg0Uf/gK6dK3uh0ghEQmFHeDaoOrNlIfOP7tIudkE6sNn5pGRTGDNNQ1
	 lpekBV7Xy10nlpeN3dEFnLpkg4Wx4zz/9Bw2+8ZGxrBT3AK61Jp2EINLD3wya3SwHXx3B
	 EXbKYDlLstRdg2tXz47PTLy3nmszZgFvTGYbPRbHXvW71Lv2z9pFg3bjX3pBsH73bvxgf
	 +BZsv048HU6ezoDFhHRek+zPAiDcFxBTsN1v0tjFEqDdhYkWhX2AlEnJxGCvOZddvpil2
	 dvumBMrR47aZdB++xbJUghinfYwXabQS0pW9cTZEgP6pkAa4YOeixZXuHsGzOshJ1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
	b=TmArSfsSisOneEBmwl94+mLrN3ak3oKXaz1WN/73rX/410ysjIOAubjEov0iC8SgvVGt
	 bSvxsHqSV5cpQEwiym/KdLi6qd+xovTQWCD7PdhswQivZc27qEtxWS1DI86nvoIpgrlj7
	 gvOynkt06kzD6Us3jHUSsIrwELTsUb9rh2jBE0y7fTGlB2UOZRZSCZ4b3kK9TRx83J2e2
	 lMNdxG8Aa6hdY82YShwHb2j8PdCOAqTILL1iLSfRXgANej+JTRiIgrlWeKNaIrW/KrXmL
	 MKt3tYeHJjnxTn7HczmBS2AnLDRKXoyvsQjo14BtPTyCzPTUpRVn+TKYSltvp2DV5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke0sSA0W;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A54606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke0sSA0W
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso19296255e9.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797085169; x=1797689969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=ke0sSA0W/uTjjoG2s7KVORtL3Q/y3MD+Iivj7V59RCEwTy0pXqx0X8637hn0BQxv4B
         Euyg+7wepO0fur414XyaJw/aWADsDq+mDYErML1UG/X847adFwTzFUm0qfNHtTSQK4+W
         wpnrduuTM2st08Z0XHOD/UbkT2HCH81DTEO/xXPlEI2dCRrMvEXtYYsXpmxlYHT4azem
         g28VREI4WmZ7p14oiQVcEuFgjZW/FhYUjEyfXG3UAmpmoIWPK+dIuOa6SR7ErJKw2zgw
         6NbqXP440nLRESnr8DcFg72Ul5jVvtXjozzNUij2k5q/JqsNrV817wSrcxT6LJjokvnE
         AYLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085169; x=1797689969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=imatguDcuw6MLFJ54P70nviHBgy645gcT3vt+RsbiwXBvNbNVQ8xJ2qO7KQIEjhVWW
         bOc2y2ZsFmTH7tCIf34N1zgpOJgDKbH0rRnh8wlk56osE9IHv5hcrQlzu2N2pGSPs0Qo
         vdd19NNYIJl5A3DsXBNRKZiLB6RLfELlcFv5Py1V7Mhi9K7aT5Cb0fMPe9FAZv3ja+mn
         goshD7O1kYbFfmuIKATJAh9PHFR28/2nu+NSSZEJT6h/JoK0e2/06dxS+1DOeP0lxTVy
         dxp4Gfr+1W05c664fBpyA2uzks/FB/j/4V3PB9kVfGi8bInbdHG3KiyFNrmQ7bFJ7zDv
         NJ6g==
X-Forwarded-Encrypted: i=1; AL+hErElZ0k2W+tjbaTqHMTFXP+CLkZxVFTWeIQVtUYwCwuv9dkP1yJ4t2Tf0clZ1oc53d7J6ixzovw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M1Ai9hHZFMeybakd5vD27RZXbBb1A3a5JvG/rceIjDjUYMYse
	xaUTU7o1EenJMrjlc6DYUioVoWkKMdIAUUxxhIaVVZOsjOEAq2AVq0/6
X-Gm-Gg: AZFdTZe84jKDMCWJ6P2b74OcIYYrczKZ6heEN9zInsEh+NujVKllWgN0C9LwTe0oikn
	qf6HWamY4Qrlz0tgD0bNs5uZZQ5ijGQXoUSSiBh6fKztOnJ237m6g34f3KXZ30uCfYwnekrWj2r
	SvzVY8oohjbm+rPq9vTWsdC73zhhiKuNJbxCO+16Tcw0wxHLEY7J/UIMQkHo4h0HGvHyY57JreC
	CsAag9raJOEFYEbxDWMdRED8YXyyZguOU2FidGjikYS/+KZzVadNFSkGkXIw9rJ2ZsUThF/2Jrc
	DvJgKDph+MCcvBAE8qNhNtTsQc1vbDDxtd8E2bcWXldIKgPNyL0sloiYzvNeBrM1/lZ5Ii7TKt7
	ojcc9KVg6GVhrGRjcYMkftvtg2dXlUFxRi/84ZgbhFFtpuwV9vv4Ezlo08hDb1wQANqmCGrf6aG
	+1RhQf5wYZqtfRu//OdvOPnaBNfwI1BwXgKVqSkWEy44+U0J5GaBdcC714hdcfUyw3UcXNtUs/I
	KCazJ69zOewCmz8CKN4EB8oxUvA1/U0LB2BJtAPC8MEZuSC+1J3+PCZuHNJlUaZmDnN3bozNFwy
	cALw0l5Zan2aVF6/apYoL3jotpW1oq/JanFnshgkGtXwe9nOEgAqJXGsG8Ge
X-Received: by 2002:a05:600c:414c:b0:4bc:3399:c9bb with SMTP id 5b1f17b1804b1-4bc368765fdmr17340875e9.14.1797085168855;
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aeaa8fsm58046005e9.2.2026.12.12.06.19.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Message-ID: <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
Date: Sat, 12 Dec 2026 19:19:24 +0500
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
To: saadahmedcronos@gmail.com
Cc: dennis@dsine.de, gregkh@linuxfoundation.org,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Adding linux-usb, the regressions list, and Michal Pecio, who I
missed on the original report. The full report is here:

https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/

#regzbot introduced: v7.3.7..v7.3.8
#regzbot title: xhci: GameSir/Zikway 2.4G dongle falls back to HID mode (-19) since 6895dbdc19d9

