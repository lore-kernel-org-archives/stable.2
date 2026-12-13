Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204268;
	b=BY7M1voafqadFTjoeMDyGfu310DDfDpFAqGtU94hf2Wqn5cG9wxZABpZQc36rp6eHd/q
	 FQKQGzydBiF6HprRo4PLXpzAX+EkzgIvK3YkH1zXolj1IGCubtXezEbbewkfZ1jykWBpa
	 xN0V416Nuq9HqyEnPmbHx9H7iaPxwGSsaeAkPBu2uyqsDR/ghPtunCI0I6rzjFyNZ7gBV
	 FTpBchUsBKRz7WKHphzsMkhSvv0OdGRTey6s2hSNqFzDWIyFDIn7IX9YuF8tP9xFSeuZJ
	 aTOkt50A21A+uskxkvN4m9K7jN+bh/wvNhdE8cFXmKHiEzbSRd2cskDX6zoq8mzGRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
	b=FSwnuooA0X9GKpdIGcDywQ4j6xx44Os8qMA/9X0ZB2wxiLG+UJ9Nz5pRdfvDUWUSXq8R
	 8Ra9NbboZln21n9q+Kj8McZWF0+wrx28KIeAvXPWo80I6ZiBSXO2jfxAHUXucc1/G3L5T
	 50H398KP693RoP+kjxc4AHI68DEFYGfB0bdkJerq3k/o9HmUOEQuVhK7uOmVcA7KycXqG
	 Wz3PRLrmFtGyKm18mWr0njr30qf7rfSz1OfBce0yK/QtgtmiDRnh7D1O/NktLJ4XHJadJ
	 W2ULRRvXn/BdsTVBvfXTB22za0MYaoUb3wo0fHDyb6HHmGUkD69fMiGjExpcCsTbo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gibCaRab;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FB9606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gibCaRab
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so264921a12.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797204267; x=1797809067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
        b=gibCaRabDnIsK7XXsmKl2UNvL/q3flqkSPn6c6w4yeH1P8dhh7rsDbBMCg01CTnK7O
         PsD8ErDpPX7jDpaafFc5PN+o484b1m71YeSn1NEy/nVRkLhEB6O3mIsSRi+Yskk56j3G
         MiFtToQDU3TqlFQCrCoHir8NosONMeksi3R09j/cIjai6dZivBkSlAScnytqbg/rgT7b
         FUUlTNSA0So8fsu5OZpAVf9zHaxtsuVbr0rcrPrqR2iO5vxO+9u6S5v4EK3S28WuCcvW
         4mU/EVVdy3fnwZv5sSUhRsmXPPIELYRruhJr30cvZ569kkxt5ww4S8kiqnv8YEQZhUH6
         kVxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204267; x=1797809067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
        b=a5fPPUyQmlBZ5kUHTNyfLxHe9JzUQrbVRp3LlH2GluhLuV5rZV4Um93ln+8q9jsYVW
         tmv/qmaLh48quLvlAu23ffLzOR7B1NiEk4pJFZPNtgxrVhNUouYD5HSUJAMJBA8xB3Hw
         mtLZbzvubqTQZ+aSeALOhluAa2zjrTOjR4nhv/T8rubmvYUuQDN7kmUbiWXsD3mLMAJT
         hc3vBwsKlo3bsXsEDfEnqoAA8J4OB8IxcQTCKIwJp4w6SYI2jgNmqt7hpUyoXKZeAt1t
         AwHwArhDirpIVanYExHP3ge+7QMQ9r/l1HzzXR8KljQ8Y6J0r3hMr4AimxFeBsq2bCag
         8xDw==
X-Forwarded-Encrypted: i=1; AL+hErGBE3Mf2pKu4vV6YEIymwfdm/WGg9uR+pjYioNbHCP2aUaibISSQC3YYKrcFYWphGCOtmpTWGI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GnVSBkEAxbh+u6jS3oaLY1Ze+KA4KKcN3Dxo9PmfDkWfgQbfQ
	4kIYzieDFuHKzghn0lYFp2lpSopRYm0uuFifXrKlKbwi/9UIXgwSTMWqoKM2p1sn3yA=
X-Gm-Gg: AZFdTZc6fyaUiSNb5785WyvJy0S25jVG05+/jGzPdrU5F8nTsH4g9UMiRRyA5gc8Lyg
	8Ij7p7P17KOvgQlw8Z6zrYfyQyPEhw7/8YVa2BUgs2mJ4rCtAc0YFFNBLIw6quYKrm9DvpDzhVb
	KJFoZLgTs2YF1TlDqLgheGvlj0OevCCvJYos3FzuPH7eMRACkF5irwEK0E1F9kSqrJy7YafTu+J
	dEh4ArABTfSTe0gKsv1GFbFa4LCjwbqSMav1mFs3NHOSLuLjal8e3vNra78Dwy7vytB/kvxI0/p
	UHA+rgd+SMZe263yKXA1Z+6lhy4MBaQn4N8i3F2A3QpRSxUVnF6lNz+frWAObOMltPCj7q6WwOP
	4ZOIgcElf7ifxvEAz+ZekaynOXXwJhXe7Aef0FBnEJN8IX0cYDQJk0LM8KFrIgmY1PAi0FczXZn
	MzuuixTL9usyqGTHFiTEQnt11iYqrtZ3+sySUhlYLSAZ+PE3xnoOB+BKo+DHWKIP5F015U4AlY1
	57LthTr+UuexQj8Nx04BGeynhhUqqtGqbV9LG88fPLAkYZuwtCCxtcdHh3WJ//G4YncIf5rsQSo
	vC+g7DFv17eW0Vq56L2cN+pxN4o9QqTl1uw5up2iKrarnAIpK9RqvieGUwnesOmIYHPQdSwHuvC
	6DakrP1YZZ9CSXw==
X-Received: by 2002:a05:6a21:ed0d:b0:3de:7add:653f with SMTP id adf61e73a8af0-422f4677ecfmr3299225637.44.1797204266981;
        Sun, 13 Dec 2026 15:24:26 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe37e2sm1620674a12.17.2026.12.13.15.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:24:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:24:23 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Arien Judge <arien.judge@morsemicro.com>, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] wifi: mm81x: init rate control before
 ieee80211_register_hw()
Message-ID: <r4cr54ekpt7pgua57dtiiipk7n2tfhfea2n2c42h3hevchm4fc@wayk75z6caaw>
References: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>

> Cc: stable@vger.kernel.org

This is not critical, please don't Cc stable.

lachlan
