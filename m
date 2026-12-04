Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387528;
	b=OobUVCAmKSsVBPlg4d/22DGcl/KSoygF2wMxAGGjR9SbDp6ZvENMUhVlNFwDVzm10WAJ
	 9msZZpebAVQlgosgKvGKdmkMYrYe7hd2sxOWuz249YRDIO/66viaEvHvvYzmNvWy0r4vm
	 O4CPChvSRoJrRYWhNFkFpBmMorl0uPCsAkpJ8AgMEtzsvGBigrCtm/ocYmqZ7afd2viIp
	 Mqlwv8ZvReeSLdnQTsbl796EnSpUo4n+tuyehJblVQ3DnsjvzXu0CuG4I/bavS2qNN+cL
	 fcoBH8pz1YA6d6q7A1dKdzy5+p4DMuJ/3zpH0ClFAKdEXs8hEMxSHU/PaSBCNu0Huzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387528;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:Organization:MIME-Version:
	 Content-Type;
	bh=T20+J6culZzqehKWIpENaHJWn19gewY03GU3Lg2vTcI=;
	b=swz4+j9np7FtadQi4kdVsti5eP6o3wAWiAMBGEQ0eO7azuraDcqWeZl+Roi2A+j06yif
	 TxImudyvDQ2dBbc3Iu2agYHrrE1HRz7rk6u1ChimrXzW1uh7Kv+4QVJ2o9/u64Koq5e9G
	 uP5QePk7WvaSUUqSndsEvyWR5sgjNrHI78uySOU6vmpu3rjJDGDVOE9OJ5vLwZrvaeYcM
	 LpPjWlzYay+kg6HTIQrgGwS+bXAht/oWAZR6h739eAg/1Cd/tXa7wOJJv38O5a9lPuXjK
	 T/imZa56jTOfU94Mfn747hSWfh95yUmYrzgSmxeO+3O/+udg6bbg4iJRklcKCQjuqJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dypJDWCt;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0612A606A330;
	Fri,  4 Dec 2026 12:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0612A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dypJDWCt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796387529; x=1827923529;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=T20+J6culZzqehKWIpENaHJWn19gewY03GU3Lg2vTcI=;
  b=dypJDWCtxxJDeFd7dd7ZpkNKHK/V6wu9rmVl6Qtz+D+YJdT/ZUM1tFom
   cb729gR1txknIQw6EwGzgToAhuln1I4raabsdbHaFTLd1sjBQ32uLIFBS
   HddXKVeyStWuGa+wRloP8RmUNQ7M76FgXVFlc2+GrVIjKvWKIIm1pmXM6
   Nq5CGF9v1YHSRgvBohxhdRqLyQca7d7mf2HfgqCMFLCTbxF/FrnbhDjjq
   LzdCH8tVPgvk8JINPypBHX1y8g0iKj3YbGu9zC7H8490GckqMqqm8ivqQ
   rynJ1R6FyfVtFa10rJ0kr2LvlcQ4+xC604YhLzrd0wqbxjZHgC6BvSYw7
   g==;
X-CSE-ConnectionGUID: YEuopJ3pSOa+9YKaSo69aA==
X-CSE-MsgGUID: zmYfnPB2RWe30w7gS2eO5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5224115"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5224115"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:20:07 -0800
X-CSE-ConnectionGUID: BJiBcnHuRTOez+6yu0tozQ==
X-CSE-MsgGUID: wNC9rlGkT3CDUYnFMZPmaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14454957"
Received: from ettammin-mobl2.ger.corp.intel.com ([10.245.244.248])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:20:06 -0800
Date: Fri, 4 Dec 2026 14:19:56 +0200 (EET)
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Yogesh Gaur <yogesh.gaur@intel.com>
cc: Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
    Jaroslav Kysela <perex@perex.cz>, 
    Kai Vehmanen <kai.vehmanen@linux.intel.com>, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ALSA: hda/hdmi: intelhdmi: Skip ELD notification
 during hibernation freeze
In-Reply-To: <20261204121330.785676-1-yogesh.gaur@intel.com>
Message-ID: <d1f65f38-2ba0-bc72-9ce5-1f7099b8c08d@linux.intel.com>
References: <20261204121330.785676-1-yogesh.gaur@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7 02160 Espoo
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

Hey,

On Fri, 4 Dec 2026, Yogesh Gaur wrote:

> intel_pin_eld_notify() skips ELD notifications in PM_EVENT_SUSPEND but
> not in PM_EVENT_FREEZE. On hibernation restore, i915 resumes before the
> codec, so the notification enables the silent stream on a codec whose
> controller is not restored yet. The verbs time out and resume takes
> about 35 seconds longer on Meteor Lake.
> 
> Skip the notification in FREEZE too, as is done for SUSPEND.
[...]
> --- a/sound/hda/codecs/hdmi/intelhdmi.c
> +++ b/sound/hda/codecs/hdmi/intelhdmi.c
> @@ -166,7 +166,8 @@ static void intel_pin_eld_notify(void *audio_ptr, int port, int pipe)
>  	/* skip notification during system suspend (but not in runtime PM);
>  	 * the state will be updated at resume
>  	 */
> -	if (codec->core.dev.power.power_state.event == PM_EVENT_SUSPEND)
> +	if (codec->core.dev.power.power_state.event == PM_EVENT_SUSPEND ||
> +	    codec->core.dev.power.power_state.event == PM_EVENT_FREEZE)
>  		return;

thanks, looks good:
Reviewed-by: Kai Vehmanen <kai.vehmanen@linux.intel.com>

Br, Kai
