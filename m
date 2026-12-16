Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429919;
	b=QFBM/TzHFjRlRyryT/9cE7H4f1X4l+avA8zlEaDXtzgj/hQixgZpG7e3+YOm+wGMkgd7
	 7pwQQj9VwGxSFSqCmzRWDnAmRbbf+6e56FUXRXHC97rxZVLQIRAnoNDKJl/+o66IQDCRM
	 Yubk33tOaK4Tij1MRvYtmexrrc5p8j4J8VgjNR/AUR8aF4HiYqKprQfT1TjwbS3vJtyVx
	 +gWJLw509ZHphaKdj3JjSWe56Najl0WSF0VWozD9D2Ny4dyGlHT3+nK63LPcAzDpFqzmc
	 lc1R/CtqSNg0I/Cm0hk6QhBZOZd/mmwuXzLW/RoABHQIbXlCVFIItstJMaTv6mQ7MWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429919;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fLtgZxLZHdhcW3Vf/aaGfKsFVsTSlEp91efR1I+fSek=;
	b=AN3CUGS/UuOJZBd27ZAlr+xSsBrtUjHrr/c053iuPKGKUHNnZ6QC71y6ZNzi6RKfo/RU
	 k4Cr/A59Zgb4r5nilOPewVU+Ng3hAlXnFfv393fsn6xkBJAqAHdvZhbjqRxwkRR46qc8L
	 1Ns1iNxSt2LMUEwRYC1AndaojZQQuMJk4V+401HTGp++q9HQIo3D3uxQT+O8L3U0LEKX4
	 DdaA9tb+p8Xz47jnixrjMPVcsP2yrB0h+rr724cgn1pIag39Ni4VE1lUHgLBpqGxorOWL
	 8jL93O9q2cX3fdTZ58GxTvKvsDB0mb+ppczA0+gaUKrhU/t4FpCxq6NLHwxDoJjAxmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=McOkYm2+;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5983606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5983606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=McOkYm2+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797429918; x=1828965918;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version:content-transfer-encoding;
  bh=fLtgZxLZHdhcW3Vf/aaGfKsFVsTSlEp91efR1I+fSek=;
  b=McOkYm2+NMe3N3g5CYSix/y6NWsFhlB5S4zuzbYM2ulpoQ/rD1IsEHM1
   X5EMFnLrqu+oHgVuaQttFFQC7dbqgN4xYwnPvIhzf8FQ9M5X260i8MK6F
   Vt0s/y0xOOd0fRtPK1+YjCk6z9HQJp3Enz4vWkd/2F7nsmmXOWAqxuP3o
   2OuuN+JTcBaK1j3CLQgFXPBS7/gGBU4/JhaCnAqC9jCcmRU5flpGjZK97
   lseM1hpiMf8BaiXj8nW6Al1ft7oXx4GyPnFpTm4DvAXnspyCxp1v6zaHH
   0E3raeo1lN0s4/ZqA8vS4MjzcIAYSa2rj2ryo7GEZzWH4JnveLTA8iV3p
   A==;
X-CSE-ConnectionGUID: dr9XN7kgQvOIxEZVkjqGNQ==
X-CSE-MsgGUID: 0XYA8WnTRQ2QH/wPDh8WJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6647959"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6647959"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:05:17 -0800
X-CSE-ConnectionGUID: fmq9FGhxThuEX+EK3yq1MA==
X-CSE-MsgGUID: HxP5ZdxtRhy9kjlyjlRfzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17573898"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.20])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:05:16 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, Mateusz =?utf-8?Q?Jo=C5=84czyk?=
 <mat.jonczyk@o2.pl>, "Barry K.
 Nathan" <barryn@pobox.com>, Holger Raschke <hraschke@freenet.de>
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
In-Reply-To: <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Date: Wed, 16 Dec 2026 16:05:13 +0200
Message-ID: <d5a051ce65e11e1f993e2870719bdefeae212591@intel.com>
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
Content-Transfer-Encoding: quoted-printable

On Mon, 07 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> Apparently most (all?) SKL/derivative systems come back from
> S3 with DPLL0 enabled and locked but without the override bit
> being set.
>
> Suppress the WARN for the missing override bit but proceed to
> sanitize DPLL0 to make sure it's in a state we want. During
> boot the GOP does set the override bit correctly, so the
> sanitization doesn't kick in there.
>
> So far this behavior has been observed on HP 17-by0001nw,
> Dell Latitude 7480/7490, Lenovo ThinkPad T14 Gen 1, and
> NUC7i5BNH.
>
> v2: Only suppress the WARN, not the sanitization
>
> Cc: stable@vger.kernel.org
> Reported-by: Mateusz Jo=C5=84czyk <mat.jonczyk@o2.pl>
> Reported-by: Barry K. Nathan <barryn@pobox.com>
> Reported-by: Holger Raschke <hraschke@freenet.de>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
> Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitizat=
ion")
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

Acked-by: Jani Nikula <jani.nikula@intel.com>

> ---
> I decided that since this only happens during S3 resume that it's
> probably better to keep the sanitization and just skip the WARN.
>
> It also looks like this might be how it works on all SKL/derivative
> systems. In addition to the already reported machines I dug up a
> few KBLs locally and also saw the problem there. Sadly someone has
> removed all suspend tests from the CI BAT runs so we're not
> catching any of this in CI :(
>
>  drivers/gpu/drm/i915/display/intel_cdclk.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_cdclk.c b/drivers/gpu/drm=
/i915/display/intel_cdclk.c
> index 5d50f0e3b0df..9e969ac9c7fc 100644
> --- a/drivers/gpu/drm/i915/display/intel_cdclk.c
> +++ b/drivers/gpu/drm/i915/display/intel_cdclk.c
> @@ -1020,12 +1020,20 @@ static void skl_dpll0_update(struct intel_display=
 *display,
>  	val =3D intel_de_read(display, DPLL_CTRL1);
>=20=20
>  	if (drm_WARN_ON(display->drm,
> -			(val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> -				DPLL_CTRL1_SSC(SKL_DPLL0) |
> -				DPLL_CTRL1_OVERRIDE(SKL_DPLL0))) !=3D
> -			DPLL_CTRL1_OVERRIDE(SKL_DPLL0)))
> +			val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> +			       DPLL_CTRL1_SSC(SKL_DPLL0))))
>  		return;
>=20=20
> +	/*
> +	 * On most (all?) systems DPLL0 gets enabled without
> +	 * DPLL_CTRL1_OVERRIDE being set during S3 resume.
> +	 * Don't WARN about a DPLL_CTRL1_OVERRIDE mismatch.
> +	 */
> +	if ((val & DPLL_CTRL1_OVERRIDE(SKL_DPLL0)) =3D=3D 0) {
> +		drm_dbg_kms(display->drm, "DPLL0 override bit not set\n");
> +		return;
> +	}
> +
>  	switch (val & DPLL_CTRL1_LINK_RATE_MASK(SKL_DPLL0)) {
>  	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_810, SKL_DPLL0):
>  	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_1350, SKL_DPLL0):

--=20
Jani Nikula, Intel
