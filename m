Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408693;
	b=KnSOooOTyytkN1z9pxFxgp2qgau8pfGgrmlIRITX7tnzxqihCJWu4wf0ET6xfJ0BcgKi
	 hRMr/E1r3sPibzy61XCaOQsUN6uMVJ8L0suJSAZCYnQWVnk1i2rlfMUtzhdjziCmd6Bgn
	 fR0SnfUTUN05l+Wt66kc18JYf2BPWPJAYhSMxwA2KqjsF5ggn00hvLrf8EtnS4/+jevYs
	 Mv7vBnyWvYCXpipl1rNxOTJgVmu62hHAjbFLUrSCFmZCJCSir1RiYJJUxQZKvT8WE5P/7
	 l7zLyJvmZ8X+cj7eG+nuSUl8wDzWZjV82fbOwiB8oaR/igG6RAeN0WXYsRn9K9vyNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SE0cJp8FQsxqIGekKFxXbCgNuKotlar9DZlUHl0xvY4=;
	b=uRxmQk33Nu/MzmjQwS0lO8Y7GNsF5F3ico9uREmPZDoPR3Cbzbgg8vBt6leQlZf1Ub1k
	 V6CDezowb2l043IDJ+5JW2z5T6d/1OS8rSo6iQfmvYQLnc5vMmSWHgc9bLWz6xh0hCKso
	 5/wTsEK7f9o8UpIgGCbyrPyldkgfV/XwF03+RJF6pOegUUCG0MsvxnQdXWAd4/70G1USc
	 SnDQfYsEWMGnCW0V2GGPo5oiq0zpaVPK6Ql2z9/nYD1YTBQ82yMyB7g7iuuFz6MN+iUsE
	 yaq8mDAqtD+rpyOxA/F4GOwM4PYQb5ys8BDpqEFTDEuyySRyOvIknHEl6ySpDgvpDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WVJDCYXz;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019B6606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WVJDCYXz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408693; x=1828944693;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=SE0cJp8FQsxqIGekKFxXbCgNuKotlar9DZlUHl0xvY4=;
  b=WVJDCYXz79TiolcOJYaV+K1Dia3jOU04Z7mU9GpreUw/uLBjKnkcYd/I
   9U1vYGOSzXq8d5L9kDyvA4Tb50CEoZ7fKnQLu/ydwPVvXkiFj9BV3+udw
   odgnlsqnR0vRPIVEPIHB2B2oAzz0PWLhfYyd7jQHZMS+/b2PX9nfQ07zH
   M8wOT0q5qRbiNbMICJAB4j5lIQG8g58vujLyzCYDz0GarlzywRzISU79d
   MHMBhQ3uZgBYOtdt744BQxINu+xhS5IHMsBeu5sOJ3SlTGg3O+EOM8aLT
   w6yxAv4OjNJo8Xze4eUesAVyR128BkvQqSbd1jpYVltEZElIHABrA9FmL
   w==;
X-CSE-ConnectionGUID: USpwU3ULSleXzLT8l5/+9Q==
X-CSE-MsgGUID: JUdu8mLPQROKmSqkWjRaGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6509260"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6509260"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:11:33 -0800
X-CSE-ConnectionGUID: PoNl93HzSoKo9qMRjtJ9pA==
X-CSE-MsgGUID: PWI/caGKQMiCzZm2zPhjAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17761615"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:11:29 -0800
Message-ID: <d0fe7546-7b69-4e11-b065-5ffe51879fc3@intel.com>
Date: Wed, 16 Dec 2026 16:11:26 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "nik.borisov@suse.com" <nik.borisov@suse.com>,
 "x86@kernel.org" <x86@kernel.org>
Cc: "mingo@kernel.org" <mingo@kernel.org>, "kees@kernel.org"
 <kees@kernel.org>, "gregkh@linuxfoundation.org"
 <gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>,
 "kas@kernel.org" <kas@kernel.org>,
 "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
 "naveen@kernel.org" <naveen@kernel.org>,
 "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
 "arnd@arndb.de" <arnd@arndb.de>, "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
 <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
 <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
 <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/2026 9:56 AM, Edgecombe, Rick P wrote:
>> Unfortunately this is not the end of the story as the following cases
>> allow for a CoCo guest to cause a violation:
> We need to explain what the violation is. I think Xiaoyao was going to propose
> some verbiage.

I'm sharing some info of TDX Connect with regard to access to (private) MMIO via
/dev/mem

Currently, no matter the access via /dev/mem is by read()/write() or mmap(), the
kernel creates the private mapping for the access.

For TDX Connect capable device, it can be either private or shared, depending on
whether the guest binds the device to the TDX guest TSM driver and accepts it.
Then for the private access via /dev/mem, there is problem if the MMIO is not
accepted by the guest. It's likely the guest will hang in infinite VM EXIT to
the host VMM or just killed by the host VMM on the VM EXIT, because the host VMM
cannot help anything.

Enabling CONFIG_IO_STRICT_DEVMEM cannot prevent the access to iomem via
/dev/mem, because it also needs IORESOURCE_BUSY to make the iomem exclusive,
i.e., no-accessible to /dev/mem

Changing to map iomem as shared if the access is via /dev/mem doesn't work
either. Because then the /dev/mem access to already accepted private MMIO causes
problem.

So the implementation like this patch to disallow the /dev/mem for TDX guest
looks a good fit to address the iomem access issues too.


