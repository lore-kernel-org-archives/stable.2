Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016983;
	b=geC9uWMW/N34yyhSyvPMa6pXVU0g8143acMLYSL3hVJD/p54R+9/HOBThiVBsPfI4eX1
	 ahQvbFO05S56rrk8+CA5a9bWuguL+dpoJvENv1Chz3tchLixdRDITVRG6mHQl3OLnmmdx
	 gJ0t1vsusd4a3EWFwUnC9qBIK++bYPsNgHB3Lw7SP1io6htjwyKtJzUVhcXajmCBzLebJ
	 az/5U3HEcZxLLlfiJZ/NOXtvZYBlhgb2kyyMWyjO3m2a9wjMgj3EgkSnocLZNCS5b3x6V
	 h/4tIWpcLwxaOVnRGKU0dEtKBbuxoMRnCM35wB/lXHjBfQEZ542gquqtbIFHkaPoM5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016983;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
	b=1PdTpe0ysJ3DGavJW347J4+kWHolhH9AZoT5hZ9CHb8re7ejm1TXdXu+Sv/8YV8f5ELH
	 Vl6GNvLrJn2exylF08UEWFXteWPcO2ddlujPF00D5pD5VBnzUTPi7O6+ioKDRR6aPI2+k
	 RxGLGfbHZLKlILGh0c8l0crP6u2aGgxCPnSfKo25vYBiUJJHtRkl11jAnIeYAx1Dqpbel
	 iJPUw1Iv/5p0RMsEjB51MrWsf1S9NtbtlI6XNWxw5DWmWaZBOfk+DR3pysfY71Wresdue
	 If3wY8E1WkfMHGfdHwRj0/17SvXYY1dARHVZjYT3cgqNpStJUmp8iDgWZK+49cqN6aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="MhE/WSSj";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FBAJnoPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B76606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MhE/WSSj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FBAJnoPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797016982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
	b=MhE/WSSjOv81m0VUbqpyGKBQhBEWW6e8RYmAbpoYKtzJvwKZ7feExXAdaD/dK+7okGHlxl
	XCaCM5mEsccwvpn3AyyqMthrcuZHAfcvCcFMUp74UDleowkRHJM+CVSu4FDi7AgRYO5Ym6
	VdWOnR9ez8LpHPEFwuKHrJ1DnzEKjts=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-421-kYqaRqZvMyaMcuzmgGp6Wg-1; Fri, 11 Dec 2026 19:23:00 +0000
X-MC-Unique: kYqaRqZvMyaMcuzmgGp6Wg-1
X-Mimecast-MFC-AGG-ID: kYqaRqZvMyaMcuzmgGp6Wg_1797016980
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b760a40501so15763397b3.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797016980; cv=none;
        d=google.com; s=arc-20260327;
        b=nSGTgjNpCSd/kNqTaslZjquPvrytvsNYbwxIsPBzI1p7tyqV4kgT19NbUsMjpHlIxh
         qsHFCaq2eGKvfmtco/2pycjx150syvE0RZzFdsBCUgo4+9K50vPANVPBD4+7bdge+iRK
         9dm1ggLPHgxOy2Ea5Ap7vbKi7t5WAa67K49/TGnmEGkWEYYJakDPqKKr35lqwFvyFLaq
         t0/683ShJYIEybu8EQ5goN3LdrMn7bPYJdKGa33hjm5K+a4GuMjYnmTmyEVIGsDMwGJC
         fqgNWKFwzJzqEFEX1W2ZTzM94XS51JzFiKIJT1gk4oUG5Zm4JZ0NXaMMfsXCtymrEtY1
         YCyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
        fh=UpjNVAgN/BYYg6yLrCeILvPgHEq3L41rccWouDWQoQs=;
        b=OwZH1VtOeg7yg8bLCUJnh6Z2dRtQuZ45A58e2Oa43QkFJCHvsOpiyO+R7RMTqT4WE6
         DSzd/Cbd3755rBlGtiUMnDtY3zrnCo7OI3cf8ssIq7P3A4lgaqPMrluxynzFaxsKDUSy
         X3CWnza3BZdMmTVldYr24fwT++bq876q3TPCOlkOtXuTNevW2TQyHXQCrqA9QYhUYSdL
         kpKjnGMYZbcmYt3igwJBgrCtXjUDAFE6KeUPOZYBUOPNa4h/MWCm911+W4iHBcfakQGW
         2cOBOi/YFucCIJpEss6nPYsSOjslmYFE8kX2IEnnQr80I1mmAwvThRfEioPdF+It0y4f
         GytQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797016980; x=1797621780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
        b=FBAJnoPhK8XF8l/c7tPPeyPgKLuhDGso5qkIDPLnaVrq3y+WvvHiHQ79vA+9ADIz0P
         R8tP6sLasMxxQb3bInQr21O0DyhCm7KYG3z/5UQsSw7drOV5A67+dDlaeXKr/Id/zOZN
         mr3jNPjnmzHuoKpD0li+0+hm+mW60W+a7INcxri9f5nZWiN4RPcmtog0Zj82VpebjC2T
         QWXxJLmm+iVQwNG2s6YjlfojZ5eRNxAVja4kTly7diEC1j3RG8W1EJADy9ArBJS0oB4b
         QvZNMGeIvymxPs8ZXXfvqB/i4nQgFOr1a3wtjpKSGG2UeYWrmNjcg4+lxnSi6J5ROU2N
         5x2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016980; x=1797621780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
        b=oQW3ykzE2vBpcLrhgSrrvZJseKzoyLUS8jdFO7uZFvOVdCA/bfLTFuyZCfWSWwF41S
         5DNCY4G2WNn87DDDcmQT3JHkmNzWc8Ol7qWy1rzAlC/RTTNaVCKuhfVViyTvpf06YGDy
         rUGGBd/sF66Bbujd8OHCkCGxrTzvk2KNJNo/3xIg8UlsL1FH3c8HW51e+ui2ALPp1lKn
         2X+reA1ofoZUzdyV0/hGF2yFlDFbkt4BdVwHSbEVObTNThnaKElKt27ToaNAk8tMM16J
         LDXjp6wpNSpWpFgarIMC8JjVn+occ6HZgsIuLajaT7OuP6WGGMDCGflanoVNWhUXKZC4
         XIuQ==
X-Forwarded-Encrypted: i=1; AL+hErHip021m3bbPf4xcF+8QmCqL4YYjWO9dlxVho2AEYJQcvi21LUnZ5v/2npTYC0xjyEKR+FAFoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWWNGJ0e/CZg1j5R6gdTHX0xgZb+9TjlG4Jo2jFrsst5ay4Sh9
	kfnv2Gd5otGdlB8lTAmECJXhC3/G1yk+4xjTkdwSJuGbz4Zx0GleMWzqwDUDoJo9Ah0gN5Ar76Y
	q4yv2+8VyWzW9Vk2EFagJiYfc1x/F4Pzvq57oo7/Np0jtC69e1IIoWkDs2TqegQwUt4zG47NRmN
	1g2gq7h8B6McBsScFYfPDtsiiomqXxAr6fXBAVckbI
X-Gm-Gg: AZFdTZcAXb5rfQMnhpGlnMQZi6LZVBSGjjQhBxqL/wZ6wWSywXr/g8nCgpn7W5HrJw0
	L4Gx/tFYqWvrP2ai6HTRXsJSnm7+MKMDF8nGrADpt331pnw/Lb5fkcIliv6HAqA9Vzj7KqOPdNv
	RcR0W2I9nSF7P2vauQ5WGvid8WoqD00n7kJ+iZZhZkBuviPZzLl/UYvUIP
X-Received: by 2002:a05:690c:e1d3:20b0:8b7:31bd:5d7a with SMTP id 00721157ae682-8b75eb0c0a3mr17664147b3.61.1797016979668;
        Fri, 11 Dec 2026 11:22:59 -0800 (PST)
X-Received: by 2002:a05:690c:e1d3:20b0:8b7:31bd:5d7a with SMTP id
 00721157ae682-8b75eb0c0a3mr17663957b3.61.1797016979076; Fri, 11 Dec 2026
 11:22:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 14:22:47 -0500
X-Gm-Features: Aa3M54pnxZltnq2skuKVC78_Mczl4IZ6f0PiObC2Ukaeo6hrSd6EGguGS6CxxEY
Message-ID: <CAK-6q+izxu+=tWmJryk-N7rT3tSRdSqMRc37x+JXS9vHvZUiog@mail.gmail.com>
Subject: Re: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
To: xuehaolin@uniontech.com
Cc: teigland@redhat.com, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 6, 2026 at 9:10=E2=80=AFPM <xuehaolin@uniontech.com> wrote:
>
> From: xuehaolin <xuehaolin@uniontech.com>
>
> The dlm_validate_incoming_buffer() in midcomms.c only checks that
> received messages are at least sizeof(struct dlm_header) (16 bytes).
> It does not verify that rcom messages meet the sizeof(struct dlm_rcom)
> (48 bytes) minimum.  A malicious cluster member can send a DLM_RCOM_LOOKU=
P
> or DLM_RCOM_NAMES message with h_length set to 16, causing the payload
> length calculation in receive_rcom_lookup() / receive_rcom_names():
>
>   len =3D le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom=
);
>
> to produce a negative value (16 - 48 =3D -32).  In the LOOKUP path, the
> negative len is passed to dlm_master_lookup() -> _dlm_master_lookup(),
> where the signed comparison "len > DLM_RESNAME_MAXLEN" (-32 > 64)
> evaluates to false, allowing the negative length to reach
> jhash(name, len, 0); promoted to unsigned for jhash it becomes
> approximately 4 GB, triggering an out-of-bounds read and kernel
> oops/panic (CWE-125, remote DoS).  In the NAMES path, the negative
> inlen reaches dlm_copy_master_names(), where the signed "inlen > 1"
> check misroutes it =E2=80=94 a logic bug rather than an out-of-bounds acc=
ess.
>
> Fix this by restoring the sizeof(struct dlm_rcom) length check in
> dlm_midcomms_receive_buffer_3_1() and adding it to the DLM_RCOM case of
> dlm_midcomms_receive_buffer_3_2() before the rcom type is read: the
> DLM_MSG case validates its message size, but the DLM_RCOM cases lost
> this check when the midcomms receive path was restructured, leaving
> only a stale "length already checked" comment.  Without it, short rcom
> messages reach dlm_receive_buffer() and the recovery layer, where
> fields beyond the validated header are read and, in the lockspace
> not-ready path, echoed back to the peer.  Additionally, guard the
> entry of dlm_receive_rcom() with the same check as defense-in-depth
> covering all rcom entry paths, using a rejection log that references
> only the validated header fields, and harden _dlm_master_lookup() in
> lock.c by adding a "len < 0" guard to the existing bounds check, in
> case other call paths bypass the rcom dispatch validation.
>
> Found by an internal automated security research pipeline (static
> analysis scan with automated triage and audit).  The fix was drafted
> within the same pipeline and is submitted after review by the human
> signer.  Reproduction was confirmed on a test VM with a kernel module
> demonstrating the out-of-bounds read.
>
> Fixes: 63e711b08160 ("fs: dlm: create midcomms nodes when configure")

this fixes tag is right and the necessary checks got dropped there,
however this only applies to midcomms.c. Can you split your patches so
that the fixes tags are separated for each fix mentioned here?

Thanks.

- Alex
