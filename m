Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540924;
	b=g55QDZpmMgeqHfRn3wvq0OBublGIXrFKj1I8j4efpZkR9jzY0IVeLlwgo8c/SCDTmTfF
	 hzzuAShVaRE2O1SZTwnBZQSIUA0dbDCV7hudflNrhxkg2RBfNsj3YHtu6I9y+kb1jgXP6
	 XuUDFufN5FlmOLAfKc4WoubbRrGfyvt2UNtlbyQgDmvfJx/pEN0iLz2scjGo8oYLmRd3W
	 OvSGY8kgF9ebAO17ZORGwXrzwUP3Un5+q/ZdhZx+8J8Rl/N9155Wdxg3+TGLNumFguF9b
	 N29cHDw6wMQrsEdGVhYuzebWCpK8VJtHxoJWnuRFXAWWa+iyEAXpt/pFTGqP1dbQWMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
	b=ARS58u/2wGxm3UbEWGGVh0JDZgAlNe50RgG36mXwqnRh3FXUPGPxAZe7KlRdwYi9sfsP
	 53W2w2mIDbcmODxPIISQZpG+RtMhxrPdor50a8xiAcwHIzXMZQjfee6+ldDG/hcllFrPu
	 jRndHU0vYcGihkMvHm3FlpeZ37MWfMjDhCi4jftDcZp/ep9LQOX8lQz80jR7gh7ZLP/fo
	 BNOsmfI5FCUyWSPI9cbLFjcg9rUV1yyiTM7sy9gVX8fjI/6KitlGwljAIRXNbj+Mx8yj8
	 4wGwv8+CCxQazfn8hnde+7wV3QXxkEtIN1sRyqGDhq8wdQgLotyjsATzqq+pWa0GGXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BmWvp/lh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D176606A32F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D176606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmWvp/lh
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1095808d50.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:55:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540922; cv=none;
        d=google.com; s=arc-20260327;
        b=Uyfo6rxuLhitQCvDaIYtkRDkpC5yg6AOMNXwNtniBTcvmpfQ71MZORlL+t5/D7DQIe
         VTK+3Q1f0DzoZgzkpWslJtF2NHJcx8xnPTG0ZHJESuzV0nYwyNb0lVTYV0IRIduMTaKx
         PnNzxXw2VFOhO8KzydGb2gwp/7cLjK7VTJRo0vegc9QqjzDU70yjWZflI5mIScj7/9Mj
         wi48V93++shrrT5Nl5aPLh6hdhwA6CdfiTN/gahxnnnMTic3ewesGVJqGBQOvI0i3hpb
         Lv8IQz8PD8fEkUez1EKxL/lEdIw6ZVNHA0OAQt2aucYMnh2xuw7zZ2IylDTTlSB+Nf0x
         pxYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        fh=+S+Xen1uH6UASLeTrHnJY9Ca1arcrgZ3brbwkgXi884=;
        b=nG8HePFG1PQ7YiYW2Fq5SXWtfh5fFiwv2cRzGDoKvw29DTkQit+lnW9VQZuoGrHHiI
         ebfnIv49iurLumEXq15BWcj18KS73t2jPjKeJcgy4DRV78X3B1Y114ygw2QMIR+JbST/
         O0GYc+4DcDjRTp3v0UhU5ttsZnrqA6bAloLMt2nY2gee6Uq1Yd0/LrI/xbSO6Dv1RI5s
         /PvBZcGBe6WaQsqavQlGdZcdyOgV3/ilgm9dQQhr4DktjJ9jeBy7PEVHIO3C73pTQUso
         0mwLPJPETJA9+Sk41LT7uiATcmK6Af6lx+fAYzVY/ahDTElJn7hLT93GZB27+9WwyHfS
         EYKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540922; x=1798145722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=BmWvp/lhXyovusqzi0NI9+F1PdUwKhGNpWWnK2M62oYoh/AqZS5Bj+2RTPRm91vSws
         d4Py5Gu1ohiPXB7y/UTW+dT9AB2uNz5UL96FRcBtLSQrGfePMQzKGBzw11i9dLtx14ZZ
         i69caT7WvXk+beTnIF6RpnWcjhH7wujDsBZldZpH9YdTiw3iMD2m/Epl6goPYNlw7mMM
         Gwv72IsTwse19zhaMo1YBxB3B1XUjlVikEMmpgKLaZW7C5cCIH/40KJ4KAv+eWqFYDwB
         sJEdIIW3vfgDZaJXcg88C9C5sZSbnH7dFmag2yVj+dZ/0B8S4Ml/yXdzj3nnRKKWEvlC
         heyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540922; x=1798145722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=tvrNISeepbgBScouZgeA366cP7apEVx/gJt4JA+ZTsJh67hEodAUDz4OnQwYmDxfJu
         4DhTEGxGhnZe2pOdYFICu97nqqtfO/fL7TJ94YAN3srkmLMIjfQmfVSbTqBdtlbpukij
         FUyX2ngcBp2S43fanPBWbjC1aQFRuRuCFdPd2pq/svGD+Rd+g7J6J/GOBoIWIORpUIFf
         rYBKKUACJd527i0zGfoZpXveICC19uwenml2uQcw+ZYGFBOSoA+EvAezSGE2aoZT04Gm
         hW9g5vrUzL1qYD+9zyR9Zk/0ldy5lqh+6gmSKyiiu2BlAUs5DwD4PmkmKFMdHZ5TtSTf
         ayIA==
X-Forwarded-Encrypted: i=1; AL+hErHUBzQeaXrR/P2eYBaNQQzlIN2eK3nnPVDAreVMistOoSSM0JJXmuwr5r6ADg3pwZ2mpNxzGZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHURUukYSHVGG5c07ef6qGrt7/Dvf4KXxC2xIjk6y/ES1BxDjP1
	1BBXHv3DYeJzelCVQTmoHZPFX1j0WcK+GDUqD4ya+hFVPuMRZMTDvnmaZdlk5vyTuBrQD1NGTDx
	5irWthmaQMsg2sxHIOGwiNqZAtg0Zn14=
X-Gm-Gg: AZFdTZdTTxIq+o1H0NjBYugRqZhqXpN+YMbDz3phDqc/79LM81cPRjrgnCesn8JmMf2
	KrVfGZiAAhiusWfRDQ9J5jvLwUHOBBjqi3QB8ms04CIn6VPY+uqD0hg3JNWqwqfMGpkb4YN6g6C
	LRDbv5UCE5MBE9b4mWR2wSb6zMeyn0Z/okCgXN9gyv86y0O5g01jbK04iF4r8c2ez7wh2gfjjIT
	1RLGjVr+h+QN/opjrfBOxJ+QkNI+TGbNjPNLt3Hj/ZuHyrqYFL21VskTQJOq4Dvwx6isnyfoIps
	wrazan5U3OOj6Fsm2DSIVc3R/0Rxn2Ktb/KhWOdZOeU5VxFxbgmJjch4oV7R83KQeP6XfwM1nu8
	fG+r4e/iaKz1cleHUfivxnps0HBpoFchJv01YAIq1iE8vODmSjvZxr/jum8LQAYLhAsidyxy6Aw
	JQyOIHpQbV2KK7YL7cFUYjVDFVgkhaCipqXEsA1g/raqw+/lcbQpnkYNGgkmTqNlgOu4tmidCsY
	GYcHJ4d
X-Received: by 2002:a05:690e:4199:b0:680:c94e:c2d9 with SMTP id
 956f58d0204a3-680c94ecc09mr412450d50.26.1797540922576; Thu, 17 Dec 2026
 12:55:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com> <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
 <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com> <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
In-Reply-To: <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 15:55:10 -0500
X-Gm-Features: Aa3M54rJ4yaYXjSvqjYuqSp2RZt2Bk1mgfQDJGW2NhefCtvteQqFFUTs-XfTlvY
Message-ID: <CABBYNZL7cPwFFrf2EMRpswTrKOzHwL8gn9+EmUVz1TGYxGUZQQ@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev, 
	Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 2:21=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/17/26 20:01, Paolo Abeni wrote:
> > On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> >> Hi Paolo,
> >>
> >> On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com=
> wrote:
> >>>
> >>> Hi Luiz,
> >>>
> >>> On 12/16/26 03:31, Zijun Hu wrote:
> >>>> Broken HFP over HCI data path is also reported for the Intel btusb
> >>>> controller 8087:0a2a
> >>>>
> >>>> Core spec requires [Input|Output]_Transport_Unit_Size of
> >>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> >>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
> >>>>
> >>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> >>>> controller.
> >>>>
> >>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Un=
it_Size for HCI data path")
> >>>> Cc: stable@vger.kernel.org
> >>>> Cc: regressions@lists.linux.dev
> >>>> Cc: Kiran K <kiran.k@intel.com>
> >>>> Reported-by: Adam Reeve <adreeve@gmail.com>
> >>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@=
gmail.com/
> >>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> >>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> >>> This fixes one of the few known 7.4 regressions. Since we are closing=
 the net-rc8 PR
> >>> right now, do you have any objections if we pick the fix directly in =
the net tree,
> >>> with your ack?
> >>
> >> Ack, please go ahead and pick this one. I assume the one from the
> >> Fixes tag has also been merged for 7.4, right?
> > BTW the fix does not apply cleanly to net, because we don't have:
> >
> >      { USB_DEVICE(0x8087, 0x0a2b), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                           BTUSB_BROKEN_HCI_TU_SIZE },
> > //                                          this ^^^^
> >      { USB_DEVICE(0x8087, 0x0aa7), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                               BTUSB_BROKEN_HCI_TU_SIZE |
> > //                         and this ^^^
> >
> > are that somewhat related fixes or we can ignore?
> ah it looks like it depends (builds fails otherwise) on:
>
> https://lore.kernel.org/all/20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualco=
mm.com/
>
> I guess we would need a small PR with all the tree patches, directly pick=
 them
> all, or eventually accept the regression.

Yeah, it needs 8ea8d85924c3 ("Bluetooth: btusb: Fix broken HFP over
HCI data path for Intel controllers"), it looks like that we missed it
as a Fixes tag, anyway I would carry both since there are 3 hardware
variant affected, first 2 were fixed by the commit above and then
latter another variant was found with the same problem.

--=20
Luiz Augusto von Dentz
