Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193910;
	b=ZvtScDub5ZVZQ4bVNUFqn1CWqmqVrWD0y9CxzS/ieyrd0ZWE/lm5Jop/+S9zZty3RMFo
	 lJNtpcLHuf+1JoU44LHPYcm2YbQJ9/kvQKkw/SaGpylZOkby54dWCBHzIgwi4qVNh88Si
	 iUxTdHf37ByCqmtaLUw/AC0boPkr5g5KzaPgx3McB3r4tYhPylxeoYoFND1/6u30qgtjt
	 2E76kaneveTjK5QOVft8ZE5kMNVwKH2VZnXvBUD0M7n/BetU5pjSO0amq+FIeOlC5DIST
	 VQGZT3zUszWR2NcmqgVm6CZbUYeuH2qPdFZwdEN/xV3Y0O0uWfnpA6ttSpKxfrMmZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193910;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=SQpASlt1G4fYpOe2aRbprxDuu19cGuRLVTsFpXaf6mw=;
	b=T5h+4djCrB10fAILaufHbXPnFMVk6lU244GHQ4p8ZECpNhJBGyYnKpEEuU6bJWWA29lD
	 nlpSnYfHuoHLIAIkcwHgtVsJyqsdu/4GjJ0h/1AmTUoOfqX0tC3Dt0hUGGxY7QXnNUsjV
	 rUq+AwVMhlrehtkWAm0Xz3B/dWVDsUOxC0ZiOwagUWSwbSqLnFBeQ5yKjxooVpsuz84xt
	 6JJcsIYB0oE3fyMPh2a1Pt5HudB+PTxR5z/dx1dP8FCidszrp7ilL92fQL8KEXSxMUVoh
	 C/MffmD6Rzy2VJjSUn621j476fwOVlRU35mNxA8e5XPmFTfCaGYMVlNkriyM5t/aVrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BA6606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 06:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BA6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [120.85.98.99])
	by APP-01 (Coremail) with SMTP id qwCowADXA_5Ovg9rpZseAg--.43736S2;
	Wed, 02 Dec 2026 14:44:31 +0800 (CST)
Message-ID: <943081d16341165cb34ccbc5b3d0f966c6369d44.camel@iscas.ac.cn>
Subject: Re: [PATCH] drm/loongson: Do not add a devres action on every resume
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: arina.kharlamova@mbzuai.ac.ae, Jianmin Lv <lvjianmin@loongson.cn>, 
 Qianhai Wu <wuqianhai@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>,
 Mingcong Bai <jeffbai@aosc.io>,  Xi Ruoyao <xry111@xry111.site>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Philipp Stanner	
 <pstanner@redhat.com>, Bjorn Helgaas <bhelgaas@google.com>, Krzysztof
 =?gb2312?Q?Wilczy=A8=BDski?=	 <kwilczynski@kernel.org>
Cc: dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Date: Wed, 02 Dec 2026 14:44:28 +0800
In-Reply-To: <20261201-s2p-d60-v1-1-d88cf22132ab@mbzuai.ac.ae>
References: <20261201-s2p-d60-v1-1-d88cf22132ab@mbzuai.ac.ae>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:qwCowADXA_5Ovg9rpZseAg--.43736S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uFy8uFWUGryUuF45GryUWrg_yoW8Kw4xpr
	Z7JFy0krWkJFyIka1xJr18uF15AayFy3yfurnrC34Igas8C348tFykJ345Xa48Wry8ZF1I
	vws3KFy8Wa1rAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l
	c7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73Uj
	IFyTuYvjxUqiFxDUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-01=E4=BA=8C=E7=9A=84 02:56 +0400=EF=BC=8CArina Kharlamova=
 via B4 Relay=E5=86=99=E9=81=93=EF=BC=9A
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
> lsdc_pm_suspend() disables the PCI device with pci_disable_device() and
> lsdc_pm_resume() enables it again with pcim_enable_device(). Since
> commit f748a07a0b64 ("PCI: Remove legacy pcim_release()") the managed
> variant registers a new pcim_disable_device() devres action on each
> call, so every suspend and resume cycle leaves one more action on the
> device. When the driver is unbound, all of them run: the first one
> drops the enable count to zero, the next one triggers the "disabling
> already-disabled device" warning, and each further one makes the count
> more negative.
>=20
> The device is already managed from lsdc_pci_probe(). Use the plain
> pci_enable_device() in the resume path so that it only balances the
> pci_disable_device() done at suspend. lsdc_pm_resume() is also the
> .restore callback, and .poweroff does not disable the device, so only
> enable it when it is disabled.
>=20
> Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
>  drivers/gpu/drm/loongson/lsdc_drv.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/loongson/lsdc_drv.c b/drivers/gpu/drm/loongs=
on/lsdc_drv.c
> index 5a13df31eb90..e5b7b34d739e 100644
> --- a/drivers/gpu/drm/loongson/lsdc_drv.c
> +++ b/drivers/gpu/drm/loongson/lsdc_drv.c
> @@ -428,7 +428,7 @@ static int lsdc_pm_resume(struct device *dev)
> =20
>  	pci_restore_state(pdev);
> =20
> -	if (pcim_enable_device(pdev))
> +	if (!pci_is_enabled(pdev) && pci_enable_device(pdev))

Will this lead to -EIO when the device is enabled? The && operator would
return the false if the first condition is false.

Should it be `(pci_is_enabled(pdev) || pci_enable_device(pdev))` instead?

Thanks,
Icenowy

>  		return -EIO;
> =20
>  	return lsdc_pm_thaw(dev);
>=20
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261129-s2p-d60-877e4d1f97de
>=20
> Best regards,
> -- =20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

