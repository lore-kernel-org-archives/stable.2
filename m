Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000310;
	b=R+5ZbKmQsKYeTd7+9JTA3lShObsORpU8wRjdsotDJ44te0vUQgfcr6SbWOudbJ14eTY1
	 cY0vnWP91PVs5fOw1M+budTl4eE5fwStzs1iYN1NJt9H3OfFcKyk1z9jfEYBq3rdnW05z
	 Ubq8d8Tbw5GfBfFq0h6HFJk3Wf6PH9XwVMhocT8zHBKKf4/S1fKz30Ec3MVoAXiYY2mT3
	 q0oh/LhaTUouYQTCSdc5g+bygSrfO5vsdpFYGM0QL71wx/fZmPpb/3jQqi8lElFHGGYK3
	 Kp7pd697fVwnA1Hqk1nTC5q9G1agyexg7wUsBA2bnjH6sWRdEJqpQxmBzprvacWwxCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
	b=U8TLzXcT8dZTba6UgIeM/p6RLU/o/Gex5vC0plYHA03fsAxBSAQ3XwYJuByPvdsnQAN2
	 tyAUPoeCXy6RB3hFcDDe6D2IkylWddRKi48YeBNBlWlyA7ShzwUtFnmix7OS40Cf/o/Sy
	 5MgUd0yJrRg6+XBHCo1anKWlhcBTAM373iihaZmcKN5xWFAhAqBXFr1ER+N4ETrBEAZrt
	 ACw+pSmJF8sCkOFsqXbvrJxe9vvjj2Z9hrp/zrAVgXXHaJLfW1WBkfovZkLBKreuAOeDb
	 W3EggYG4tcBYw5MdNH3O9ZeYDQraUAVCAvkYLhCUuDwlaAPsuKXYN+Uxws+dru6uKAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUqtWNHL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F045E606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F045E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUqtWNHL
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8887695e9.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:45:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000308; cv=none;
        d=google.com; s=arc-20260327;
        b=H3PlCQGc+rQBzkK1VrJkDm2gm1op+W4cU9F2EQK3d9pOIKZZAVPGT5nitvWLoDVe4u
         HpZJtNKEacihE7N6yt6ef4WfJ4swTTrDHKth7BnWgCBCW1I9lS8Or7bmgL50ukuLoh7s
         a4hhfuC/7TIGjDl+2I1EpPCgVggWzQMKJ/DREzm/X8AX0kNNRfYb9R+cGCo0Lr6dgBCB
         bkGOoMRlI8tdhSqR4axug2jSa+OBhzFmDZff6LF6OdFjbUOHvprsEHdhdRr3BrXQZ2Ry
         s23QJ9xsfMIL4AnhWsTYd4lLIyO322yn9DNAYQ8tZiiZSvz2yiAUY5igQCtU+w8ED8/K
         AAIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        fh=2DxN96kRCN577GdL5d8M6Qmb9eVtMeGuITfq3DNa9jA=;
        b=nFnLWp9gV07ybl2ND6xddSSEHx6cELxCp8i4QidePBknM31xCzxRp2JL+LDZbYf/li
         kFekW7xUY8k+Kk6LjZ28RWR2dCPOhjXeBiVOwr8DEv6Z34CunPrtS5b0hzd6w68XDB5C
         cjOMzI4eYFXnY17aKqsulqBMME/q4vpsJWaNtT79nwYvgPtUfXxEEcpooDcYSqg/Jqy2
         e7YQ2E3lC1TIM1pp22GV30h6M5k7oYtr4SOjyFQyVI7V2dN1fRPUrS7IIbLFXXxloC4z
         FDIJ7Q5FYzfd9s2zl5inM6YGJudb3VGrkCtlaelO/3FJhnKHKUyGvWBwzB+E6ExIQMB4
         v2IA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000308; x=1797605108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=vUqtWNHLFUmt1nQP5hyW/E7Mzn9PklnwTW6eddCiYkr9TE549HQmca70M1dkiiJw86
         JyIgwktshXKToNxcL3CNsxZ8fgs1eqCJktC48+tObYRhc2bg4EfyRvNcNckjnjRmrvcD
         lOFN4AzVT9e8Ec/yaxnPyratvLn83J/E3Wo+rxT1DyedIbWomfrd3WEHqCBvbIfLFsfV
         neQZxGjww5zWQY/kSj6GoprPggWLbd2IgJTQ0d6LTPYsXw7vySxT1KeJ4gEk1VRt8ohs
         a9PVD5PT68XicHQ/1pGVbmLd0JXq1fN82Bz/OGC6SQnXT4XvQCKLYmD7FmgvdTvm7S44
         stJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000308; x=1797605108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=i+qWAXyexlETPiXk7FHhB7bknsKUQAxT9zTJUQUcB69DuVAixfhg+6GS+vJ5yD+ZfJ
         vqG/1H5FFCNk+C6wMhETBM0EJwzDeVDHILBOVHkEEXgvj21+Rn5NrjQUrCfynIlx2J5S
         E3j9Sb7Ch8GQ8HcnXnaHgDjjPXXvRI6yD+l/qNzKbU+8sFKx+xLkk5yJaA/HnW11ZQu1
         S/jGSR22gWS568Ss3DhHktzkY2+zRR8WnGwLWDnCi6Uc6rypHYYNfgph3eMiP89pP9VS
         xG6r7xsBUdLaUx60TO0bRgZCE2osQgTcHhKp09/5rRNoWfsbpNDouvD229+FRYCjPv/6
         Imdw==
X-Forwarded-Encrypted: i=1; AL+hErHtek7kw4uSV8BwC6OY5ntpjFN3C84enGv2uBtA3IUn/BSKu5EuD/ACGbk9HeBkkKS0vINUR+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s7VxwQbWMj3WKBToRNhoyR3djE0docn+iDIH9MIkf559rBZzP
	awOq35uF2zKBRzCVBlz7l5PJBVZoyFY6+Cmz2BD5iDkQlzCfhRIuJAjlNDLOUhx3kUtrkoswIBT
	/poTtfrSV1qMw7y6Yh4+yGFEj/Zi2bx8=
X-Gm-Gg: AZFdTZeJVNHkgBJYKUn7x9U7QNnUFzn1Pjf2F3LoFNtq+U26vZDXK13UHffY6isccYw
	xxRSm+yyFL3GmCushTh5Frm29a8vdwrtOj4YRMHuHPoORRRsZiAdYPKUQEIrzOCLeu26ixCJZTk
	/lmtrXf95Ae8eYV3Vq84Xva4R9GYcEdu9rD/qAylAhOkeCvAo9tfF1mnM3igpK2LluhBzw8a9zY
	m5Kc6xj3YzF+38RS4xNnqFGzn1k9auNPlkg8X++tfO572Ehg4YzBbBIku5fNFvQY2aK02y2qd6W
	p3rZY0g9AKl/4Lnabz4ty1+zsgkLZp+0fQcylR/1Hzs6uclJ+8ruGRpEPLpkr68eGpnLOyTqssG
	PsWWgktlrh/LGlXPo2x8KEWGkWKoR+stBG+++GewOB8uJ2MkWT9YYQKLTiiFXwVoo+uDMM0VYHA
	==
X-Received: by 2002:a05:600c:8117:b0:4bb:e751:e04d with SMTP id
 5b1f17b1804b1-4bc27a20138mr54464405e9.13.1797000308078; Fri, 11 Dec 2026
 06:45:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com> <2026121152-glamour-hunger-82ae@gregkh>
In-Reply-To: <2026121152-glamour-hunger-82ae@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 11 Dec 2026 22:44:56 +0800
X-Gm-Features: Aa3M54qayM6tmYNIvRg8wBOxEvdvYOTyg9zGVSllMdZvfLmfmYeCVm3Zz53WjHI
Message-ID: <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Matt Gilbride <mattgilbride@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Thank you for your feedback. We are sorry for the confusing submission
and the extra work it has caused you and the other reviewers.

We're a university research team studying Linux kernel drivers written
in Rust. Our research builds on the work that has gone into Rust for
Linux, especially the reusable kernel abstractions that make it
practical to write drivers in Rust.

Rust Binder has been particularly valuable to us. It shows how Rust's
memory-safety guarantees can benefit a driver that handles much of
Android's interprocess communication while preserving the existing
userspace interface. Thank you for helping bring the driver into
mainline and for taking the time to give us feedback.

We have limited experience contributing kernel patches, and our patch
management and submission were poorly organized. We will read the
submission guidelines and b4 documentation, organize the patches into a
single series, and resubmit as you requested.

Again, we apologize for the confusion. Thank you for your patience and
guidance.

Best regards,
Shengqiang Zeng

Greg Kroah-Hartman <gregkh@linuxfoundation.org> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8811=E6=97=A5=E5=91=A8=E4=BA=94 21:40=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, Dec 11, 2026 at 09:05:20PM +0800, Shengqiang Zeng wrote:
> > Rust Binder registers its filesystem as "binder", but sets s_magic to
> > RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> > BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> > Consequently, statfs() and fstatfs() return an unexpected f_type for a
> > Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> > recognize it.
> >
> > Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> > The source already includes linux/magic.h.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
> > Local patch ID: 0013
>
> What is that?
>
> Come on, this isn't how you do this, you know better.
>
> Look at how your patches showed up here:
>
>
>  Dec 11 Shengqiang Zeng (1.8K) [PATCH] rust_binder: report BR_FAILED_REPL=
Y when reply fd fixups fail
>  Dec 11 Shengqiang Zeng (3.3K) [PATCH] rust_binder: report EPROTO for tra=
nsaction-stack protocol errors
>  Dec 11 Shengqiang Zeng (4.4K) [PATCH] rust_binder: report oneway spam on=
ce per low-space episode
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: record extended error=
 for failures without errno
>  Dec 11 Shengqiang Zeng (2.0K) [PATCH] rust_binder: do not send a freeze-=
state notification for a dead node
>  Dec 11 Shengqiang Zeng (5.2K) [PATCH] rust_binder: check freeze notifica=
tion state before allocating
>  Dec 11 Shengqiang Zeng (1.6K) [PATCH] rust_binder: return EINVAL for ove=
rflowing transaction sizes
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: report death notifica=
tion allocation failure via BR_ERROR
>  Dec 11 Shengqiang Zeng (2.5K) [PATCH] rust_binder: return EINVAL for fai=
led ioctl argument copies
>  Dec 11 Shengqiang Zeng (0.9K) [PATCH 0/2] rust_binder: use stable thread=
-group membership checks
>  Dec 11 Shengqiang Zeng (2.0K) =E2=94=9C=E2=94=80>[PATCH 2/2] rust_binder=
: use same_thread_group() for process membership checks
>  Dec 11 Shengqiang Zeng (2.1K) =E2=94=94=E2=94=80>[PATCH 1/2] rust_binder=
: use same_thread_group() in mmap authorization
>  Dec 11 Shengqiang Zeng (2.4K) [PATCH] rust_binderfs: use the UAPI BINDER=
FS_SUPER_MAGIC
>
> What order is that supposed to be applied in?  Do we guess?  Where is
> the overall explaination for what you are doing here?  Why are you doing
> it?  Where is the "root" commit you are based this on?
>
> Please start over, make this all a single patch series, and use a tool
> like 'b4' to correctly manage the whole series and then resend.
>
> I'm deleting them all from my inbox now, sorry.
>
> thanks,
>
> greg k-h
