Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575805;
	b=igwabMTKaEpV/lsxLHB5rJ2kibaImz6SQz+EIzzJ8UKHSDIVQPoadqi0A9gyuGiZyjlf
	 xgu43Fjd0f+rAMRgQK5eDGRTbG2OsIt62U7B5NtjdbVA5gafynZ8fLwGR74j3y0gaCca6
	 pBJ/Xeghqnf1nKrWR4ecXnNAul2+KtVgGAp/w6h0B3vi4pfqI3w/PPGzr1GCKJT+Z0+5N
	 bVRDq6qNJnaGRMI6VYoweNY6r1UDnBsnCATh4n/zB7GMfjWuBKPcSCvM/B8/L+DS+EW1r
	 F9qbXLq6U6toVGNRqBna0ULOU1aOS3cDkIPyrCF6u1f4vpFD3IgNIdyiOUFuRC31Bog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
	b=ypxfsToTsY4dXaybNarCEFzKz9LI1fP8JtSuqvskfPhZmqTiCwi/grQ735r5OGiJoSXx
	 /RWt9IW2Zoay66lbtll6U2ZFklHPPy1c2TYvbLd3Y49KR6aJJiPl6en7Ofaq9ozmThni9
	 1pdVj6444KPAbpWZDWGoxfni8SNuB+9WV6SX29WgNbt5me/aFIey6zdCkrtTk7foWU6EF
	 08Z51YYxImIF/hOO2vqYpW2fKqARDeB+MCIvEnPl/qdlzzoLuhM3tOXTlYDTK5ExsdS/5
	 fUR9aAuXg+Neos2ft1vwUPAtxHEa5fna9hfeiCyWoQ77fwH39gmd3aUP65SG9fygT9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9ELPtf3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63F8606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 16:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63F8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9ELPtf3
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5273da69b9so278853966b.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 08:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796575803; cv=none;
        d=google.com; s=arc-20260327;
        b=HbrLeRa1tST9DOljDlwn9zM1c5gjq3tB/O/Sq/+YjNU3NhG3kxxj0CapIH69ZQZ8mS
         Z38x1tR/MxVj3CDNC92mhVsYVQ54b8k+pqnFBeKLtL9CmvvWaDlmeLG/TACDunIGaAX2
         3YZTtin56s6lROLb+ekttMrl5IwDEl2v8R7oW1vVZnnMvkY1pE5qZmEMZdsDIxKiENkj
         7K6PabA1eO0KH2oJM7ubd1dTKKV7xfpBhh+7E+Tz9jq1jNwLpVADNUoHPO9t8vhEBUym
         KKyuq1MhzRI1gqMU7aGa3fPOTcp6pvKIw3OCbmcIu0B/T3dp9iDGB2Wo6jXmAlbgPSrN
         ou9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
        fh=RxDrUYM0WixIYwvLNLNF+yAioWTcidOCyGzLSHTSTNw=;
        b=b6BrXjksWiIGFU6ATc0M/kCFDtyuV9QTLAFVDwkdOi7O4FpXbmraf6B9ocE3dNfasZ
         8ftDsleFSQX8qCay1ONc8ZrJiILPPv/I+e/fsQcPJs+9dttVuN6Ljw92lSW7qOyMJqjw
         Znv66X07CqjnzkDI2EbZxkR6HWiWtcN2twm/IOvV4Luf1XyGN/Y/SakctFf5H5GqcFa+
         DvKQgnsTKVG/uXWm9adXl9L6A7rFcMeX3c9Y7PcYtyhZ7mlX6tuKrJo4tafBOdY16zln
         WNMS+wtt9wGDphkDHH+gQiqESO6dXH+LtTZ6aKkV7Qd7WarUZAYQG10fDLaEsnfd87Xb
         AR8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575803; x=1797180603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
        b=x9ELPtf37Q0n+VF0CZ4kMU09BaHgOtAtlN9Poxh1RLhhak7djcqxK5MP4VByjKWkIA
         upjXU6yiW3bbeSryvjpD+kIZLJ2rBuDWW0wOe8OXFK/IYsPqXJ3qTLllqdi+UT6WcEpT
         waOeSTWeGvJoL4ACwGoNcyok5myY0UExevQwr9OXuz2O0y+n/Ju+6YjWdCen0igqYHrp
         i1ikoEvIMEK8s31cUNt2R38b5mrUhBHFZrsX/rYp3h62ELSwwVLEMaU2/P1pRq+qKQ0M
         IjxxZ04YaWqn7oiB4m+YUnipya3BtyD3zCs6EEbQcF9T1XY0FwFK9pGbcJ+vrrOgf8d0
         xOeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575803; x=1797180603;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
        b=EShOEWWpa+EP+eEsNn6/ZUk+Ar10w1fRpF5BlZSHhTuBrLGA/2vIhHZPIu1TpNrmyv
         VFv3aIf3nBAIkHE8si8yRhIoKgY65ioKkCMdE0G5gMtaQ88VfRXL/chaxcWlpulo8yxM
         xnREDPflLvZBfMynDZDDmtHHed26O1BuUd9gZUZzSyOJ2ILSOQE4JakvFUv+37AHiW6L
         b23dK6zZaIw5/W8qMSZx/E3TYmY8UhYZW66tbS2Xa4kQ33Jb89mY84dUX3VS4kZ0MWpF
         1HvEbf+zuZ82gpnIw7wuOc9iohgQaT6WJvoGulYD0FUvvAC2351ZUKLZ8unFfhLOvhXw
         hjPg==
X-Forwarded-Encrypted: i=1; AL+hErFdMvFTSjkwxMTotiofumlXxv2DvrFIkfzrK3fm40ZpKr1DHEKW1bemTlWBjg28w0ObDbfSp48=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PJyp4kWtIuCC35G6mGT1iC4G9F0yovwqyG7yU4OglHATHQMYY
	xnw8G2CLKV42eCfc90WXQ8SMTg3orpkgAVVMbVGEczHwHfeoGgTwjCXWOeOiqW8/ymocxzpsiQw
	HyOC2G1qt6sGt9VZ24H13hqw7ph9zI20=
X-Gm-Gg: AZFdTZcE1P1hBBF2vsm4kNitkKTFvQh9/tjF4vHYI08lOLsXO1umxx4X0kJhlgpHYC7
	rNWv8goybtHEafFiPbWTpHcY3A0dfpAlBoBo3+3mDU045R3vhyOWJvDVKSulBBgjfaXvBsJGaFo
	j0ackpTDmwNBttLw63uSXEp5YIT5OyyXENo7NB681E9uT38KySL0781cp2RHmYmV8idwIV0ztPA
	7jmRtKS8EPBJG4J1vcOZUsLorOWLwUf5F8s1EoZ90pLPd7cKHmwkLgcldPqDVKG/yqSiO8tMFxm
	nsxApgoTE7lhfrPZB9u40TatotBAsBzSlMwacU00kv+++cFjWc6zaT+gkTT7NRy5BNf8lJZJez6
	pkpJTJ4oQrNdHC83nMWv1aA3T97r6+nAKKKFiwg==
X-Received: by 2002:a17:906:f106:b0:c55:36c9:5907 with SMTP id
 a640c23a62f3a-c5536c95b78mr164137566b.10.1796575802733; Sun, 06 Dec 2026
 08:50:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206045505.4051381-1-r772577952@gmail.com> <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local>
In-Reply-To: <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 00:49:25 +0800
X-Gm-Features: Aa3M54oOdWDXSmS7c_blQ8K1T_w50QJnSuFuQJQfOuXubb5s0ezRdF0RM_OsZ5g
Message-ID: <CANypQFZLOLsk0Y+SHmMvnD1gxNJvHa09mpkMqpb+DrVFU0y1oQ@mail.gmail.com>
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is missing
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Eric Biggers <ebiggers@kernel.org>, "Chang S. Bae" <chang.seok.bae@intel.com>, 
	Andrei Vagin <avagin@google.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Borislav Petkov <bp@alien8.de> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=A5=
=E5=91=A8=E6=97=A5 13:22=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 06, 2026 at 12:55:05PM +0800, Jiaming Zhang wrote:
> > On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
> > or XSAVES
>
> If this is a contrived qemu CPU model, we don't care.

Just to clarify that I didn't use a contrived qemu CPU model. During
the reproduction I ran qemu (8.2.2) vm on ubuntu 24.04 (linux
7.0.0-43-generic) with Intel i5-13600KF, and below is detail of qemu
command (mostly follows syzkaller's qemu command) :)

qemu-system-x86_64 \
    -m 2048 \
    -smp 2,sockets=3D2,cores=3D1,threads=3D1 \
    -chardev socket,id=3DSOCKSYZ,server=3Don,wait=3Doff,host=3Dlocalhost,po=
rt=3D27617 \
    -mon chardev=3DSOCKSYZ,mode=3Dcontrol \
    -display none \
    -serial stdio \
    -no-reboot \
    -device virtio-rng-pci \
    -enable-kvm \
    -cpu host,migratable=3Doff \
    -device e1000,netdev=3Dnet0 \
    -netdev user,id=3Dnet0,restrict=3Don,hostfwd=3Dtcp:127.0.0.1:2324-:22 \
    -hda "$WORKSPACE/image/debian/trixie/trixie.img" \
    -snapshot \
    -kernel "$WORKSPACE/kernel/linux/arch/x86/boot/bzImage" \
    -append "root=3D/dev/sda console=3DttyS0 ftrace_dump_on_oops"
