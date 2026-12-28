Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460516;
	b=5poLCto1gaRE3SmDPIHn0HY9cSeW1/8qIoxsNrl2YX6xvi606tvvEojy/YkBWPuOr14Y
	 HaHq7zHY9AiwC34P+1O1U24VIFuZTRz5YYIcOs6EgxZ/2LjxKZoDzYmji3u7TPhHC/rVd
	 /dYagKd+IbEd67vqccs45eXTAwMdyo1CVDwy3c6cLX5t6Xiu7BES9yMomsMHEhrkYUMHt
	 6/oFABvEbAbzJkfntGsy31c97ej8eY6iS4eXOhyXfwRUoBrCpWptL8Wt9W3BcdZoJG7s0
	 uf2M5GYWFJXYAUMRQ6ja1m7GmBVX3MGPlM9ld/o2Y1qbRLZxkAeQ1wpOxEQyTBMnBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:To:
	 X-Mailer;
	bh=ItVjx7DT8s6Mqq4SNuZjqdpY6vE6E6S2e6owPWIZqzg=;
	b=CSIqCTOdp2SmUG8yMcEqpR7j/9wizOwavFg8uRivsWVe5ZatH2UewBIcT7y6dziue2wR
	 SuGzogtyQKU4vgF7OPQnpnX8YhI36qsusI5VQUfJnqnpoe7/pqVtiUaaosU17Q6/Xm4JW
	 1Cr4r1FQAJlc26VIHj0Z2PXbZl8lx4bh96XGrFQVAxxIwH04Y3teIfXeALHTnXqDXcFOq
	 FHqKbaSwLdIfjKRJ81PZT8ziRKkg5LtyhdISd+aBcaERzNtAztlTBGScOgp3x2fMWn+bU
	 EYLZo6Ru2gGILxIyX23ZZLvbjB/kmSAcBaOmMQl8jgsFqqykr4OvuAipGcRYWC1F9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeODDwq0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4808606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4808606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeODDwq0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so48811535e9.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460514; x=1799065314; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ItVjx7DT8s6Mqq4SNuZjqdpY6vE6E6S2e6owPWIZqzg=;
        b=eeODDwq0+QJ8bFhI65cODYxvi/g0aYRHLh9Pmw2kZdxPcMTzw059w/pINZ/YMDWvoo
         z5N+e8fvZpBvWfhxtBMdOMa3UsuoTeMtIpg8CAlu9XjUBaxeB7kbxLe+uaCpbF9n0bsD
         +yrQEn5up9ATE60MrB3sTR5H49a3hkd5TSd7BCV4Agvu4tIQEu41lpm855/4R/NqwW+P
         66BVZBxW49jKe66Wws3I60/yyuB5i1oNulQ1FAYFeqgYnZq7U89gvIbmkHoruRlYoY5q
         ZDA09Ww0KU7H9YBoZD8hrDkX3iv32Qan12JUS6ycux8jgel4r4AGDgUH2T7to2DZbmh4
         wohw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460514; x=1799065314;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ItVjx7DT8s6Mqq4SNuZjqdpY6vE6E6S2e6owPWIZqzg=;
        b=TE3wxevbsLTPkUI4ViUIj9cIaoI23Vu6VuE2iDvYn3Hh8TnkS2MOllD3ASMc+vCym2
         8b7rMQcmiL9EP3UypwuRxxPGGpkcDD1XvzmvVKjjT1ApPKvaE4qMTaKzy9qlKafi5WIV
         hzhL/drqOzbGW07RqrTQ0ARS9MhNQ87cQssCJ05V+rhAOESb7EJPDMGyJCtnHoS6hZWQ
         hZ5Rz0KFBe/t0jNBiacLQJ2EuinCiF/vYRBilcL0s4+Hjjy8TdyYfwEAK7UPoLxp1NXf
         zBi0cLKmD6VYBtdP3glgKZDulZ4K9ObkpJxW4XUXrwXMKoU8LbK58vSRD7vNDHxfwPTs
         C+/g==
X-Forwarded-Encrypted: i=1; AL+hErGNPhixpetLjh7shDMYGe0+cBSB2YuUvd2gVMkEQnGh8q04a4Bgo3hmkl+bw2J+p6fFVVVBSlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm9c/FHzADgxzF3BAbysJXAIkyfUCXMQvrKwb9WQqbcsb7t6J+
	LhlfAwedaT811p22Xa2qmm7RvR+56YpAGfDTyhezb/rA9VVXqumgJkk9Mixiy/4z
X-Gm-Gg: AZFdTZftzkMytfJsHazCyDRYC6oI+lDmodTaaz1wkudwvpL+epzxjNDf3PLgTsPdczL
	KrAmEL6q6bEUizHY0DNISccAxMEp00oT0D9ySoNqoaf/mL/UdCB8CXMQNHOFAyNV4kSop/0SA1l
	VJ6bvP9YJpLuz/yS15kEKt2CKOLLpq4vIgVLPqy91xGsCC9Xw1CZG0gpW3mpO4YpjJJOLD5YUi3
	TfLvniwymdHsSyrW4w5mlgYw0C7XpK6hx4HBBYce1qtaND/1VwD9BEcMVHPbSWL1j7/FylKrJck
	6rN9yy+otkHo8Bm4CgxjhI0Bs3iT4oheAyTDn6T4c7ReKFb70HogBeTlhGRPRkNgjMsgEzCbHTE
	/tTeh3Be7RnBlT8pfTD3PYdZ0jTsTxeF3JSWbNozozmuIGHTiH6tfF5GFlQQVXrGU0yWYagz/Ee
	QGPQyGVF95nP31y/uZrb3IhDGmPSxrMWBjDAVv1r9bvC5JpP6fq8MNREF11g5TJxY01Y2JEpRDN
	PORE28odgQKikVkFLFrsJnxEpRpVOK71FTR4YJhZWjSMTYdzWwxppm2Wk8zRKlJOB/LN1xrb9rN
	91ZaWxSDp2v7arHY6zzT5JLkNg3qXVcqXxK4oLqhgI11+Ietx1G3MyS2EJLLUUJQGgLIrVpp8Tj
	DkIEehBHxv9iw0j0AGcxX3jMU3Ujf
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdcf8958efmr289178515e9.8.1798460514071;
        Mon, 28 Dec 2026 04:21:54 -0800 (PST)
Received: from smtpclient.apple ([2a02:1388:2a00:5050:19c1:40c4:a2dd:92ee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm491598685e9.1.2026.12.28.04.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:21:53 -0800 (PST)
From: mixalhs <mike.michalo@gmail.com>
X-Google-Original-From: mixalhs <Mike.michalo@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Mon, 28 Dec 2026 14:21:42 +0200
Message-Id: <21EC3DA5-BC5B-48AE-BAB1-5EB90606205C@gmail.com>
References: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com,
 linux-cifs@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
X-Mailer: iPhone Mail (23B85)

Hi Namjae!

Thanks for the feedback, will take everything into account for the next batc=
h.

Happy new year!=20
Michail=20

> On 28 Dec 2026, at 14:07, Namjae Jeon <linkinjeon@kernel.org> wrote:
>=20
> =EF=BB=BFOn Sun, Dec 27, 2026 at 8:33=E2=80=AFPM Michail Andreas Michalopo=
ulos
> <mike.michalo@gmail.com> wrote:
>>=20
>> Hi Namjae!
> Hi Michail.
>=20
>>=20
>> Sashiko has a point on 1/2 that my commit message does not cover. It says=

>> which checks of vfs_remove_acl() are skipped for SELinux and Smack, but
>> not for EVM and IMA.
>>=20
>> For EVM there is one difference. If a file has an immutable EVM signature=
,
>> vfs_remove_acl() refuses to remove its ACL. With this patch, the ACL can
>> be removed if the owner, group and mode stay the same. If any of them
>> changes, notify_change() still refuses it.
>>=20
>> I think this is minor. The old code already set the new ACL with
>> set_posix_acl(), without these hooks, and nfsd does the same. The EVM
>> checksum does not go stale either, as it does not cover POSIX ACLs.
>>=20
>> This is from reading the code, I have not tested it with EVM.
>>=20
>> On 2/2, Sashiko is right that there is a small race. For a SID with only
>> deny ACEs, the current mode is read before set_info_sec() takes the inode=

>> lock, so a chmod at the same time can be lost. I can fix that in a v6, or=

>> in a patch on top.
>>=20
>> For EVM, I would leave the code as it is and only mention it in the commi=
t
>> message if there is a v6. Please tell me which you prefer.
> Given the regressions Ian reported in both patches, I would prefer to
> wait for v6. I'm particularly concerned about the temporary permission
> changes during ACL replacement, the EVM HMAC mismatch, and the
> handling of deny-only ACEs and default ACLs. Could you reconsider the
> ACL update sequence and the DACL mapping rules based on Ian's
> feedback?
> Since both patches are intended for stable kernels, please try to keep
> the fixes focused on the original problems and split out additional
> changes to the ACL mapping logic where possible.
>=20
> Thanks!
