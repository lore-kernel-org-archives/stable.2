Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117302;
	b=b772eJmPaDt9NPGD35P7CuaLa8ZNbRNJDcB9XdP39p0Brgl/z6kpXGHsXQe0ed+K4Kft
	 CvTofhGBebmmfvnhPP3jwU9Ac7To1sjK6s5jepsBct5iUd/y+ETDqAB/haclzhiG8ztSv
	 XEvBqnqrKosnFSGptf7GZHF7dvhzBfZVC1uyQe2fYyoPiYIwU+tm1dDUfp563tB9RAO0A
	 z6PdSoVRGcfaiXt1JJNadhVj/VZm/YbL5hFddwe9k6qmJJxlgOKv1MmD+sMDXlBG/ICc8
	 YKOKzkewWuKrhS7U2Bth4S8tbhzzW/xOG47Tr/Vcz0veDu7SQ0fsr7G75SR2SFB3PJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
	b=hOkJud5Mk0YI4iUxiqCtiosnd3XexiYIZ5K2MPfgh96lBB3wR2fRh/2saipJHPjGXxeF
	 bAUZlXXZ7xLsItaZoVzhM6xbvewCuBzjUIJYWGaQVTPhRLoIzrugqAdDDU4kd/hNj40jw
	 wEuipBygo9yEu5cYfI6vPda5GMzfTp1dPT8KW9ekTOK/Iz2ScKhg4vVl8hFD2YKLZUEcR
	 X/K/AcZ8AZO6tK2NKI5TKOhz/C8jTse/H7vZtHZWYdbxObiz1UNSpFi53T5tH03pCuXxW
	 7E6QIa2eY6YuzSLj/+azUC39AvNKjyLDt34loL5FEfu5O6s6Ka1D3zvFwNfz/gwLwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Nr7jlE0p;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C3B606A322
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Nr7jlE0p
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso27027545e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117300; x=1798722100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
        b=Nr7jlE0pWWnBUPxDP8MVuBINlkXE2Oi/e2rHtv4Asfhja5uWOBT07WJjJNOkOIYcPZ
         5zJv3wPVkr6G5g90sBK8sarCiqRn9WxWhPvLMUKC10Yt8dzfSInmByob5ejsvz8r8QqW
         8rhdDly13qr6K0ldzv8v6zgj0zv57bATS+lVejTYSzs8dZmg7x5VWIhtd2ZBaawqawUz
         8rEA6pshLCGJNhBCa5R1D9s6+Zcbxvca4rdyVC/tEGFZQEBH8hTynMCUp00P/NGwOP2G
         45KA14Ra+CbTlVpz/cEtH1HO3hWf3W7Dovqz89xhbkXfA23T9JjuOdoWXm1KyUZA0lHB
         JTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117300; x=1798722100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
        b=Crmu/Gj4zQdzq0IZxckoNybB7FaqM6SHr6b32KNCV6diqu46z9bZPz/5HtPVCZogA+
         A7cjUT71n/3HXCSjLSaSDDEVAYnia7L4bZRWsS3ej1yck9BaLeq1VPhMmb3CX5xQJ7MD
         cCyT+mg/DG5A72erL6Q+XbDOGeuVGPU3OZ3qFVDmDS7AiEQ1hG/wHhrapuHlWGNcAVTD
         3DoO4pAB3MuMPLXZIdVGQ/VNbwcLwu7PN61Kbk5V0EOHBxcXyvdLLmshrPf+9drA7pyh
         gXs9G6DQtXRnaDruM/ECJG9fzu88yuwOMhSPzlJDd66xj8iCOHdvzzh4XDX0oQDRM3A7
         rHzw==
X-Gm-Message-State: AB4q+uFvTlgIF6bN+wuDTEW2hi+Hp1Jeowm8+Yy25Oi82YeE8aY1k03n
	WmXaJraB8h4hYjQcua6V4EW38xJY3NXnp9JUMLzRAudJnUOOa4S6NsRtU1pfbB1+1RU=
X-Gm-Gg: AZFdTZcGSPVDsE3HLTLj/HtS5Cyd9W5eDRcj/ZCdR4CFWa2J1h6B4Uqm7BGX73hflg5
	KcUOZqzZu/A3+I4E79kTSgGi26uajU4ywUUG77UwbYNjaanuu9x1NmocvLm/b5kxACPwGs99w0m
	9BXywRm5Cp0LlNvuXt8Vs8hI3CkAxa7E9XSdCHELt6ka++htT/QWMj07D13sGwRMdghOoALvSeU
	47wD9juKUGrhN1h/iElbXh1glWYckog3SoUMkA7njLDRZuqXaVx1AqhaXZX1r7Ts9f5S5IjEXUE
	pSU6dG7nEpghIZWJeDbr2sB5rRkm6phi+NnEpcRA+uM33Eg15wDryfaa5L382YOUncy297sG3O0
	lvGvfQ+Klx6aMhBdpCKvaLE4ty8g8B48dLZpUvYzKFufyarTqo0QkptIuPUKVOLdGaxwngQOMyf
	zEoRByewGZp2g8rshFZyHvc809W+XIAFasZzj0YIfsZOGZ/yy0j1gEc5V75X5Jn+dUxg2+AuvuU
	94sKBYtlboVn/wzD2nhyXGnmD+c09meoZHxnh7Lim6k9vhZrIIaNUA1irotFgIfP1CIFtVsyGNQ
	AnLTnNOiF7MSaAq5NRS8xi3F3f3/85uOiHU3YD6j2DkTWWZjYtI2Q7OSwbp021ZCNJEut5DOzq1
	CoEunXduC6h6Kq+u9usU14HQcFQDTzyO795DS4H6xwkZgZfG3mS0vWQSnrbItsfKcatpIiHhPGU
	HRbazb3I4=
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id 5b1f17b1804b1-4bdcf8f1f22mr152742425e9.34.1798117299854;
        Thu, 24 Dec 2026 05:01:39 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm113116865ad.46.2026.12.24.05.01.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:01:38 -0800 (PST)
Message-ID: <081d0808-9f2f-4495-be77-77b691e75ad7@clyso.com>
Date: Thu, 24 Dec 2026 14:01:31 +0100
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
Subject: Re: [PATCH 3/3] ceph: clamp the MDS result in ceph_async_create_cb()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-4-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-4-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> ceph_async_create_cb() passes the server-controlled head->result to
> mapping_set_error() without a range check; values outside the errno
> range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
> like ceph_mdsc_wait_request() does.
> 
> Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>   fs/ceph/file.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/file.c b/fs/ceph/file.c
> index b3e6da844762..5aa7ea0e693c 100644
> --- a/fs/ceph/file.c
> +++ b/fs/ceph/file.c
> @@ -622,8 +622,7 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
>   	struct dentry *dentry = req->r_dentry;
>   	struct inode *dinode = d_inode(dentry);
>   	struct inode *tinode = req->r_target_inode;
> -	int result = req->r_err ? req->r_err :
> -			le32_to_cpu(req->r_reply_info.head->result);
> +	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
>   
>   	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
>   

Tested the same way with the async create reply: the WARNs are gone and
fdatasync() of the parent returns EIO.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
