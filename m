Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418483;
	b=kXR7QKGS3+BxginjJUkioh23By/ZDXEaSxnDSko1ZrFw5gAJ5DudNSUShVBnqnNsvSJq
	 U6cFxYLA4ekXWt0EtDe+XpCxkLaag7tUesR6Dskpv2DCCYQgwe+S8dCsTtzMYUVp34TGk
	 F0Btt2EvfZsB3hCLZC96wWQ0Dkl+v7YMJGGykC736t/guLu8ExyEF9HDa4aBmd4j/+8UD
	 yBQPeihGJ0bW6rLW0h+IP8KLEBq0n66T9GoyYaroi8PNQNqthFMON6+rLWAhfhc5eO28L
	 jRKYCArbBnaa/IcbQo0omZURvYCCnucE0YJn4VOROjLIoDNIlva/eD2Jh35Qy1ZdQQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418483;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Stlij9pKQRem+DXng6fWvrU0mBimBQeGlTBNVGq8XvQ=;
	b=dPP9/IDhTkJlFh6oBqsln8cuEi+6+hAlVWqWi1plsSJi0Eyc3soGL5DnbR1BQ5XMEPNP
	 TtCN3O7W7Onnx8HVSz2huGVVQ99LBop5RHbbXV0MDnv3Y3DImSDRZKuP2jt4NGGg+Df+P
	 DCq1UVfwT8hgYnIqNnBRtQ28hWuZ9a4iSwDgaifsvao+sqyVTLwdvv2BmRz3XmWjHLdMK
	 XFKQ4ZCo9ZQi+lKuotxECnEFXAEY0E6/MiUfPQujgfJXilgHArD0A+ZK9JOpxXAgnTb8T
	 3JuipH++gFyQ6mNsau5QnUJ/2DvCEWXPipeNSfrptRDP/2BjCzkokl2D2ql2BWSqjhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GHrneJg0;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68001606A32F;
	Fri,  4 Dec 2026 21:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68001606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GHrneJg0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796418482; x=1827954482;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BcIoIqDgDIB47sxjAIvnQUTTTgJF2HM2WfUpO2VW+qw=;
  b=GHrneJg0yZriwE9Rk6IIccZ7YArNV4c0eOsPwAXFXdy7NWcK19OTJMss
   lpzFPR/MNwR42UHBJ3HGX7HsXgAfSv8hTQyLHMsdxtHrbXN60fVniyuJP
   9OQcge+DEyR2Lnm9nfQF0MWQJYevxXrRy/1gNztPWuxkVzkulBZNRtVwW
   bjNPXitn0UqwsNDoAHevKPNzRqJdbRZGzxA3XQAaNRYwj5je9HXLkYygP
   1Ydr2rjbH2KZBanAlO3t9qN2cokuPXgA2jgGxrWI2EWTNWXYnaasSD1+a
   aK/HpIr2yxtSPhx6tBvkx3v/XXDsNM7B9X1sqJpV0jBBusZ+GKq42T68O
   g==;
X-CSE-ConnectionGUID: me72TMsqR7ywpYKDZ0Y21w==
X-CSE-MsgGUID: Xi1kdTiWRSyxmmWkjWZC2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="21109"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="21109"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:08:01 -0800
X-CSE-ConnectionGUID: ndOza6EcQjiILiGF6SGFjg==
X-CSE-MsgGUID: Mq7i+qpIQHme0DFJvulqqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14067397"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:07:59 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 251E111FC1B;
	Fri, 04 Dec 2026 23:07:57 +0200 (EET)
Date: Fri, 4 Dec 2026 23:07:57 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Israel Cepeda <israel.a.cepeda.lopez@intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] i2c: usbio: Validate full reply length in
 split-read loop
Message-ID: <axMrrfv3E0NOFdWj@kekkonen.localdomain>
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-8-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203183214.1939736-8-lee@kernel.org>

On Thu, Dec 03, 2026 at 06:31:11PM +0000, Lee Jones wrote:
> In usbio_i2c_read(), the split-read loop checks only whether
> usbio_bulk_msg() returned a negative error code before copying rxchunk
> bytes from rbuf->data into msg->buf.  On a short USB bulk reply, stale
> bytes remaining in the reused i2c->rwbuf buffer are copied into
> msg->buf and leaked to callers.
> 
> Validate that usbio_bulk_msg() returns exactly sizeof(*rbuf) + rxchunk,
> matching the non-split path.
> 
> Fixes: daf161343a39 ("i2c: Add Intel USBIO I2C driver")
> Closes: https://sashiko.dev/#/bug/linux-68c6624e-612b-4fc9-94f7-ecb3df8ff838
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Sakari Ailus <sakari.ailus@linux.intel.com>

-- 
Sakari Ailus
