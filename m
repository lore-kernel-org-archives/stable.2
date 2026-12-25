Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187263;
	b=SuOCbYI2inkJu3ZuODpAsmcMp805a1ZxQOKJFKw/THVjqI6qbC1xW1eOCltx+OxuxIi1
	 2wUUQ0It9ZS1N5HEeRDee2ubxO+pO16r88P7CnljEr/jzUkRHqz0soo8uxKWCHWrqGeJB
	 2JhRTkyYZ7Da9ACKRVDKRL6pw5yw1W6Ytj7YnRPvI6rCUljX1JKCmueQ5i0qOtg9UWom0
	 ToY6A8WP1NxaPbOrDzc5d9nZjQSMGFq0Pu/JnFG4r4ZwRx2O8WBYWgTi792D6JuIBSMaU
	 /aLFdTcwe3RTM3ZYU+qZKnp366JhnU+RsKy5n0u+n1KHOuwEpFtEYeZi0GZPPuG+LHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
	b=e1lOHf8ptmyoDdgE60jbysQBSuBPBpTa0y80pkiIr2XqO/SvYtka8olHMfMnGEUZXFEa
	 ViVMLcIlcXaPY37CdPZT3i/yjYREVlGPbn2idrq30nsus0ikcnQ12AtkdvHMZGg2ltStJ
	 kRXIhCqO3XiU0a0gLy1nAUiL0/LbaV1PNEJdVg124lr/vMeKgXVVadxsdlv8PPSToREaa
	 WbkN8P0otTOeiVOfsZ+OLP7uixGjDy05ozzETRa0PE5Dx8urz46NZITufSZrQgvErlfDY
	 zeTnH/Rs4Pj0iqoyQ87/Ekw2XJ5dfOdey5O9OkQC+eclYPzJquNShAg5O9ZK6mC48bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ddWWK+S8;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D561606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D561606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ddWWK+S8
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso31262775e9.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798187261; x=1798792061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
        b=ddWWK+S8qMSqmJ/5DbeWqA0grmDyBI46P+VgJSA01yf0/0m85QidTrB8Sy+OeYSGPD
         SllQr60sMIj85BdOJiRKcqo2EXl+4zpjImEbehwSRS3yvAqRD6xRhnTqsXdw+Jtd5NCu
         uWlV6Q/uuKq8JGQ7tiv1Wr1XghcaovMTO2hFRD2tUSSEVvkwOugHOd1gIVO8Tqt9eAeG
         Ba0FhH805YOJUal8XzMvlUHJTxdZm0AJ7szp+Ie5hG8UVM7nivhlmn6HdKL3uk0exvRG
         sxDyr8zJc44JLVi8pnUXCYs1iVWj/ZtR2ISGtU9vgOXUmLRiP2kgEG71fXnjBuV2pH+f
         I4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798187261; x=1798792061;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
        b=BL6jXW09StcNWXXJTr+7NVNablz0NXOllc8r7tT43h4izmPWYF1iUUACmeO9RufNEE
         m7Qe6yAc4WitCjIeW29mwzULiymwDrSFmGA6Nkvuz3u0+ZOhl1GLxyU4Q/2dvZE4B9D8
         T+82+/9L/OfjA/vnY4pp6AUZcFuL+pk5aZMrsQJn0N1QA2oxWMHl9L1axdpbHw8eD50w
         Ao5z0t9B2fNoe/KzU3o575l1ZqqiuCcfVL/gGM3NsvtEVYe8/sMAInGnsQ4Bs6gXRheS
         iajwl8qNH8QE015lNgBoFY61RjI6vLEayN3V2vgy+NG9Mt8qkAzY+85zOXbrLeNtanJI
         XQ4g==
X-Forwarded-Encrypted: i=1; AL+hErFtWMOx6z9FSCjAYihiJdKkU5Gpo9yfwggUWYnmITVtOqFaHlqzDGPkwi4BN/cX2spwZ+gqQ64=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2bpzLOHzL6ncgcMh+bDhrBjwG4zpwISjb7K24P5w/7X0ne9Mp
	FrSMd38WG6y5SmAepsvQlA2aegQQi+egJEAKj/hyjFpmGAEbR0nijFin130gsKZPyeY=
X-Gm-Gg: AZFdTZc89fZB0PNRQJTu7AaicCnMQJO74RZ3m6ODO1aWZ6Q02s0Q3+15u73L3U01/nN
	1Iv9azGFiS5cTHrFpHiw5kYtc9JRTIGscIOXaKpkiu+w9pOSk2GxI+s9mU7dJt+0aVmP8Xp4/tp
	sWHsEV8V8F6a0VbhY7k/PJoe6zWkpjlGk423gIcuxQTV6ncFDh4SX46iIR1EAgMfj7tDzCe5jis
	KMVv5f2d7M1huIddy2Mw85qp1nkc26Vzf5Qzi8zwG1W8GBzxtz7Njve+8XyuucggkZ2QLj3LOHz
	GDFMmQhQjPxve3FcefBV7eic3bhCGzoB6cDiQOjnwGLhNmnwGFiJAB/2xjOdtVOk9WUQn33KksR
	jTT7yYNW0tJPwKv91tSrKLHOZ8Wf/ycy4JbQt4QhG9Pjil0Rb9E30SWcPOhv19e7MB8Frnbm6i/
	YT9PlHeYptqVHzYyKej0TPKwlGusE7jlssH7ek6f7Xxifo25z9EZEutEqgS/flOrCo+evnwdYdt
	FiJ2PkvqkUcFIuuhVQ0kKpC9W6lvfcTFq6YGlL2lAbhMfilqVYJx5r86l/+UQyKU4fQsgJ8nCvK
	gs7kRI2mD8OH5oKVkO6NrXn1++XKuBPnXK+6WYRoPhXWEKDqmybBGDp3wn+BwjFUSFJM0FLnoJW
	qFT7DIYLifvG0G9Kjp+zs7VJ93jXAimQy
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr188913215e9.13.1798187260950;
        Fri, 25 Dec 2026 00:27:40 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm32102112a91.12.2026.12.25.00.27.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 00:27:40 -0800 (PST)
Message-ID: <1fec0627-d227-46cb-b21e-10ad32cd1964@clyso.com>
Date: Fri, 25 Dec 2026 09:27:34 +0100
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
Subject: Re: [PATCH] ceph: fix inverted condition in has_writeback_done()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the patch.

 > -     return ceph_wbc->done && ceph_wbc->index > ceph_wbc->end;
 > +     return ceph_wbc->done || ceph_wbc->index > ceph_wbc->end;

The change is right, but the same one was already posted as patch 1 of my
mmap series, first in v3 on Dec 10 and again in v4 [1]. So please drop this
one, I will carry the fix.

While testing yours I found that this line alone, in my patch as well, is
not enough. After ceph_submit_write(), ceph_writepages_start() goes back to
process_folio_batch while the batch has folios left, and that skips the
check of nr_to_write, so done is rarely set:

                 if (folio_batch_count(&ceph_wbc.fbatch) > 0) {
                         ceph_wbc.nr_folios =
                                 folio_batch_count(&ceph_wbc.fbatch);
                         goto process_folio_batch;
                 }
                 ...
                 if (wbc->nr_to_write <= 0 && wbc->sync_mode == WB_SYNC_NONE)
                         ceph_wbc.done = true;

With 60000 dirty pages, every 2nd page of a file, and 13312 pages asked for
by the flusher, one call still writes all 60000. With the check moved in
front of the goto it writes 13312. I will add that to my patch, and Cc
stable as you did.

[1] 
https://lore.kernel.org/ceph-devel/20261217-ceph-mmap-no-overwrite-v4-1-a672de671598@clyso.com/

Thanks,
Xiubo
