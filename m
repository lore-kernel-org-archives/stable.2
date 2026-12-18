Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594652;
	b=zf57yP4DusdU1Y26YCLzIQ37Qxt55TY29whEXNWT9S3Zwfzt5PA5cpZuPJbDhcm/xhlD
	 BUIJpZyEqmjLnUUX+OCFnt/zkHya8nF+7dGI1L36NPyFtJmRNevlthvIRz0kvRG5c+PbL
	 +w/xX8rJ+05wvRaEAQhAEtlbUbVGfRlri04eP9zxEYGQ2Pnb/ebJbJvFkVKRtViJQnz3Y
	 WNCSp7mf0x12sT4CMkB3mgDfXhVuAUAnwdWTjyHyrOZpz+B5/6uFizzShuQu8KUGJn5Ft
	 5GX4lwEKPw3YpEaJ/ddWUR4zs3ByvYO4U++QJNrLMEOFHHyFVKEYYBmvfUFOOqjG6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594652;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B7Ku5aOMUa+1vWmZT/1EUAGiZfrZ1jQcUQ8WZGdx9oY=;
	b=2rsSpCHjwr0QRuQXEnUF0Tqnc3jnSr/Ub+ZDdN4+Pgnp6g8SaaLu8OTBd2LbjPlac6JI
	 HX/RIGxy46S0BVreXWoS704Ae0Cf4Yr0/3cBt1UyM2ezQVXtt0NpUvPq02s1hljxb7K26
	 fhdqVa5uy+DgEANuFMxXPMA4yLETn7bU5u0AEu71I8N8CpIXA+NQA2X6TCK0unK1CJPTG
	 szvXYTh4MWj/HYzQ3tN8DXwpAJ13GcjowMZ0k3X37saJ7elKO7wToPApRxwnL5NX7Tvar
	 nKK5b4MkI4sEba6rH71RN+EYB41CAJmsoK0XTTa5zxyIz1++4gJ6/Y/5/eavMw1Cd1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=GbyfNfsn;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0371606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0371606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=GbyfNfsn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=B7Ku5aOMUa+1vWmZT/1EUAGiZfrZ1jQcUQ8WZGdx9oY=; t=1797594650; x=2112954650; 
	b=GbyfNfsnux6Ia3wzQD7FGnhaPiXhqqp+83B+EcdqHICkckLid2tilkteq21o1KeYrOBq1gqj+k8
	XXawV5N5lRDGS3tdCRZDRYUAVL5v/1MPEuqMVWxtg0fRCWjnZ+/nVoClByhD0dVQqT5FkLkH7U8og
	ImjKVSLr9erMNtOzKPo6VX3r0pMk8jjzArK/3CjMkRKkG0ImtosquW3CVAJrEuDOQV0OW6i10B52B
	dVdHShv2lXcdjk4692CRYpNxhBQ/Dc+qf6c+FHeW/KSWbn04Q8K/OFhHtKkzLT50GuFnUn/TM7UWH
	J6sHg+V5iTcjlh8+6wLOVSjgOPyTKdEmJINA==;
Received: from [179.105.94.163] (helo=[192.168.0.4])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xeWU0-00000007kCF-1JPY;
	Fri, 18 Dec 2026 12:50:44 +0100
Message-ID: <5022956c-719c-416d-ba28-91dca1861944@igalia.com>
Date: Fri, 18 Dec 2026 08:50:40 -0300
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
Subject: Re: [PATCH] drm/v3d: Release out-syncs when extension parsing fails
To: Xuanzhe Yu <xuanzheyu6@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Melissa Wen <mwen@igalia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
References: <20261208051021.17816-1-yigejiang86@gmail.com>
 <61150b23-cf93-4575-a7ad-2d7467eddfa8@igalia.com>
 <CAKW5h4U3ZK49CdiRJNYiDHCHeL0QwzEZLwsgBUp_0jx95z+uyw@mail.gmail.com>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <CAKW5h4U3ZK49CdiRJNYiDHCHeL0QwzEZLwsgBUp_0jx95z+uyw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

The patch LGTM, but I'm unable to apply it.

error: drivers/gpu/drm/v3d/v3d_submit.c: patch does not apply

Please, send v2 in the canonical patch format [1]. That is, send v2 in a
separate thread with the subject "[PATCH v2]".

[1] 
https://docs.kernel.org/process/submitting-patches.html#the-canonical-patch-format

Best regards,
- Maíra

On 16/12/26 05:17, Xuanzhe Yu wrote:
> A MULTI_SYNC extension can allocate an output syncobj array and take a
> reference to each syncobj in it. If parsing a later extension fails, the
> CL, TFU and CSD submission ioctls return without freeing the array or
> dropping the references.
> 
> Release the output dependencies when v3d_get_extensions() fails. Clear
> the array pointer and count so the CPU submission ioctl can still run
> its existing cleanup path without releasing the same resources twice.
> 
> Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
> ---
> 
> Notes:
>      Changes in v2
>      - Move out-sync cleanup into v3d_get_extensions(), as suggested by
>        Maíra Canal. Clear the pointer and count for the CPU error path.
>      - Move the discovery and testing details below the commit message.
>      - v1: https://lore.kernel.org/r/20261208051021.17816-1-yigejiang86@gmail.com
> 
>      The LLM-assisted refchecker static analyzer flagged the TFU path.
>      Source inspection found the same cleanup issue in CL and CSD. OpenAI
>      Codex used the v1 patch and review feedback to check the ownership
>      paths and draft the v2 patch and commit message.
> 
>      The v1 report confirmed the TFU leak under arm64 QEMU with kmemleak on
>      v7.4-rc6 and reported no leak with v1 applied. For v2, v3d_submit.o
>      built with Clang 21.1.8, x86_64 allmodconfig and W=1 on v7.4-rc6.
>      Sparse reported no diagnostics for v3d_submit.c. The QEMU test was
>      not repeated for v2. No V3D hardware was tested.
> 
>   drivers/gpu/drm/v3d/v3d_submit.c | 15 ++++++++++++---
>   1 file changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
> index fc85ad4..f8fb48a 100644
> --- a/drivers/gpu/drm/v3d/v3d_submit.c
> +++ b/drivers/gpu/drm/v3d/v3d_submit.c
> @@ -1025,7 +1025,8 @@ v3d_get_extensions(struct drm_file *file_priv,
> 
>    if (copy_from_user(&ext, user_ext, sizeof(ext))) {
>    drm_dbg(&v3d->drm, "Failed to copy submit extension\n");
> - return -EFAULT;
> + ret = -EFAULT;
> + goto fail;
>    }
> 
>    switch (ext.id) {
> @@ -1052,16 +1053,24 @@ v3d_get_extensions(struct drm_file *file_priv,
>    break;
>    default:
>    drm_dbg(&v3d->drm, "Unknown V3D extension ID: %d\n", ext.id);
> - return -EINVAL;
> + ret = -EINVAL;
> + goto fail;
>    }
> 
>    if (ret)
> - return ret;
> + goto fail;
> 
>    user_ext = u64_to_user_ptr(ext.next);
>    }
> 
>    return 0;
> +
> +fail:
> + v3d_submit_put_post_deps(NULL, se);
> + se->out_syncs = NULL;
> + se->out_sync_count = 0;
> +
> + return ret;
>   }
> 
>   /**
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

