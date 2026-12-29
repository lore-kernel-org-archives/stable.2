Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506115;
	b=NbFKaL3ygXZoDBtcSWXStLY3iXu4aM+uc8KiYigOS7DvC/1XLTJzuV6ypcRH06OKmu0z
	 cGkONrIHRNYw6W7TNt6+fgQ96cnSOfH4VbvRTmdAsZdg5LfKNhyDd1Z3J2yGDKHZXmJ9p
	 s9rrHJKW74c8b/uW47FYJYcY/LFmSrtFSErIebjkoL/L+V45If+LO8gOWg+ryQ8HB1Y8U
	 e9trswdBayKxGNSlUoRt5//Wsaqvg/K2JrEpildsC68gX08Nitbw8QXuiv4HnbzzTD0e5
	 0mNsoytxE0yKCpdesJCGITghBNcM94EEO1K2vAeskyGWYL1+ibStth+cTyN4QqlIWnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
	b=aL93YK78kXp2uYOuyrU/nX191Yq9h59sbaPUW1D4hx7lnmirPPHwh9pm9i15prNVfNgo
	 gcWhvDKKpRy/xCGsdU2jpBmWtCcWbxNBdU5FYr9+3h3u7GteniRC9/vorAobNwr1FenK8
	 9ezxQz8mBlAz8MiyeD98ueknZfZjL43H+kIR5/SsUAftRoDTIP+eDC29qITTjKcQtp0+b
	 jGagmGovUc1D3/wIY62m33yhbOu9CRj4EtuqKaQWXcAQhM0tkjmudTr+4faE8pAMSC9cX
	 OXXRIbkzueyQuj9f5WFrO6iu4rnRvh38A9eRaTPpSAkPoioBoY7MIwxYwMUUQaxo/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JKBv6Gbj;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C2960A380C
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C2960A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JKBv6Gbj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so42084095e9.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798506113; x=1799110913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
        b=JKBv6GbjK6mPlxHzTOEo8xTngOaICCs3zlLcJ5txGpGo+N6ONJUVdQykjPLYMrQ9On
         QRcy5lbLDHCej291UalWWD57ctcjwszAjXW0+uOb3lUdxtcwJ5F4kmcblisHIGbDCXUx
         SmM50tPNdswVtd+AmXgWHQvN6cIXu5wNbU0+IFYqchfsBnioIqfv0ek886P2NvoP823z
         a5YJn8yhleXBUu/AprTUNLHrVJ+emSAfFuTWXuRq7smQCehLVkmbCw9MCZFbgnhB+mAR
         P8f7o9uob1w9Q/zJsVRYqXLiv68oPmBsyJHxJg5mNO/e2buf9A5hn02B/1OqZiQLOnsD
         ZKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506113; x=1799110913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
        b=SzzQsSGN6er77O0I0NHvLlpnahD6pP9K1PQmq1kufrqmleF4xtBywO30gFslkUnqLC
         eLhXKWHXuqflOmpm64cSkKvkwXhNVeaKG0e65WuwNzXhk4O4SpjTKjCqik+ZKOoyUnW8
         GG2bEgcxM0RnNcdOQcrz0FVO0XOedU5NnMPk/N8ko+1V5twWHSAp3x706cikB53ymcWz
         kQ/X78nJ2sQQUjUdQweLe3fP2bX4BmcLfsjGDqjd7dnuczSW4b3pUUTprEjX2DBZfOYc
         3sBuIadVlouakfS/TUiYNHmN4IAHHTpCDghy3eT4J/S7B7hPlNJQEJhg3LiFgRjtZCr9
         1yzA==
X-Forwarded-Encrypted: i=1; AL+hErEukflQNNdgK/Zh3T8KfNyK29liuiHddKqKeP/26EnjX39fLGMuufBd0EgMyTBiakjL6hY06+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdMmb89RylqfniIa5Sc+iKfdJn9OCfu/a9i0ar/1OHsym0WKxf
	rs1Enmu1LDxKenPKvKkmjiXiGJWZVI6KeYV6LmwV7PdjkwRQ3qEWtiJ247PVtrUPktk=
X-Gm-Gg: AZFdTZetSLSP/nCF+KY5jDl+EvhItaY9z2ob/rySrVTBX0+buOTdAurSTmC1WXsPXFc
	gWgZn+wmsbsE9f43GkbkbLzvx+zYWIBD4gET5ds66MqBNl++2ng7P/KJjYn1fw007EQTRair6qE
	52Pgs5mjlv5X0naGY3OxEUggoCmgZCc0vB6sHHGhv+NRIH92Ly2nqOET0xWYZgmE0088rIaep88
	wneS2AYGFneYcXbLQuV9y6wm+C9NqkTBYWNTQ1eA+Cmc/qqu3x65SKJTo0L7YDg/mh4s0AIndKO
	sk3p40pdXUZMS33DUE9G1m8NBQHEMNho9HR4N9ilnIBytZ3MrPAHRfn1SkHnfTnp1feq82roAwk
	a0N3UkWPw3LxRuIlGcyDmfYkplqTwALCUDzbOwHWMZmcMbU2qJDgfEQn7nNv3gR+UNOMwcopvwa
	IgBg52xq8hth9/eyTDB8kOp338MUx9gBLVMpdx7L4K+VcdpCi27VKVIT0CO/BxxEXLrDSqkrqVz
	YTIVwy2fVBGJeLToyLZXC9Fab5LHyl4KXLo7/jb/wOtH5rIYZjbiIRspeabdjCqmL7A23CBhKOq
	xY7HwLSCs5O71RuBrtG+8X7F5+7RVcgTTq/ljy7a3izsPmyxlZawap55oO5c3GOwge1tvBQ9wh5
	rMXz4H2bWzqToxoCe1CA3bhAv7CVJ+ro5F+G2hG4Mi1ay1pY640WNQPIRX7HusgU7zDBqko2k6i
	95jsxn
X-Received: by 2002:a05:600d:4:b0:4bd:df9d:577c with SMTP id 5b1f17b1804b1-4bddf9d58e4mr215176785e9.35.1798506112903;
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm193067945ad.60.2026.12.28.17.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
Message-ID: <a9524170-ab75-48f8-9c9a-a39531483ebf@clyso.com>
Date: Tue, 29 Dec 2026 02:01:48 +0100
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
Subject: Re: [PATCH v2 1/2] ceph: do not clobber writeback error in
 ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
 <1798169438.6B2DE35B.001.4jwWTR4s7Lzbr9@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798169438.6B2DE35B.001.4jwWTR4s7Lzbr9@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

On Fri, 25 Dec 2026 11:30:33 +0800, Daolong Zhang wrote:
 > -	ret = ceph_wait_on_async_create(inode);
 > -	if (ret)
 > +	err = ceph_wait_on_async_create(inode);
 > +	if (err) {
 > +		if (!ret)
 > +			ret = err;
 >  		goto out;
 > +	}

This one no longer applies: the testing branch already has the same fix
from Andrew Morton, 0d669be7d23a ("ceph: preserve data writeback errors
in fsync()").

The only difference left is the "if (!ret)", and userspace can't see it:
ceph_wait_on_async_create() is only interrupted by a fatal signal, so the
task is killed before fsync() returns.  I checked that with a simulated
pending create, and the result is the same with and without it.

So I dropped this one.  2/2 is still needed, see my reply there.

Thanks,
Xiubo
