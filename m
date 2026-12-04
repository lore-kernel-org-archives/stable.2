Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415907;
	b=Cn45QnjQVUZcYQXSytIxRNURKAJMg1GqD1GjXG1ZGM1JleoLuqggCOFKT8PHgZtwTFhk
	 FdmCJolEo2/LADgCymzY0OLEoReAaN3Vzy42jJRMIoXXSovUOntjZ3t63Xthmt+CCP6W6
	 5oU83n8ej+bA4U+BfWEZIJ+nDWp4u//l1ItlsiwNujhsixleNDbW8j2quCrKaPNYMZTlc
	 okju/ccJGuv4QDl5BSEqTJ12TeOHQyiu94j7V0IlsdX2t3XHjMYuephWlV49Lv3h7heY6
	 ZcT+A+XBfO5d+yw0GpgqYlkPdtqVPhw1hnKgBywNvSTb8SL0YK6g0d90rF9GUHbEJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415907;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uU6ExYbaCrd4at2LQJnEAWJbBhIfb3UgGfd2zlxxZC4=;
	b=fV0Bku3rsCahbS/xv/Dwv/Ou9sjY3XTsrwJtyQc5O7FDarg6OIk0vfX4ylU92450/J0X
	 5o0mAPFKPA6MmvIXD6+iwWKW4aQlUfMvecp+QCN+y+p3wLM1IW2nxokM5cW8VGmFpsocZ
	 L/DYCGOzYaX2Z/0Tt+mRNep3WnoNTrUxEsrFrWh7/+f1+pfmlUUcd5rAotePo/nX7SSlg
	 HO0aYlcULyxuQEIfe56sYoYy8M0AIxDAeSKhqHiFT26vSrwIOU/kloKduTln6+IzxBrVA
	 Yq++3jBZODon8gjvjMyuDtF/RMc8x1x479bsZ8kzXAhhkDw9Ub0sMyseqtq6m35lARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLnzXQNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8C5606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLnzXQNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A875C1F00936
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415906;
	bh=uU6ExYbaCrd4at2LQJnEAWJbBhIfb3UgGfd2zlxxZC4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PLnzXQNVIiwHbR0ST1qSP9dWHSWAs2NeaErBH9/wO/C2VikITbYRtPvFVlHsmP71T
	 tNffA/1bqGj6BULJ8sE0Z9koiEsGqrzWBlWkjnzSDdx2DD2DR56G4cE//Novs7Fkxn
	 clqZUo4vZeEtCrNxwWSy6iefimNQDClPeHDfCRK3m08i4j8o+r7sswW5QvhMJjDa9j
	 FyGllIIti9TfAiE7M+maXuX3DfABuLOqzpyXOKLMY+laJycxLh3AvB/V+fHM32mErj
	 yfHYBVzPnPOzxRtLs+XyshHcqKOCe/312sOuqhcyQkM3b6oOUxsSUKlIn0XCgMaQwy
	 9a74U9adkWcVg==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so1236383e87.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 12:25:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHGbFhFmtWzI7qHYlFArObw75ktpaeSrg4aV4dSE53vZIR3HEEFErBNJOjeCmcb0t4+KFN2fXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QkT13YklcFsGG7w6rndZJ/uPaF+6IUU7MW+OkbS3KO8cstdv2
	dfCDpuGN0zKmDvfCnfGEUE3pCTpCjQKpBSzuX1UhGy74z8VdMvqGWFHxHTErWL9kouQFe+gtPhO
	VjL35K4HHC/CMolz4fOIi8n6l9X4ABNQ=
X-Received: by 2002:a05:6512:2255:b0:5c1:4e4c:359c with SMTP id
 2adb3069b0e04-5c3861a027fmr815793e87.36.1796415905116; Fri, 04 Dec 2026
 12:25:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-4-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-4-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:24:53 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gqci3ap5aKY8fzX5CWy5M8613mwt8AQ1FzAwgQMa595w@mail.gmail.com>
X-Gm-Features: Aa3M54rnp7gK_8aujT_hud501lr3U3qRbUNwBI7DnNf77BgidvZAsifGzZVP8Y4
Message-ID: <CAJZ5v0gqci3ap5aKY8fzX5CWy5M8613mwt8AQ1FzAwgQMa595w@mail.gmail.com>
Subject: Re: [PATCH 03/10] thermal: int3400: Clean up ODVP attributes after
 unregistering thermal zone
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Matthew Garrett <mjg59@google.com>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:55=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> int3400_thermal_remove() calls cleanup_odvp() before
> thermal_zone_device_unregister().  A concurrent sysfs mode write can
> still invoke int3400_thermal_change_mode() -> evaluate_odvp(),
> recreating the odvpN sysfs attributes before priv is freed and leaving
> dangling attributes that trigger a use-after-free in odvp_show().
>
> Move cleanup_odvp() after thermal_zone_device_unregister(), matching
> the probe error path.
>
> Fixes: 006f006f1e5c ("thermal/int340x_thermal: Export OEM vendor variable=
s")
> Closes: https://sashiko.dev/#/bug/linux-fb387528-ad8f-418c-b2af-878f7ad81=
af1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/intel/int340x_thermal/int3400_thermal.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c b/dr=
ivers/thermal/intel/int340x_thermal/int3400_thermal.c
> index 5d70301d4a3d..7cd533414973 100644
> --- a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
> +++ b/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
> @@ -668,8 +668,6 @@ static void int3400_thermal_remove(struct platform_de=
vice *pdev)
>                         priv->adev->handle, ACPI_DEVICE_NOTIFY,
>                         int3400_notify);
>
> -       cleanup_odvp(priv);
> -
>         if (!priv->rel_misc_dev_res)
>                 acpi_thermal_rel_misc_device_remove(priv->adev->handle);
>
> @@ -678,6 +676,7 @@ static void int3400_thermal_remove(struct platform_de=
vice *pdev)
>         sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
>         sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
>         thermal_zone_device_unregister(priv->thermal);
> +       cleanup_odvp(priv);
>         kfree(priv->data_vault);
>         kfree(priv->trts);
>         kfree(priv->arts);
> --

Applied as 7.4-rc material, thanks!
