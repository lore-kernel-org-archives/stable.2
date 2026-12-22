Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942915;
	b=BRLuy/8kHpHCUGW4YWIY8jzRYxjVRnYIvpXo/iCUvV1Bu9Hq5z+0HxVLx5M71SFFFFZu
	 qel72ckRC7CxnzK+ip5Ru8J9Hy3/76zxoOiaJ6UJ6Wd3Gp4Z3YMNwwtWtLTM5z5gkZeIu
	 QPE62u+/e4hOTFr9bNNTAH6ReObKc81Qn7hH/x1Gju3pm2xoPzCMbuTk2iMmoTVPCWna1
	 brAEDQudyVnkoSGeJoDauiOf9KWcr0Rca+TdEg/LP+hYFszZ3YU4OAmlkRN6dq1K4NqG2
	 FSSsjC7qzVM96IDD5VQlLq+2BRBebRIOhbKP6uR2FwV1nkzyRNEPrjos3EdkjFvy/ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942915;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
	b=J4OXdD1aJwkAiEgQzu2tXCMV2vVC1TmLRGE2cBEtKT5LEGPLnJ5Xw6lhuUhbXnOuXiDa
	 OfYUyV69Yxev5af22CQNyjRjWt6xXN+9P8/qdqJ+Dar659k86zBrR3z1l/Kawx4rmaIQ4
	 Fb1mOD3vZRefA10TE/rlnCbY8IlftH24hKMOW7MzyXjrroyYSAYTY038t5dry86ynoTPR
	 8i+oCLPRysGt3yQLa+Qev+k3Dj9pe0/Goe87YWGFeG162hN2fhdLs3AvCvGJU8m+6B8p2
	 H7sU8HKlT+bx3xv2npq+lZhk6m2Nrir3rnY5uDJTEdd98n5CV+hqv/9gLVyIxd4OLqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3G+IUE+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X04zVBZq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2B9606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2B9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3G+IUE+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X04zVBZq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797942914;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
	b=e3G+IUE+yXsrDfhv5osUncqmDOuKHqV9X6/92NJ5kslscxrqwTKzHfKuwcPCOw3PyiF5eQ
	NY5xQrfenWgCdILytDM64c0LraWyt8h1rpr4Ll6Y2ysMUh83KlVgHslxTFQfFsPJ/S0B1a
	oOXJPfRa0Pd7EQ+2LktH7pPInpJMGQA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-34-SLOfvm4WPjWXdKDwCF4gKA-1; Tue, 22 Dec 2026 12:35:12 +0000
X-MC-Unique: SLOfvm4WPjWXdKDwCF4gKA-1
X-Mimecast-MFC-AGG-ID: SLOfvm4WPjWXdKDwCF4gKA_1797942911
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso5153265e9.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797942911; x=1798547711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
        b=X04zVBZqpLJcW3woMYE7QW5PBRiSCLvPi2h7JqtKOTxYQmr7K8OquPJeCxeTPvjkEi
         S6wwOLu5lpWDWYiDAeeS0cQ8Okl+ghddcx6GWiYSHCnDUvB7gN7TtqqI9Fjw0ew1G4OW
         D+c/CY4YtKC4rTGlO65zL7fqK2gelcbWWjTQw9rFFUShxn9amNLhz1/28ZSOPlUWLLrv
         igDZHrNE4KxSOf/GG1a/dkRHFNteZJkP1thEitC/nQ5HL38xvlVHvBwa+sTM2hea+QQ7
         DQ0aoSnB6NYgIwlGAEV1R2DQdAtUOA+25yf4LfmUe1uA+M6xoYLUk3+JARQPfmxPOpJ6
         3a/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942911; x=1798547711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
        b=blOg3bTBnPYcvc4R0aCvOti8OpL8869Tj8GVE9eTLN52ZSAKt5AQOWVJ9N6pA2ei0w
         Uw1BBr+HIAgJC7c1yXHu9qKSMXN06wCzeijYGnJoheqAy+VhfhagBkS4pEu5BSTbT5cd
         f+bB3edhHkKXPjI7/lJ2PKwp99UNaqaole+5VoH5RcUX2uFUuJpS9Mjtwk0L3fvBAXtm
         ZciHyiLyqar+qYQTmLFwGeCAfS13eMEqk2OkBw2goAyhylcd8I+MvbWPoRwgjdxM7A2z
         /rrqhrg4Biqwh9QXmxwU+mXsKycJO9L9fPYGOTFqqa39Wj24GTppppEGJxAq5bY/LSw3
         UPQA==
X-Forwarded-Encrypted: i=1; AL+hErGl1rhj4OWrUcccUEmwSO/HvZjZf/tl54wUc9ZQieFXnOd68NbkLSg8Ax+66l+WS39aeQNHD1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmqQgYDrnfNoa718A/yGCZ/wlvtbKxVHsqb+WY3ALzvuyWk6Zi
	QRNhs5fP0+CPKfFkOBuu8UVS4RUqDTbAmBEtQXpDHRq2Aemgn9Dt+TbUvuawwKM0EVj6NKNjkk+
	jYj2UQAQpW9Jzvl5kNCezPfu+uw6EoBQ1HD+/Zy6I/w4LEoStsy9jhvCYzw==
X-Gm-Gg: AZFdTZeFecct+XzcXqUV7BURvQITg1ZzhfnzeO+pGruaG7HdnTakUCNMcfAJ2aRt8bT
	YTNngxCbtSCxUSUKWaa2fIU4Suo+JmA9pfPmttwMWtTQ4dFhzRvA504DEEquG18gWrqLCknLvht
	CiU6awJ6i0m9qvZ3N6ah0RDmpgkXLXkhryuV44GN7D42WSJTOWYkcOUMXZ3D6b7j/fxcDaA/jBh
	Ym+HTUqj8PQUFNvH6sV8+jylINeX60Mz6yoIjNmZapOcApEjgBUrvux1EmGCbFof0KJUAiP/Nit
	KCPHUuf9MF4e7ZYcLZO0/Na+4qW+7C7rLxu3+P94CNjwhzqwjljPN5hwxuwuct8g/BmeN8SNyGT
	58T9wTFnr8XeqrPg3L8zG160ILlTerxWWBCvqupoJJg27ll99H+AsM6vOJ9PR3X61MowWcxxUZF
	Tr6kpncTOhOLBvwfwauylY65zQ31SkWKeWhhjDEW5EQHDTLPe7Dvxkar0=
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr37101245e9.31.1797942911106;
        Tue, 22 Dec 2026 04:35:11 -0800 (PST)
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr37100645e9.31.1797942910637;
        Tue, 22 Dec 2026 04:35:10 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm70295685e9.0.2026.12.22.04.35.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:35:10 -0800 (PST)
Message-ID: <a9f7864f-e035-4997-a404-e82f258f5c6a@redhat.com>
Date: Tue, 22 Dec 2026 13:35:08 +0100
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
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
To: Biju Das <biju.das.jz@bp.renesas.com>, Andrew Lunn <andrew@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>,
 "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
 "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
 "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
 "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>,
 "shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
 "f.fainelli@gmail.com" <f.fainelli@gmail.com>,
 "kmehltretter@gmail.com" <kmehltretter@gmail.com>,
 "xiaoning.wang@nxp.com" <xiaoning.wang@nxp.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>, Igor Velkov <iav@iav.lv>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
 <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
 <20261221-194200-re-andrew-rtl8211f@iav.lv>
 <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 18:47, Biju Das wrote:
> Hi Andrew,
> 
>> -----Original Message-----
>> From: Igor Velkov <iav@iav.lv>
>> Sent: 21 December 2026 17:43
>> To: Andrew Lunn <andrew@lunn.ch>
>> Cc: Biju Das <biju.das.jz@bp.renesas.com>; Willem de Bruijn <willemb@google.com>; netdev-
>> bot+sashiko@kernel.org; hkallweit1@gmail.com; linux@armlinux.org.uk; davem@davemloft.net;
>> edumazet@kernel.org; kuba@kernel.org; pabeni@redhat.com; shenwei.wang@nxp.com;
>> f.fainelli@gmail.com; kmehltretter@gmail.com; xiaoning.wang@nxp.com; netdev@vger.kernel.org;
>> stable@vger.kernel.org
>> Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
>>
>> On Mon, Dec 21, 2026 at 11:02 +0100, Andrew Lunn wrote:
>>> Please remind us about the whole issue and specifically about mv643xx.
>>
>> It was Biju who asked Marvell, added to Cc. Biju, could you send the reminder?
> 
> As per the analysis,
> 
> " mv643xx does a phy_init_hw(), resetting the PHY, it applies some ethtool settings and then it calls
> phy_start(). Since we are calling phy_init_hw() again during phy_start(),we might be undoing the
> ethtool settings"
FWIW, I would be quite surprised to see any reply from marvel at all.

The per device fix sounds reasonable to me. @Andrew: WDYT?

/P
