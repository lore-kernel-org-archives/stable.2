Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451023;
	b=p65sDpxAov+LmLWKGLU44dfY6BhBDd3jMdfolh921tcbIa4yJ9Jw+4WJHhD/bdnaRaDA
	 SAUjryoTEFJpU/pjD1oH9MF6jv2CMSsx5TZ2scNZqQ7iJNTuUFbi/KD4AHpM7vHnsmt/w
	 HODD9y/wuVjaRmCuUMbw6nCkdPtjNyHxIyWzE7j9m2FfoWxaxZzoSAz3x0LC2KW3Q7M1e
	 WP3EWfEEAIPSWgPpWVmj6hxacukS7BRbwDRUveHa19E/IEC47NB5xcuAevTAKL2Zx9ppb
	 p16ReJjoSZHZVfxS0SEYuCtVreqto0lJNvBcXytNiQIaVP0qQy7eYYt2qJtWQYf7VPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451023;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JmxNuou3sA7jZMACfXWIRJHm0gP2hzh2jXoAx1nQY7I=;
	b=327dwcBOA8yTC1vKe2c7vJw1bETjksrNP8e/tuvRG5y7HQojdYYxpjcZgHN1iWpq0gaY
	 36/zsWjGR8u33zz6ZD+QuFjimftiHEbNJJplOFqeHAjZj898gewkwAV+vot2HQcwZMVwH
	 13nAzxgFc0m7khJwreb29rUWjyIexpaLVxiUa4RpqOgxIzj/oCNDdq5IIhAWMRi6KFenz
	 PnEVTm4RLXAPnijiXIubpBMvipdbLomGEm3fcI5fjCMEMvuL9VIUxUwGOohaEb/jwJopw
	 rvlEA/rj+yUk4vwKppeJ03awOWFpjBpRP/4uXL8Hm2Idys6BjG7vusyZO0afJ+Hb/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QkxaCOe4;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9B7606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9B7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QkxaCOe4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=JmxNuou3sA7jZMACfXWIRJHm0gP2hzh2jXoAx1nQY7I=; t=1798451021; x=2113811021; 
	b=QkxaCOe4+m2V656slaTtS6/lCrEagSn+nkyBnOAmtzK3IvmiRozmiq9g4snAc/hZBRfqh5FdU9D
	MDmKTqZ/ETEmdwhRaGYWUPF7hd2YOANTlwFexA2VN/FMrsSsJWcjshcWr7qirz969DZJhrV7tT76G
	Ye+R1/doxKgRrXLItTqy2aWHn6gMIexUq8uelhTRag/wxnhCO7+BxnAOZQHKh1cSzg+cNVwXrh/Sv
	y2jlVxxsfJbJF7/2yULUy00BpKIxYOzOrMs7KnDjY7n05MyS/nOQpDP+hsD4O6y1I0CtJFrODNTBV
	72JPAs3cSorNmtF+0y3gVhgEv0oShy/J8iIA==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xi7GO-0000000AfvM-409b;
	Mon, 28 Dec 2026 10:43:33 +0100
Message-ID: <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
Date: Mon, 28 Dec 2026 09:43:32 +0000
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
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: Gyula Sebok <gyula.sbk@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261225032700.373286-1-gyula.sbk@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261225032700.373286-1-gyula.sbk@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 25/12/2026 03:27, Gyula Sebok wrote:
> The bo list entries still hold the hmm range of each userptr BO. When two
> threads submit with the same list they overwrite and free each other's
> range, and we end up with a use-after-free or a NULL pointer dereference.
> 
> Fixes: a300c90f0090 ("drm/amdgpu: Remove the bo list mutex")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
> ---
> 
> Notes:
>      Tested on an RX 6900 XT in a VM, with KASAN and lockdep. My reproducer
>      crashed the unpatched kernel in all five runs, with the patch five runs
>      were clean. I can send the reproducer off-list.

Can you a include the call traces of the two threads hitting the race?

>      I also forced errors in amdgpu_cs_parser_bos() and amdgpu_cs_submit(), and
>      the list was still usable after each of them.
>      
>      Not a clean revert, amdgpu_cs_ioctl() frees the ranges on errors now and
>      the unlock has to come after that.
>      
>      I can move the fields into the parser instead if you prefer that.

Which fields would that be? You mean moving the local state from a 
shared object into each submit? That would be better in principle I 
think but without doing it I don't know how backportable it would be.

I assume the userptr checks cannot be moved a bit lower, until the dma 
reservation has locked all the objects due locking ordering issues?

The patch itself looks okay as a backportable fix, although now I see it 
also does not fix everything. The problem which I think predated 
a300c90f0090 was what it one userptr is on two bo lists. Then the 
userpage_invalidated check under the bo_list_mutex but *before* the 
dma-resv lock is/was also racy.

Maybe in the light of this it would make sense trying a proper/full fix 
to see how it would end up looking. I mean moving local useptr state 
from the bo list object into the parser object.

Regards,

Tvrtko

> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c | 2 ++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h | 3 +++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 5 +++++
>   3 files changed, 10 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
> index ce1d08f112a8..15b0a703fdc0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
> @@ -47,6 +47,7 @@ static void amdgpu_bo_list_free(struct kref *ref)
>   	amdgpu_bo_list_for_each_entry(e, list)
>   		amdgpu_bo_unref(&e->bo);
>   
> +	mutex_destroy(&list->bo_list_mutex);
>   	kvfree(list);
>   }
>   
> @@ -127,6 +128,7 @@ amdgpu_bo_list_create(struct amdgpu_device *adev, struct drm_file *filp,
>   
>   	trace_amdgpu_cs_bo_status(list->num_entries, total_size);
>   
> +	mutex_init(&list->bo_list_mutex);
>   	return list;
>   
>   error_free:
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
> index bde912150824..53ffe3d6af6e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
> @@ -50,6 +50,9 @@ struct amdgpu_bo_list {
>   	unsigned first_userptr;
>   	unsigned num_entries;
>   
> +	/* protects range, user_invalidated and bo_va in the entries */
> +	struct mutex bo_list_mutex;
> +
>   	struct amdgpu_bo_list_entry entries[] __counted_by(num_entries);
>   };
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> index 71e2b83faa12..044b63a3e9c4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -911,6 +911,8 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
>   	else
>   		list = p->bo_list;
>   
> +	mutex_lock(&list->bo_list_mutex);
> +
>   	/* Get userptr backing pages. If pages are updated after registered
>   	 * in amdgpu_gem_userptr_ioctl(), amdgpu_cs_list_validate() will do
>   	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
> @@ -1026,6 +1028,7 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
>   		amdgpu_hmm_range_free(e->range);
>   		e->range = NULL;
>   	}
> +	mutex_unlock(&list->bo_list_mutex);
>   	return r;
>   }
>   
> @@ -1405,6 +1408,7 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
>   	amdgpu_vm_move_to_lru_tail(p->adev, &fpriv->vm);
>   
>   	mutex_unlock(&p->adev->notifier_lock);
> +	mutex_unlock(&p->bo_list->bo_list_mutex);
>   	return 0;
>   }
>   
> @@ -1523,6 +1527,7 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>   		amdgpu_hmm_range_free(e->range);
>   		e->range = NULL;
>   	}
> +	mutex_unlock(&parser.bo_list->bo_list_mutex);
>   error_fini:
>   	amdgpu_cs_parser_fini(&parser);
>   	return r;

