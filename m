Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258798;
	b=K5qozXbyMckE7nBRft/hrr7AEvmW73lkaimCFmu/RY8mNjcjYCDAnceficv7dRz6e/UY
	 8uaBs+xlMDG9la96BqKj7hBqGLDK/BdCC3GoVkLZTDKQDcJQ5ljmjuvrYdPCkS+E5MrjK
	 FUuQR7naxrpWnTx9DG0eNi41Ge+GWZ2d7jTxw+vDPXXwlfDPJ/sH2GF1Khq33o0FIjMOt
	 TBWdwNAiI5O8Y/1pFSLATDBCpnnLFh5+NkysOy9fzlBQ9GHs84vRcNgKmU5/3z+kS49v3
	 R3hNwton6hKuTK4L0QZviLSfrWlKZrQL2BqeKtS8QsH5+eCCznTIQJQmfKXHs5X9VSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258798;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KMKu82Qy+SkRnE01Wx4sVhSgrWEABqwUAG2OXX6KQ+s=;
	b=0fsvV5O517bqv7p/RPVDut5WQ7uLlupISTgl/UggAg7n95ufc5zGsRxXXaysU3JQlOx1
	 ulROI+ZJm4JzEoz35XJWwHoYkArAbXuJBxyJKGVzJEkQHSYTMkHFctAjuAWAgqSApMyRx
	 05A2WxfjiNMbKtg/R8+eIRr434P+26NzoKZLiVMX4GRMngedLV4xeACWq2Hj6QuxqhNGc
	 E/R0we49SD1lsDijRcaQyrQ5GfmumEmkDzkZWj2vr8irRn8lGEgqfqGaRz19OOoCS21gK
	 i7maxRFTgDcUOSvIBGUoIkZRy3ensJqVHLXLR9w97BJ0ASmNF8J9mOJMeMNXE6ApJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uq76JPB1;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22D8606A684
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22D8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uq76JPB1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258798; x=1828794798;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=KMKu82Qy+SkRnE01Wx4sVhSgrWEABqwUAG2OXX6KQ+s=;
  b=Uq76JPB15cUrGfKemrfNHpeTSt6tjhZdHkZcnc9wo9vpoFsWtNTnOZ5M
   dPIujGUvNFPtwpSJpQggusS2ltgEQ+p710+d5SYyxCkzSS7DoGxrL/jvb
   7kRAPcfzUMOSDux3VwHDegIKjGwRbcHHUYwN0oEfPIrZVZj7lviUXkP7G
   vw2kPa/6PBDAl5ibjXwdWf9XJVJ9BnOg5wY1f6O1xAsaXz/b+k0ZbzT1g
   eftRnu15MUsBWUKyoY6i9KItYP6cksqwCV780YSSLJFsM7lmEEz3XCddE
   c/HeGFCZrXyU2sEbRIOGvYEvv7Q8GlMtV1BUJg/7iOrrODSfzs++YFI4M
   w==;
X-CSE-ConnectionGUID: RncVB4tQSVibsLuy93J0FQ==
X-CSE-MsgGUID: 5c+NFIptR7SkSnEmBPkRtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6164037"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6164037"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:33:18 -0800
X-CSE-ConnectionGUID: l3GcU0P5SEWTh/ychIiz6A==
X-CSE-MsgGUID: BreDOrogRuy1XZFM7rGKSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16685642"
Received: from wanpingl-mobl1.ccr.corp.intel.com (HELO [10.124.240.33]) ([10.124.240.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:33:14 -0800
Message-ID: <d8959aaa-5567-483f-9127-2b7bd04314e5@intel.com>
Date: Mon, 14 Dec 2026 22:33:11 +0800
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
To: Naveen N Rao <naveen@kernel.org>, Nikolay Borisov <nik.borisov@suse.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "x86@kernel.org" <x86@kernel.org>, "mingo@kernel.org" <mingo@kernel.org>,
 "kees@kernel.org" <kees@kernel.org>,
 "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
 "Annapurve, Vishal" <vannapurve@google.com>, "kas@kernel.org"
 <kas@kernel.org>, "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
 "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
 "arnd@arndb.de" <arnd@arndb.de>, "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 Tom Lendacky <thomas.lendacky@amd.com>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
 <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
 <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
 <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
 <ccd1d7e6-7a8f-4be0-8e54-48e3717cd0d2@suse.com>
 <ax_B_vvAyFyVFHab@blrnaveerao1>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <ax_B_vvAyFyVFHab@blrnaveerao1>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/2026 6:28 PM, Naveen N Rao wrote:
>>>> Additionally SEV-SNP also suffers from crashes when the first megabyte
>>>> of memory is accessed via /dev/mem. In summary, it is fraught to allow
>>>> uncoordinated userspace mapping of confidential memory.
>>> But that was fixed? Is it the same private/shared conflict as TDX or something
>>> BIOS specific that is now fixed?
>> I don't think it's being affected, Naveen can you confirm that without this
>> patch reading the first 1 mb of memory still causes problems on SEV-SNP?
> Yes, I did mention that in my reply to the v3 patch. Since commit 
> 81256a50aa0f, read of a non-RAM page below 1 MB now results in guest 
> termination. Access via mmap() still results in a SIGBUS to the guest 
> userspace process.

For TDX, the low 1MB addresses are just memory, and BIOS/OVMF accepts them as
private memory. When they latter accessed via /dev/mem, they are mapped as
private. So the access doesn't cause any problem. I want to understand the
differences between TDX and SNP. Can you elaborate why SNP guest terminates?
(I guess the VMM doesn't report the iomem in low 1MB as RAM, so there are iomem
and private access to the iomem causes the problem for SNP.)

> So, this patch is still very much needed (or at least a way to prevent 
> some of these accesses, if not all of /dev/mem).

