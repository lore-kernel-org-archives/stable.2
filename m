Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421737;
	b=PiED5LvZp+QnhHuxkXr+efWhOxrdl4yq24f2YRNWIzlW7ltYLR8LfaX4sJp/ehFBoS1t
	 GvKSzqPPr4MZcpyAgAIbShLp6po4eGJ4a/zcrOCGfq1BntXTABAjEgIdbbM+ni7AnglAn
	 sqKozqJIxzRIlRXIP274PMAy+pl6HxSzMfBiE2bTyLhQsbaUYJG8facYSxuhN9Ct2/x6i
	 qI459VAo3iYbZ/Gzrrq7y5Lfz5TrfkG4sRxfVrhNR0i8tA5jIQUsdSctJp/5Zrp6IkxoK
	 pQodDtZwR9JbcPjWxisTj8ShSdyyHKlDjn6+xsiY56R+YJDa8ak2H/3ruLi3OZ56U2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
	b=ddRkiBOb74bt4gFDKeengYRp4Gq1dh+HWluQMWNFatKsC6Mo1UrHAcUp6aFSW4U5tooi
	 Bt+f9WSv8NwVOMR5iG3HoqQe27jgfaTWSeMoCFkUevYfe2jY9xo3aCCn3HUfpjOByuCYq
	 sRn8ODkG5gbEStag7DV3KyXc2/9GGE+jVsICD9m6kLbqwWgD7uhdlFQVWkyJ7M6uZgpV1
	 o1IlxvVyui6FJjhuTz8er6pSvFmDJ5fEN17DFX78U60uV4QWEsKXfuOqIq4i8jegMl8h0
	 MR1EPN53Xn5vMjOc1w9i+ziWqs33Hd2rMgFihr/6btgDRs0QRwxjRCEdoSlexlebI6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CEPkfQn2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3AE606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 22:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F3AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CEPkfQn2
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so837145b3a.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 14:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796421736; cv=none;
        d=google.com; s=arc-20260327;
        b=TGmeadU6+Mv31IszoxIwOJi63N1JhGNtZAhh8F0TwnGKFDxc8tx9mJbUvERTLnYvU7
         i+61/2fDUldDROqXQ33YXmCji5R6lRQQOPRY2lgxnBZyMX6VivwEaaVpOef3smuptvgB
         x9FAOQT2Yof/v/mUyqwFwn/pytOuUbjuCDoWYoLKtQI+NFsARkFCC7DcwLUPIBEh/U30
         Fa8wI52JEhcVn7Ea8qDhkFmySFzvFtbY3mifpps5QDiHO8o5Yvf1c9NKkZ3BpeZ6Vpvw
         zfhLJX6ABAMBAegY3/1MefA4GtZugN4z+NBtm+33wFk6p8rbV8dLoow+2LRtRkqgYJPg
         xvNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        fh=j9Da733Mwx5Id8pjcbKXKB/R6IxRGcxX2/Qfpqu+dFk=;
        b=QjAUxe76TAVuTKC2DXA/ddWym1tWcvgtqd6SmkixoxBuNTpOsp8rwIs0d7HQ18AxSy
         ArEWMZ5kqornqEb0hsZKmmR7Gp2a+9ZyimOAVAJdnL4dfyszH5jpd72V1Ui70lic0MmA
         l1aARVydecCWG0e7EvkHYWuaqx08zSF8qpzkwEtzrOrxeiO332XYwKhG4Ie/ll8kxzh+
         6FnfZ6QlxhVp2Ffiu12PZWD/AyORRK+qp/4g/8Q7/4jMz44v1YB2qRX3gPhsKt3hF7vf
         NgMs6B1iI1TokOZdIDh/xCPGml1785FtrpplhxTN66HAChdB9M031u76mAI0RoVYGv6p
         1qcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796421736; x=1797026536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        b=CEPkfQn2I2loK03IaKjjEQNUp08zRBMjwEHaDxoyJP2TVulQ89nmdwJtzHTQCLjBmy
         2v/t36j35W7eP9H4grGZEgzEsC2CL7pT8FUvDMe+rL9VfpE8CepVsCQwDHPww6RecqZj
         swiGtV7JJOy0SB/hDxi2dazxZ2opQypRvra1/aJQCPzXJrANPm0lGvLBBQrKi6c9MKqK
         SfMkLvWfcTO08sdl7XYVdOxbCfLhz+k6cTIz3Df3etHJwkWy02j45rQ0586b1FIQTgHh
         3MKyDpI0GO8SZUyFLu37vcl7YBPVcjlT0cMnjR+H5L414GFWtV4QBu6dPcCrxB+TM1Vh
         I2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421736; x=1797026536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        b=VYXPCeAM/T2iWEmQvHp8aCWzqwlDhIKaZN68x8su56g+j8WKUX1/RUnGiYFY2B5Q/I
         sPBMTiVVYenj9NAeec8JxtLnVMWHoX88/cQKDBsDV5AocPTukC+DLDQc6ZdYPevIwT4L
         fcXnR0cz7FNWebxkpP17sESk1Wvb/mlLpiAd3n9hOrlXfz1PqV6dQJD7k4MWW51/MG8A
         Ct9PC6C201Tt+TAM9C9z9I1jE05nyeAT9Whmq27/+nOkHpFGFtXTT5pTbpmFNY/arc/Q
         2mB5ShwSq8sU5JerZaOUqDbpf47F/iycNS1qpXLcwf/7Cd09tOaGKuAbQopYDZ3MOLQE
         1XzQ==
X-Forwarded-Encrypted: i=1; AL+hErENjOA0Mu8G1Xj/tcXqefOK9bkn4NvECz5PAJ1xAdTSpNe6sahw9ZK3IKRL8NkpnnBJmylcNp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4IGC8owr9EI+LQc2OcWa8KHoO4Gl0n4kBjuqt6Bez23HgGrmO
	4iQgVOWLWUV5sraQ2THHLD4Tv2iqLb1Xj1r09JL4qG8SVuvaFfvVK3bgUAxCy4KltwhMLo0yZll
	TvL1rYs2AwCM3FS4m0iksRpI7j9rAsUuUlkxXjHiA
X-Gm-Gg: AZFdTZcTXKsdZoRMl9Rke2kbT+dAUy7FUqPmbZGax1+7KAxUsm7BTZtS4Z285IVDmI7
	sCcaz2YdD4HSm5gz894YsSp/O9LfAtFskC/pTqPqc3rtMZNDD4t1Te2aOOpzfX0B6rOm4cuBdR3
	XO5ZOTkwWQyq1YGjmZk5BWbzKxV1kkNBMptip6hb99IZlapJJDnLfEVecskzbF6+a2VpbrNeZY7
	rVLpgrtj8j8NMLIUV72iP2dxhzaZfKqNMuoxPsf6U1o0ry9ZgulySQubWIUamgFsFDksL0SvTJ2
	A7r2NKEwUNEc8dqNW1PxVs/JS47Lw89U1wy11E1Vzc5Y+Il4VSiQv2DePJCmpstOnNR78tUROdS
	9d12HBvzZ2dhS1mee9hiSKuMnb1vkZEpUNjQOS2VPnyyM7SRF1+JPXztOplJy2jJiMEcV1olSJF
	FX3ewd3igPYPnmtw==
X-Received: by 2002:a17:90b:184d:b0:3ab:4f1:4f76 with SMTP id
 98e67ed59e1d1-3b5e06628dcmr3150368a91.24.1796421736081; Fri, 04 Dec 2026
 14:02:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130230215.673652-1-xmei5@asu.edu> <axDkCNuqvEWC0uHH@yilunxu-OptiPlex-7050>
In-Reply-To: <axDkCNuqvEWC0uHH@yilunxu-OptiPlex-7050>
From: Xiang Mei <xmei5@asu.edu>
Date: Fri, 4 Dec 2026 15:02:05 -0700
X-Gm-Features: Aa3M54rEK-ccX4V0ecTUdnoBqYzxcF5JrQifRVrfYhDQTrIhzVqMwmbuTxWxj_U
Message-ID: <CAPpSM+QxxVeSp3jAb=uHZNdp-2-Ddb3Es=4n1=VZn_jAWfRhoA@mail.gmail.com>
Subject: Re: [PATCH v2] fpga: dfl: Fix NULL pointer dereference in dfl_fpga_feature_devs_enumerate()
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>, Moritz Fischer <mdf@kernel.org>, 
	linux-fpga@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yang Zi <2959243019@qq.com>, co+9f3b5ea84e1e6799@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:48=E2=80=AFPM Xu Yilun <yilun.xu@linux.intel.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 04:02:15PM -0700, Xiang Mei wrote:
> > From: Yang Zi <2959243019@qq.com>
> >
> > The build_info struct (binfo) is zeroed by devm_kzalloc(), but its
> > sub_features list head is not initialized there; INIT_LIST_HEAD() is on=
ly
> > called later inside parse_feature_fiu().  If parsing ends without ever
> > reaching parse_feature_fiu() (for example, when every feature header in
> > the list is an unsupported type), binfo->sub_features is still all-zero
>
> Have you hit the issue on any real device, or do you know which device
> has the all-unsupported feature header?
>
Thanks for your review!

I don't have DFL hardware, so no real device. I reproduced it in QEMU
with a stock -device ivshmem-plain bound to dfl-pci via
/sys/bus/pci/drivers/dfl-pci/new_id.

The all-unsupported header was a bad example - it's not the case I hit.
The real issue is that build_info_free() runs on both exits of
dfl_fpga_feature_devs_enumerate(), but the only INIT_LIST_HEAD() for
binfo->sub_features is inside parse_feature_fiu(). Any return from
parse_feature_list() before that point leaves build_info_free() walking
a {NULL, NULL} head.

What I hit is just a DFL region too small to contain a feature:
parse_feature_list() returns -EINVAL, then build_info_free() at
dfl.c:1608 dereferences NULL.

  RIP: 0010:build_info_free (drivers/fpga/dfl.c:950)
  RBX: 0000000000000000   <- binfo->sub_features.next
   dfl_fpga_feature_devs_enumerate (drivers/fpga/dfl.c:1608)
   cci_pci_probe (drivers/fpga/dfl-pci.c:337)
   new_id_store / vfs_write / do_syscall_64

I left Yang Zi's wording as he wrote it. I'll send a v3 with the
confirmed case instead if you prefer.

Xiang

> > instead of a valid empty list head.
> >
> > build_info_free() then runs list_for_each_entry_safe() over that list,
> > which reads head->next =3D=3D NULL and dereferences a NULL pointer.
> >
> > KASAN report:
> >
> >     BUG: KASAN: null-ptr-deref in build_info_free drivers/fpga/dfl.c:95=
0 [inline]
> >     BUG: KASAN: null-ptr-deref in dfl_fpga_feature_devs_enumerate+0x59b=
a/0x60d0 drivers/fpga/dfl.c:1611
> >     Read of size 8 at addr 0000000000000000 by task syz.0.2/1096
> >
> > Initialize binfo->sub_features right after allocating binfo so that
> > build_info_free() and the other sub_features consumers always see a val=
id
> > list head.
> >
> > Fixes: 59c265babab6 ("fpga: dfl: store platform device id in feature de=
vice data")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yang Zi <2959243019@qq.com>
> > Reported-by: co+9f3b5ea84e1e6799@bugs.sh
> > Tested-by: Xiang Mei <xmei5@asu.edu>
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
> > ---
> > v2 (resent by Xiang Mei on Yang Zi's behalf):
> >  - Fix the whitespace-damaged diff of v1 so it applies; code unchanged.
> >  - Add Fixes: and Cc: stable.
> >  I hit the same bug independently and reproduced it in QEMU (ivshmem-pl=
ain
> >  bound to dfl-pci via new_id); this patch fixes it.
> > v1: https://lore.kernel.org/all/tencent_EFA15EDE0B67CF3347A9EFD9A05E6A6=
20D08@qq.com/
> >
> >  drivers/fpga/dfl.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
> > index 6f5fa7b2fc54..700540ffd31e 100644
> > --- a/drivers/fpga/dfl.c
> > +++ b/drivers/fpga/dfl.c
> > @@ -1589,6 +1589,8 @@ dfl_fpga_feature_devs_enumerate(struct dfl_fpga_e=
num_info *info)
> >               goto unregister_region_exit;
> >       }
> >
> > +     INIT_LIST_HEAD(&binfo->sub_features);
> > +
> >       binfo->type =3D DFL_ID_MAX;
> >       binfo->dev =3D info->dev;
> >       binfo->cdev =3D cdev;
> > --
> > 2.43.0
> >
> >
