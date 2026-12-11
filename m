Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797018150;
	b=l2S/JxE2G8CMZEDjBaOg8sHqsGsqgAHWZKNAs70McOVcjSYXYmV6bnvsUEFv/a7CvSnt
	 WcDJJJP/blzYWHYABjviFA+8moUqxte4MUITL5gbJJOxtylx39mTrmls3dDcubk902EPV
	 p5rNDLO/KBkLloxX998UF9TVa7O5lzyQPIefoCJJuOQjOivx2fsZuGa1ievGn1ECnNa+P
	 Gvm6qwNjcsxfq3A1p0MYH/VPAf9dNkYbKsOfZ2ILeKEFaogLpl4PHm0uGa7NZoBqAsMPT
	 fvS0frPKX4tqXoJfEJ6tA5Uh5U/ehu2FDWxOGD7E+QO4JnciNdo/HI/ubOM8LbJ7i7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
	b=XuDrYviRYfaByxI9e0UhoeMKpf4JFnQKaXZTFmQXLyYdRmy7ek6CXjjBVnSnnP7ekRc/
	 6JivqZyql8FYl3X4MVchhX3slAfeuZIpRN9bHlEaBB2LiQmWdUaSWJJygjgjd7NINpOmt
	 HkdcLIrKmLoQwYb4HeexX8Dc6TqsFz6bHQystrBmcbUzlI7u+AeiOQEx9BRm0zLgktQ5+
	 mX+XgAFv4NL1pGX3B6JqOytC40ALDMqhscvSp5bM7JjU38AnimgK75udrilZ9ua3PXsuG
	 jDDqA1fTTq2A1FE0UIUQ9b2h3LhPFbREfqMJHYRxuoHo0or0dxQC3x1eUCBLuWxxR8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P10TWkot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1779606A696
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1779606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P10TWkot
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so8794831fa.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797018147; cv=none;
        d=google.com; s=arc-20260327;
        b=lmMRGoBcqQdOQL21/ZeREtA8FL8i6HPzrE3RQyX0xeA1V1/bQvHH+PNECwTVe/tt2x
         tOTPTRn6Fu00BJkIv6HR5seTO0C181vMvYjMDv760wgEKooYhKRfqRQ9GdOcdO1FN6AG
         EEluekohjp/4BaW71UC6r783oMHQxDgPOxD3Y1+49KeIP6PnBO6wxux5CiVcxMGqYmPm
         PwSqOJZjJMna6OAboT7jKTOeOIyLXYD0AkDVJ9bvsFyOyLjDtcMto96fLzJMOvJg2A5w
         CO4UN4yqMqsSVGE7p1GpvrM1z/uX0nD5NMgV06M4pJD7Nkv0/TT5FxXoPXW7jWJ06ChW
         MeVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        fh=lKVeMkq76tki+BN5nxKAr4Yrd5EzmLHeOGgcIlm1+2s=;
        b=EbnLXCiRCkVi219NGK5oGTkoSMrmCM0zdqMcY51ZauscaJZKHeJaGrOl+7mb1shhdF
         yqzSQhuXxVtodR8EO3UWhKlAi8QZkq9PTqbn6sEXKSUf7PMuQtzAnUlmp9afJyeRzC+B
         GPt6DbiT/cF0VigecGLR0cBudfPCdPTTsd42f/pf87sO8Zch6Dcazq28g194MHy94J39
         BJ9Eif06p44iqdEwdG0s9yns+GTknUhkYOc87V4xV0cLMts/+DpYyFubtzFudHr2H8+D
         3ywP5/lrGyOH3sSKl6m1IRLJeSTIq/7QMABWTSB/l8zNk2BL+wQO8luyGiOoShRP4I9+
         nTNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018147; x=1797622947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        b=P10TWkotffMEmPNc8Sy3mgq84Y7g0aceT590k6YyzE7GPEz8RmdA8a0aNxpCqZX0Q4
         +hivBEtac52RPOiRujrjbF6+rPadfkevgZX8Pm5i0U7a1cUYK1rtNMXTxnPEaoEH6B9x
         3gJpNySevJFbzJIV38zcpWdOAScjj5ZGuzN/5c/NXPHUNjgAfm1YJbTdu5eK++WQsngb
         93G1NZzQV/6ab3pzQMn1lVrDS7+nz6QAzWF0JDEWq62ptQ2YjpDzibsXmkhqmLhbxcDT
         JPCZLuIm5/EJWtVk5ArKMurZv1oUJEhOAx/qllUAU9BT9knh0/ZoL/97Jbi9K0AKzy+q
         KdVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        b=pC2dsedj5DjZq6U7nzqzujexF2I98OuFX7VXD917XiFdHu+lOMYAmnhOTrb/9EV3d3
         jibPivPczWM7L9du+y3b+md6+4T78yECYSL/X3O/ExVQdVBedoGN3MRAm15QKyFd4SdQ
         wgnCCQRAyNyI84Hrl8QrU8p6O48CfYO1U+g9L88liaZ3WJYW8mgq4o6M+gRPAM7UE83z
         H0kqCaBNlGpb6aR+uC5p3DEPaUxk/qXYxMhm6h4mTif9LCQf/Z5mit9PKZdI0oWZ80BN
         wm7d9W6tRwxaDs35wSzzJrbt2BCUwQCS+mxRs2H7boJLfdnhBcxDguwugqqDP/MdLAdv
         Rleg==
X-Forwarded-Encrypted: i=1; AL+hErEhwZC5LS3vLeWd96hLvO8J1EEvQ6LlQ051Jje+J6CIsPZ8uax8HaJbS7Cr69gf8+lAliik+FE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm2ePvdDtNZym0JqEGN34KrzKP8xvXJ9ZNXDpFdEu4r7/xm0Ap
	TJncRW02s2D1D+fomfZgrlSOrAVZluKKri0XMvJD2LmCcPWfmwC1CTAw4WieXyj38kXjHKWGPX3
	dZX1efWgiOQPdwFrXjvlE0bKmnvIW7H3n3B0T7vPi
X-Gm-Gg: AZFdTZc0q8zLbI27ij4YAq8CL8g9kZgsF0uWDEHtKCKF+R5LftjSlIglrkiSC4R5tLI
	vR7PN2jZe9waKayeRrtyJVtP23AgUZONTcSduo9J4teQisEj2lbji+39ZydNFlyQ+rjM/uF+kOI
	ifOFJUty7EnM8kx64JHo9WoQGVhVQDM+I1GO1N84tN3UcFSNC0mWWqSH8CpLyh+1bWyr5ZtyC89
	rm2o8rFN5ZOVZPL6zXxHAHuJfqg/RG3iQ0S3gi4BL18F7kjNbWJWP4Lv5F2Q5T0Cki8PzKejg1X
	Ow6d7Pbi/th4LuKJNp6jRHl61+5TtKorhWuVTOhGU0ZOiS8IRnmn+S1clw2qlpTQRDc6tytRis5
	cEhsG8ePlA2Qyku4UJpSj96CJ9RHAbC3Fr835RpNI/LAiGWeOZPkbcNSflK5uOib5HJ8YISsaDs
	n9fQ5W1AwZkqZe4TIxc/A31ImtytpK4fXuNdWJLubWGCGu
X-Received: by 2002:a2e:a903:0:b0:3ae:25c8:dce3 with SMTP id
 38308e7fff4ca-3b4115bed06mr587911fa.0.1797018146708; Fri, 11 Dec 2026
 11:42:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211002150.826553-1-nilayvaish@google.com> <axw2cp8WM4Pohou_@arm.com>
In-Reply-To: <axw2cp8WM4Pohou_@arm.com>
From: Nilay Vaish <nilayvaish@google.com>
Date: Fri, 11 Dec 2026 11:41:50 -0800
X-Gm-Features: Aa3M54rauu1VckkLERUdyzxT08waRmlc9hrxmf5N3zWbZZjvqMMor1UGOtoordE
Message-ID: <CAJm2bjo+bvSHqb-+JJxMbPiGfD=vRNqng5ojfGjG-CyWMB9utA@mail.gmail.com>
Subject: Re: [PATCH] arm64: hibernate: save MTE tags for all pages of a
 hugetlb folio
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: will@kernel.org, mark.rutland@arm.com, david@kernel.org, 
	yang@os.amperecomputing.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:44=E2=80=AFAM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Thu, Dec 10, 2026 at 04:21:50PM -0800, Nilay Vaish wrote:
> > hugetlb keeps its MTE state in the folio flags only:
> > folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
> > leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
> > every page of a tagged hugetlb folio fall through to page_mte_tagged(),
> > which tests the per-page flag. That is false for every tail page, so
> > only the tags of the head page are saved and the tags of the rest of th=
e
> > folio are lost across hibernation. page_mte_tagged() also warns when it
> > is called on a hugetlb page.
> >
> > Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
> > use page_mte_tagged() only for other pages.
> >
> > Tested with QEMU (virt,mte=3Don) by hibernating to disk and resuming wi=
th
> > a tagged 2 MiB hugetlb page mapped: before the change the warning fires
> > and 511 of the 512 pages come back without their tags; after it all 512
> > keep their tags and there is no warning.
> >
> > Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Nilay Vaish <nilayvaish@google.com>
> > ---
> >
> > Notes:
> >     This patch was written with the help of an AI coding assistant (Gem=
ini).
> >
> >  arch/arm64/kernel/hibernate.c | 10 +++++-----
> >  1 file changed, 5 insertions(+), 5 deletions(-)
> >
> > diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernat=
e.c
> > index 8c39863d2d63..763ea1497ec1 100644
> > --- a/arch/arm64/kernel/hibernate.c
> > +++ b/arch/arm64/kernel/hibernate.c
> > @@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
> >                               continue;
> >                       folio =3D page_folio(page);
> >
> > -                     if (folio_test_hugetlb(folio) &&
> > -                         !folio_test_hugetlb_mte_tagged(folio))
> > -                             continue;
> > -
> > -                     if (!page_mte_tagged(page))
> > +                     if (folio_test_hugetlb(folio)) {
> > +                             if (!folio_test_hugetlb_mte_tagged(folio)=
)
> > +                                     continue;
> > +                     } else if (!page_mte_tagged(page)) {
> >                               continue;
> > +                     }
>
> Thanks Nilay. The hibernation fix looks right. The bug goes a couple of
> years back, so I think we can leave it for 7.5.
>
> Reviewed-by: Catalin Marinas catalin.marinas@arm.com

Thanks for the review. 7.5 sounds fine to me.

>
> While at it, could you also have a look at mte_dump_tag_range()? It
> seems to have the same problem. It saves the tags for the head page but
> skips the tail pages.
>
> There's a similar check on the !write side of
> kvm_vm_ioctl_mte_copy_tags(). It gets the tags right for a tagged
> hugetlb folio but for an untagged one it falls through to
> page_mte_tagged() which warns. That's just a warning in this case, no
> tag loss.

I will send two patches to fix the two functions you mentioned.  I
also went through the other callers of page_mte_tagged()
(memcmp_pages(), __access_remote_tags(), copy_highpage() and
arch_prepare_to_swap()) and did not find another place where a hugetlb
page reaches it.

Thanks!
