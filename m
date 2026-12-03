Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299825;
	b=hEsVbVstZHurbIPhacSGp9GuIrfwJA/F2UOcr6Xx1IaIB4bhg7/8cU+rOH47X3FXVPj3
	 wz5VJJ4z5VFoYTbn/2OjPe4ph8NF6HIBH6eel4EJQmhRP2gLWpJjY4NJzFh1ksfJYF5hp
	 4B0G3GOT2dRfW1b4vFeQ9jLuw1gkfZ1JHNe9sKVbzXdYTMf7ItNHkqFAR4Df+q6UJpeHe
	 hOPi6Kk8xkcZERKSRwcIae35k6L6Ht70cRYOs6vkSFJnQuKWtg0zyrwUzaGyl9/ZSU5Is
	 IgIH91eiXkeH6f+7sGrc6ZgBWu7nMePxbqx9mJDlLTYHaHlG3n2RlJu+roZzRFmkY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299825;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=G3CWQH6MSymAqgk5ycmC+AYVuxaur8zMU5eHJzRIHH0=;
	b=AL8owTwkIZtIGhcA7UoKDinqS8/QFLPqdUNIwCbrRcWw7P+u+WS147PdwXAhrhlJOs8c
	 b7Xb3hNvvxOl2OpoSFXI/L0MJWwKF/OEPmDE8PUoeOodxm7I5JC+NnsN4BJnMPe9+KSYW
	 m3yPyMZ//JOUicjCVLFbShZHlTfFbrVnHDzVcoPTiwZrCmo6iz3+lcV6WqzXBno0D6Jnp
	 cThxtxAfZy2TLXIKPre2aAWrLfdpUS37paPQfCqjaGVqXVALMEp2WGB6z7E0492ibx0nr
	 5ZYD8il4OzpUIO2sHwAFb1vw/qtHTHaLHov0TFUoJhzAjjk+Nu/71eDItfr1/13xQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="i/JJz0hB";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E952607CF2C;
	Thu,  3 Dec 2026 12:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E952607CF2C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i/JJz0hB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299825; x=1827835825;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=G3CWQH6MSymAqgk5ycmC+AYVuxaur8zMU5eHJzRIHH0=;
  b=i/JJz0hBMGuZIu2CoomJY0pcXUYbJdKVgF+tuAzRk0Lx4Ub1+/QUHqX1
   Oj5TU/3nFjOc2WWACbHJz4FAjZ3S7Aa5LpI/jJcEXC5hOyWvALo8gmAG6
   7K8Zj8WgSP9lsgf9i8HTAq9BA0ejJVJSQWYVDQe8vpSGcZ+8cQmS1vSZ7
   hs7QeE9mWtGNBPRymX9aM7oT67lZV+AQSlNu+iA/w2SDTvvg9SgJAq9tb
   8l4szkHnLTKXZ+MjyGNvZ0U+BYs9C4M4qDXpk1P/4qtr4R1VfQIEAAxRs
   DBwesasfQsUS9Oubfb1inLGi5S18xpUKQQcUU6xIImKeSdoo7WyZW6X3u
   A==;
X-CSE-ConnectionGUID: X56xlyffRJan3QG11VWrpg==
X-CSE-MsgGUID: 1lZlJXCTSdaWgtb+r88ghQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5336253"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5336253"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:10:25 -0800
X-CSE-ConnectionGUID: MmaDiGWwR5yODzhRD+eBLw==
X-CSE-MsgGUID: UWR3N86nSPufKPngxZVT3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13618382"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.113])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:10:20 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 3 Dec 2026 14:10:14 +0200 (EET)
To: Mahir Faisal <mahirfaisalantiq33@gmail.com>
cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, 
    Hans de Goede <hansg@kernel.org>, Gergo Koteles <soyer@irl.hu>, 
    Ike Panhc <ikepanhc@gmail.com>, Andrew Kallmeyer <kallmeyeras@gmail.com>, 
    Eduard Aliman <edialiman20@gmail.com>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/8] platform/x86: ideapad-laptop: Trigger the EC on
 YMC events following Windows behavior
In-Reply-To: <CAGAHqH7ZwT4ymjLnYFM+2YqXDVWbgDV_kSbWQFYL0wHMydTNbA@mail.gmail.com>
Message-ID: <6406fb34-c827-f3d3-de3d-da56d604801f@linux.intel.com>
References: <20261126-ymc-82yl-v3-0-e30842671ec3@rong.moe> <179613667111.15932.13185881523363199742.b4-ty@b4> <CAGAHqH7ZwT4ymjLnYFM+2YqXDVWbgDV_kSbWQFYL0wHMydTNbA@mail.gmail.com>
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

On Thu, 3 Dec 2026, Mahir Faisal wrote:

> Hi Rong and Ilpo,
> I tested the v3 series (patches 1-8/8) on my Lenovo Yoga 7 14IRL8
> (82YL, BIOS LHCN30WW), built as modules on top of Fedora 45's 7.3.6
> kernel, with my userspace workaround disabled and without
> ymc_ec_trigger=1 (relying on the DMI quirk added in patch 7/8).
> 
> - Folding into tablet, tent and stand modes turns off the keyboard
> backlight and disables the keyboard and touchpad; unfolding to laptop
> mode restores all three.
> - Changing the posture during suspend is picked up correctly on
> resume, in both directions (folded during sleep, and unfolded during
> sleep).
> 
> Thanks a lot for working on this!
> 
> Tested-by: Mahir Faisal <mahirfaisalantiq33@gmail.com>

Thanks for testing.

I've added you tag to the commits in the review-ilpo-next branch (except 
for the last change that relates to a different model).

--
 i.

