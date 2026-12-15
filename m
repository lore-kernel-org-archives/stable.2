Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350488;
	b=VWgKXZvroBsObRyI3QtHO/RfN5rphvZQGGRwWIDuxvMvYfgu3QNxdaOiL+z6t/TXlUl3
	 3zNwUge3NgWYV1XEVzs5FXj0scrBQhdRSqK5FWQr1wEGkoC1ZN23EYHh4SdEMUPhbDIo9
	 1bGEKfjcx6LgS0dkCmxVWmAiUD2LhiRC2oKiHDye3FzsFmtJS9sRP3K6SaEpgSsmr+Mup
	 PbJcxXFGk9H6Qt0SwswgHXZUwFsiZFC56NfIzgA/vP5Hr2QmOoYAfOBmXTHfcp9pmQH7N
	 7scKx7/xGHDpIEn15sNAEKZlwUosQ/FIszDMbKtNApsqd7iKYjLA+p1xMJ3mCwljfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350488;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=73MRYYSXU1nz/9J1Ys2m2/AomE7V0lj7VOHJkVlKz48=;
	b=pO6QfiQxPxtygBQEHrxsPJeMuZBhSiSooF06VNx6IpGRau4jmo8r2utId66HP6m0tzWl
	 9Z5vwjLK1rdg/HDEY9cwYABAOnupNxMfo5U011u37rlbQRwcchzt6kq9IpmguS5q7+Tq/
	 85gs0GB9vISrBxEuyVNUXZXlV8qsPIT7maUSLZzkB7de4/+lJa8fmNOVn9NnzOHKgIsY/
	 XDdR5I+EMJ0ZuMlLo91Mvdkghbgj3s+sOkQA2WglfqzBAu0cL9QISU0NyyfNYTWHCfmTZ
	 BbWUaNwdI6lU00Fb9ZJSF5lvujzeCur2pB12yc1qYQq40DNtlBrYqKTHdhl9Xmsf2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="rwT/tAzj";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF56D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF56D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rwT/tAzj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4342B497
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:01:23 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B5E073F632
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797350485; bh=fLVtra1N7A/4aSQP0kYKYjDwAne3ou9grBH023Jmglo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rwT/tAzjCbIQ1e4UlOgOc/jbQN+MOpIhRIYYaY70QXmQjK5VQsiH9vZadSpkyShvj
	 c23pL8XjG8fKuPWPDh/lvSsGM79g++7kL8LQ7TL/6DDdoR4sS69dlMnNYv9ANnIXrm
	 p34UqzJ1b7bVTwbGGJDtQLsWwpBwxYQv5OkXZpdU=
Date: Tue, 15 Dec 2026 16:01:16 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: dri-devel@lists.freedesktop.org, simona@ffwll.ch, tzimmermann@suse.de,
	mripard@kernel.org, maarten.lankhorst@linux.intel.com,
	airlied@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/arm/komeda: Publish sysfs attributes only after
 probe succeeds
Message-ID: <ayFkTGBi705irMfJ@e142607>
References: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b131-v2-v2-1-acfdf4ab84c0@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212-b131-v2-v2-1-acfdf4ab84c0@stu.pku.edu.cn>

On Sat, Dec 12, 2026 at 09:53:42PM +0800, Yuanfu Xie wrote:
> komeda_platform_probe() publishes the core_id, config_id and aclk_hz
> sysfs attributes from inside komeda_dev_create(), but only assigns the
> device driver data after komeda_kms_attach() succeeds.  The show
> handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
> while dev->driver_data is unset, so a user reading one of these
> attributes during probe makes the show handler dereference NULL:
> core_id_show() reads mdev->chip.core_id at
> NULL+offsetof(struct komeda_dev, chip)+4 and the kernel oopses.
> config_id_show() and aclk_hz_show() have the same problem.  Observed on
> a fabricated Mali-D71 platform device during module probe:
> 
>   BUG: KASAN: null-ptr-deref in core_id_show+0x1f/0x40 [komeda]
>   Read of size 4 at addr 0000000000000014 by task cat/96
> 
>   Call Trace:
>    <TASK>
>    core_id_show+0x1f/0x40 [komeda]
>    dev_attr_show+0x3b/0x90
>    sysfs_kf_seq_show+0x129/0x1b0
>    seq_read_iter+0x2a3/0x7d0
>    do_syscall_64+0x11a/0x610
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
> 
>   RIP: 0010:core_id_show+0x1f/0x40 [komeda]
>   CR2: ...
> 
> Register the group through the driver's dev_groups, the way
> malidp_drv.c does, so that the driver core adds the attributes only
> after ->probe() has succeeded, when mdrv->mdev is fully set up, and
> removes them again before ->remove() runs.  No sysfs read can observe a
> half-initialized komeda_drv any more, and the attributes are no longer
> created and removed on every -EPROBE_DEFER retry.
> 
> Set the driver data right after allocating mdrv, before
> komeda_dev_create() and pm_runtime_enable(), so that the runtime PM
> callbacks find it, and drop the now duplicate store at the end of
> probe.
> 
> Fixes: 55223394d56b ("drm/komeda: Add sysfs attribute: core_id and config_id")
> Fixes: 5fcd055193c5 ("drm/komeda: Add ACLK rate to sysfs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Register the sysfs group through .dev_groups, so the attributes appear
>   only after ->probe() succeeds and are removed before ->remove(); the v1
>   NULL guards are dropped as dead code.
> - Drop the duplicate dev_set_drvdata() after komeda_kms_attach().
> - Point the Fixes: tags at 55223394d56b and 5fcd055193c5, which added the
>   sysfs group and the aclk_hz attribute.
> 
> Link to v1: https://lore.kernel.org/r/20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v1 was run on 7.4-rc6 (KASAN + LOCKDEP, QEMU) with komeda built
> out-of-tree from unmodified sources and the window widened by a 1500 ms
> kretprobe at the return of komeda_dev_create(): reading core_id in that
> window hit a KASAN null-ptr-deref in 3/3 runs, and the same read without
> widening also faulted in several runs; with the v1 patch the read returned
> -ENODATA and probe completed without warnings. v2 compile-tested with
> default and W=1; v2 runtime negative control was not rerun.

So you've constructed a convoluted way of exposing the sysfs entries before
komeda_dev_create() finishes. Can you tell me what you're *actually* fixing?

> 
> A reproducer is available privately on request.

And this is where you've lost my interest in reviewing or accepting the patches.


> ---
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.c | 15 ++++++---------
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.h |  2 ++
>  drivers/gpu/drm/arm/display/komeda/komeda_drv.c |  5 ++++-
>  3 files changed, 12 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c b/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
> index 1732f4574638..9c54f9fc2d09 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
> @@ -101,10 +101,15 @@ static struct attribute *komeda_sysfs_entries[] = {
>  	NULL,
>  };
>  
> -static struct attribute_group komeda_sysfs_attr_group = {
> +static const struct attribute_group komeda_sysfs_attr_group = {
>  	.attrs = komeda_sysfs_entries,
>  };
>  
> +const struct attribute_group *komeda_dev_groups[] = {
> +	&komeda_sysfs_attr_group,
> +	NULL,
> +};

have a look at ATTRIBUTE_GROUPS() macro.

> +
>  static int komeda_parse_pipe_dt(struct komeda_pipeline *pipe)
>  {
>  	struct device_node *np = pipe->of_node;
> @@ -253,12 +258,6 @@ struct komeda_dev *komeda_dev_create(struct device *dev)
>  
>  	clk_disable_unprepare(mdev->aclk);
>  
> -	err = sysfs_create_group(&dev->kobj, &komeda_sysfs_attr_group);
> -	if (err) {
> -		DRM_ERROR("create sysfs group failed.\n");
> -		goto err_cleanup;
> -	}
> -
>  	mdev->err_verbosity = KOMEDA_DEV_PRINT_ERR_EVENTS;
>  
>  	komeda_debugfs_init(mdev);
> @@ -278,8 +277,6 @@ void komeda_dev_destroy(struct komeda_dev *mdev)
>  	const struct komeda_dev_funcs *funcs = mdev->funcs;
>  	int i;
>  
> -	sysfs_remove_group(&dev->kobj, &komeda_sysfs_attr_group);
> -
>  	debugfs_remove_recursive(mdev->debugfs_root);
>  
>  	if (mdev->aclk)
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_dev.h b/drivers/gpu/drm/arm/display/komeda/komeda_dev.h
> index 5b536f0cb548..41fb415880e5 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_dev.h
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_dev.h
> @@ -235,6 +235,8 @@ void komeda_dev_destroy(struct komeda_dev *mdev);
>  
>  struct komeda_dev *dev_to_mdev(struct device *dev);
>  
> +extern const struct attribute_group *komeda_dev_groups[];
> +
>  void komeda_print_events(struct komeda_events *evts, struct drm_device *dev);
>  
>  int komeda_dev_resume(struct komeda_dev *mdev);
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c b/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
> index 703ff7827835..4a0a0d72856f 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
> @@ -67,6 +67,8 @@ static int komeda_platform_probe(struct platform_device *pdev)
>  	if (!mdrv)
>  		return -ENOMEM;
>  
> +	dev_set_drvdata(dev, mdrv);
> +
>  	mdrv->mdev = komeda_dev_create(dev);
>  	if (IS_ERR(mdrv->mdev)) {
>  		err = PTR_ERR(mdrv->mdev);
> @@ -86,7 +88,6 @@ static int komeda_platform_probe(struct platform_device *pdev)
>  		goto destroy_mdev;
>  	}
>  
> -	dev_set_drvdata(dev, mdrv);
>  	drm_client_setup(&mdrv->kms->base, NULL);
>  
>  	return 0;
> @@ -100,6 +101,7 @@ static int komeda_platform_probe(struct platform_device *pdev)
>  	komeda_dev_destroy(mdrv->mdev);
>  
>  free_mdrv:
> +	dev_set_drvdata(dev, NULL);
>  	devm_kfree(dev, mdrv);
>  	return err;
>  }
> @@ -164,6 +166,7 @@ static struct platform_driver komeda_platform_driver = {
>  		.name = "komeda",
>  		.of_match_table	= komeda_of_match,
>  		.pm = &komeda_pm_ops,
> +		.dev_groups = komeda_dev_groups,
>  	},
>  };

Overall I tend to see this as a NAK: there is a reason why we delay until
komeda_dev_create() the creation of sysfs nodes so that we allow for the
underlying code to add new nodes. I know that in the current shape upstream
that's not obvious, but I want to keep the flexibility as it is.

Best regards,
Liviu

>  
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261212-b131-v2-d31ba544bd07
> 
> Best regards,
> -- 
> Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
