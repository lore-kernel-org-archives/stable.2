Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532669;
	b=wM108s3Dr4L/EHo80du1dd+ZtyR5k4YQeKXCVN6DzIWFERgXQNa90IRoADh7eaqgpSnv
	 goWm64xHCM3tGkjej2t5KVmeEYPddzlBIKj06Sa+KHoYUOnhXQYb7BdTC0qxmmVfPwi/P
	 kLmlgfUlBBgZK9jjXfs7szE/NTWeugHXeDRJP7lhp4I8RyU7vpl88pWXFIHPKWfQ5+hRQ
	 QVx/VHAPWv4Z5u8iGnMJhL31u09WebYpW8SGU3Ju74MV2tdwyTfbODEFQrigOwMy5Pp/E
	 rf4dHg54C2n+Mfl7jDTvVgxPuwmrfgkjOvmbGJJ1szuqUN84e2A4WZf6gRITLJf3/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532669;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=hi6v2jEKzWhdIVeikol00FtGuDQnF7W9UiNN6R7vG2kaftFaItFbVBFH8pmgToAiacUx
	 Ih8N1upHdXr7BlhxlR6p/VHfFAQRbWGyB89B7BhqFbsfwCgT1Ir1jJ6VlOe1htcfVaVFN
	 Cp7MBSsr5ttZDQynE7lWRnTJmfTW4L1MybA+Px8vZDoxQ5lnDl79tGFdbSm0khrEzQZ3A
	 7P4p/gVL0eUJXROJcW722xtM+q+uWnBNv7UfHHlVQlEOWANOeZeKYEihFGy8m7KWRJdYL
	 eoTAMC2rsxDSNWSs/udmnQKN2EFtm0H/HPD7p/yHRPwMm+5NxZjXZeEocHSNhpVPTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hyo3I6cB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDIb+C5I;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BE1606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BE1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hyo3I6cB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDIb+C5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797532668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=Hyo3I6cB/fU4CDieDxuscn3/kMbUCU2rQCbL82NXGdc3JMHVH1n3i3C15IiPWtZ4fmD3/8
	r6b+JXb6zBaLVkKlrNRqHmyht5feJS7S5V7HSYTXRsYULpZ5oEGmXBllHFBd5VZenempoN
	lCKS/PdDtAh28cb35x9GJ4MWy0I7rvk=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-237-Df6WlxneOry4T8VjgqOtCw-1; Thu, 17 Dec 2026 18:37:45 +0000
X-MC-Unique: Df6WlxneOry4T8VjgqOtCw-1
X-Mimecast-MFC-AGG-ID: Df6WlxneOry4T8VjgqOtCw_1797532665
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso9890315e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797532664; x=1798137464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
        b=IDIb+C5IxuPCIWvt4T8COFc8dxNWi1onScy7jGIh4/BIUu0mSE2TUSF8OzQuCf7eaT
         zAiS2MRYwTp3VY140lm3kYKvxf0YhG8WUfTtvFvH9Z/cTmq69kkemmJMbtw6GU97Sjyk
         Jc1A5qwrXY9Ee7JaeCSJ2GVzm7TMQXzUxV/hhxs5AKBldakiZpR0bJ3mqmz0lFCV+W8G
         mDfFKTDS3BqtuXooVYnuZ9EdIvexARj8bCl8yfLpTHh0POMpE7V4l7sDVyoWn4fbltTT
         VUnqTZu8mhm88zV2/FZtGhzIqJbvUigBvueACvMVD+/cG6aohGqvBmioK4dqLOPJWPLv
         /HsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532664; x=1798137464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
        b=uONpxiQfFgf5pELzIsPcuneLB31j0zBpzNTtRK5Cn9FQz9WYaPdcAWq11QqHDf5cUX
         PJpwrht06GPZBfvvJisnLXsdyss0c4wBaPEG/FTwYq8+sazHJyOtVoV8QDqDVpQ1oHMr
         gCaxfNec3qK7ePJunqh7bHAP4I069dQYjiQBMFxpcBt485Np/m5n1ggb9vHxEhv0e0A7
         WjGXNRefiVOcnEtxzUY+FXHDA1XLDXnzsOJKdQ5u4yQ9YkTYcL8ykVueOhITvRwLCoUl
         BAESmhInunTaifjdfP3FLE5d29FBvKH08TBj2SaqAV+ZlIS+7ja2p62jzGTjvB7Glqnk
         fMbg==
X-Forwarded-Encrypted: i=1; AL+hErF4CbDXS3HNFphnbqW7GrN3hDQM1Dw15NIz2SclTeGJBWLogTsl04y3Ovu41GgjCalU3l5hBhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1YYCjQTZOeb951P6htEHaS4bcSWFlYNczgNDWeWHmEkfeUD81
	ioEfI/wclP5bEv9iBWFrQOcvw4Gw5d6D82NiIb3+IR+6G0pjkkP7clwcVF+I2Hv+hlKa6sw6Ofz
	ctYps3dkOVZtKO1Jc+RJcgI4fsFzf3nplyyJevMf9A36SWFuH/GPzSY7vaw==
X-Gm-Gg: AZFdTZd4sDpMgAEAADzSsSqZGzpcNPlrR+wIc3/Wrr7156vg+8L8Wk6/c9fjLPd3KwD
	7hM4INCyAWawiia/LKg/F1QZzCWp4wwIGAQ4RoExXcXUzpzlubLfCX1/9d3MR88HZ22EOgQJHj5
	cqt2Zg7xNWGhcjwvnZ8a85jG8bQl9l0ZmVATU3nb6sQT+nOcDKmbfSE8jnh4CoU0T+xZAMdiwt6
	L94+D/jXhl9XXgr83fv0p1IsV7qLc0BZAlKi+9Tzcrjxgw3VUlQDMO1vK8gyaDK0It5fMYzivtv
	XeA7Jgxc+gV1wZJ1bsrILvF7FSbv60dKJiUwE+J3m5XYQwUODhJqJlkJ9WznJ7Blcjl7nwzQLnG
	uRBM9VmdkQB6g5j8LMa/HjSBF7L/P/7Unis/MOyKmHlfixxxrvdYM5GMk6pvNnjhOvxA209VB0O
	b4FWAsrp6GHy9HAE4TnPh4YFqUmo5SO4GRATtEHMo+71cTQBUQv8eLDQk=
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16298215e9.4.1797532664667;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16297685e9.4.1797532664264;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm253094315e9.1.2026.12.17.10.37.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:37:43 -0800 (PST)
Message-ID: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
Date: Thu, 17 Dec 2026 19:37:42 +0100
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
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luiz,

On 12/16/26 03:31, Zijun Hu wrote:
> Broken HFP over HCI data path is also reported for the Intel btusb
> controller 8087:0a2a
> 
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but this controller rejects 0 with "Invalid HCI Command Parameters".
> 
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> controller.
> 
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Adam Reeve <adreeve@gmail.com>
> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
right now, do you have any objections if we pick the fix directly in the net tree,
with your ack?

Thanks,

Paolo
