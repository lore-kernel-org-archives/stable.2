Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258497;
	b=MFfc0bpEyi4PIG6BQqieKo0BsYP4K458sBmONxnLDOJ0tj+8laJmi/5O2g3Pm50AzegT
	 jyFV5Nf7NaAlI9IF8Y/TUkn3Msfj7A9gzscFO9H02ddGLINDcp1A3x9m9hn9UgGdmqwRa
	 73yZqgvtduuM5IFXp76Nf6R2kXq94Am/eClg3OmphNs1qf81Jt8LOHc9dqPvfA6VWqYnX
	 oIYnN7m+joeARssCCUpL/kAVBbyviTwnarXw8teqtxVP79rJfzFc0/wqWIJ36GfEq71HH
	 8eGvuYUCt7wDwL/sgwFFEAf4JSihjA5F+7Strrug85QvqfeLwxR87X1HTpksLDN8AeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258497;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=WPaY4bI9mmVtDL+tH35pQlW6zQBTFrJXGiQPSICmX6E=;
	b=2Jkh5sMqOfMfGlsrtQiKnIoQO2kwVREIIeT78WgI3BRHqDun70PgOiUvXIDFLGXPS2FT
	 uOxqupF9yF4XYJwE3pF9HhD03lckeF7pCblzJlz9KBbQ4YKWJaj4vsoFA+eCxHbrq9azD
	 amH4r/d83tmSqw1Uq3gguKXci3mUb5KfC0gIW2TaGNGjpPPYC7OFvQT68kPqCyxEWp7GK
	 U8whnA9Cc2oZzLHp88eg+HvzPDhsEFzk26M7q9JN15cv1JGur1K12iKClBKkCBmk1O2eb
	 gv6WHUaD9tdNXj+3iFUaeGcnmkaNII/s63c6FIdyCVLTOBO823x+l9/TTy8Pe4w+F+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vr2764s5;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461A5606A327;
	Mon, 14 Dec 2026 14:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vr2764s5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258497; x=1828794497;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=WPaY4bI9mmVtDL+tH35pQlW6zQBTFrJXGiQPSICmX6E=;
  b=Vr2764s5ELTaXktR+WPrCwWx+OvX/NESj4zzCnHkwx8q0SDMY7jyz3iP
   rxdS2hfhpcp0LhkrSHwYI0AHAMAjbUY+yqEp9mMuxABlU0qesNeknh2CJ
   m4OKwjoW4Vp1wZ5msFFbLCoe3eusE0cmpKGX0754vtvOLECsxL8VwJHYM
   KkDBn7ciTkYmXhAKqTKMM/A64uOCFpCzTH/Q9/loMKpLHUy8aiaEQZ/8z
   eXCnQNhBllgCLJhWw4JTSajBNXkJdKbO7AcuIy+fTIunM0YCDKzdgCleY
   8550ZB0Ak1H7hKaQxpW1CRRYaklazTvmRMX311niSuAFmQezhB2stG3CA
   w==;
X-CSE-ConnectionGUID: XDu8jQ4sRsq49CAM4zlrRQ==
X-CSE-MsgGUID: Wju3X36PStW1ZsRnICoCDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6232606"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6232606"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:28:17 -0800
X-CSE-ConnectionGUID: dvSKveUeSPeeHeSZBm1ITQ==
X-CSE-MsgGUID: LdhCUKxnR2mxY4HxScreOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16421469"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 06:28:14 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id BC2059B; Mon, 14 Dec 2026 15:28:13 +0100 (CET)
Date: Mon, 14 Dec 2026 15:28:13 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Andrei Kuchynski <akuchynski@chromium.org>,
	"Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Message-ID: <ax_8_UsjcRtQjQKg@black.igk.intel.com>
References: <20261211104318.898570-1-acelan@gmail.com>
 <CAMMMRMfC=eU570b2zofWPNNaE4oFKpyzhH-oX6r2SdBz2mFOPQ@mail.gmail.com>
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
In-Reply-To: <CAMMMRMfC=eU570b2zofWPNNaE4oFKpyzhH-oX6r2SdBz2mFOPQ@mail.gmail.com>

> > diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> > index cf5d3d2fd17a..ae53c4b0345d 100644
> > --- a/drivers/usb/typec/ucsi/ucsi.c
> > +++ b/drivers/usb/typec/ucsi/ucsi.c
> > @@ -2030,6 +2030,13 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
> >
> >         if (con->wq) {
> >                 mutex_lock(&con->lock);
> > +               /*
> > +                * Clear the cached connected state so that the
> > +                * ucsi_con_mutex_lock() callers (e.g. the DP altmode work)
> > +                * give up instead of spinning while the partner teardown
> > +                * below waits for them in cancel_work_sync().
> > +                */
> > +               clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
> 
> I’m not sure we need this block comment here since the commit message and
> code are already quite clear. Everything else is fine.

I agree. Please drop the comment.

Thanks,

-- 
heikki
