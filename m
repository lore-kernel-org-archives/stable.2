Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296841;
	b=gYTLqY/k8bVbYz1jfEMqW/MFHkBiQXaikAccwaPK3IlbAOSCnFgEZdsgyw4lM5rwdscr
	 eL/M/onfc/dDH/Ix6A/wVuhXiyHebOzWlqMiq0mIk07/Iw0/aR0SJvHsGblqVpnYkVpuR
	 fkUOzC8UvVQ6jdW6Y53kgYjQQG//w0NSBU4wtGuJToKFeCNrb570M+vFHGKfuLBevqH0O
	 QqC8gAa+66fdCInwqAbkyaWPkJKVAqZi8cGiK7TYIr1g02153hnVjqhj3yfSvQODapvNr
	 QD1ieB143lHf/h0wqjS0cyJnGkrrlVMOcAVBmyID98MY3SsMy6+Y0tyD0rR8u9k+/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296841;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=jmClrU1T1KZ2Ft4PZT5Xxhb49rgwEyIBWipMNMJmjjs=;
	b=rg5gejcUb34dnntgrJrdxB8kaco4n1e+h6FW777fUWqQ5RCE7W3K5aPbaDTyplHM0NI8
	 bjmBrtG3dUNvl2XwNtG6qxkA9Sbj8JaoXzgU5JKeXueNFMXwHgYTwz5EquIzas1XRbP6h
	 yuigy2pg4c5GHGljf+Hw6tKA8QZI4g1QdRAmHGuBPUQcAATVPcoBcU/ZuxCr0FPLOL1BD
	 PqyvhnShaHNBsG87TjY46jtz2CVZin7q5WwsWQhIuTFPASzYveydOv2J/y4tfjV9KuP1V
	 gzU1T28UptyCqQZ3xnSVWUmVfcS12SX8HeGNQVq1LWNIZV5bTdZyx1sxKi203y7KQxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106C9606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 11:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.171])
	by APP-01 (Coremail) with SMTP id qwCowAAXPfdjUBFrP_4yAg--.16556S2;
	Thu, 03 Dec 2026 19:20:04 +0800 (CST)
Message-ID: <072945798bd38db63dc94e0b50ee4f575ea3faec.camel@iscas.ac.cn>
Subject: Re: [PATCH] drm/loongson: Do not add a devres action on every resume
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
Cc: Jianmin Lv <lvjianmin@loongson.cn>, Qianhai Wu <wuqianhai@loongson.cn>, 
 Huacai Chen <chenhuacai@kernel.org>, Mingcong Bai <jeffbai@aosc.io>, Xi
 Ruoyao <xry111@xry111.site>,  Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann	 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter	 <simona@ffwll.ch>, Philipp Stanner <pstanner@redhat.com>,
 Bjorn Helgaas	 <bhelgaas@google.com>, Krzysztof
 =?gb2312?Q?Wilczy=C0=EFski?=	 <kwilczynski@kernel.org>,
 "dri-devel@lists.freedesktop.org"	 <dri-devel@lists.freedesktop.org>,
 "stable@vger.kernel.org"	 <stable@vger.kernel.org>
Date: Thu, 03 Dec 2026 19:20:03 +0800
In-Reply-To: <BD607E9B-E199-4669-AA48-F29A84DA0E08@mbzuai.ac.ae>
References: <20261201-s2p-d60-v1-1-d88cf22132ab@mbzuai.ac.ae>
	 <943081d16341165cb34ccbc5b3d0f966c6369d44.camel@iscas.ac.cn>
	 <BD607E9B-E199-4669-AA48-F29A84DA0E08@mbzuai.ac.ae>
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
X-CM-TRANSID:qwCowAAXPfdjUBFrP_4yAg--.16556S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCw1fXrWxZryrAF47GF13CFg_yoW5tw1Upr
	ykJFy0kFWkWryIkw4Ivr18ZF1YyayFy3yrZr1DG34Ig3s0yr97tFWkX3s8ua48WrykW3WI
	vrZaqFy3ua18AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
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

=E5=9C=A8 2026-12-03=E5=9B=9B=E7=9A=84 11:17 +0000=EF=BC=8CArina Kharlamova=
=E5=86=99=E9=81=93=EF=BC=9A
> Hi Icenowy,
>=20
> > Will this lead to -EIO when the device is enabled? The && operator woul=
d
> > return the false if the first condition is false.
>=20
> No. When the device is already enabled, !pci_is_enabled() is false, so
> the && stops there, pci_enable_device() is not called and the whole
> condition is false, so we do not return. -EIO is returned only when the
> device is disabled and pci_enable_device() then fails.

Well okay I got it reversed.

Sorry for the noise.

Thanks,
Icenowy

>=20
> With || it would be the other way round: pci_enable_device() would run
> exactly when the device is already enabled, which is the extra enable
> the patch removes.
>=20
> Thanks,
> Arina
>=20
>=20
> > On 2 Dec 2026, at 10:44, Icenowy Zheng <zhengxingda@iscas.ac.cn> wrote:
> >=20
> > This Message Is From an Untrusted Sender
> > You have not previously corresponded with this sender.
> > =E5=9C=A8 2026-12-01=E4=BA=8C=E7=9A=84 02:56 +0400=EF=BC=8CArina Kharla=
mova via B4 Relay=E5=86=99=E9=81=93=EF=BC=9A
> > > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > >=20
> > > lsdc_pm_suspend() disables the PCI device with pci_disable_device() a=
nd
> > > lsdc_pm_resume() enables it again with pcim_enable_device(). Since
> > > commit f748a07a0b64 ("PCI: Remove legacy pcim_release()") the managed
> > > variant registers a new pcim_disable_device() devres action on each
> > > call, so every suspend and resume cycle leaves one more action on the
> > > device. When the driver is unbound, all of them run: the first one
> > > drops the enable count to zero, the next one triggers the "disabling
> > > already-disabled device" warning, and each further one makes the coun=
t
> > > more negative.
> > >=20
> > > The device is already managed from lsdc_pci_probe(). Use the plain
> > > pci_enable_device() in the resume path so that it only balances the
> > > pci_disable_device() done at suspend. lsdc_pm_resume() is also the
> > > .restore callback, and .poweroff does not disable the device, so only
> > > enable it when it is disabled.
> > >=20
> > > Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > > ---
> > > Found by checks derived from the spec2patch kernel API specifications=
,
> > > with the help of an AI coding assistant (Claude); I reviewed the
> > > analysis and the fix.
> > > ---
> > > drivers/gpu/drm/loongson/lsdc_drv.c | 2 +-
> > > 1 file changed, 1 insertion(+), 1 deletion(-)
> > >=20
> > > diff --git a/drivers/gpu/drm/loongson/lsdc_drv.c b/drivers/gpu/drm/lo=
ongson/lsdc_drv.c
> > > index 5a13df31eb90..e5b7b34d739e 100644
> > > --- a/drivers/gpu/drm/loongson/lsdc_drv.c
> > > +++ b/drivers/gpu/drm/loongson/lsdc_drv.c
> > > @@ -428,7 +428,7 @@ static int lsdc_pm_resume(struct device *dev)
> > >=20
> > > pci_restore_state(pdev);
> > >=20
> > > - if (pcim_enable_device(pdev))
> > > + if (!pci_is_enabled(pdev) && pci_enable_device(pdev))
> >=20
> > Will this lead to -EIO when the device is enabled? The && operator woul=
d
> > return the false if the first condition is false.
> >=20
> > Should it be `(pci_is_enabled(pdev) || pci_enable_device(pdev))` instea=
d?
> >=20
> > Thanks,
> > Icenowy
> >=20
> > > return -EIO;
> > >=20
> > > return lsdc_pm_thaw(dev);
> > >=20
> > > ---
> > > base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> > > change-id: 20261129-s2p-d60-877e4d1f97de
> > >=20
> > > Best regards,
> > > --=20
> > > Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >=20
> >=20
> >=20

