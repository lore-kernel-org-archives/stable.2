Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245517;
	b=y7GUj/cr8YaEvX4KQzhyw7+cpLdbAq7GcKleOUh7UVcXrW/QogXrAdnSlAuq0finC2AC
	 V9tpXejZW1ETOei8uZqTzizEFzD3fr0UYYapn37lsZH29jR8IPO+BYlQRz92KG1QM+w+a
	 XjYTFBVv0TFRrS8Z8DusaD/x8+H5j8oqZtZ/nBHdKIuuHrr/xSSAhyVVAFQspFlF0alZu
	 Ql+sLrBzv3QFm9dzyiJHF2Kpd2P6Sxr/9dBkZKakBL8WCcA6o9ApQhZzy0pzYBtKKC96+
	 S4fiqGDmeBUYYhW5jT0sLAATHZYOk/UpShu2mLCRuEiobGitdvhE8bk1jU/eL/h1ing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=Pz6VJ0NL+sczNtLyPeBuElcyit8VT+itDnV8iJ3qYTY=;
	b=nuGDqXjBFXIwPiTc7nuownw0n84uKoH4sgikRoHvaQR211oO4VelNSqHhULdl7nMGIuU
	 wgqteNCelyqY0zHzuS2spholm5l1xiJCTPHvk5QBMrWseE2nY4frBAU2AZKcXxVeVK7dg
	 Plbju6Vn1a5o+BKJUP4ujFhNgox612L8RJnLRjOpw1rloEejK7Xrgb2lhu+rroWtOOuDt
	 0I33qocJsCKVQlypiGj0Qad+GDEwUsvYBfmBnlERc3piFcDJ3HYBcv3S0wTaUQ2kPjQQP
	 BELdbpkBAaVwdARTbw28LIymA0O3MK5oEr42swZjG+U5x1L/hSU33Ten6UfPZqgeSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bcQJOpUh;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B71606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bcQJOpUh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245518; x=1828781518;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=Pz6VJ0NL+sczNtLyPeBuElcyit8VT+itDnV8iJ3qYTY=;
  b=bcQJOpUhd8/ArGX81q+PDG0TYByaP//zYzolxwUIrWRjVHMWaZtMDAnm
   1U7usnJ/aPRAEl3SV5ImYAJ9i5PsAl8pFx6bCtJcYbtyiUangppsoqWXt
   Gbw3w5MZzUqOrTNVfZo3DzBtvzGzoC6Y+3ic9O/Rf8Y8sZOyE11ZlOrGj
   g7IUkPta5M1i6iMNyrqW4g6jIAxCzMktinQbU7cEozrAdvsqFMXK1gZ/A
   J3yMR2Qe6gvxsyslwCenNAKdwmU4r1zs4YepYPPU+fSNh6mDvX67mxynS
   MBNUtavAuzQdps0EsWUe/OPKE2Te143AtyJ3s4xpXPBx7jYDh8dYhNdFZ
   A==;
X-CSE-ConnectionGUID: pLHeMlDYQ1iukBALLXzAsg==
X-CSE-MsgGUID: 2IunQJ2nSE27ZIOat8bkfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6279879"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6279879"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:51:57 -0800
X-CSE-ConnectionGUID: DU2mCC2BR9KKpzonQv57Sg==
X-CSE-MsgGUID: Upp9PsbZQXajkRPKW/3v+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18323724"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.198])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:51:54 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ani Aggarwal via B4 Relay <devnull+antiani100.gmail.com@kernel.org>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Jouni =?utf-8?Q?H=C3=B6gander?= <jouni.hogander@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, stable@vger.kernel.org, Ani Aggarwal
 <antiani100@gmail.com>, Uma Shankar <uma.shankar@intel.com>
Subject: Re: [PATCH] drm/i915/psr: Add quirk to ignore PSR setup time on
 Dell XPS 15 9520
In-Reply-To: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
Date: Mon, 14 Dec 2026 12:51:51 +0200
Message-ID: <bcdb0fd16a414d40cd8721b1dcff2764270b59ee@intel.com>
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

On Fri, 27 Nov 2026, Ani Aggarwal via B4 Relay <devnull+antiani100.gmail.com@kernel.org> wrote:
> From: Ani Aggarwal <antiani100@gmail.com>
>
> The Samsung OLED panel (EDID SDC 0x414d, sink OUI ba:41:59) in the
> Dell XPS 15 9520 reports a PSR setup time of 330 us: DPCD 0x071 bits
> 3:1 are 000b, the default encoding. Its only mode, 3456x2160@60 with a
> 528.19 MHz pixel clock, htotal 4016 and vtotal 2192, has a 32 line
> vertical blank of about 243 us. intel_psr_entry_setup_frames()
> therefore rejects PSR on this display version 13 (ADL-P) platform:
>
>   PSR condition failed: PSR setup time (330 us) too long
>
> so the panel never gets PSR, DC5/DC6 are never entered and the package
> does not go below PC3 with the panel on.
>
> Forcing the check to pass (a 220 us setup time, which fits the vblank)
> lets PSR1 enable. The sink enters self refresh on a static screen, no
> PSR aux or sink errors were seen, and idle package C-state residency
> moves from PC2/PC3 to PC6 and PC8.
>
> Before display version 20 the setup time is only compared with the
> vblank length and is not programmed into the hardware, so add a DPCD
> quirk for this machine and panel that skips the check.
>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
> Cc: stable@vger.kernel.org
> Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
> ---
> Tested on 6.18.64 with this backported; build-tested with W=1 on
> drm-intel-next.
>
> This is my first patch, please let me know if I need to change anything!

Thanks for the patch. Some high-level comments inline, I'll leave
detailed review to Jouni & co.

> ---
>  drivers/gpu/drm/i915/display/intel_psr.c    |  9 +++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.c | 16 ++++++++++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
>  3 files changed, 26 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
> index 438cb1502..5a7a35bfb 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -1347,6 +1347,15 @@ static int intel_psr_entry_setup_frames(struct intel_dp *intel_dp,
>  		return -ETIME;
>  	}
>  
> +	/*
> +	 * Before display version 20 the setup time is only checked against
> +	 * the vblank length, never programmed, so a quirk can skip the check
> +	 * for panels that report a setup time they don't need.
> +	 */
> +	if (DISPLAY_VER(display) < 20 &&
> +	    intel_has_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME))
> +		return 0;
> +

In general, I prefer the common code to focus on the common case, with
the least amount of distractions.

To that end, IMO this should just be:

	if (intel_has_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME))
		return 0;

The display version check and comments belong in
quirk_ignore_psr_setup_time(), where you can find the details if you
need. The reader here can quickly skip this without distractions.

BR,
Jani.

>  	if (intel_usecs_to_scanlines(adjusted_mode, psr_setup_time) >
>  	    adjusted_mode->crtc_vtotal - adjusted_mode->crtc_vdisplay - 1) {
>  		if (DISPLAY_VER(display) >= 20) {
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
> index ec3a79c87..cce29a9b6 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.c
> @@ -94,6 +94,14 @@ static void quirk_disable_edp_panel_replay(struct intel_dp *intel_dp)
>  	drm_info(display->drm, "Applying disable Panel Replay quirk\n");
>  }
>  
> +static void quirk_ignore_psr_setup_time(struct intel_dp *intel_dp)
> +{
> +	struct intel_display *display = to_intel_display(intel_dp);
> +
> +	intel_set_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME);
> +	drm_info(display->drm, "Applying ignore PSR setup time quirk\n");
> +}
> +
>  static void quirk_disable_psr2(struct intel_display *display)
>  {
>  	intel_set_quirk(display, QUIRK_DISABLE_PSR2);
> @@ -303,6 +311,14 @@ static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
>  		.sink_oui = SINK_OUI(0x00, 0x22, 0xb9),
>  		.hook = quirk_disable_edp_panel_replay,
>  	},
> +	/* Dell XPS 15 9520 with the 3.5K OLED panel */
> +	{
> +		.device = 0x46a6,
> +		.subsystem_vendor = 0x1028,
> +		.subsystem_device = 0x0b19,
> +		.sink_oui = SINK_OUI(0xba, 0x41, 0x59),
> +		.hook = quirk_ignore_psr_setup_time,
> +	},
>  	/* Dell XPS 16 DA16260 */
>  	{
>  		.device = DEVICE_ID_ANY,
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
> index c64d0fc39..1d05fd439 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.h
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.h
> @@ -25,6 +25,7 @@ enum intel_quirk_id {
>  	QUIRK_DISABLE_PSR2,
>  	QUIRK_ENABLE_DPCD_BACKLIGHT,
>  	QUIRK_ALLOW_EDP_JOINER,
> +	QUIRK_IGNORE_PSR_SETUP_TIME,
>  };
>  
>  void intel_init_quirks(struct intel_display *display);
>
> ---
> base-commit: accacc0e5e1f1446af365770e88d344b7786ac82
> change-id: 20261124-xps9520-psr-setup-time-c24d3512cf2b
>
> Best regards,
> --  
> Ani Aggarwal <antiani100@gmail.com>
>
>

-- 
Jani Nikula, Intel
