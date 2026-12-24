Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117258;
	b=z3CmqKmDzkxF4/8nLh5rtTDD2+lGWMoTc/Yr4w+gyQLNxkQhzpIQ8gNlWPjn28oOU3xE
	 vf8fV+tLLW1ODP1VV5tHz02LcLGNPUA42IKyli2r7q9m6kYhH21QX+lJx0nvU8LvipXZ0
	 otOeRs3gBx7nlJf+vIVL33IQwAoaQb0n3B4gba9fMTv6DCG8qy4/M6KnyIZhhXXmYv8MH
	 qfSBfjxdwGf9jPICt617RB9ZuqrCxsoEeHFHEttDjUM5UgaXT5Ghpec8wIMt/Bwlq2xXy
	 JeEbHyt8Qk2jYY8EsJfvamqh5SQL7Q6ia8tJ037RZF8eM7GxrjjwI2awP0WyILBkyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
	b=5OYdbjcjanha8fLypx8pc6pXutyA/YcuDJy9AkBktAD0dXfKtNsULjP2dR+pWdrCoch5
	 Tf5E+FpDEIrrFNZPP1+MQZP5a6L8ireLWH05TZw6hFzEBrwSt2JFVIL/cwYyUo33wdpMt
	 tLAlppGhaTWXs+eDHSsO9NNrOa2ilGaEjdS48gRzgpSd0AuCdNp/aIEcIqNL8jxHq9QSs
	 g5cfDEjfdG/BmSB75rE8J09RJzjwxtXqFGvU73WaTZLN2D7AuBJZoCcchT6amLm9YlK1l
	 PFAnuuUA1efhIBlNmig0/tzOd76h+cCInZzukldleo5WqFxQx8+EX02HS77VM9bC0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XwfJGArv;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A81606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A81606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XwfJGArv
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so23132625e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117256; x=1798722056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
        b=XwfJGArvgU/qFs0u2/QLjEwxgdeHYCpD6R9XSfAvoS9DtCNb/33Z6VUngdWvXwtAwH
         sEWkvIAiiVo2NUXSMve/+impbNYJk3z8VFaBTScEvtBwbe5mp4RPO+AmxtN6rF2dlZiy
         M7HZd1U+RpiauYCle2kWh3S6w+/IExTqkixuOFuWU7tlPKRnVr/Si+LeE5Mj7dkR3hkK
         xO9LewmagvMjLokehc7UfCZN9NOgVdRii5rrPaAWjMirS+k/6FwpRGNreBW5fKjvwjSq
         EtqZtn3EEqZ/RLFmDRgWhcMOOJvc9bLz/NHZqB8V8JxhXXxgFk5QE8T+jLDLqjAR+4oW
         QS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117256; x=1798722056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
        b=UBzrFQEVctOj8YpkzxUPY1i5bcnZtoMIAVo+MWK5FSiYSssYoMbKPvbOZ58YEUJ5zE
         2GYLzWV838Gxk7TzXbwj/nQtcQ9zzsuwljHy70DboKmeSF8+rXu99xkutU9PWrd13t6P
         RwFx5nyuuyU46E4dtCJ4nrzcERuM4RbDPUke4tJbAldCjFgfhCHj97l6n+0zs6XTpWOG
         lvhOPC00jsID76ZxLqLBM2jwnXJVCgmiPX4EjKQxTCXRTiCnHqOcovxf8n/wL6CTafgX
         f/KNBb4HFQkvzQBtSKdIB0QrJcTdEEaGD7f3ThB2CeGKRz15oymwcWWYimPAxgs3lBC0
         qOCg==
X-Gm-Message-State: AB4q+uGrsLLy8oWcqowN3owAuZO16H8l7tNPPTZHkJTRULmf+pImNh6a
	S3vu1abV5Br2Dj+WkoMYOh7leXKxUUp/dYoyrjiBqCxliTMFebpPb3vY9hk94lMLc8w=
X-Gm-Gg: AZFdTZdIqP49HJgLGQNsCHVqPC+aGbyd3/F2DM9O3gW0HC+a2eUvuEYeSWghSWhUuXf
	9FENVijpxNu3raUJALLzrUtOC0rxjYtWsT99eXOyrM4ir3PybqX3ZohprOGuTB4uoMRQz7Ug+4b
	uetY68kj8NAzOhEM69ZxF1m+FstKvHJTUrc7+YvHVAMahy1HB24Ks0vw56LVBTjD307W3VvmTCj
	O0BsOp03gIdYKwMkFQ7moNsNt7uHn841yENCdry9aAk4nE26XL7NChANHlDSldAyeTLMDwFuNwS
	8ExwYjwe06sK0y0t9rB+nEbd9+2WmtqEUPg1vxzsxeq6mlphjFZPMP+2/5wxIt0GLPALIOBDka6
	/K8U2cfiu23IyAz+yQdizIlJXLb86ijWhMbPi3x4ellIDthAF5MOchJ3PeR4PiF6eVddBFsYLye
	OKTCWiyl6Tix+ZR5n+pWeZLMDpiOt0ES+ZPhPjVbz3B8Zm0sn4d0SubVpKla7IyNnOEAaAil75T
	8sQJVdBgMTJNGhjpTEkPTrgl8w36cYZprQc4Zi8Btiy8/h0ZBnEuVs++MEB/PdPkbNEuiXD+YW/
	X5qa00gUYOWxhKhJpU6R3n7bXyGcD+e3a/v2XnCxzRmwiqGnFPc0HgLXvteoBZ78CIviTh+tlwI
	FQK/Xp/5rMYGYYiAXveZz73v+oGEWbRLvaGSi2SHISMmRtGSeClvBqQ1V3PSFloZUCSfbYb5OAC
	m1tuqTPqY=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id 5b1f17b1804b1-4bdcf8c7015mr166305665e9.34.1798117255721;
        Thu, 24 Dec 2026 05:00:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4107747a91.9.2026.12.24.05.00.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:00:54 -0800 (PST)
Message-ID: <ff6612ce-15ff-4d3a-bd1b-4a9a59d0a8fb@clyso.com>
Date: Thu, 24 Dec 2026 14:00:51 +0100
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
Subject: Re: [PATCH 2/3] ceph: clamp the MDS result in ceph_async_unlink_cb()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-3-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-3-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> ceph_async_unlink_cb() passes the server-controlled head->result to
> mapping_set_error() without a range check; values outside the errno
> range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
> like ceph_mdsc_wait_request() does.
> 
> Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>   fs/ceph/dir.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
> index 232e9089543a..860c98e46bc7 100644
> --- a/fs/ceph/dir.c
> +++ b/fs/ceph/dir.c
> @@ -1268,8 +1268,7 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
>   	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(dentry->d_sb);
>   	struct ceph_client *cl = fsc->client;
>   	struct ceph_dentry_info *di = ceph_dentry(dentry);
> -	int result = req->r_err ? req->r_err :
> -			le32_to_cpu(req->r_reply_info.head->result);
> +	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
>   
>   	if (!test_bit(CEPH_DENTRY_ASYNC_UNLINK_BIT, &di->flags))
>   		pr_warn_client(cl,


Tested with a forged async unlink reply result (5307392, -1000000):
without the series errseq_set() WARNs and fdatasync() of the parent
returns 0; with it there is no WARN and fdatasync() returns EIO.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
