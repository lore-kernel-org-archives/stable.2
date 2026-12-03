Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267402;
	b=UG8VYnbcpPaMWGQKS2kmLsNwwcX0mKiUoldNtAZbXUDZKVix/N/B4n5SYihJ5OSu1bI+
	 ouUhldOdZ5CS/rlP8jliszRYXVTRs4fIs71nFaAGnn/eq1h5y8wcd1BkLWPk99tyWQFVs
	 /O5EaPxeza056w+gbN0ZXH405mi93dptw2tzdT+p7rGjaDkUE3+iUzQeV4OJWPzS5Nn05
	 T1EYI9MS/pLxAOHcVVgS62DtWOFOykKuumk2w+aBlIB0hca4QwqCLzDOA8sLcz458TddF
	 VodVY1KEGcX/Kj05GwYsQEdmYG69RrIDAp5pXbZ3kTM+52pvD3jnsuo6wnMzzXT1c3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267402;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rBjKJ7ex+iRFSbzrOPfvPE3PmYmB9WoLhbxIUF0nzd8=;
	b=dD5WOvmWHruA02qRXmDT0FRqi1bXUpLCfGcm/CfgiNFEH9r5kRsJNUywVQ6+PQKXVqD+
	 +e4pc5k9+VAAuVF5Su88MtOzNysd8rujlLtPoB8TTgoXEPrR3rRrd9vGFxPz8HBcjrMv3
	 bj3JYdrCutseMNss+ijYJsawIb34k5WiezF2KGmQb78xYqEnCYvq5SnAlRAwsoDKOpTBH
	 dvGJKxlf2VwZ/eFnBJqJV+U4sn15WOtM8pXCN1+Zvo1P1kcnlNRms3VpxVFl3hiMAhOJK
	 eyT7ocp7Thiufra+lsJiU5v+ei+wA/j6PZuITjea65sojem7ZV3SAJ+mpUT4XkH0NAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU0oxoq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E59606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 03:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU0oxoq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1B01F0089B
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 03:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267401;
	bh=rBjKJ7ex+iRFSbzrOPfvPE3PmYmB9WoLhbxIUF0nzd8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fU0oxoq07+FhYKcKOqea7i7SgPj3PeHxDKFD8CmipDPNTfELzzmxv3vor5+Kegbfo
	 a7gcmJ7qGqeKRu9iQiBNtI3ucMrn0+l5wAdf9BzU8kFpLi1R3z4blsh8MMshp3CdC+
	 2LjvxAc7rzZRDB7snSHI/SZjgvDsmKcLk7ItTlaupgYAUpxtnNDXE7bOf/us2qQVBt
	 Gq4rQspjLytO0vvddqX4NJhiEKXoyezQElgBVVuDa2mvXg0kLKWs3whf0ly8z4xN2p
	 QheZPIVMwtWwiq3al5Fl/rvQjCwuoyWcs1UFxaGunA1cbox4TZOsMpcQAfgSvTjkeo
	 pLZr57topPBMw==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so20680991a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 19:10:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6Pxxyce3TU9baoylMtSOtKu5F/Uoyv+/wpS/7MlFH/fwtKtWTiGRWPkTRLMEN81iMTGLPO0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Uft050fX5231mS8tcbCxh+ht1TVXd5BUKajjqftzOEBjvqcuG
	C3+pBf3I/1dMLxiMU2wB5vSLgl7DlcbpsuFTr+H9WZHGImWi1d06mvlgqZNTKesFI8e3t40RJZJ
	XO5PPcpvv7G4pg7GbuwCXYo5JCv+zW4k=
X-Received: by 2002:a05:6402:4593:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bc786e8af5mr2293052a12.33.1796267400064; Wed, 02 Dec 2026
 19:10:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203025641.2002830-1-chenhuacai@loongson.cn> <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
In-Reply-To: <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 11:09:49 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
X-Gm-Features: Aa3M54pnRdilJkpy1xFQNx38zyQR4kXYJj0672Qbr2UWb48Fhk0QWwaY55DQADw
Message-ID: <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
To: Xi Ruoyao <xry111@xry111.site>
Cc: Huacai Chen <chenhuacai@loongson.cn>, loongarch@lists.linux.dev, 
	Xuefeng Li <lixuefeng@loongson.cn>, Guo Ren <guoren@kernel.org>, 
	Xuerui Wang <kernel@xen0n.name>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Tianyang Zhang <zhangtianyang@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:08=E2=80=AFAM Xi Ruoyao <xry111@xry111.site> wrot=
e:
>
> On Thu, 2026-12-03 at 10:56 +0800, Huacai Chen wrote:
> > PCIe host controller from Loongson-3B6000/3C6000 and newer revisions
> > of LS7A2000 supports WriteCombine (WUC) now.
>
> We've accidentally enabled WriteCombine in AOSC OS kernel configuration
> and we still observed display artifacts with AMD GPUs and crashes with
> Intel GPUs on 3B6000/3C6000.  I don't think this is real.
Cc + Tianyang.

Huacai

>
> --
> Xi Ruoyao <xry111@xry111.site>
>
