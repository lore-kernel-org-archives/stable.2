Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001229;
	b=I1CnXJiNDRIfjdl55mGiYoujme8F3Ubd/c9b2k5V12ihNcIUX7hda7oJgnKPoczOyMq6
	 8pU0RqjgV9wefGoSmdrmY3O0vrWWOnCFOaV2+UQCzofS4BRNowZ1tUcD+icXK5xqN2dbB
	 IoGRehtFF+29pQ+615rz5KL8pwk7l2FPzEYFWCuHImcDB+LkzDWDyu+voPhnuYwwtWX/g
	 KNkXxFoOhXZpWWl6vWwIpA2vTrojS5U+IkCvuVO0cAWXgZ4rh1KO5GpOXWOm030pejRA3
	 kkEucYq5jqNXi8e5lpdILGG16ZVYc5LnVh8LFfke5ZKVu/rnolBrRVPuoCdeYk/Btog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001229;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=uTF4aARMAfRCov2wAobHzrF/tjX6cikaPwv0VQbYh84=;
	b=vq23B9RM4Py8mRRwwN53pVQeVGKn7NOQW8QjbrReix/cV5oCP+6f6Zm8oHQs34pfGdnr
	 KVpI8q+Sc2YDXN7oODzjOhM9zM7C5rjJgyO3UyEh/5f9AYlynzeYezrMNudG4NaZR0rhj
	 suw8Z+r1329ov2UudQaXGva0q3NNyuQfCQZYu4oxrZqzcmko0kIF5mZ5QI08Bw4j5AoE0
	 3sM+ZxZslnmN4IL/h8S1+x6JKs/OGp0OoGX81FWhrVx+XQPBb76bzMBnOM2y04wMEbtbi
	 O3Prm27W6Qyy7DJ2N3rouzjwdslZ632DvRAMbGgo/U/ZJVBxt0YBPKLlMCPuUfjoZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XBZ8Tas/";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E37B606A31D;
	Fri, 11 Dec 2026 15:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E37B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XBZ8Tas/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797001229; x=1828537229;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=uTF4aARMAfRCov2wAobHzrF/tjX6cikaPwv0VQbYh84=;
  b=XBZ8Tas/YQkImJDu1vVQvRHFALYdqkrNEqSKRGdFnCKbA9pj83zXs/U9
   Zn33CjvY3HMyK1Qw2QQ+lFrnfFRApEGuj1GJAoWgEds6EZs3c0UFCpmkW
   JDsGCQT2r955H/75D9ciAL6f7oRNC8UJDvIH/okAZiSvSZaQ0+1iOraGj
   s3VtMcsxwpenj3RnoHGNFMlV7VYRjgjcdv+6KMXYxgCs7MsNW3Z67n1vF
   3yYIo2XFjdDn6KfFuZ0HxYLWNrMsLbjiE1U0+Rh7S3vBBBZRROWGNHpZ4
   4H171Pl8TaHFQfaNZIINvukqU64PJhptbHJG8b3pr0Mox5KR5rrHoIKqW
   g==;
X-CSE-ConnectionGUID: 9fAL5uKUQVaS2pDTXneqiQ==
X-CSE-MsgGUID: 9unIqC+bSXWZ62E3ejrC3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6040519"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6040519"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:00:28 -0800
X-CSE-ConnectionGUID: 2Vkglx8ISiaCCe09mSmYQQ==
X-CSE-MsgGUID: Q7X8eHgGTVeNsQKNISexnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16003436"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:00:19 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 17:00:13 +0200 (EET)
To: Lee Jones <lee@kernel.org>
cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
    Mario Limonciello <mario.limonciello@amd.com>, 
    Muhammad Bilal <meatuni001@gmail.com>, 
    =?ISO-8859-15?Q?Thomas_Wei=DFschuh?= <linux@weissschuh.net>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, 
    stable@vger.kernel.org
Subject: Re: [PATCH 03/10] platform/x86: hp-bioscfg: Propagate negative
 instance ID on attribute store
In-Reply-To: <20261207175250.1097664-4-lee@kernel.org>
Message-ID: <87be3a70-ef9d-bf95-407c-d15fa08ce367@linux.intel.com>
References: <20261207175250.1097664-1-lee@kernel.org> <20261207175250.1097664-4-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 7 Dec 2026, Lee Jones wrote:

> Both ATTRIBUTE_PROPERTY_STORE() and store_password_instance()
> call get_*_instance_id(kobj) and skip validation when the returned index
> is negative while leaving ret == 0.  Subsequent code then indexes
> bioscfg_drv.<type>_data[i] or bioscfg_drv.password_data[id] with a
> negative error code, causing an out-of-bounds memory access.
> 
> Propagate the negative instance ID into ret so the error path is taken.
> 
> Fixes: 5f94f181ca25 ("platform/x86: hp-bioscfg: bioscfg-h")
> Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
> Closes: https://sashiko.dev/#/bug/linux-a0630072-c3ab-4ff3-990c-00e48d8d73e2
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h              | 2 ++
>  drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c | 2 ++
>  2 files changed, 4 insertions(+)
> 
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> index 94619c034187..1aec8a356e35 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> @@ -335,6 +335,8 @@ enum hp_wmi_data_elements {
>  			i = get_##type##_instance_id(kobj);		\
>  			if (i >= 0)					\
>  				ret = validate_##type##_input(i, attr_value); \
> +			else						\
> +				ret = i;				\

Could this do the normal goto based error handling instead of this?

The entire macro is super ugly chain of delayed error handling.

>  		}							\
>  		if (!ret)						\
>  			ret = hp_set_attribute(kobj->name, attr_value);	\
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
> index e7921d9295e0..e58b1a457347 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
> @@ -103,6 +103,8 @@ static int store_password_instance(struct kobject *kobj, const char *buf,
>  
>  		if (id >= 0)
>  			ret = validate_password_input(id, buf_cp, is_current);
> +		else
> +			ret = id;

Ugh, what I'd like to see here is a direct return on error.

That will require using __free() for buf_cp.

>  	}
>  
>  	if (!ret) {
> 

-- 
 i.

