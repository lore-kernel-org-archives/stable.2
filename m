Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011062;
	b=Gq846CSEyME3kKRo46kkRvGGFCPenwaKunLvfLMpbeyKgsqSuZZ8HdMvjy95GmTbWxsN
	 A2pTc/PQ/XWgt+6tWH7zB84csc3qnTk8k06RaWcf4PvgZQKomP6L94Y7bcy8Us6/veHNP
	 Hk4f9mZTlGCC6V8bKvZ/ndWIUR5UfOXNuZs7GDr1duCGO7QfuBS1xcx/JXIghJQrxNiMv
	 TLAlebp2kAFVDMFI1IXbJ98uc5nhwhuEXPbLFxIeK0rkXAkCTzAWNmn1jTV1GC80lyuy6
	 Wmr6Px8E5G/GPIAOIJFzbfhnjR76eyGGYWfl7hR5UXibI2nAZW5/k+qkE6tsFrCGy9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011062;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=6A08eUAPct9Sljn4tFv/DPxpfIedQPkFAoGtUfn2mnI=;
	b=QrAC6BLjX0+GLWbNyY7Ctb2601Rx5/qJqR5ol9OaeKhXv7XlzJ79CQPt+qL4FJOv5ZbG
	 +EkOxj1yTHmUxung4SfRjRlVBsPJ3TeWz9cl3DTOphXBOXU59jKlz0SKfyvx73l4JMpP6
	 yqQWKABBfGXQM+pWfzU41iX9ub8BaD2eSedj/1EKBjOR/z0Ut/CM6Y/GPo7anuSGPYLqJ
	 qIUXLUUoZ5OdwLe/kog9Bh0c+uWpxK+8vmgfU/n+BOwjtz7rpXZxXc0Zm4Qb2eS4JxPb2
	 /pfEiKZYPhJTlG1JQU44KvDTUEMOnMElnbqVzR8Cb64MCyBfL2MdVGBG0hizwL7/T4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kFGKDLyD;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A53606A31A;
	Fri, 11 Dec 2026 17:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kFGKDLyD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797011062; x=1828547062;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=6A08eUAPct9Sljn4tFv/DPxpfIedQPkFAoGtUfn2mnI=;
  b=kFGKDLyD27y2pnXz7DhZHsHGCK3BnVdHHz8iDsHUiiy1LbqJ7kXxbxdi
   byMptCVhrv+YJ3zGSQPWjblnN0SGczC+d6wdLI03pnPCV6MZdNXLCgwP5
   jrndaaxvsOCtbJE8Qm6/Rf6OuCGOALgYI8CrxwPUdvbw9xGFCE0Yv+xwx
   RQqa371TEGtbJr2oa0L88+gJoVLJnCXTNpWCTVQJtmobYFVrDCA8jt09p
   UgOi4TTT6wII27GQUuVd+Xf9rUL1nJ8kM7zFBC6CalB/1mFUy/Yoo/MAi
   DK+fcpV/RlglwWMTAymq/ZKZFdiXmrROWLQVl5mC8NOnidKpopHYUDOUt
   Q==;
X-CSE-ConnectionGUID: B+ha7Tk3RzSeXUNLPhJZmA==
X-CSE-MsgGUID: mH3ZgNXoTPe1l+NIw8qoHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6063877"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6063877"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:44:21 -0800
X-CSE-ConnectionGUID: oitF9qzMTvOCYx/xSSanLg==
X-CSE-MsgGUID: sVi0PynGQd2KGqeDxMTonw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15931718"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa007.jf.intel.com with ESMTP; 11 Dec 2026 09:44:20 -0800
Received: from black.igk.intel.com (localhost [IPv6:::1])
	by black.igk.intel.com (Postfix) with ESMTP id BE3AF94;
	Fri, 11 Dec 2026 18:44:18 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Timur Mirzoev <timurholcim@gmail.com>
Cc: linux-gpio@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Mika Westerberg <westeri@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261211-pinctrl-intel-mask-before-irq-v3-1-5646c7f70ed7@gmail.com>
References: <20261211-pinctrl-intel-mask-before-irq-v3-1-5646c7f70ed7@gmail.com>
Subject: Re: [PATCH v3] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
Message-Id: <179701105876.1610305.17282842200805611520.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:44:18 +0100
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


On Fri, 11 Dec 2026 20:26:43 +0400, Timur Mirzoev wrote:
> intel_gpio_probe() requests the parent interrupt before it registers
> the GPIO chip. The GPIO IRQ domain is created, and the pad interrupts
> are masked and cleared by intel_gpio_irq_init_hw(), only when the chip
> is registered. If firmware leaves a pad interrupt enabled and pending,
> the parent interrupt fires in this window and intel_gpio_irq() calls
> generic_handle_domain_irq() with gc->irq.domain still NULL. The hwirq
> is then resolved in the default (x86 vector) domain and the interrupt
> is delivered to an unrelated Linux IRQ with the same number, while the
> pad stays pending.
> 
> [...]

Applied, thanks!

[1/1] pinctrl: intel: Mask and clear interrupts before requesting the IRQ
      commit: 8e5ea87931e7d98626186d6ab6fed3bfa650d825

Best regards,
-- 
With Best Regards,
Andy Shevchenko




