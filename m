Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568996;
	b=KCw6Z2gpwbYbfj9gCQ25kPNdoDmKhp78aRKWhPGnxMd5vMvjqDUHqyfEp922+QfwVJNw
	 U6Q1JPNdDa7l9AevY+aClMdwkR2TfRWcP6bdonoRmzzpYNzWX8c4TuUSvsELYg5xLJ5Dl
	 xnhIaCXHt6koxb6tZb5CQvH7kEVkrr/tITuMgnn5rMbjjufam2TTVYg1K28lhLyrf40Ni
	 uHZ75aoeas6NQT8lTy+p6IYhTCDwwNF8yi5ib+rArMqc3adCYqk5R03dIxIAXvZeiywWH
	 Dpzs0oOtYM7YNPlljGm31fYMbprBdPJycGg4R0GqBbX36hoaKD8/55LaDyCOO4lltAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568996;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=Agc+wrXKsrrF+cHt65IQNV9D4YpC1DoPoWFnmVBiHkA=;
	b=Gy4cKp/7OSkA7FJF9k8Nss7QHIBSMIPiUnFcYSplhOdHQNRXqjKd9DLWRhRQmEGGELM1
	 u3955wTb5rGHmTRIjjIj6sbqOj2/QlCBxNr33QeANt2gDpuw/JHpcKARbExvkQksmICwX
	 8AJHJYxiQBckg7mr7+ccJWMzpsKh9Q7k50shTklYmOWZNHkbCGOvXB+ynaPnxg/jpRyCf
	 dgx1O20MzGfsN0xClm8Yi92cmWXawL//Bsddwcz1oQ2FLWXvcdR3SH1NgtzImfxkP0Tvo
	 ToHnh938DOAiW6/0JhXN+S6A7IVIhZ7dUVJx6puchuP1HWmzbQPxCnw+75uodiw2d+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VVGk8DYZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3225C606A31F;
	Tue, 29 Dec 2026 18:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3225C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VVGk8DYZ
ARC-Seal: i=1; a=rsa-sha256; t=1798568980; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LhLkIQtPE+vTmxi7I02hFE4BO1g+8URjlq3d+PS/jT4hO8Ishb3BwiB+9g3zCuN7ADJM6RswSOCw+nXL8qG3Lw5GLViS2bht2yAMhABIOdgi7aFXUk0GwR9w8hstkaDKWDPlER7uLOATu3VvfPPy2Ksb5ItF7TwskHUEG8m+tSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798568980; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Agc+wrXKsrrF+cHt65IQNV9D4YpC1DoPoWFnmVBiHkA=; 
	b=JV/SQNKNdt+7WLAl+HEU7IRupGc8Jtp+qPa9+jx4zuOyO6cBhPIKo1E+nRR7mfmMIIfuHHMwB7wk4suE7nAN19JX7+icT1XJcFPFGUruBU49qoMuIvbIS45XNsJKNpkirevFK1z685e8o2gygGnmALDnB2Wv1TZkTex6h26yZ3w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=VVGk8DYZ7v6oXg5P8PdZ5m2ATV5dTbbPPBNtFZB6dZfPIArG6B0Y65SDP2gP93WxcpLXDWDRsFY4DlbmDzl6NQXqabX5D5lIpnyS/R55boUpLVNEuSEaFk5oNCTLaXOe+IPlkrpWQpK3fuRk8X74gE6WL5NfGuQBdV8HDu1T0Er+I6EYwG/w7Ev/FVYWAuT40rhUVulFuJ063ZcZM2I5vIZK3T9ELlzHw6ccYwOU54sTYC6AcuPcw6ES8AH1gN6LGiiy36/8o8gD+GLBlqE8S3ioM8BfX+KOE/5yEJ+U3Y8HVtLq28cvNPXzsZYX3peS2T5Rb+21ubokFwCQYkvFZg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Agc+wrXKsrrF+cHt65IQNV9D4YpC1DoPoWFnmVBiHkA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179856897724081.84829957838099;
	Tue, 29 Dec 2026 10:29:37 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3] platform/x86: ideapad-laptop: Fix DYTC profile
 use-after-free
From: Rong Zhang <i@rong.moe>
To: Luo Qiu <luoqiu@kylinsec.com.cn>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <F06BA9926C942537+20261228023508.182979-1-luoqiu@kylinsec.com.cn>
References: <F06BA9926C942537+20261228023508.182979-1-luoqiu@kylinsec.com.cn>
Date: Wed, 30 Dec 2026 02:29:31 +0800
Message-Id: <179856897108.738135.6184790180406564112.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Luo,

Thanks for working on this.

On Mon, 28 Dec 2026 10:35:08 +0800, Luo Qiu wrote:
> ideapad_dytc_profile_exit() is called from both
> ideapad_acpi_remove() and the probe failure path. It destroys
> priv->dytc->mutex and frees priv->dytc, but the platform profile
> device is registered with devm_platform_profile_register().
> 
> Devres cleanup runs after the driver remove callback, so the profile
> device remains registered after its drvdata has been freed. A concurrent
> read of its profile sysfs attribute then calls into the driver with the
> stale pointer:
> 
>   BUG: KASAN: slab-use-after-free in dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
> 
>   Call Trace:
>     dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
>     profile_show+0xe4/0x1d0
>     dev_attr_show+0x4a/0x90
>     sysfs_kf_seq_show+0x29e/0x4a0
> 
>   Allocated by task 411:
>     ideapad_acpi_add+0xd1f/0x2420 [ideapad_laptop]
> 
>   Freed by task 7150:
>     kfree+0x1c7/0x500
>     ideapad_acpi_remove+0x148/0x3d0 [ideapad_laptop]
>     device_release_driver_internal+0x35c/0x560
>     unbind_store+0xde/0x100
> 
> Subsequent reads through the stale drvdata also observe corrupted
> values. They trigger WARN_ON(val >= PLATFORM_PROFILE_LAST) in
> get_class_profile() and fail with -EINVAL.
> 
> Keep the DYTC allocation and mutex lifetime under devres with
> devm_kzalloc_obj() and devm_mutex_init(). Register the platform profile
> last so reverse-order devres cleanup unregisters it before destroying the
> mutex and freeing dytc.
> 
> The caller continues probing when DYTC setup fails. Wrap the optional
> setup in a devres group and release the group on error so partially
> initialized resources are cleaned up without a custom devres callback.
> 
> Fixes: 0d882fae334b ("platform/x86: ideapad-laptop: Use devm_platform_profile_register()")
> Cc: stable@vger.kernel.org
> Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> Link: https://lore.kernel.org/4130b5c2-34e8-8a3f-562a-a39f64a314b7@linux.intel.com
> Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
> ---
> Changes in v3:
> - Use devm_kzalloc_obj() and devm_mutex_init() and remove the custom
>   devres release callback.
> - Wrap the optional DYTC setup in a devres group, release the group on
>   failure, and remove it on success because ideapad_acpi_add() logs the
>   error and continues probing.

I am not in favor of the extra gotos.

Could you try (on top of your patch, untested, feel free to add my
Co-developed-by and Signed-off-by):

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 9c1bcb1b4405..510bc1186619 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1203,11 +1203,13 @@ static const struct platform_profile_ops dytc_profile_ops = {
 	.profile_set = dytc_profile_set,
 };
 
+DEFINE_FREE(ideapad_release_dr_group, struct ideapad_private *,
+	    if (_T) devres_release_group(&_T->platform_device->dev, _T));
+
 static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 {
 	struct device *dev = &priv->platform_device->dev;
 	struct ideapad_dytc_priv *dytc;
-	void *devres_group;
 	int err, dytc_version;
 	unsigned long output;
 
@@ -1239,41 +1241,35 @@ static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 		return -ENODEV;
 	}
 
-	devres_group = devres_open_group(dev, NULL, GFP_KERNEL);
+	void *devres_group __free(ideapad_release_dr_group) =
+		devres_open_group(dev, priv, GFP_KERNEL);
+
 	if (!devres_group)
 		return -ENOMEM;
 
 	dytc = devm_kzalloc_obj(dev, *dytc);
-	if (!dytc) {
-		err = -ENOMEM;
-		goto err_release;
-	}
+	if (!dytc)
+		return -ENOMEM;
 
 	err = devm_mutex_init(dev, &dytc->mutex);
 	if (err)
-		goto err_release;
+		return err;
 
 	dytc->priv = priv;
 
 	/* Create platform_profile structure and register */
 	dytc->ppdev = devm_platform_profile_register(dev, "ideapad-laptop",
 						     dytc, &dytc_profile_ops);
-	if (IS_ERR(dytc->ppdev)) {
-		err = PTR_ERR(dytc->ppdev);
-		goto err_release;
-	}
+	if (IS_ERR(dytc->ppdev))
+		return PTR_ERR(dytc->ppdev);
 
-	devres_remove_group(dev, devres_group);
+	devres_remove_group(dev, no_free_ptr(devres_group));
 	priv->dytc = dytc;
 
 	/* Ensure initial values are correct */
 	dytc_profile_refresh(priv);
 
 	return 0;
-
-err_release:
-	devres_release_group(dev, devres_group);
-	return err;
 }
 
 /*

-- 
Thanks,
Rong

