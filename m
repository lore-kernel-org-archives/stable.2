Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745955;
	b=y6yhU/9Rp05ti3vIWr3WK9Ygs+WWFwU3cCJU5VFXu/BmHAmDGmsTysGN6i08RuRd730y
	 Voj9/2ERfN48y9xTV6I6hz9e+BeJjIQxY80EfRZJfWqAHHamgJV9K+xMZ7t9glxg003pu
	 nC7ImhCUZyxWnWj7hBqcJhj1nqAm+1EGsbTqKk1RyatqL4BwOr+FJ30aQlMy7kX+DwL53
	 ijikphwH/CiH12vD1zpCElhhzBkciZ5ozQPQZrwyW19vQPRub+86mIHCz+CkOQ/wyuFvh
	 J5MMuZDGc7QpRUJ+sXSGELtWCu2spKq8Emr2PTMXUx9aikQI1ZwRA8CSPbqzCxVBwiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745955;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=S7zEDKy6FMN4UsD+B09XTJpdgj+gxgSssTLsJORv5Zk=;
	b=zwsHxA4Cp674eae1AwSyZGSxmSftB9KinBetIZOnyY7dBwZMgeYMjCvL01B+BYaeafj8
	 4E7KXryQkXaNuuTYx+0wwMWWxliNPt3e4vEp+lQwkOvwZuKSxP86cwuNJIeLmIKGdp7rn
	 7SKq6H+XRemqLI8uZLWJL/BIyDcsJSu4FljQ/xO0Ly0ws/40hF1LxU4KMge7YhHk9xTXs
	 rCg3L8q6MITZPily8owg+SQFOmCpT+ecy4md5juPvBTIB9qFobg02G3gZ67M8SPPBLA0V
	 3LiTD49JXSN8o68W9iOZmn+yy3Bm6YvO2I7uuW0cHxoueB4ZxGk8LB+f3gjFZpSo66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CxS4pnkg;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F26606A68B;
	Tue,  8 Dec 2026 16:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F26606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CxS4pnkg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796745955; x=1828281955;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=S7zEDKy6FMN4UsD+B09XTJpdgj+gxgSssTLsJORv5Zk=;
  b=CxS4pnkgOUELGSytAVr6kXzPhbAzZzmUmgaSlXGC2VcXELnGMooUONmp
   u7P48Lq8emhus39SfYUAZcumtAW+cgAcTbw6uo7vJXmtcsZ1R8pKt931t
   C79PUVAAa7sTCTsMsHdDetN6v20ezOYxQqkzhn6AMMp8AFmafUGh662ad
   PoswTj8AdiCWnpyG7Wm60Lkj31LecDLcfUiMvCUyb4GvockSJ47+3M5GK
   SQOeInId71H5pZrhq3JHrQgjhe02Trb7XOkNiaW/UQcUYQC8J6M/qRDq2
   aL/QzqYa5+JEtU657N0HKCoIRDZbd5oFpeGZ3uK5FDsZlrE3Qgi0eGI1T
   g==;
X-CSE-ConnectionGUID: 1Rtb0rjISROWkO26pFMXqg==
X-CSE-MsgGUID: qzL+tZukRWSyvGLRt7ykPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5592984"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5592984"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:05:54 -0800
X-CSE-ConnectionGUID: qbrV/e3oTX6kmI0v0mtH0A==
X-CSE-MsgGUID: uLEIkg9zSlSX1warjgJDeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15507268"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:05:42 -0800
Date: Tue, 8 Dec 2026 18:05:39 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Message-ID: <axgq02IlktwgpCXJ@ashevche-desk.local>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <axFcB-FEomsVgqOe@ashevche-desk.local>
 <76b37401fb46d112333b5490740b6dd1@gmail.com>
 <axKJp_fpNEW4ij9G@ashevche-desk.local>
 <amlntvtunhlr72l7j54u757p5pwmwa5fr3axgtfoh5xyzhw34s@kk4mxv4rosy6>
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
In-Reply-To: <amlntvtunhlr72l7j54u757p5pwmwa5fr3axgtfoh5xyzhw34s@kk4mxv4rosy6>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 03:42:22PM +0100, Bartosz Golaszewski wrote:
> On Fri, Dec 04, 2026 at 11:36:39AM +0200, Andy Shevchenko wrote:
> > On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
> > > On Thu, Dec 03, 2026 at 02:09:43PM +0200, Andy Shevchenko wrote:
> > > > On Wed, Dec 02, 2026 at 10:45:45PM -0800, Dmitry Torokhov wrote:

...

> > > > > Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
> > > > > gpio_chip.fwnode was added in commit 990f6756bb64, making
> > > > > gpio_chip.fwnode the direct mechanism for passing a firmware node to
> > > > > gpiolib. Leaving the platform device's of_node unset also keeps its
> > > > > uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
> > > > > conflicts on rebind.
> > > >
> > > > I'm not sure how it's possible. If you look at the Git history you can
> > > > see that 990f6756bb64 was the first one followed by 6dbe6c07f94f.
> > > 
> > > I compared author dates instead of commit dates. When you wrote
> > > 6dbe6c07f94f on Dec 6, Bart had not written 990f6756bb64 yet (Dec 13),
> > > even though he applied his first on Dec 17, so the timeline still makes
> > > sense.
> > 
> > It's not true. The "gpiolib: allow to specify the firmware node in struct
> > gpio_chip" comes from v11 (sic!) of the series, which was started some time
> > before my change. I think the verb 'written' is misused here. The date of
> > the commit does not give a comprehensive information.
> > 
> > Whatever, this is cover letter and I don't think Bart uses `b4 shazam -M`,
> > otherwise the paragraph in question should be dropped or rephrased.
> 
> Why would I use -M with b4 shazam in most cases??

Where did I say "most cases"? I said that *if* you use `b4 shazam -M` (or -H)
then the cover letter become a merge commit message where the paragraph in
question has not to be present.

-- 
With Best Regards,
Andy Shevchenko


