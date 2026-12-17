Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508444;
	b=Idofi7ojg/NiIQ0YryXf3luRykcoqOIpPBLvmfkG5pVZocTOdvdtVi2vVNW9kPfJgD01
	 X7c8oiiM23nG6VlCyZpC0jLiWSlNEjnjn+90xRnnA4aihvoI/sYkXXj2mrFHLwCgDRsBT
	 ZbFj/db8dUayVUG8CilaHEzKzi2N3/kA9R7U0fS9o7zmFka12XB0KiLhFJKn6XbPAiTAc
	 khmVuOoDco6d9OAq98gC2U7Q2JXu/Gb6kirNnV2RP+pbkCse9GRkWlLkhktqQbh/oZZya
	 ZM30HnMcnDemNv984n+aTosWT63BXB5Ps+fVktoES3WnX5cCMpf4JdxYiChstiNS46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mUMt0LdMv647WY6XrkiwrYIdcbXYk2Gs4jUycvqml3s=;
	b=Eh2X1yx4jHh55VvlbsJy1Hjd8r3bL4W4trkJVVkOMOf8FaD61BB4Jf5TPAuqc/jAa8+J
	 +GeZy+1WB0AxrlBLE0TJH+b1HoQGafS8gaSprPcKfW2kyPvzRSuCDKGzVG+wl/MCUeB/y
	 k6bCJuXqvoMbDB7JZslGHWQZ6H8K9yac6pbISslhXFMFKtg9SVCKw1fB/+0uS17BEJbi/
	 k94GO1RzrBWCVSL0OOQJAYVFpoC6qRMJ7XYazJGnLXtkDR0kYVrsMYRbi5Va5wnNEE+gD
	 EgAXo6NubkqHvYLvBBstoBGmpDn9FL9dyXSYeZGAPDIInj/HmI52FwxcWNJ4T9x4/sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jM8ZM0Zn;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D57F606A31D;
	Thu, 17 Dec 2026 11:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D57F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jM8ZM0Zn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797508443; x=1829044443;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=mUMt0LdMv647WY6XrkiwrYIdcbXYk2Gs4jUycvqml3s=;
  b=jM8ZM0ZnZL0LuiSXb0llIRDHvbBw9vjhj8lv8DSF4oSyNRSTumDQEvxR
   ASERoiAdSA805H/k0Mus3QUYclF5N5QQnbuda57vpgkKO7vakYMiEvV32
   6+jvUgaMTbQNJGAvj9zVCzdVpD0Wi6f7AsRDhEWYpgcFny35byYhuIU4v
   2B/lEpvY8FnnRWAzBxJ/8jjRi/tfC5dfo3NtkEUtHWtn8jTExJsIRCwne
   ZoSoOOj27Ef2A58C6aoTR98NHX+LIFbV8MRA1ayRgQElYDU2OyOWFZVtS
   PqjlUTWBfff68CykYMhAcgrPdtaE6l+XyDzjLdlx8EX6ncwgnp2k/Kbo4
   A==;
X-CSE-ConnectionGUID: InUIpvCNSFm6/V6rM5fg7w==
X-CSE-MsgGUID: G9YAbyUtQyaVdiQGucHJjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6764209"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6764209"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:54:03 -0800
X-CSE-ConnectionGUID: NDEhbQuzS0u1oL4CuE1i8w==
X-CSE-MsgGUID: V5CUJJXpSGSFP7u2xo/Niw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17711381"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.185]) ([10.245.245.185])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:54:00 -0800
Message-ID: <c274b1ad-246a-4131-a483-7f7e53454cfd@linux.intel.com>
Date: Thu, 17 Dec 2026 13:53:57 +0200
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
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
To: Mario Limonciello <mario.limonciello@amd.com>,
 Mathias Nyman <mathias.nyman@intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Augusto Caringi <acaringi@redhat.com>,
 rishabh.jain1198@gmail.com, McKenna Fan <blue_sun@tuta.io>,
 Quinn Schive <quinnschive@hotmail.com>, Bruno Filipe <bmilreu@gmail.com>,
 Maciej Zonski <me@zonni.pl>, stable@vger.kernel.org,
 Philipp Plocke <philipp.plocke@delta4.net>
References: <20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 17:57, Mario Limonciello wrote:
> This has caused some unexplainable cases that the system warm
> resets from S5.
> 
> This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.
> 
> Cc: stable@vger.kernel.org
> Reported-by: Philipp Plocke <philipp.plocke@delta4.net>
> Closes: https://lore.kernel.org/linux-usb/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
> Reported-by: Augusto Caringi <acaringi@redhat.com>
> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596433
> Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Acked-by: Mathias Nyman <mathias.nyman@linux.intel.com>

Root cause still unclear after several attempts to figure it out.
Better to revert it, and debug it with more time.

Thanks
Mathias
