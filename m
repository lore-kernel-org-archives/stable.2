Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442246;
	b=ROYnrYMS0/IZzilxHX2Psn0VJ75Yyo1JnT6gX5ABJ+tjdFtVYfs+1GspQqUOC38/pS4B
	 a7CJWF7r9D7mm+b15aCpOSkCghuqb6nap25QWK4vcifBS1UyUHakMLbFCMU3S9S4j9okI
	 w+Ha9mFcrn1oWOanxuYFXxt/8l//lNnAyXS/wNU70SUB+EvK6xndC+B7cEu48gBZ6IPrY
	 JPtGPZjLnFKBA3GyiCrjLdkS3VqEaJYS5lhYg06YbiAdkdz/SheEPoM1TJVLNtTbGTWzQ
	 dYBy+Bo2scHNJgUhsatHW1tY38vuY+neD4I9k/Eca0dWj9fE0IvNbSUvkqracgTD8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=EMpjtEvZ87fiyY0Y9DKZHCl6ZMr0C37+I2m3iV0DFms=;
	b=EAs4Wz/hDCjqmh1XB1z2jr0hDv0f7Z5kvpreRuCNkoifzTG7hi02L0LlyF0uFuZpbhpN
	 +QcoemR7siX0eLVWqMV2QPD9WfA6iYML/FX50JFmAcXMf6ay1NEiWp6b48AszrApWEK54
	 lGmbpfdG6epOxZU0nI/7jFlOrEDEa64Xok5OyCJEcoemVBl6FOiD2U/xMJ6lbSArxJc2+
	 zLjgC+awKjXnLEiYt6OtHK2CkCJwReEERmmFV0F1D9em0GMDAa0ot/nRlCJVvf93+ugi4
	 NBjXBiN8Lna4R0T1G20lFpQG3rTnm208SJvwvPmofVnLHgYPf5mHiihTulUiZqj/ylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AOZy9xye;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648ED606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AOZy9xye
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442245; x=1828978245;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=EMpjtEvZ87fiyY0Y9DKZHCl6ZMr0C37+I2m3iV0DFms=;
  b=AOZy9xyeRO2IL9kVNDiM4zoalnEgIT27kzXCYX2ZLhU9mL4KQ+0G42sC
   TuwrlwRo2pvAAzQbvVaQg51qZBgxsJO4TxoVJCPtqr/7M5GCVd31vaP/M
   mUs63xBgv/+yYx61nIQG6AiAI9uAM64cd7kQw9kdGyypKwUMvv5PXmmPD
   iwr5iLg7MMtq8N55nWclCeKYnTmGMwEr0NOREwrU6u3I+HLxK8YkebvDE
   Meg7YBbluVTrln4+zppOPHg/WAkqcJuKgVB6LUN0a46QpTUZBbJEwHDIe
   God/I6UZZDSln4kXyT+89ehNXbLfLytH7AQLGdtAYCeOVCCR6C51f7/dG
   Q==;
X-CSE-ConnectionGUID: icC7DHkrT1iAkEJ4QxAv/A==
X-CSE-MsgGUID: FS9H5enWRJiWKrI21bgwaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6438440"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6438440"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:30:45 -0800
X-CSE-ConnectionGUID: JoXGLGTnR7qHLMVPV19wog==
X-CSE-MsgGUID: vjG0waPVS3yrbzjbL81QJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17323744"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.245.111])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:30:43 -0800
Date: Wed, 16 Dec 2026 19:30:39 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, stable@vger.kernel.org,
	Mateusz =?utf-8?Q?Jo=C5=84czyk?= <mat.jonczyk@o2.pl>,
	"Barry K. Nathan" <barryn@pobox.com>,
	Holger Raschke <hraschke@freenet.de>
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
Message-ID: <ayLKv028VucPISRv@intel.com>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
 <d5a051ce65e11e1f993e2870719bdefeae212591@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d5a051ce65e11e1f993e2870719bdefeae212591@intel.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Wed, Dec 16, 2026 at 04:05:13PM +0200, Jani Nikula wrote:
> On Mon, 07 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> > From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> >
> > Apparently most (all?) SKL/derivative systems come back from
> > S3 with DPLL0 enabled and locked but without the override bit
> > being set.
> >
> > Suppress the WARN for the missing override bit but proceed to
> > sanitize DPLL0 to make sure it's in a state we want. During
> > boot the GOP does set the override bit correctly, so the
> > sanitization doesn't kick in there.
> >
> > So far this behavior has been observed on HP 17-by0001nw,
> > Dell Latitude 7480/7490, Lenovo ThinkPad T14 Gen 1, and
> > NUC7i5BNH.
> >
> > v2: Only suppress the WARN, not the sanitization
> >
> > Cc: stable@vger.kernel.org
> > Reported-by: Mateusz Jończyk <mat.jonczyk@o2.pl>
> > Reported-by: Barry K. Nathan <barryn@pobox.com>
> > Reported-by: Holger Raschke <hraschke@freenet.de>
> > Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
> > Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
> > Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Acked-by: Jani Nikula <jani.nikula@intel.com>

Pushed to drm-intel-next. Thanks everyone.

> 
> > ---
> > I decided that since this only happens during S3 resume that it's
> > probably better to keep the sanitization and just skip the WARN.
> >
> > It also looks like this might be how it works on all SKL/derivative
> > systems. In addition to the already reported machines I dug up a
> > few KBLs locally and also saw the problem there. Sadly someone has
> > removed all suspend tests from the CI BAT runs so we're not
> > catching any of this in CI :(
> >
> >  drivers/gpu/drm/i915/display/intel_cdclk.c | 16 ++++++++++++----
> >  1 file changed, 12 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_cdclk.c b/drivers/gpu/drm/i915/display/intel_cdclk.c
> > index 5d50f0e3b0df..9e969ac9c7fc 100644
> > --- a/drivers/gpu/drm/i915/display/intel_cdclk.c
> > +++ b/drivers/gpu/drm/i915/display/intel_cdclk.c
> > @@ -1020,12 +1020,20 @@ static void skl_dpll0_update(struct intel_display *display,
> >  	val = intel_de_read(display, DPLL_CTRL1);
> >  
> >  	if (drm_WARN_ON(display->drm,
> > -			(val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> > -				DPLL_CTRL1_SSC(SKL_DPLL0) |
> > -				DPLL_CTRL1_OVERRIDE(SKL_DPLL0))) !=
> > -			DPLL_CTRL1_OVERRIDE(SKL_DPLL0)))
> > +			val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> > +			       DPLL_CTRL1_SSC(SKL_DPLL0))))
> >  		return;
> >  
> > +	/*
> > +	 * On most (all?) systems DPLL0 gets enabled without
> > +	 * DPLL_CTRL1_OVERRIDE being set during S3 resume.
> > +	 * Don't WARN about a DPLL_CTRL1_OVERRIDE mismatch.
> > +	 */
> > +	if ((val & DPLL_CTRL1_OVERRIDE(SKL_DPLL0)) == 0) {
> > +		drm_dbg_kms(display->drm, "DPLL0 override bit not set\n");
> > +		return;
> > +	}
> > +
> >  	switch (val & DPLL_CTRL1_LINK_RATE_MASK(SKL_DPLL0)) {
> >  	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_810, SKL_DPLL0):
> >  	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_1350, SKL_DPLL0):
> 
> -- 
> Jani Nikula, Intel

-- 
Ville Syrjälä
Intel
