Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138820;
	b=UH+T26SV8bi1MU7I5IOXDUdTWW0zWkIZHh141kCrk25rrnd0hLrho6CgaA/5L1Hab/yZ
	 COrT1EQ5v0r4CFAfjH1uz//F/rcb2zu9Yyvag497/Iah09usKVREab0V6rqyZbu8/o3i0
	 osZKDQBYf944398je6M2Le+UNDFfKV/zDRaD+VDToMmxywCVrShMarJ/Mhkeykc/DuKol
	 ucsHH5tbUzywm8yJLCIy1dSMQu4Q6OZy3IQKaXwq0zvGqsThxBbdibDPuO8YJuD+FJuJH
	 hMGvvnHgrG9P8JrCwPOXu3rIrAlglB1pg9LVUi6bVKHYRWPmSyZqjcrivj80IQD6Erg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=Ral8+riPpVLyC64tNl3rFB0/tJ7Q6Dq56apMiaovB8Q=;
	b=OONPMOsjIzD9s0jpiC+GYYQN5VZ3AHTQds51w4tCfBBYchwGGcnl3f2nO8ieXu3KHRw8
	 iiKu1ZRgZeRQbxwzEhyhQVKkPgM/dXOpm2VOhMyA5Ojoq4ChH7DsO0nr0+yF193GdJ2Fv
	 5lAZakAdjZJdZLMNbtas7EHWqin4FchG5hCSK11z8mTviZkveYLh6pmkEfSrxWAFNd6Tw
	 U56b1YK+QGhe+QrYMPK+gR/y2JVgdAr6Un/R5NT1xjrKtoke4fhCq7/LqL/sEU43YTCRR
	 C0dV/tEU5WK3UysZSrzNh4R0HcBOJjHXkLDnNuZWKazApo40e8yAo4zFTT4jxxmPQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwhlV4i2;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801C7606A331;
	Tue,  1 Dec 2026 15:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801C7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwhlV4i2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796138821; x=1827674821;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=Ral8+riPpVLyC64tNl3rFB0/tJ7Q6Dq56apMiaovB8Q=;
  b=SwhlV4i2Tfvaa0tO3LOOZm2casGMXJnkUfC5g4UhtMhgtvmaEfFuhPxF
   m+JaOgAGKWHNjtc/eO6GW2JxC5Lb39rvdDkxtwp4tSwIZU52x0dmwNX0V
   9Uz8uWABxkxufrO5jP0s/pSNDeeUEusullpWAsYSxqG8TnLOCMga51EtU
   l8cGrOi+KX48tfPEWdnhRKIeXA0rpXCXfFf/ur2zHMYU70UOuJ4dbbzrK
   dL+jGuaXZuJ0d1B/uNi/4AGucA/RgkV+JtEcQ1sTMol8qzlLZ08e6utht
   ZmRUa5871vJrgd97aDTP/Nm9KbUPzpLr8FuJFuxGUGe5NBX2NCyTrsJIM
   A==;
X-CSE-ConnectionGUID: YD/wDLmEQ6+siAtSOjOW/A==
X-CSE-MsgGUID: KNnQzCToQXOsUkH0iSLp0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5094407"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5094407"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:27:00 -0800
X-CSE-ConnectionGUID: 9QsUEFxfRm2CGN3ZWRcskA==
X-CSE-MsgGUID: 6R80Fp4oSoe/gqReTjSXtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13113532"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.223])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:26:56 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, tzungbi@kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/i915/hdcp: Call drm_connector_list_iter_end() on
 early return
In-Reply-To: <20261201085340.1471343-1-tzungbi@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261201085340.1471343-1-tzungbi@kernel.org>
Date: Tue, 01 Dec 2026 17:26:53 +0200
Message-ID: <a40e6d2684bc7095e8970084d0a49ad8f600e4ce@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, 01 Dec 2026, Tzung-Bi Shih <tzungbi@kernel.org> wrote:
> Commit 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before
> overflow") moved the data->k bounds check in
> intel_hdcp_required_content_stream() into the loop, returning -EINVAL
> directly without calling drm_connector_list_iter_end() to release held
> resources.
>
> Call drm_connector_list_iter_end() before returning -EINVAL.
>
> Fixes: 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before overflow")
> Cc: stable@vger.kernel.org

Fixes: bbb15a6b042d ("drm/i915/hdcp: check streams[] bounds before overflow")
Reviewed-by: Jani Nikula <jani.nikula@intel.com>

> Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
> ---
>  drivers/gpu/drm/i915/display/intel_hdcp.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
> index dad0c854e4fa..2c1ce65e7f9a 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -145,8 +145,10 @@ intel_hdcp_required_content_stream(struct intel_atomic_state *state,
>  		if (!new_conn_state || !new_conn_state->crtc)
>  			continue;
>  
> -		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display)))
> +		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display))) {
> +			drm_connector_list_iter_end(&conn_iter);

I dislike calling this within the loop, but *shrug*, there's no clean
alternative, really.

>  			return -EINVAL;
> +		}
>  
>  		data->streams[data->k].stream_id =
>  			intel_conn_to_vcpi(state, connector);

-- 
Jani Nikula, Intel
