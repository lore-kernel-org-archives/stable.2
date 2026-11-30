Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059487;
	b=ee9tjHHwkv9gq208IfEN9yYtXTBIEOwBAsBVrhAZI+rPhTmhgmtZjc9hFD1Ue/F7nUc0
	 MZ2WopGzn7Gw3N0c5AEAxRArBLQdmoDfejH+CpxNgqsNMJtSOEVTNG0kW7sDo7z1TS3PZ
	 BK+Zp2eAkJz6I3IKT63oBBzr93Q8bt41LJFrqW+ecBzLhYvCrYKYvpgbIE8M5WO4ouTGy
	 AyRy6C3GOvPsb4B5Oh7xR+FYRtRkyBkQMFO8CSiyj3Xop/VoMBCFsdyFid4Wz4u4ai8rs
	 AlyeUKE7IiiUOfcYvjKNu1j8emZAGe/t5EBZ3TXFx4E+AJ8bVdZLPWPITJXbnaW4gvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059487;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=jrJeoeBxZo8cit2RIXjGTEGLtIsI8ZsVOe56jNGotds=;
	b=U7maycjdg31RplwkzNNmsKCENvCwLJM+v+g3jAU/mUsWnaq5aiGXGgiRjY4X52U8vNAn
	 86+9gxZHid0O7T7qq/3f2naGiLHPiI9m+9pBJDInW/uYPu5OcgyFs8sikEhde2QZt90o+
	 D84aXOKN4uLd9oH6cL0kzZBQG39+m66dmOuj8ry5hF+QTDDBCYc/s6jvPm3UKTV3FVv9I
	 t1r79FhhmzxqTuQ0cHCeyAfv+VjsxCel5yb7WiDi+m7Wv31KcXszz6FSEi9LsbJBr9rua
	 C8NE/iJJxccFgAJnqlysVV8JywpNhitvNJg8QwxudhGO8fUqTZErlqdC8CZksjlw+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NNDKDjYO;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E99606A6B1;
	Mon, 30 Nov 2026 17:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E99606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NNDKDjYO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796059487; x=1827595487;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=jrJeoeBxZo8cit2RIXjGTEGLtIsI8ZsVOe56jNGotds=;
  b=NNDKDjYOl3mhPTxyPGkY8H+7hoFFg/O8jtaX0tpxrxRacXXiw6a5mVZW
   anxAv4q2LMz4u7P/RK+hhvohHz+j0Enl/6MpWU7ePfEs5lpivJgHB7nsL
   arp226VYVesEoiqReYWt4635fQQBaAVZZD6xzBP5N9MVAXzepBLtYh+NY
   +54WSw8HGx/ur1+7NB4XuhlrBGw4I06TBXgnCkk80s5o/+n3TYQteNHbc
   xjTnrchlYPL2qRR7pez7c6QUlV9epYJu2pPY8zC+4EAGCgWGLQEjb4koe
   G03unl4kl73qIfHUTsPm3RRPbJOjprHTxMdVNQdABv0MjGkARQwSBM7Yw
   Q==;
X-CSE-ConnectionGUID: 4d3hZwxvRlWDNiyRu80Rew==
X-CSE-MsgGUID: QZdIhQpCSh2MFSBISjDE6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4807154"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4807154"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:24:46 -0800
X-CSE-ConnectionGUID: 49wEZO6mS8iLO1LvSruZwQ==
X-CSE-MsgGUID: LnEE2ni4QzOQ4AdmneG8Bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13312818"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 30 Nov 2026 09:24:44 -0800
Received: from black.igk.intel.com (localhost [IPv6:::1])
	by black.igk.intel.com (Postfix) with ESMTP id 35E3798;
	Mon, 30 Nov 2026 18:24:43 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, Gary Wang <is0124@gmail.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
Subject: Re: (subset) [PATCH v5 0/5] upboard pinctrl support for device id
 INTC1055 & INTC1057 & INTC105E
Message-Id: <179605948320.3642725.10151637496334202703.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:24:43 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Mon, 30 Nov 2026 19:25:33 +0800, Gary Wang wrote:
> Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and missing groups and functions data for
> INTC1055 & INTC1057 & INTC105E.
> 
> Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
> on the AANT0F04.
> 
> [...]

Applied, thanks!

[1/5] pinctrl: tigerlake: add ish_uart0 groups and functions for INTC1055
      commit: 08a42342d1eeb5feef1b4e1762e3c773cf43b488
[2/5] pinctrl: alderlake: add some groups and functions for INTC1057
      (no commit info)
[3/5] pinctrl: meteorlake: add some groups and functions for INTC105E
      commit: 7ae74b6dd171e321f901a2dd506c7dcf9eedbc60

Best regards,
-- 
With Best Regards,
Andy Shevchenko




