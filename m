Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338799;
	b=KHHTDN++ZQ7S/zgJ0mlkcie/XuQpm7ivnOoGdBdFJso7cUOt181M9iHSBcR5WQ6IUXfx
	 x1ajLxKxrTHYzaFYdbNLqba1ZAWElEjye8kwda+PhDxQjE75a13GmR25pQ/OJZX1E18xr
	 L6/nOdqg47aIVyLNahvYmX/mD+XDfZgNLHRvovyo/IUzRG4MZFD+XhdmsT/yV35FHV96A
	 mnAa0Di0ZTOWeZwFyofVA36+bRr9ankWHUrjLSxy6SWD7k8yjJvoG58X+Y4FDfyESPBSI
	 G7egw5n+QtPStglNAEmjOo5xkXUOBN0kve9KcxQ1pJ3UrYcVv1Er+O4XJHxmVXuq0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338799;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NUCC0vbODVajEwsBe85ITsUfV7Gtzq2kJOCHF3xVjRA=;
	b=tvlBeKU2xVhKV5gTI9X6ex+dItNMIyCFuqFLy5ilpErXSfQXa7qsWkRpMLDvizJp6x8d
	 II1/IptiMN47iHu9pxU5oFBEkz4yUI3W89vzpFKB8zibEuexaBZtueI1NRE5r3Go3fSb8
	 Im3ceZjaZZLmhSKk17qmN4gzxe5RRb6erNepgUaIDPHn4fYXm5e+Eah+MeBpdZHIcvKiZ
	 duZQGcY6YCNuVzd0QgHSkSZ9PslkwGDzvnYcquQw35Jk+X50m4/vt2Ya8wqMC/ILgdUWM
	 9MmsJriBYXyAvs12Cn1Q5AV5MPfMUvLGav7uAQkRQNMRFMJrfI5R80X3JUv9PFYiMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Db4mkiOz;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572FA606A31D;
	Tue, 15 Dec 2026 12:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Db4mkiOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797338800; x=1828874800;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NUCC0vbODVajEwsBe85ITsUfV7Gtzq2kJOCHF3xVjRA=;
  b=Db4mkiOzQOGT+NlX+Sijs+M3WzTj1BiC1H4sWz1EKfvGB7jFVqVqaEHL
   QuvyCh8ZvjHJlozPViYmvfY4IcovQ0DIleCAMHgzIz8WyEOLfy92ArV2y
   5q9tI984Qo+cEgyzXQm7dj9XN0b7cW3+5UIq2aZaNMR2lzRFSDZSYEz8R
   hUWXijou1/CmyJDQOwJPA9oK51205RTPsf7rb2933117dd1t2MOC+XjZG
   oYfCCpcW47X7MZS1+oKCjjoghuelhs6d64DEUjMEmrlYOcdkLd3F+gyB7
   uPMnFDwwY49T8Mx5VP3wp6qOXi7iJfIky0ofYtZXSbSEcigrXWT79I06J
   Q==;
X-CSE-ConnectionGUID: mNn7eZ8ORxWDsYszq5/x1g==
X-CSE-MsgGUID: UCo70/yFSbeCq+OXxV7zsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6377971"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6377971"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:46:39 -0800
X-CSE-ConnectionGUID: DKtjPb8vTQeCYipUUQPgAg==
X-CSE-MsgGUID: Y62Ai+1kSg+ucSXxjhp92w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16905977"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 04:46:36 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 31AE59B; Tue, 15 Dec 2026 13:46:35 +0100 (CET)
Date: Tue, 15 Dec 2026 13:46:35 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Dan Carpenter <error27@gmail.com>, a-govindraju@ti.com,
	rogerq@kernel.org, radhey.shyam.pandey@amd.com, sven@kernel.org,
	ethantidmore06@gmail.com, marian.c.rotariu@gmail.com,
	sashiko-bot@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] usb: typec: tipd: fix stale connect error in polling
 mode
Message-ID: <ayE2q2O7fPWqixgc@black.igk.intel.com>
References: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
 <ax0fmBcws5hfstzR@stanley.mountain>
 <tencent_319874A444E7B0FD78BCE3267E6221ADC109@qq.com>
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
In-Reply-To: <tencent_319874A444E7B0FD78BCE3267E6221ADC109@qq.com>

On Sun, Dec 13, 2026 at 10:48:23AM +0000, Lingfei Cheng wrote:
> If the connect callback fails, tps6598x_probe() logs the error but
> continues with interrupt setup. In polling mode, it queues tps->wq_poll
> and then jumps to err_disconnect because ret still holds the connect
> error. This leaves the work queued, so tps6598x_poll_work() can run
> after devres has freed the driver data.
> 
>   BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
>   Read of size 8 at addr ffff888010dce8e8 by task kworker/u8:0/13
>   Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
>   Call Trace:
>    __asan_load8+0x94/0x100
>    regmap_raw_read+0xa4/0x8c0
>    tps6598x_block_read+0x12b/0x200 [tps6598x]
>    tps6598x_interrupt+0xf1/0x540 [tps6598x]
>    tps6598x_poll_work+0x4a/0xc0 [tps6598x]
> 
> Move the ret check into the client->irq branch immediately after
> devm_request_threaded_irq(), so only IRQ registration failure takes the
> error path. Polling mode no longer inherits the connect error and probe
> can complete successfully.
> 
> Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

-- 
heikki
