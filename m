Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293331;
	b=mDFV86ugwjCXhH5ho56WG868CPcd6i6A2BEnmJV4yn+NM7XujnjcP47cbqcoU6vVOB/1
	 qp5ELPjUIg2lSk80FPoS7LWOsgcDx2v0ZUEiXUbwlxp9ntiOeeEawb/GaUVDsbnfqVS4T
	 Tions9dqqA5tCGN5bKGi1ZnR3azAWtZLcqQARzrQP0KEPOHGlXKsb9FVsYyJ3O3qAvgJK
	 ls5tlvY9OSWstnIfPHGfav4HXiEbV84DGIgHMtkM6QpnsHsXWoH9//OHdI3Jz3Zqt9ZGt
	 QRB9zrsUpBEZl48RHuY9O8p73rwZ1uLRqQSaHbMNCARjcm8TPa/jbRNpi0XrkxbRnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293331;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
	b=CzuO+gm6Wbe39wPAVWnLuHYNhxutu11N4S6DSmVWm0nxhn0JnLmUBHXh6xUfExksrFAt
	 fUARZT8oXEdX+2dxIopJOyK+Q8BzyszYzkOhqlH7gfJIVTRriNAnx06klAuDGM3bxdS6R
	 Qa5fziet3S1bUo2+8azsMb3odoklR2L+rZgAA4UqEm8E4ltAcRrDS8YNApw8cXkP4vX+Z
	 xrptH2eMY/a340axVYnAXUbi4AGm6+WLjzhKInyuTLzXadVMiKku1gRh1xoc/zkJhYCHT
	 UUIGMGclTSQJv75pjP9RNLiiwx4nZtFeS8KmWR3XkTVH/Fk/1lr3Xi9m8+xGyZpEfCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YpRd5WMQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=efCfIwSR;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05FC606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YpRd5WMQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=efCfIwSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796293329;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
	b=YpRd5WMQHpPwS3dCbqgD+D495xhFEn7C3TxWvRaLa9uRmcyj/FM4GLlDwqKE9ZyBE/kKxd
	XZdidtm0+fvt5j40XyzwIFqTzCsTMmvPG8DkqNH9cnT2kMGuZiA8ib4AkG9zLfoyJ/G/xe
	oVMgJRGGZcjo16aQhGBlgWGmSLvqqXc=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-331-KMYjG0UBMmWa98fI5yER6g-1; Thu, 3 Dec 2026 10:22:08 +0000
X-MC-Unique: KMYjG0UBMmWa98fI5yER6g-1
X-Mimecast-MFC-AGG-ID: KMYjG0UBMmWa98fI5yER6g_1796293327
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so57856435e9.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796293327; x=1796898127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
        b=efCfIwSR9FKb3PLk1sdVsfSOi2fuGJw2uq4jpbdsn8g2MBjFdXyUDmxpQ9FgEOFp3p
         BrAxTFJ7QffDo1TiM6C4edvRCe4HAYTw9jXa6bHxaGym4sFTCxgprxXvNMN3ah6EIAsE
         Oe2pXTOEP9gi21fl+TGvwIpPNPcA50CpW5gOpUO74LdygbEq2n2CfkC3eKIGfMW+zLFS
         SKY5KyQUy5V85Ax5qWsnMI2ln9oPW0mKB1baG7VFv7HUjDb/D2vh8xKuyTR2aVwQaB87
         mI2/1QuAxt2d1jo3fPe8Q6Bu7r0FRgk/dUjkkml5vGGLjmnoy0fHkerhxNHgee136oWx
         0Msg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293327; x=1796898127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
        b=qzgSwymEi5FtHyi69Ao4pkQaU3czw/GO0FEsb2uFZm/FB4S64aQND++Mbmx2j3Y62O
         mQoIFMEDwVSeDedySvlgiyq5KWFOYgpW9yWtuTc0cqAn2/9nlF2ghJrj8YJ1LEO/HzNp
         bFkoDGBVA+ea3pihBIMuNDqUU+l6UvgVBAP354gQs7NEaOdEY6XH8NzS0xDdkeAXzicw
         8tVOev7U0ClUL0VJwI3lvpOiZ8Njwa6nKSWegCr4gvhXw+wtnj0zZYdo/FYJcxFA8e/n
         q0VDXd6R1hI/P9qwhedVyBvvZB4VL0fe9nsnpxVVY+2yBnu67ZBkDMTB2eHKAl3vsHtZ
         3hxA==
X-Forwarded-Encrypted: i=1; AL+hErGLl0XVwX7s/sYndssuu0Vr8HpCHuv0JB6bcVFy+gtoHvZZAn2A4mAaB9P/zoxnMZCzKF0JO/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ygDG22xPb/+WzB3aD/6nnyWEllmGsXeWNy9g9mOY/9oCGiB7D
	EP+UBwKU0+ukK5ArnczlDlLdGLcL/1mqN96ehEFLLcrdDXDCwOOqrjlY29ct5nlPaT6J658YLR2
	VZIksSryxpu7z86xeEBIN8FAcbdudYG4vuaQ+8Ib3VAlN6nL0k0NDAqWFvQ==
X-Gm-Gg: AZFdTZeJKuBQP++iQca0+6gXiiJSbhgoaVHHEkZf1FOkrqpWXklUCBeJclnmFjoyFxT
	cWEVkIWuNDA7xuX/9coGhwKE3SjtUZdxeTpTnBYsXNpK2YKswWJm+YhW4bfjXQeV10fpMAxfgD7
	sTVcal/ggO0hMjqqg5QQ9NyEOonGy68dNB1QlwR+HatdKka5uJpzfulG6GBYIs3RRI12Nm4QxR9
	Deq2NZffB2t3b4ibuOuR/H6x8RrqyZIm7YcIHNA8IyMm82x0fQsSsGBFs3ZAdQZeTe6MV31j33E
	L7/HIoRhkl67EQkeJLuP8VT8Z81SZj5xAr8Oumy/3sQQHdtd6jbzO3pKbiBTEwdlVUuZZ4Y2a8u
	QybkzJBf8MHpCBP55enD9nH46PQx9TmxW9jDJ2dHGff0MsQaHXKyxfaxcVVJYnwp2Grp1Uydw8I
	GnAQZkSMv36L5FqZ1EJTMyIPDornI3O8LO/mnh/DquVbs=
X-Received: by 2002:a05:600c:8b18:b0:4bb:e109:b0ff with SMTP id 5b1f17b1804b1-4bbe109b1eamr36185085e9.15.1796293326785;
        Thu, 03 Dec 2026 02:22:06 -0800 (PST)
X-Received: by 2002:a05:600c:8b18:b0:4bb:e109:b0ff with SMTP id 5b1f17b1804b1-4bbe109b1eamr36183945e9.15.1796293325612;
        Thu, 03 Dec 2026 02:22:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm66302855e9.6.2026.12.03.02.22.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:22:05 -0800 (PST)
Message-ID: <1e1e6dd1-99d7-4d97-8858-977d73adeadd@redhat.com>
Date: Thu, 3 Dec 2026 11:22:04 +0100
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
Subject: Re: [PATCH net v5] mctp i2c: fix double free of midev on netdev
 register failure
To: Kenny Hsieh <kenny_hsieh@jabil.com>, netdev@vger.kernel.org,
 Jeremy Kerr <jk@codeconstruct.com.au>,
 Matt Johnston <matt@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124101237.3884438-1-kenny_hsieh@jabil.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124101237.3884438-1-kenny_hsieh@jabil.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 11:12, Kenny Hsieh wrote:
> mctp_i2c_add_netdev() frees midev if mctp_register_netdev() fails, but
> register_netdevice() may already have freed it through ndo_uninit,
> mctp_i2c_ndo_uninit(). midev is then freed twice: list_del() runs on a
> poisoned entry, and the adapter and client lose a second reference.
> 
> Free midev only where it was set up: in the add_netdev() error path,
> and in mctp_i2c_unregister() before free_netdev().
> 
> ndo_uninit no longer frees midev. It still stops the tx thread, drops
> mcli->sel's reference and purges tx_queue before the core waits for
> the last netdev reference, also when a NETDEV_REGISTER notifier
> fails, and each step is safe to repeat.
> 
> Freeing after unregister exposes two more things the old order hid.
> Flows released while the netdev unregisters queue the unlock marker,
> which is embedded in midev and must not reach kfree_skb() through the
> purge, so the purge takes the marker off and splices the queue out
> under one hold of the queue lock. And the bus lock, an rt_mutex taken
> by the tx thread, was released by whoever called kthread_stop(); the
> tx thread now drops it itself before exiting.
> 
> The double free was pointed out by the Sashiko AI review of a pending
> mctp-i2c change, as a problem that predates it. None of this was hit
> on hardware: it takes a late register_netdevice() failure, or a flow
> key race during unregister.
> 
> Suggested-by: Matt Johnston <matt@codeconstruct.com.au>
> Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
> Closes: https://lore.kernel.org/netdev/179239912623.3135.11352652156626817288@kernel.org/
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
FYI, day-1, sashiko driven issues, at device reg/unreg time are not
net material.

/P
