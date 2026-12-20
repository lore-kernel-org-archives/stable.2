Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751425;
	b=iztb1Xos64wGr+3IuPCY/4XwhuHSGDXmd6r1Yzmh5m/3GG5S3VLzXZ/kEid9MkaHx4gQ
	 sqDNBD2CM0Z9z+EzOVgELD7+LzyOQE6e3c45uzMbhI62rT/NxUusYKWxyNUfEIuj9xOaq
	 4DpVfXQ1MSY4GmqrgRjbP8z18pJ7VuIwbfc7aC3pR/p2t16aIcEud2OzZEmrKg6y7QTBs
	 cx+elaqoxfmFuZ5fyuwJhwmlXN/vMgJZ7D86QWIxzaj6TLgYV+li+kExXP1AUCRIC0CY0
	 lchFv0AhPQZ+yTbqz/qHis+NRZ7bWamKoWet8hvGAsdD+weFfI/RohBxfoAlAoFfaLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
	b=vxGDsnYiD682Cc3qEUPkQm4nhjOuLaUcep2oh6FHYFI3sXElOzHfnq3V9DeGMxfBnmkQ
	 ZwuAqAtmUwBXzqtHQV7rzC9LFGSaMh8Ly0IXGOucgrJO1Qjja1v9faMViB7G0uH9QZxhL
	 sYWwpGqD2cO1pxiCsS2Zh/lGp1FzJazOZOGdaWfJf6Cy0VnRZn92o2rMj2ara4HSrF0uX
	 gWXx/nAC9YuOtCAnTot65KSn6I7S6Tghonqs1PREv0bBnluQbjdG1t31qsdnVplCRpvGQ
	 2QIoQRg2p/hBCsUBXzwvAt/CJZJaX6RnfUFaNuMBb761WZXq2xYiKQQvxqzY3HA/uhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AF1606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AF1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11567227b3.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751424; cv=none;
        d=google.com; s=arc-20260327;
        b=YWX2F9skWy8offH4ohGbrM4zCx+GTTIvDoxpY0wxd8e0HP51yeCqy4aBoFDeQr4CE/
         b23YXJNS33QShNJVWdtfnd5OoZdkXFOHXwPgHsbjV4DxBpKey+AmmVceo+lIrkvf4YcN
         yclnzgYv48tH4t62LkxTB+2S5XmOXk3uaHatios0EI0ZnxCp6YXc8mG87WCmxVPD+73T
         Nl8a7eqwncKkKVTsTF+kg4vAngCkZjpt20I5TLL5auK9gW1xJyKUdJu7hyGPokHEHz8W
         J3h6PdS0kDpSlf0j9u8d+nHpAFMZgDUOAxw+AVEpKcZD8qK6UE8njHjXUJ0W2em8bOgs
         0XXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        fh=LqVljnA5YAVImlk5alhq8m9ZlBNI4IYiKwd3pVhjnzI=;
        b=O8tnWzrXX1nfyeIz1ziNiH299n8HITklZYft1yw/6q3Sj8g5gOJVanQ+cQESTtoq9f
         3TYh54Z0S4GQoJYe4z52SWtMa7ZM7/xe9+bcQ5iKQakAvSIUcHYdYVBpM0P7+iwCQRa0
         6SlWRhLxRMBvpgCR1pn2u/s/m1NcPHQF6x3c2pi1g0VnpsX1jq7aGgllENxUgw5XaTdd
         GQv3RjECkZpNWtHVKovwYgC0FWxnjLD/2hEq+jPnLHeRKAA0jbC3wZhj1Hem5u/n92vp
         FAN2E9HvkAAN4Ne+OyYTGEIdFqWSCZISTPWNQ3O2Cr/UfdBQSvXsnoZYonnhmoY5Cu8E
         /SbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751424; x=1798356224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=MCpQX3g3Ay/dGM/soGmCbO8BQelFCCRRo+LERrkrs/7PCmfD9vtO0QbShPZvgdIEAE
         qRsK+BqqGNcB377JHKvZaRo4VjPZ/6C8CzZ2u6ADNz3vHAyyasYA0Zu3RlbyybyqF/FD
         UaBZcDoaY7kLKsZtMj0yXVlVKr/BwPXmGVv6ktsSgh/T5RnSYfj4JLefl/NoXP/rJbXG
         BmylIBYMqJ0iOVpDMoB5XMdBcEakSDaR+hJY0s9snscDCRdRuSk/WrTVu02/cR+GcQeJ
         SPrVCoY45XQYdmJUpD1YwoM55e0wkDbJSasjxVJ7cX8m72QiLlnZ211eHt+dDD6CRLmE
         CB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751424; x=1798356224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=oSRs9OFKPnC+i04olHS5nzKoR3rxe9jsgw/WETv43kSJ6XoX73XfGqlhBAAj9Pqm46
         P8EdOpGKJZzJGszlJ282AeLvjR/uKbysNKFrbVJC+/jZbDJHVs8HR6wCjA99e9Y7ApNz
         uxNDPz0DUVxbTCwJSSbjn+vEpcPgXzlbErTfDR2ZLYt7SGBouHq+QQDbZbdhNCiLbzHG
         nBg5FbGtR5mNLX08OY6ykUDa4uxeoFr3VAp5MbVUfpkYYgH6wsCLkecRLI77sW02qU0w
         e5SwR4ZyAojrmsoaUYy9kAZVT0bCIN6i4jDGyLreu0SnC9UU44ctpBw6wFuVLBl4cvSi
         j6Zg==
X-Forwarded-Encrypted: i=1; AL+hErG2HUkMJbnV/h0Xjua45GpbKXLHJI2fH9CZamzDfQsO2y39zU4eb+fTlmkuL97WdiYHTWbgtT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF5+Bo7BhJViZJd7GAFnssCuilaDuvHRRgOF/X9CRAURJoGmMT
	oIkDTvV5GnPuZtnyz7j/4Xg2R9BEYsjzwkynFH+ehK4DwAX3VeijuhkYCMA8rvQap02jvmzXU6g
	PYdn43vJm540wBr6z2SLK+GYFEp/sVQA=
X-Gm-Gg: AZFdTZdxLxzwHUZrZfWWX6qttW5KN8AS27BwSaJJu9Xe7Dsg00dD7l2EDLvCkMMVwGR
	bBVRInJIbk+fR7F1MN2SR2w9KST0CEDzwNH7AfeRHmhTEeU7hCu4wbmJAFLnV25BAB4Nv2M4RiO
	3hrAK1KEkW2HFwHCvO1NIHp6qgco46uSRWn2I0FCW1lrmWPiDXuDPTHIAUI7f0WdFKWcA5OK5Mo
	4qtYlgx8UDbW8GLDUVLVBH/Ew9/OU9WcvPB2EZgRW6Yk5q/1fAnmmT9xSExzeKx4IPnViesu9E2
	3PJzJKgSx6DDIpnDt27nbQozvTOrgNL8ml3mX4I5OYMRkmt94pe7C/ofz3I34J7r0i1U+EZ4E0/
	gFTZ/Zx8LDfPQav0ODK5Mz3IRC4rzKiP2y331zWnuiQgpQLU/W8WfJdnDaZADMv9JYW8i9gRAaE
	FzvD9l
X-Received: by 2002:a05:690c:a845:10b0:8b4:e6b0:920b with SMTP id
 00721157ae682-8b8e327839fmr8710807b3.6.1797751424120; Sat, 19 Dec 2026
 23:23:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164128.4065204-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218164128.4065204-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:31 +0800
X-Gm-Features: Aa3M54rZ_4OJjVSw9nebCSB97piJooMNq4QFTTzVIM865G1qwSPcv0cD-8bOc5s
Message-ID: <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
Subject: Re: [PATCH] interconnect: exynos: register QoS request before adding node
To: s.nawrocki@samsung.com, a.swigon@samsung.com, djakov@kernel.org, 
	krzk@kernel.org, peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com, johan+linaro@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:41=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> icc_node_add() can invoke the provider's set callback to synchronize the
> initial bandwidth. The Exynos callback updates priv->qos_req, but the
> request is currently registered only after the node is added. This makes
> the update fail and triggers a warning about an inactive PM QoS request
> when the provider is probed.
>
> Register the request before adding the node. If registration fails,
> destroy the newly created node directly, since it has not yet been added
> to the provider. Keep the existing cleanup for failures after node
> registration.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS=
 error path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/interconnect/samsung/exynos.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect=
/samsung/exynos.c
> index 00c81b7..107f5a9 100644
> --- a/drivers/interconnect/samsung/exynos.c
> +++ b/drivers/interconnect/samsung/exynos.c
> @@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>                 priv->bus_clk_ratio =3D EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
>
>         icc_node->data =3D priv;
> -       icc_node_add(icc_node, provider);
>
>         /*
>          * Register a PM QoS request for the parent (devfreq) device.
> @@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>         ret =3D dev_pm_qos_add_request(bus_dev, &priv->qos_req,
>                                      DEV_PM_QOS_MIN_FREQUENCY, 0);
>         if (ret < 0)
> -               goto err_node_del;
> +               goto err_node_destroy;
> +
> +       icc_node_add(icc_node, provider);
>
>         icc_parent_node =3D exynos_icc_get_parent(bus_dev->of_node);
>         if (IS_ERR(icc_parent_node)) {
> @@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_=
device *pdev)
>
>  err_pmqos_del:
>         dev_pm_qos_remove_request(&priv->qos_req);
> -err_node_del:
>         icc_nodes_remove(provider);
> +       return ret;
>
> +err_node_destroy:
> +       icc_node_destroy(pdev->id);
>         return ret;
>  }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
