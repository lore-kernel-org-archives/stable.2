Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062068;
	b=pWPM35PvMvBdJk9O3bERsI7UFVqWxR4GaVfxrCOuoPWOsCWqsbquD9v1lwKuNVD0PrxC
	 ymmZcWvganIjzwMbh46PxLXkY09XePZKzx8jCiY5WcXLR7YvnlDZ43oIFSE1pjQaZslt8
	 QsTq4rbJPaoTrtaUQ7foWAzKOrdqeZsR8Aas/SsAQagJluM8CS57T/pyLEfdFiDjpg8yC
	 3JQ6pnbBYplqt4WA3aXSeiBpAVLkuobbkhig6XZxag9E1CXbFOQflrcOOzWq/3dBQZ7iW
	 21prFvNLdg06MrBOaf2zoV2NbvfwrHtm5ni5Oodsdw009nyZNOkFHRNWRqNGf5x6FwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062068;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ISWRH6XO6rOU1I3Qn0cGIXwa9j0zxaeGr0h7loWXDV4=;
	b=R3jXbVOq68She4/U3TPm/oLFSSbFR6wga3yLY9qmLwOcOq7jslyfVxaFCp93CCNZuDrt
	 ZiksIR4BYDAXy4W8dZD5WFJn21iSrFxFlc5Yq/uXxCRm8yceKIYWfpo+svY1RO49yhC0A
	 Txu6NvMniWm4bvlEjz+lO7O/lzOGbUeyio3o/kmOp8PkTuOHzNz2YdG6szH3gG2sV99rj
	 lv/xaSNvWgNofYRGZXR/J+WXDRUxAGm32Bh1Md1h7VuWWPDvPK/2OJrNe4721YCcDatHq
	 JSyYQo0eHHCpghoA5NFy6c9uyR0YnI2xwRxajmIRjz8nFb/DGAdp0wE0rb0WlkpvH1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="M/sAkR5W";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79802606A31C;
	Mon, 30 Nov 2026 18:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79802606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/sAkR5W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796062068; x=1827598068;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ISWRH6XO6rOU1I3Qn0cGIXwa9j0zxaeGr0h7loWXDV4=;
  b=M/sAkR5WCg8FaSmpezm3bVZcD84l8HJ/cxIc01dEPSutXWA3+GbKSrkJ
   QS9QBxQ4baIJBb5NnRL4//Emp7Esph8iJGfvdE+ksqlL4qIqA8XJVvGi0
   dYOumDunnPb3IPgkD5iy2jfDbJf8XTGtOXHF+1hgdNl+WuGALsYL24Vs9
   OJDqAINqZbb5HY6sYw3vmX6oyIHDys0YhPppR0iWxHwAhb0QdSiaOt1Gq
   9qPoHXegC5ntmCiuweEqQnB6+pKsFwRx95mhDCnTpCrZCnYCWqwI+QCxm
   HbYrMR97YsR/WcM75HFt+ZtbPvu2z26fkopbmqfbSGgkhJeZ/doXjiWU7
   Q==;
X-CSE-ConnectionGUID: d0Ppw26FRIiccrGLHUzTUw==
X-CSE-MsgGUID: fEAe0/QPT4q7bFVq6ajQTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4821403"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4821403"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 10:07:47 -0800
X-CSE-ConnectionGUID: hSZ5HpLWRdeM1imXbsHchg==
X-CSE-MsgGUID: PnDS8TIqR+Wj3/KCGK+PBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12894284"
Received: from cooperst-gp92.amr.corp.intel.com (HELO [10.125.110.218]) ([10.125.110.218])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 10:07:47 -0800
Message-ID: <9e0508a5-5718-49ed-9552-1e3f407f5754@intel.com>
Date: Mon, 30 Nov 2026 11:07:44 -0700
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
Subject: Re: [PATCH v2] ntb: ntb_tool: accept hexadecimal addresses in
 peer_mw_trans again
To: =?UTF-8?Q?O=C4=9Fuzhan_Kaynak?= <kaynak.oguzhan0@gmail.com>,
 Koichiro Den <den@valinux.co.jp>
Cc: Jon Mason <jdmason@kudzu.us>, Allen Hubbe <allenbh@gmail.com>,
 ntb@lists.linux.dev, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev, yangqixiao <yangqixiao@inspur.com>,
 stable@vger.kernel.org
References: <20261127154157.3541-1-kaynak.oguzhan0@gmail.com>
 <aw1hCuLuy095Js8m@z790sl>
 <CAAKAQ7LG8hws9tFJpyvxqhC06VOWvfMES+Vp+mDPV=uBkLWEfA@mail.gmail.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <CAAKAQ7LG8hws9tFJpyvxqhC06VOWvfMES+Vp+mDPV=uBkLWEfA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 11/30/26 9:02 AM, Oğuzhan Kaynak wrote:
> On Sun, Nov 30, 2026, Koichiro Den wrote:
>> With v2, "0x1000:0x1000" now just clears the MW and returns success.
>> Shouldn't that only happen when the whole size field really represents zero
>> (e.g. "0x1000:0")?
> 
> Yes, the size is still parsed with %zu there, which stops at the 'x'.
> 
>> My first thought was to use kstrtou64(.., 0, ..) for both fields. But should
>> "010" mean 8 or 10? Looking into it, it seems that "010:010" was (8, 8) before
>> 21fbdc4d0b1e, is (10, 10) on mainline, and would be (8, 10) with v2.. :(
>>
>> I think the choice of base is the maintainer's call, but AFAIC it would be nice
>> to document whichever rule we settle on.
> 
> Thanks, good catch. Unless Jon prefers otherwise, I'd use base 0 for both
> fields in v3 (kstrtou64() for the address, kstrtoul() for the size): that
> is what "%lli:%zi" did before 21fbdc4d0b1e, so "010:010" would be (8, 8)
> again, and it matches every other number ntb_tool parses (kstrto*() with
> base 0, or %lli). Trailing garbage would be rejected in both fields, so
> "0x1000:0x1000" maps 0x1000 bytes and only a real zero unmaps, and I'd
> document the rule next to the usage example at the top of ntb_tool.c.
> 
> I'll send v3 in a couple of days if there are no objections.

Sounds good to me. Thanks for documenting.

> 
> Best regards,
> Oguzhan

