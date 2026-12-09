Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=XSWdpAtAMo2IbtWVcH8h+njg2OZtOVjg7EQpL75vmx0PrGjehw17M2GmtFRw2w0eV/Ka
	 YtoEjjU3mfzrAvPiPFJAXoH1fe5fd8Y/6zg5I/CRRKPy7WUzcQ5FuKuNyL7iUfGzJ6hi8
	 F4QvJkGFbG/juqbE4a8FiZTKPsB6zen9bbLZvPhDNVYuFHX4LzLJIaoMQlvJzzbCDaQh+
	 +/FRJ4Xwm4FqcAfsW/vOsYhWfbMuGgUEsSbxQaqLfUHSclV9jmd/WvmPHmFXjT7FUAVhq
	 066IBOw++SnCnPe6cxDMfZRm7vqka99HRghMZrTzykKx/mq/PrZuU5NPaF+f4rnEmMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=eYmIZJOXXCg2V0lQ4ntSoQQaCItzymcxsKAVUtw0thhXNw01Qk7/bSyDMpm5hhEnzVJY
	 VcAryfbuJiIR6P/C8AMgb3FJ2zegLG3duEcn6cFj3C121DG0hb8JfaW0CTlig2e60HcTs
	 7/bCgeOkPtFxlIOLQiqXHQYvGBLPBUkUL9w33Abz3oTe6m4ti9FMZZGczVkeccq0udYIj
	 vvgX9f6Vja5F39z9eJS41oxqWJdk27xTclcZXQFXLUA8e0AFD7GTKuDB0RhfnZ9kBoq9O
	 /OIOA9p+/Hkbit8TPMAHFlkdSSXlFoGux3leR49tP/S5eQibCytcDMSpgr+EuJu/5+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D21606A325
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D21606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a574bffso220635166b.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=SewLfl00Pvl+Av50t77wqoTNDS3dEZZnJRRAmNm7yPziqA7lKk3aOCwaJywmGkTzKw
         vaG7T+UgAuVveGaO0mktgHqUA981HWf0gfV0XRmviIn7kbgU4NTbn27Pa2Kfwz4W0xMm
         OQzRk4ehGn84vQTH8lbnHfSTl8hLsvw8Emp7gC9Z2pvFhV1hv0WSBX5eAtaGEbRFpcjb
         /rhHXPOVBdb4fBLF8Vz8YoOxo78GlsMk/KeZd/XxKiU03FwPj9B/huSY2kCQPoZnZGfk
         JF3JyCHovREy7xt13XUP6Iv0zK3bau15uZgLXdwdHx2KShyc/g81MW4W0Q9b7eBz++J7
         0lmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=T7+vwOrpJnIf8k4K9UVC8OlJukG6cjKp14d4m99TSQs=;
        b=ODaNovJ09zfP9f+Tq6WQlCixT+NbwhYG2a71L2uTyhdW97FPrvTjKhjEBauYmLqpIF
         mPLxhMMQUoD17rl4dFpGmx1Dticx4bqlSQMywFmnISFwp18a7vLczU7G4VwT563JDisn
         D7z95OYSCIySaegibGHHHcPuZyeMJvQtIImyCGqeGli3A2rxYXWQy9RjrmNavP/+LmRx
         g2IE9ryduYbtj5Rb+ktf3D+1G/+YZKDCP9GnQXnK+CKZWAQRBaZL4mDou3xGfcvjpRBa
         eVOaz4zCMSduJFNrqaVKAx61eGQIlf3DykcTj0/+uELJUeE2Hc8EnWRyRBgPI3p838q/
         XVRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=b25aiW1Fpn0FzEL9StomtnJyBKVVcnI+ncCEqqeLCAaqj0EqDIJZsJ6V6XuiozOetT
         /oBtW5h3nMuo33D7blUJfpMF+N+5rAcsy2LRBwDJb5jV6C6hXHUNOonhz0vdFFOPDiEF
         /B9wQ9we15u3iHa8ZoFQy6aWHGzgouFFLc3wgeSTbyWpu/2VCNJl8eUQfqKh+Kd4AJGZ
         LhgQNhetMuUhsRm5TuU9j3DfYT1DIbOHPJzlgstO0HWnVIpdDxn/buRk1JXNMUC6B+UF
         QpkYzQZvty5POVw5Xjx6SHU0JyYWdvduCplbGDeFGfwhj472aCSCcv5Pnctm9w4bhE2a
         SIfg==
X-Forwarded-Encrypted: i=1; AL+hErGxnRJgouwpvpN71hk+NKjTEwr2Q18nhBxApIU9Kf9MbQqkxjNnvhek2433vBoQ6HCrcml7taY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6+cP7F9rrJ+K3vr2ghxGZ2P9O/Ich00BKEIEoXbOFcJ4LsuzY
	v0FOgwZPPXjvRkf8jV74ZLH8HK3+XvRc9KINFGQOvvKGMpmxdW34ORJqlJzyM4q9/usyASNCFfw
	1pSWUhkUVwZXLdlVY+tBbi11LW8BTNB92232wUTjI
X-Gm-Gg: AZFdTZebwcmsHKCGhXDzu27THN7dj8nnTaH51cXmF8S4U0hfsUsAQeF4E4NP2qIox5G
	8b31WCCFJ82/tTWax1/dI5fOppAvkapdK/bRpJuzn2YOQRHacFT9o2GLYSdFTcZJt/eW31x28tN
	SZXxfoH5LK7Z+0yz8lOdtmZVbcgzqYJeYpYNjVk/TMslpAhIO4RqOPpPwReXq4fPVJ3QRNhikNa
	MtckeyWsGTAbdIQzTjRJHWIgpdN1YgE2oNPJzcOqXUGcK/JUVcFM4kUbRIH4R64ZeAUBFi3i1o2
	Koc+bc7weFCsW3wCVQJaU115wbw/yIcejuQHmkTpIhpBp8qoEPFlq4pSOcvrNal9HjoHUl4U4l4
	w1Nw+hPgi7ODZUA8acC8fmsUH0uf5MSc3Mo9oXbIjwhslLgXrhBXOjv/MHLg6Md9JktfX4lAOlO
	rBIepFyIF0ymLwu2Cs4L21j27KMrV2v+XlR40JzUL1cjq6vRcCTPIvVF9OIiBltgJjGM0ryg7b4
	L3UEwFzTthmIr+8XDHJpI/ADUJUS7l1wHHZxyIcVRgh5buE3RbL
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
