Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947514;
	b=l1H/2nxn5WmjilKXPbzGLQUCwWLK8yl7nvN6OuciYiGV92aM78NG5kQdLj+rvPQZnsHo
	 Ozw0rQRkGikv6RpdD4VcXNlRznInWKcf6+GzjLOetUX6KnU/luymWptZn1nl+dM3Kkba8
	 ukD0HH8iOsmrx3TQWx4ZcCtvtxt2xE6RUDPe2NdwJ6KqM+Ib+3rLwRsfss2dxB/XttJlv
	 Vg0a7K0P+bf25i2lMTuzHoXMpHb86R6h1LpsTu7UnCfwlhZ1HJtctyM6xmfcJfgOTQtJs
	 a9hkagv0/CZOVHa4bLmFXbmt8qBXa9elk2KL2KT+t+vfWDkcMSnuqDuCok+6+wTQ7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=7C4/96qwMwDA4V3iqrbIU3VBWcVBkytFjuzQ3UfFCl0=;
	b=mJZjsisRwtVgCFCEMK9vh+EadUlDyHBtwMtF55hDFB+k3M0PQfg3sogLurp47lE/LKsL
	 fXEXPjGlubY6Z0eU5bHMilME/Fn4i3cPNrJ5lxZYfkLWDrqr+DAKRrjbjnKGpppaikqiz
	 9RmcZ9hdI9eId1lN7yI3blIryAMKfXId6UPectUIIGD+vpb/rlmjVLRyAllUwbRmnNtcu
	 QjWXtqqFb7iJ5VPAh2aGeHx0NGRpDfd1Ymvn/l3wKjPWwK4h6vSrYdGhmgvf+UBg5znOT
	 QIge/GA7QZ0B55HTnNW9TfArzhFI0pmIefz8SwC2KSgnThIjDJV1P3toIhRoUs4mIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HQ51KxoV;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB20606A33C;
	Tue, 22 Dec 2026 13:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB20606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HQ51KxoV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797947514; x=1829483514;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=7C4/96qwMwDA4V3iqrbIU3VBWcVBkytFjuzQ3UfFCl0=;
  b=HQ51KxoV8qNvZzDTmj0pp5+M0PBorHe7z9rF6T5FW4s0JMJejhJHXL1g
   1DN4XBaagBQDT3T7+gFoBQgyxNeXigTKKWzQsavTT26+qU1iD6uj1HvuE
   74KslEr3anvGdaaE98WCtCk+Fe8peTjbSRBK4J1KjI5QdAePkdxYMsycj
   R41FecB2nwF+LlTF7qmgYvTpeiJOos7jjbhSpDOR7HJBz47f3WJkbT6g2
   XMXQ1kR86kEDZdXU5LFTF5m71jifsaR9JQhHZeCnm8kbpirec2LVCHL+e
   uy3PdNd0AoIjLZO3WO7xHKDWLq3w8GyM94Oi+2rJFFrMhuyKry36ddG+F
   Q==;
X-CSE-ConnectionGUID: fus8ClmmR3a14LLVhChK+Q==
X-CSE-MsgGUID: Jq2oYwdQQnu1MwZ0tsaqyg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7054772"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7054772"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:51:53 -0800
X-CSE-ConnectionGUID: tp1pTfhFRSm2RoC3yVwFpA==
X-CSE-MsgGUID: WUh59xMkQKKqBy6I0Nwq+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18938666"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 22 Dec 2026 05:51:52 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 0E11C9B; Tue, 22 Dec 2026 14:51:51 +0100 (CET)
Date: Tue, 22 Dec 2026 14:51:51 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayqAdy3n4ja5jHew@black.igk.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>

Hi Andy,

On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> Some firmware leaves the GpioInt() pad of an I²C connected device, such
> as a touchpad, configured in Direct IRQ mode, i.e. routed directly to
> the IO-APIC line used by the LPSS I²C host controller. Until the consumer
> driver reconfigures the pad, the idle level on it is seen as an asserted
> interrupt that none of the LPSS child device drivers claims. When the
> consumer driver probes late enough, the kernel detects an interrupt storm
> and disables the line, which leaves the I²C host controller, and hence
> the touchpad, non-functional.
> 
> Before the commit 9140ce47872b ("idma64: Don't try to serve interrupts
> when device is powered off") the problem was hidden by the idma64 driver
> that blindly claimed all interrupts on the line.
> 
> Work around this by registering a dummy shared IRQ handler for the LPSS
> I²C host controllers before adding the MFD child devices, so the line is
> never disabled. All of the faulty cases observed so far are with I²C
> connected devices, hence limit it to the I²C host controllers.

Instead of working around the problem like this, why not just disable
the Direct IRQ mode with the pads used as GpioInt()?

Thanks,

-- 
heikki
