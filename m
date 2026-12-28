Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454478;
	b=MWdFNu6xjIVaF61gtqBLTkERB7qAfglmbr2ERvYAaBFk+tvUXMXdRIUli/uJdc765WuP
	 5TIJ/vg6MlTGKAqm4zc6HG2C/t8opjH01mt9/mvPIEuj0vRakXx+vV/q1xEIq9nkNQ7X9
	 BtWAT0KxK0xrMnQVUYBO+b3LALm/aQRrfaJVWuzwErqxF6tHPfM57Q2EKTGDT9twPGE6Y
	 JYBCSODi7x+hhgXN1t7C2w81KBJmCW5/wHdWSoH3x0IMJiUPskxpuH0Fey6gT90hYBwge
	 PpR7FECBt75Yvj/frdxHuVIbm4pqK8Vvo3AvhwraCAOpI9KPb6578L3vQXYk+V2R0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
	b=3La/O2+jhP9uw4Q5IAhn5G6HrkAGSjyyrFIpSfXTEiLscjlaaykaLW+xl7xiXzzXVvh/
	 BwwX+9KENTDUQtah/yC8m3cVvwSnaJLPUAU0wGPtLWciIlHFRSbm65mObsa37ZhJzykqi
	 tbA6OlNzXhJvriTfCxFvSuMprgKOGlXsrWNFjAclSAtD2/PJwGmgD/8DZaXRQHYwH4RS9
	 7WRTPLt58YE7x92VT0ifi6unpksHRp/5GM0zQ77sjIOXUzkquI08EMxP40JwAcfGNoikC
	 YrbRPaQdmosbmYcRHPvwFR4n5XXwj1mBXtGmBjrTGUifcJbQdCwnHDgb+VDBkyxb0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unHwvqF+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60DB606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B60DB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unHwvqF+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso3349585e9.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454476; x=1799059276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
        b=unHwvqF+f532bz1QB7L4xoHJE9UHyoTGyMYgeOEtE4D2PAjw0WyhwC1/0qTsiGIhpy
         612Snu3cq564/h3pFnOTh7IY5LMi2SQzAqafQS6QGK6xE3eSXxY4mVij2CRqzbhgkI/X
         keoewsA0YRf7sIdNlSuvNn7xBfQ53z+9GrXADCeoUmW1USd71l7AEH75FQcoD6A5T6z/
         e+fl/KzEuzwez0yXllU7vA8RytIuIKfhaICWtwu46a14OdgKVjmpiBOrrgHu8OE5As3v
         B/iKBsydT4L4/5eNPNgyVC5cz2jf6uqxuf5/RwhlxR5CtEYLc/YAJuYqR0EUdwZ4jVCi
         Nc6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454476; x=1799059276;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
        b=KbyJIDiQgxmK53exzMKAA/5V3AUrdU60AyBiDGpAGtmpcw64OeAqbWQTDaJxgXXmVr
         KtoGlkeIWkbcmeuzTRG5A3Q85bOunt8h02biPWx+IwayC54cvMB/eJRBiIibClIk1Z5O
         uEQ9UkOsuf182vdrOvg2rOqg3GueWtURPREyig5qMi8hVqjFLXQEfB/rqva96YqtvsHx
         MdbkGJpOjvQddmM8FL1bbYzzsJ/+ij/9w/BvCkhhYfWbX8xyvn81do0bUTsFVTHLm0l/
         FDwCHRoIDybcZj5nYhPQ0wDqwMzG9quzIWkOQsiVds4rXvx5jFcRoUnzHhRdGufReI0o
         XiiQ==
X-Forwarded-Encrypted: i=1; AL+hErGFTC9lQJAbi7x6FB3c48QeR66lTCoz3cPac9nzsFjc5Mo++mG3+9ZKpCzOVl14K42xoxLajRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO7RaCy+UVRRh7mIx6NePzpmKTKraMjd9QbH0Ig6L0fj93AjJI
	3PlwydbD75wlzbezNBXOhU/0iFwTPRY/1nVrGuxaQiweCHyX1QGSa+uS
X-Gm-Gg: AZFdTZc8Y1Zx4eN5wNWXp/NrTNew3zX/s+RSyYw4Lh0Da6nxZbhI/S69PeNhiLaD5L9
	aCy9ejFj6iOZGdfN4jJl7yI5uSLAWM/0snptidVnAiDZGJsg/q96kVpBDrEGtuv789qBtjRHldr
	P1950klPZLwOPNgP2TSpoVZVKCeIcebYSnGrlkTnBLVqHkTEicR91ovcZHiXu65vov5mZN9vGix
	eM9oCiVkozdJIjeuGxAfU86GTnz70XqCaL1Hy6EFJTKKNBkmpycUX+ir9MRxAadME/yxvbkTEyq
	xInQblwZPqtt3PDrwm7GUKngs0/EdGelYwsNb19adNlBfrCcZTvrHjRFuni+Zv8vCd6rcy0HxqY
	ax7LI3HVSrwEnK5/TKxiUUgWCUv+HnJ64DgDd+OCJbLEnfk9pgtU19szNmPkWn5biFT4q+RfsyH
	tz8PE24+M4enavPMHBJI6i/Vpkl9LwvlqL86WB2oXhLMpsG1YENrvzNmfT4e6YDC6LCpitJM75E
	ZQrbwOhz4U55drlkldfLy+TtPbe33udvKFh7NJD55/zQ2g+graavqJwMr1+2N/0BWmL8kUU+N4N
	n4B1rCHIziRoKpSO2XwcOJoUiJCXA3Ynj/YoCZDlI8hKpfgQXyc2A/LthmP8NSGSE5igNQnYf17
	uURof78QukdwZ++UMfTeiqxIvlA==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr291764705e9.9.1798454476029;
        Mon, 28 Dec 2026 02:41:16 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e06:8500:c8f7:37c1:fae4:4013? ([2a02:810d:7e06:8500:c8f7:37c1:fae4:4013])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm710771985e9.6.2026.12.28.02.41.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:41:15 -0800 (PST)
Message-ID: <59657f1a-af27-46ed-8f15-c4e7ea849b9a@gmail.com>
Date: Mon, 28 Dec 2026 11:41:14 +0100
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
Subject: Re: [PATCH] scsi: target: tcmu: Fix kernel address leak via UIO sysfs
To: Zhengchuan Liang <zcliangcn@gmail.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 Andy Grover <agrover@redhat.com>, Nicholas Bellinger <nab@linux-iscsi.org>,
 stable@vger.kernel.org
References: <20261213231519.1506827-1-zcliangcn@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261213231519.1506827-1-zcliangcn@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 14/12/2026 00:15, Zhengchuan Liang wrote:

> TCMU copies the mailbox pointer returned by vzalloc() to
> uio_info.mem[0].addr. UIO exposes this value through the world-readable
> maps/map0/addr sysfs attribute, leaking a live kernel virtual address
> after a TCMU device is configured.
>
> This copy is unnecessary. TCMU handles mmap faults itself and already
> keeps the pointer in udev->mb_addr. Use that pointer in tcmu_vma_fault()
> and remove the assignment to mem[0].addr, which remains zero-initialized.
>
> UIO uses only the address's page offset bits for its mmap length check.
> Since vzalloc() returns a page-aligned address, zero preserves the mapping
> behavior.
>
> Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
> ---
>   drivers/target/target_core_user.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 481b16f3e61e..6348a5ef0457 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -1892,7 +1892,6 @@ static void tcmu_vma_close(struct vm_area_struct *vma)
>   static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
>   {
>   	struct tcmu_dev *udev = vmf->vma->vm_private_data;
> -	struct uio_info *info = &udev->uio_info;
>   	struct page *page;
>   	unsigned long offset;
>   	void *addr;
> @@ -1910,7 +1909,7 @@ static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
>   
>   	if (offset < udev->data_off) {
>   		/* For the vmalloc()ed cmd area pages */
> -		addr = (void *)(unsigned long)info->mem[mi].addr + offset;
> +		addr = (void *)udev->mb_addr + offset;
>   		page = vmalloc_to_page(addr);
>   		get_page(page);
>   	} else {
> @@ -2258,7 +2257,6 @@ static int tcmu_configure_device(struct se_device *dev)
>   	info->version = __stringify(TCMU_MAILBOX_VERSION);
>   
>   	info->mem[0].name = "tcm-user command & data buffer";
> -	info->mem[0].addr = (phys_addr_t)(uintptr_t)udev->mb_addr;
>   	info->mem[0].size = data_size + udev->cmdr_size + CMDR_OFF;
>   	info->mem[0].memtype = UIO_MEM_NONE;
>   

Reviewed-by: Bodo Stroesser <bostroesser@gmail.com>

Thank you.

Regards,
Bodo Stroesser

