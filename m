Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117227;
	b=HQyhTNiZFoqPJcG+yTtq/Jb71pH3+slydfeilJaK5xCvm1m1D+oF0n4kcw6SuXI2gvge
	 +BdxI3BQ27wdDg02lZcWLq5T2vQuuylW/RgYNm4y5iXRMqYJyRHnhR2Mhzyo/a/lBhr32
	 rGCMEGWJi1Gl9cQOBcN2I/UTm2gBboos7fjl+z838vYEnwNeZn7q8rYxHSVHVR4lwW3KS
	 Qzobpf4NsWKgaRqlhUvcnJNdT9cbETvpysJJaycM+Ym49s+m+Gj26VfvgsrSEncDTR13V
	 a8UDwRPoshd77xMnhEegHctm8FvyM+Jo7BSzgJgLlwYun2FHyOlW85YKY2kDfdlsy8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
	b=BBwMuqhfnltxxtKdEuUJALwpWiykEd0A9bCawSZdkGEyKx2VolhuDlnqAAT+rp3wJLUV
	 QnNmvOIFKRaQyy17X8OEYnpcUsBXCg4DVLH4HE8MP/LGl8FYdUXZtcS37G2LDZ8bTllUG
	 j8ETlEICYBRGZ5FiPe+cAjW3OZt8NduwhxCjZa56TnALlXb1xPIzJEHr+qxChXQnc2qzN
	 AwOQAMKx3wxxAmSWVUgsAi+Qvx5mEplCZwxDCU2JCDZCQRD/1fslTR5jGYy8ESzjMjyqf
	 LWxVOv3sk6YRBiCmIYqJ6DvfpEQt0a8ayFXz+wXgRfKKJTrzMUCo9kRMcUiX6XXK88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=i5yC6N1e;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA435606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA435606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=i5yC6N1e
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c599178442fso427791466b.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117225; x=1798722025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
        b=i5yC6N1eXTONhSy1f6e0S0FhbhGZDcRN1ObriCWFXtbFomV/dYgzM91JWn4XoROrIF
         zeOO+68GKUWGuGFXgt0IKJ1dpsbRBujh9TP3z2V9UQOqIXtlZdRtFznLyiVjAUBmLYMl
         sin29iY5o/ak1XEfkTnoFLlhhb9QQozeh6aaqirU+hulW2VEZ/83F9uhUh23eVBMoVT6
         /n9/5n6cUxNAq10WuBudzEiHnZG7nr23Ajuu66lrcZu+HMdACwu//XeG5C7I2P+fIvIz
         nX/ZbTZhBqfd8qE+ZhtOPqQQ1a7BSSUtb4jujnRnVf0IHzWNBVMvsG2uXSCLE3R9PSuC
         EQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117225; x=1798722025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
        b=mdr9osJIneyaLShlBjXQbk/UOvqAdIhA6gv+BcQfrJj/VxIgDpaMPiqJAyxMTskpsW
         OFAC2ZXKWL6QZQWzVlDwC/YIbhQnUTn4DWPmxAMVQLJMUB9Lq8vkBUKPKjiX7BE8ZmLD
         5MOcypzgLx+i6VeTaXZK5TvQvCvC8f5iCN4uqtuWWgkZd1YW413z9QT9mMTSetnTvyT1
         Js92kJ52ttjzWnxI/JDRzz37RSw3CxasqGI+qD8SDLdBCblgtPxAlj6pfZiu/CaeYO3n
         tXuU7p4/HVcwdb/546GdcKXLXHDLIGxlH5VyW3pXrC8Sh0OSnJpIw9JrnvlpSZ4ygTJ4
         4KAg==
X-Gm-Message-State: AB4q+uHNuI/JSn1axaJx68X3dor6MHsv9yXYu1Uq3enE5fgSKlNR07Hh
	kNt4Qr5u+PvwQO0VhO/+Vg/hFqjC/xFJUYMy7d6dNKkToDCJLA9bN9RTaI0oLOpcGzE=
X-Gm-Gg: AZFdTZe/RWwFjC+guW6hm7KnuWb4IulWESMAexjgvD8Npv+TYf1xb8p2uHfy6QA+eMj
	+LY9axc6i91KZqnTmFaXe2NZZVkK4FFj3dXg88z/uuo/i7zrq4hDgG+qXzAw3W7Wr/Zprjk8Ly6
	dBfaU/rkMscd7zauHRrEejjVe9a7mVo53+aZ8BH1Hfzt34vG/vEY6BOWPkZDkJlMywUgMnUwa8R
	VqZibs3/ZnG33ALvn+Mh3ocUgn7xT5X742qKifV3giwr9jgKCbJ8SCyYzsjH5Co8Rah8V28Aes/
	vnO/ePvRXeVphQpHnb6nPlzUScI5LV54ii0Wb6lUa+Adaio8oWRq1zmU/fFHcJjnfdIFJTf8avx
	LcfQ4lwC4PqEpvDYUmqp0xLnB5PDzOX9dje4utAU8ZWJt/SRAP6ThPAZWzicjsbMiG6LmWx8XGG
	emamkyyYV6Wzea34XNEogBsNniblx8dLKiSpWaXrhge04BvcrLbtLwUUbtdPHK18XeZQoabOBX9
	o74Pa/JhoWqitgNxD6dumBFCoRU0Sp/ABYhUCjYHD5x6qhUjHmKfwYS23yDmd95KMR52F7GyKxD
	q5UAEJG84BZeXPtOxHaqBVK6NJjwDRhZQO1QLe3Ahhq47Z6CEPQIsNNIqez197ET0GbRm6bMnvt
	g/oUMPMxHrlAz4jcs0p1Isvp5N0vrO25YrbNiSc8H6rS1u9iCMF/UiOHGa4ry+C76auEB2PW/Gg
	liHCV+/98=
X-Received: by 2002:a17:907:96a7:b0:c52:6163:706f with SMTP id a640c23a62f3a-c59ea94ad94mr559783766b.45.1798117224896;
        Thu, 24 Dec 2026 05:00:24 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm13043746b3a.40.2026.12.24.05.00.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:00:23 -0800 (PST)
Message-ID: <e5cd775c-9bfa-495c-affa-67ef5c9b61d5@clyso.com>
Date: Thu, 24 Dec 2026 14:00:18 +0100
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
Subject: Re: [PATCH 1/3] ceph: move the MDS reply result clamp to a helper
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-2-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-2-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> Since commit ec8d583469ed ("ceph: clamp MDS reply result code to the
> errno range"), ceph_mdsc_wait_request() turns a reply result outside
> the errno range into -EIO.  The async create and unlink callbacks read
> head->result as well and need the same check.  Move it to
> ceph_mdsc_reply_result().
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
