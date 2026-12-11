Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989039;
	b=MQq2T1NWslo53fMBIGrLIUou3Sy+lCWqCm2ibBrSyrrPfr38KVVW8ErDEpjZnMlPMdmu
	 ujRtsE87YwcTVcA0gFkhRZgR6HDShdV/dev0QdowkxvPoEdxaajpL6SqXQyhTRVBbvi6T
	 5dAjtBT3Lq1oyDyrscSX9juugBi5qmkiL4COS8FkZoiLhpAux0JiV4awI3MENnQno78xn
	 yKRkjbcw61V0cjIYfSIQSQlRDb5De2rKd0W9KzCpHB/b8pnFxu8kSk+edsxJRGMjUOukW
	 VEWhd821v/zlzWp69VI6bVd4Nz/eWlsa6VHRIHsA+ud13i5QD/zn8+YWGohn6Hlxc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989039;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=kWH7kYQQ9edbuKCeJskTYFqygG0ar1mED3Sf5oTnF18=;
	b=2Rz09KXm4DDYFTyNuaKcEJ3CBmjiypnc2qgB4Zxwwm2T/AuIxtBV0sIiswS7vPyRbkLp
	 QygiO4j1bWMdw52I00HUXwyWoxkytwcqz/v07+Uo5DPt5+m1MS4N1kcF0DJWjK6qgIHZU
	 lnaRrkhbamyvaF0CW3pGL9qXeII3TYRzCxZE8MwNGE2VEcj8lw3Vyx5/qNkvYj3uao8hz
	 3LmDoM+/0s2SfPzGzhlciSXfwCy4RCRkO8INmtASeYs1Jiofctalk5jb6vrxxU4ZScyzB
	 CqRqHOJRQX6ybNA6NkVWMDaCf1ROrHIcdrX0iRSmagRNh9RbhwCuAgk4S5yexeGihJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fC545xXO;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15B2606A327;
	Fri, 11 Dec 2026 11:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fC545xXO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989038; x=1828525038;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=kWH7kYQQ9edbuKCeJskTYFqygG0ar1mED3Sf5oTnF18=;
  b=fC545xXOIx4iU+8fr7Fr1etVDQp+hmtyiL9GywSwpEtGkZjTC7+qUpmC
   uCaZXOS2kZBWP8DRSCmuHWe1B1l6SdEnLRPaKb6LuwS42EsU4vfdXALAP
   HmKTy48e6YSWLFYBJev3zzuPGx2ten8dP1HNW61fz9JAiTOcEdLi3CPac
   ZTzTwOwVvgFHR9IoRcAYmITG0hrsKSeOp5rr8oBqSk8s9BqlHTC/rT/06
   qykfgEcILpHlyPPpnAHwrawyB0CIZq6a8/pYg4InBIRdQTSPDgxAdWYS4
   i4nMY1HVwWe9HmVQX+Yc4/eaiCY9cM/JLiaDUvy+hz5HM7kPHfN/tiZwt
   Q==;
X-CSE-ConnectionGUID: BLmws0LwRDi+/WMAM9mV1Q==
X-CSE-MsgGUID: NarDRBgKS8KJnycsscpwtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6127338"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6127338"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:37:18 -0800
X-CSE-ConnectionGUID: zFy8vP1ZShu/igRIHq8llA==
X-CSE-MsgGUID: R6y3EDGlRh2IacoApugiNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15754693"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:31:57 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 13:31:51 +0200 (EET)
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
cc: Hans de Goede <hansg@kernel.org>, Vadim Pasternak <vadimp@nvidia.com>, 
    platform-driver-x86@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] platform/mellanox: mlxreg-io: initialize io_lock before
 hwmon registration
In-Reply-To: <20261211093350.599985-1-yuanfuxie@stu.pku.edu.cn>
Message-ID: <1455d2dd-68f8-f338-19ec-34762eb4cfbc@linux.intel.com>
References: <20261211093350.599985-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 11 Dec 2026, Yuanfu Xie wrote:

> mlxreg_io_probe() registers the hwmon device, and with it the sysfs
> attribute files, before initializing priv->io_lock. The attribute
> callbacks take that mutex, so a read or write that arrives while
> probe() is still running calls mutex_lock() on an all-zero mutex.
> 
> Initialize the mutex and set the platform drvdata before the hwmon
> device is registered.
> 
> The warning seen when the attribute is read during the window:
> 
>  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1: cat/87
>  RIP: 0010:__mutex_lock+0xa49/0x1500
>  Call Trace:
>   <TASK>
>   mlxreg_io_attr_show+0xca/0x1b0 [mlxreg_io]
>   dev_attr_show+0x3b/0x90
>   sysfs_kf_seq_show+0x129/0x1b0
>   seq_read_iter+0x2a3/0x7d0
>   copy_splice_read+0x2e5/0x590
>   </TASK>
> 
> Fixes: 7964f8fc52b1 ("platform/mellanox: mlxreg-io: Add locking for io operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> The window was reproduced on v7.3 with KASAN, lockdep and DEBUG_MUTEXES:
> a stub platform device provides platform data with one 0644 attribute,
> a kretprobe delays probe() after
> devm_hwmon_device_register_with_groups(), and a read of the attribute
> from another CPU produced "DEBUG_LOCKS_WARN_ON(lock->magic != lock)"
> in __mutex_lock() with mlxreg_io_attr_show() on the stack, 3 of 3
> runs. With this patch on the same setup the read returns 0 and no
> warning is logged. The same ordering is on v7.4-rc6 (292ac9b693fa) and
> master (b3b75d4f18c4); this patch applies to both. Builds with W=1 and
> default options add no warnings; checkpatch.pl --strict is clean. The
> reproducer can be provided privately.
> 
>  drivers/platform/mellanox/mlxreg-io.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/platform/mellanox/mlxreg-io.c b/drivers/platform/mellanox/mlxreg-io.c
> index 1190861de1f6..4fcaf90db5f6 100644
> --- a/drivers/platform/mellanox/mlxreg-io.c
> +++ b/drivers/platform/mellanox/mlxreg-io.c
> @@ -246,6 +246,9 @@ static int mlxreg_io_probe(struct platform_device *pdev)
>  		return err;
>  	}
>  
> +	mutex_init(&priv->io_lock);
> +	dev_set_drvdata(&pdev->dev, priv);
> +
>  	priv->hwmon = devm_hwmon_device_register_with_groups(&pdev->dev,
>  							     "mlxreg_io",
>  							      priv,
> @@ -256,9 +259,6 @@ static int mlxreg_io_probe(struct platform_device *pdev)
>  		return PTR_ERR(priv->hwmon);
>  	}
>  
> -	mutex_init(&priv->io_lock);
> -	dev_set_drvdata(&pdev->dev, priv);
> -
>  	return 0;
>  }

This can't be right. Where's the corresponding mutex_destroy() move?

I also suspect you still have this wrong because devm reversion still 
occurs (saying this withot looking beyond what is visible in the context 
of this patch). It would be better to converter to devm_mutex_init() + 
error handling.

-- 
 i.

