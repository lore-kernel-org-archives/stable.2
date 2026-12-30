Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609822;
	b=PRrUlbH4nSqqb3QVhQcSPFQyhPcEGgQrnzjzxfh5gUXzz9DhKKkA2hAaGZcE/SoaLTmb
	 usum3LGpceW50oG+2/mQP4yql7c959TQedqIfURAzh1o4r+gNTtisAMC7l8sObbDV7zIv
	 gRgyuBFI18rYlozbY1ssIKtIBWeOyHl8Rl0xqgy9CNdwBkyFxB1S83CBuMBhFCldM2QwC
	 FkalaV2QcjVXw6OwALV2Q56YSyJauccHZYwaPriWFsTqQY5b8YAGi2VHXgdaS/BAzqubV
	 ra5ussjgyPp3xj6oxZltSCRJ+i1K6+047l2E+35+nU42o8ZvtTMJiow94NWgFgZ8nPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609822;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=DiXejJguswyfr+XEPPdlgflwZCb5jBqiofDZtPWj3ro=;
	b=Tk1WtSZ8W30w/3uLcD1Wykhng6aKMk8aNgHUHRCmJzCoI20FYcOTu7rh1WQUN2ASbMb4
	 YM0d7bmHlzveFee05GkkHzCoA85oaeQj6j6qAvif7Y+WI6cc0yYJ96/eUOPtmu1W5nFlV
	 g9HhnS/JGmSR1Cp9EdTlowAN1jrdsC8dDm6j30pFoG4IuzjSXq2KN5V5SY3wrIQEet8F6
	 hZKDbObEO3r9Y4VqoVv+mnO1PIMd6hxeluo1uKAWu5EwlQwc/wXb68Mm+MWyCG6eQ9FG0
	 /bLWUZ7eG0J3WIPmaH2lIXoLGVlE1Fyr3ksVNlDbhpp45JXZTSLP6lLKJ30p2ZB+XUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFA5606A31F;
	Wed, 30 Dec 2026 05:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz18t1798609753tb8ba2fcc
X-QQ-Originating-IP: QyBjtuMSqWE0QDh+eCpftdKyXDtmMm6AUEN/A58kdXc=
Received: from localhost ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 13:49:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12272116414128444262
EX-QQ-RecipientCnt: 10
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 13:48:40 +0800
Message-Id: <DNXTXMTEPTB2.2HYVEJLN8PW65@kylinsec.com.cn>
Cc: "ilpo.jarvinen" <ilpo.jarvinen@linux.intel.com>, "ikepanhc"
 <ikepanhc@gmail.com>, "mpearson-lenovo" <mpearson-lenovo@squebb.ca>,
 "derekjohn.clark" <derekjohn.clark@gmail.com>, "hansg" <hansg@kernel.org>,
 "platform-driver-x86" <platform-driver-x86@vger.kernel.org>, "linux-kernel"
 <linux-kernel@vger.kernel.org>, "stable" <stable@vger.kernel.org>
Subject: Re: [PATCH v3] platform/x86: ideapad-laptop: Fix DYTC profile
 use-after-free
From: "Luo Qiu" <luoqiu@kylinsec.com.cn>
To: "Rong Zhang" <i@rong.moe>, "luoqiu" <luoqiu@kylinsec.com.cn>
X-Mailer: aerc 0.22.1-0-g43ddce806469
References: <F06BA9926C942537+20261228023508.182979-1-luoqiu@kylinsec.com.cn> <179856897108.738135.6184790180406564112.b4-review@b4>
In-Reply-To: <179856897108.738135.6184790180406564112.b4-review@b4>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MmGQh6kTA06XbemSpLSA5Lf8+eCNlryvuRhkJjn8E2Y8IEU5r0fLaQnf
	dRtmPil2edUx/mzb7KYl3ES1Sbea5vEYVFELn7/z81CYnmrO962KyyhooS5+aI8Q9bgrGs1
	QgWlhQlkA+dZKCS68KINz7o3pVfq3l4L1GKXXFmccRndh5UPkj72BLndt3km3mFcMd5zrvH
	sAR3Ul69DwuwRbGXabzv+wDZtuNtXam4iAm5tQHkKjgVKKIXMswAYMqXDyKiVpXGTrQT1Xy
	PPI3LlIF+GmUwmmsgmr7/V1myTqFIQKxhftyRMD65WGYjKg+Ew4ZRQQjfcozTLLb383TdJ5
	nTaoLsozO8z2jYneO3XBpZgknzEgVTugRN40fElO8ULG3+oomFPQcvgyub+mx/LrQcWuzOf
	uKb06RqZeorDs9XszS+qGLyQs4jshkTOvQ54waikO2vDEOjoZb0aCUK+QSNGLumk67GDMQz
	eBprb+hDp4rPuEdzn6I+HoKyDzRJlFe7Ig/9shBRfpiVvqCs+YOou3J43pm3hJ+0x3Zolr4
	RKvU2zt1Hg4ryPFpbZDI9BxyJY7CWn+iFd/iN0tr6yLLKCuauk5rBSqJjZsLXHc9ZgE+3g0
	2H2Truwsi67Jgv7hFcub9p0RXJnDShuSE73ta3mTRr25HwWZomactobjnx7D997srIhkJtn
	Ju2gDa/afiK86zVVHgruqN76dclaElq9hkvpvbgjeYBFXloZm65MZGhp+zJyTOu8Y4ttdx5
	jOp5xkYJjrMgES8wFqbH4BBTxRzV4GH8btWMttVDEdl1hOAqSgXgubp+sUg0DEwbmrLfRx8
	L63ad/wlZDsttoH5/zxcSKjOkmnEdltmFSZrgjMWtDWRhhLImIK4aWvT3wyRKEqt02EfqBQ
	w97o41URMEysQvFQAoxYKiT1UbKyarOPwsbaHW00qN7VTAd5vPl1Nh7wq1CCDcTv0RJHOuX
	AdtQk9dgfkFAle/tlZVVLCC76uVxMB0gXFWg5ncZCZSBgiqERuYmgj+z7Ec2yIA5r6bGtCq
	xdgDn6PNwUb1oPThWY6ZIGc7hSDjeSd7PjcdiYTwaKjBD0cqwFOd72TqlCuScFV1xddS7YQ
	R8FQ/LhM8hFcxMSCK131DA=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

On Wed Dec 30, 2026 at 2:29 AM CST, Rong Zhang wrote:
> Hi Luo,
>
> Thanks for working on this.
>
> On Mon, 28 Dec 2026 10:35:08 +0800, Luo Qiu wrote:
>> ideapad_dytc_profile_exit() is called from both
>> ideapad_acpi_remove() and the probe failure path. It destroys
>> priv->dytc->mutex and frees priv->dytc, but the platform profile
>> device is registered with devm_platform_profile_register().
>>=20
>> Devres cleanup runs after the driver remove callback, so the profile
>> device remains registered after its drvdata has been freed. A concurrent
>> read of its profile sysfs attribute then calls into the driver with the
>> stale pointer:
>>=20
>>   BUG: KASAN: slab-use-after-free in dytc_profile_get+0xb1/0xe0 [ideapad=
_laptop]
>>=20
>>   Call Trace:
>>     dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
>>     profile_show+0xe4/0x1d0
>>     dev_attr_show+0x4a/0x90
>>     sysfs_kf_seq_show+0x29e/0x4a0
>>=20
>>   Allocated by task 411:
>>     ideapad_acpi_add+0xd1f/0x2420 [ideapad_laptop]
>>=20
>>   Freed by task 7150:
>>     kfree+0x1c7/0x500
>>     ideapad_acpi_remove+0x148/0x3d0 [ideapad_laptop]
>>     device_release_driver_internal+0x35c/0x560
>>     unbind_store+0xde/0x100
>>=20
>> Subsequent reads through the stale drvdata also observe corrupted
>> values. They trigger WARN_ON(val >=3D PLATFORM_PROFILE_LAST) in
>> get_class_profile() and fail with -EINVAL.
>>=20
>> Keep the DYTC allocation and mutex lifetime under devres with
>> devm_kzalloc_obj() and devm_mutex_init(). Register the platform profile
>> last so reverse-order devres cleanup unregisters it before destroying th=
e
>> mutex and freeing dytc.
>>=20
>> The caller continues probing when DYTC setup fails. Wrap the optional
>> setup in a devres group and release the group on error so partially
>> initialized resources are cleaned up without a custom devres callback.
>>=20
>> Fixes: 0d882fae334b ("platform/x86: ideapad-laptop: Use devm_platform_pr=
ofile_register()")
>> Cc: stable@vger.kernel.org
>> Suggested-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>> Link: https://lore.kernel.org/4130b5c2-34e8-8a3f-562a-a39f64a314b7@linux=
.intel.com
>> Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
>> ---
>> Changes in v3:
>> - Use devm_kzalloc_obj() and devm_mutex_init() and remove the custom
>>   devres release callback.
>> - Wrap the optional DYTC setup in a devres group, release the group on
>>   failure, and remove it on success because ideapad_acpi_add() logs the
>>   error and continues probing.
>
> I am not in favor of the extra gotos.
>
> Could you try (on top of your patch, untested, feel free to add my
> Co-developed-by and Signed-off-by):
>
> diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platf=
orm/x86/lenovo/ideapad-laptop.c
> index 9c1bcb1b4405..510bc1186619 100644
> --- a/drivers/platform/x86/lenovo/ideapad-laptop.c
> +++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
> @@ -1203,11 +1203,13 @@ static const struct platform_profile_ops dytc_pro=
file_ops =3D {
>  	.profile_set =3D dytc_profile_set,
>  };
> =20
> +DEFINE_FREE(ideapad_release_dr_group, struct ideapad_private *,
> +	    if (_T) devres_release_group(&_T->platform_device->dev, _T));
> +
Hi Rong,

Thanks for the DEFINE_FREE()/__free() suggestion. I am preparing v4 and
have a formatting question about the cleanup expression.

The concise form is:

  DEFINE_FREE(ideapad_release_dr_group, struct ideapad_private *,
              if (_T) devres_release_group(&_T->platform_device->dev, _T))

This matches existing usage in files such as include/linux/tsm.h and
include/linux/i3c/master.h, but checkpatch --strict reports:

  WARNING: Statements should start on a tabstop
  ERROR: trailing statements should be on next line

Splitting the if statement onto two lines reduces this to only:

  CHECK: Alignment should match open parenthesis

Using a small helper function makes checkpatch --strict completely clean,
but adds a five-line helper for a single if statement.

Which form would you prefer for v4? I would prefer to keep the code concise
unless checkpatch cleanliness is required.

Thanks
>  static int ideapad_dytc_profile_init(struct ideapad_private *priv)
>  {
>  	struct device *dev =3D &priv->platform_device->dev;
>  	struct ideapad_dytc_priv *dytc;
> -	void *devres_group;
>  	int err, dytc_version;
>  	unsigned long output;
> =20
> @@ -1239,41 +1241,35 @@ static int ideapad_dytc_profile_init(struct ideap=
ad_private *priv)
>  		return -ENODEV;
>  	}
> =20
> -	devres_group =3D devres_open_group(dev, NULL, GFP_KERNEL);
> +	void *devres_group __free(ideapad_release_dr_group) =3D
> +		devres_open_group(dev, priv, GFP_KERNEL);
> +
>  	if (!devres_group)
>  		return -ENOMEM;
> =20
>  	dytc =3D devm_kzalloc_obj(dev, *dytc);
> -	if (!dytc) {
> -		err =3D -ENOMEM;
> -		goto err_release;
> -	}
> +	if (!dytc)
> +		return -ENOMEM;
> =20
>  	err =3D devm_mutex_init(dev, &dytc->mutex);
>  	if (err)
> -		goto err_release;
> +		return err;
> =20
>  	dytc->priv =3D priv;
> =20
>  	/* Create platform_profile structure and register */
>  	dytc->ppdev =3D devm_platform_profile_register(dev, "ideapad-laptop",
>  						     dytc, &dytc_profile_ops);
> -	if (IS_ERR(dytc->ppdev)) {
> -		err =3D PTR_ERR(dytc->ppdev);
> -		goto err_release;
> -	}
> +	if (IS_ERR(dytc->ppdev))
> +		return PTR_ERR(dytc->ppdev);
> =20
> -	devres_remove_group(dev, devres_group);
> +	devres_remove_group(dev, no_free_ptr(devres_group));
>  	priv->dytc =3D dytc;
> =20
>  	/* Ensure initial values are correct */
>  	dytc_profile_refresh(priv);
> =20
>  	return 0;
> -
> -err_release:
> -	devres_release_group(dev, devres_group);
> -	return err;
>  }
> =20
>  /*


