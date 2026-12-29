Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506170;
	b=YvbDT9YIdKxQPc3bNdOaGqJ7nHrtA27cpdix7eypUQvo7JvO+q/cIIw6d+Khq08yFX6f
	 79yu3PZTl3cktnh/zH9u8ybEQfFCsVhdHph5wi24QoOFMDxlFKpqLH7yB9qR9c3oVE2De
	 XHjnrUVuqN9isdchsKN4MEOLWVzsYbRWXKTa4i0Cl7v+6yIznHLuGb4U7r10bRHH6w/qn
	 s8vWf3MvefxPMlu2UBRuGBs1QfKTw7DzaZXKvuXnqWfPc6memovxfm3+goDFAHuPeXqIR
	 8tHypQpTzvUy0tvLhyevn4lzlL+SQ20a1vK0LFkQpTNnGcZvzobH3QCN+vOgwn+t9rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
	b=08hpHnu9L/RgAfBa2iSfzrGBY39+UfqJs4jo0KQs2b8A5+TTaBV1ceG245NCBkDCnm8t
	 BoLDPt77HW6rL6EvuJJm+1+uQ90Tdp/IiWvCif/HbR3Z0D8N4wa0pzlbkXzPOrGY/PEzz
	 b/uNvj28I02JxZ8HKdGtUEedWGZMKqqBA2f6lf4KeNj1NcuurhzKXw67u7EdYeeNpP99A
	 dhz3HuVBsUxCpQokBD3XhlYuQH2N1ozSzyMfS2KNIT8nm8MIki5f5pt/zaAoKiUlbd2Zn
	 xCA1R+RqE2TzoeJ6jRl3pQZFciTWW3gwpma5CiSn7g4ZEmd3pL/RsbVGxEd3fqCJGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DssjEnv8;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D0B606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DssjEnv8
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c521de65d01so782698266b.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798506169; x=1799110969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
        b=DssjEnv8RSzZZPATOVOgiaHNV1kx9w5FsP9O8ODkPsFvzlyDW1UknszTvqi94XT+K9
         nrG599veBWNvNcpBCIAXGRdAyOtMkidZZ4xnqNz4PPxPTsxq5gzV83zEBjE1fLb72wZ0
         nCxYwjf14GiGFWgawC6E5US/4y/LejEQuJrPHf6m/u0iyU8CPrO++hc7e8aqyZYQIhnt
         K/EMIFEIlVgGW6TojNXMTi4RPDk3bHnJwcVGNQlxp3aodTqIjx361Q9wyr+KWhQ+xclq
         WUr6on4zdJ2k3qHka6IMREoGa+sBsfwaZHUp73VAzMRfSpIJjoncgKgetjYspKqmS+nA
         NWiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506169; x=1799110969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
        b=WTUK7fCZig6+pY+DG/F7NrpF1MparWT8MvrL5kl3nVjhSrgMpHwYCX7/tfqxVSQ4Cn
         xwd5gxN70oeYalUkixM/E0eoqeWhuxQbPDJYSkUyl1acWnGkVMmxsJiuH3Pewv1tRr4e
         e9ppLCFmtj7EIEyMZ5fTfgysfse+InjQlE3QgB9VjCx14t52LhI8NSza83i7FxGu3SSZ
         kJWai5IG4Sqh6K8lAKXl5M0LNKHpMZlhLu/YHpUl7ImsU1ivVcV4GQTqcXO6MQEyxuCR
         lHVefLXslattpyVk9SG7XpHYBibRTWhP5h877F62t5nBHXo8Ty3ApLc6e02vzgr4v/XI
         Pmcg==
X-Forwarded-Encrypted: i=1; AL+hErFUPgYqQpLi2mw9B3SULJmSW84tIhgmW/+LE8sXbexXBkaz+DVNRR4PBanuA/cUEooaomN1TSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTZ1TL0d0GQWscU8gUskOOx7l4nMgNMf8Le9Ch2aO0ja2dweqY
	kVZO73FjrMWMXS8c8bnHqyJbUZJhcv8m0VvjCU1MEhWpWZBEL9YhW1lGH/CxXxbEKNs=
X-Gm-Gg: AZFdTZcPea2FMFcfO2MgXKHVK2A9u8hSDXc+i1qQHFrc1dMv2ED9X8vm0mdC53UXHsA
	XPG+v5H9Yprn8xmh0Bc6KLKB2Vhua1WB/sgDOE3VxvmWhf0u/iz0a1PWTpG4yuIwCLLHPoFLd63
	mwaKbjNI6SrqdGJbqloMNDX9BbjMlfyxtwLV9bEhLoko8c9zaIXdkn53sJhebdFSdEpzlUmtoXh
	Q93YTox9ULJs6snusqlkKghmmc2ytfyPgVu8xX1UKCns1BqFc2xVu2f53iJVnXpbhtdqNghJrip
	tcM25P+FBIrEcLdUTeOGDNm1IdIHY2HOPqAV7zEw1m1+1SFqEM8VX2CBAuWXlYpxz4No2ut6V6z
	ELxAoW3RxOorhwVjQgp3Egwl+hvlgr9dxr5sxv5foYc9NWBFhM5GJxsvcJ3kw5WnxniCrlURLsr
	bglJLO3wfICLA7xG9KdPLuBjUDRRZAAA7FZ5K2mhhvOgeIYPr1VqIy/qAAEdJ1jJ0RNXMZ4Cy6Q
	ILrafw+KkmvVUP4z6/JxQoeFQmv56u2L6xr6WG8/A5FYEzm37etnlU3rBRgl5wCxOXvK83rOk6/
	7zaxh0mp+hIf+3uaAR0xvYnS7OOKFYk8fU1svdwwMZhEUTgtCNT1hsHi5v/2NVrZmJUlqcerIkC
	k1zKVtsI3iRHF8fU9+pfD+eGXyF188cmaYOOgChZ8JSC8j80+nwZ5lkChXKlje2rrpJZ8c9CGYo
	LwkIgm
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1225905166b.33.1798506168957;
        Mon, 28 Dec 2026 17:02:48 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm20940211b3a.19.2026.12.28.17.02.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:02:48 -0800 (PST)
Message-ID: <dfcc3718-8fa0-4c48-9817-6776417f3618@clyso.com>
Date: Tue, 29 Dec 2026 02:02:44 +0100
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
Subject: Re: [PATCH v2 2/2] ceph: preserve writeback error on cap flush error
 in ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
 <1798169440.6B2DE35B.001.4jwWTW02n9z22Vg@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798169440.6B2DE35B.001.4jwWTW02n9z22Vg@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for your patch.

On Fri, 25 Dec 2026 11:30:34 +0800, Daolong Zhang wrote:
 > -	if (err < 0)
 > +	if (err < 0 && !ret)
 >  		ret = err;

This is still needed on top of Andrew Morton's 0d669be7d23a ("ceph:
preserve data writeback errors in fsync()").  With the data pool over
its quota and a signal interrupting the wait for the cap flush, fsync()
returns:

                     without this patch             with this patch
   SA_RESTART        0                              -ENOSPC
   no SA_RESTART     -EINTR, then 0 when retried    -ENOSPC

Without a writeback error the results are the same as before.

Applied to the testing branch as is, no need to resend.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
