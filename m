Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385434;
	b=J/xux9fHiJ/zsoynWZmCguD9A6PRISasdK2hEPofD+/SLD6SqIduSOiC5EJghWkh7C1y
	 oyqOPhOXaWK3fyI02cTV8bazsKsBVqUIFMOR6vT2hm2zdAzSKcp5+1xpDG9s5xcO37xzR
	 C82Z+cEh8ZprQITwDC5KETdw64UNiLF2BQWvK3EViVN+XTisqnIhWDk58TkZfdmVpnZO9
	 HZiLgxWL31NB9W8GazuqhOT94Py72qAM8lAfkWyzOemH8Arqc/d6Ea0pwLODLpUifZIsx
	 9MNAQ3PUD2yH4TMVkDTCqQVSQ4Fc4+BYwL3VxnZkkDlhjncURikHdQBdSwPUSc+q3QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
	b=U2Vza72zHenvztV53rDARkKpwXcwqBkZIRN2lu71A5TrddS1t2BwZkvZ9QCvnpvra+RF
	 1Iv0WE85kdzXpG0v7DxNW3Avoggp2ZlLTI2Ys4eRXZsSBZUa1Gm/nfHC841XtqKNuNETn
	 KOwkfWgS1lgFX0xozo1tmj3UFIpkWfrRZcqkMRZXMmO7Sgb6iXu80elo+0mR8gXWKXIKa
	 dQuFHdFwUA8i4h6RLd3iDNUXWSKmieYvMpgVMayBVZ6WLbJTIBKT3vS2EGqIyoPU6stMm
	 0zZmp05gJW8obnrkMysBNnqwxq/MsSbjncowoMCA2r967JaZeDCis5ZOnqpLJxbMXrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmP9eb+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F63606A337
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F63606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmP9eb+5
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so1211281a12.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:57:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385432; cv=none;
        d=google.com; s=arc-20260327;
        b=SP6FFZzo+tkvT+aRQfpUFZzj/AtDpWGgGxKedxZgAzsZcwWhS1TVfL6C3/SeK0H6wL
         jCgXfsdnaUpX4lFvZqEoPNi22qKFqKsuzSXksKZSfAxWPb3dHH133QhyN97rXDgvbTsl
         hh0hpOAcjuUtlhsFzdNkjCoWIHIMr0tRevlNi0csxks19yHeADx+QsL/F5QAueAhg+k6
         uSgNFUvuGjF6zLliU0rCn/6D1mzAfy/+6uF10HGf1AwTDBQAdQHYX047ZHxNUezRIw/+
         vKHvVnVZewmMc25eSwshHa/Pn4nKq/cLZ0GYtMnD5HX8uEAHcEDqPP/CNHaSbtectP2o
         VOIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        fh=ns8TRZuS1dhVB6YZ8h29p39wvnqHTUn6RhhYG9ZKZVE=;
        b=r9Y1apMkn4rHoJL8KvNzM7Uu2V2+xeHGpItHfghHsJD1AAlyGBH0lRkvXhUZLElViX
         cqadu7cfHT47CK3lSj+AZDSd8SMoGVu1/essVLzzDD1mLhcTxAYpi4mZsAviTkCbqxq3
         BHiKV6UlRXnLkVv4v9WYVQmrc0mt0RYviqdtSvUyEg1Ys0e+SyeQdS99cUNVx+ETneTg
         GnFlNL8zyKTofikGxqj/dqukvck06dK0zhIrGf4kKu1fMdyExTL2ysE3GIPrflCAsNLo
         FI7WORWY+kO5+6eBqZxcuvGILdhMgpw89UQrhf0FflFuPU8qPTIeBaGPqEJkrd2MgYyU
         OHMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385432; x=1796990232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        b=gmP9eb+5SFON/YGE0wadJlf7qowpYLAjX5dWRLt8ZNaUMmwy9BbAy0JSXx+3omXmFf
         S9Yx4iXMY94qCktaNVSfyl+wSdSaqq7dtbFQKem/Y3lDkey1xXxPIiJ4/hQvPWfzeQcp
         oYePHTe9p3/2FlCFvsfLArIIEb+qWI0BMPOdhzdHDfClpKoPk0uROwUFhHUbdnvDsF6k
         0QBHuZwYH2fnPm9oEsGPYww7x97RCQBCdutybHWwhJlvhy5viYygAiP7Ujw3ZqPd5kP0
         cjQkrBh1EFQjmmA7ydcCscHiHfBqOe+IDvcLDAcYZQDj/n+6lKbh1AmwsWabjpBcyBBA
         algQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385432; x=1796990232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        b=reUwenoY0OyzhRNfipGIfY2Kv2leglMOIWsYPGF8P5yJjG1ThV7AfmZMmrCg7ZFO16
         A21Pgyd7cLESQum4Uqm7PZ2pS6s1+iuovzrUiWh3EEqWT9nKy5dAUChOI2eOMo+Hphqo
         b62rYPy6fYnt5rKy4n8ITQn9RWybecRZSg3e7+uNgU6ykF48hnaBlGRVUDHCqTSTgymH
         EACgoomImj6oFBo5LxEiH+YL0hHQ+Oj2Vgg0N1bvoqbzqgqzlVuswc5w0+w7VXZD4gc1
         Is4EeOZisaVa0VVyQXyhV7RHfZv0iFaap3tPnEQABA2gf+DV94WRLQPicCPlL3k/eFW5
         7q6A==
X-Forwarded-Encrypted: i=1; AL+hErFZZjUFkWGkyml9W/e+AqqEGwn4L+bKEPhIPRZ1EKD3+fxWBuyK3/c0DY6fQsiFh/CCxRHQk3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D+5ydwZFaRpkzL/TffOmAG5z+nJOZZtftpn6iQnkEnFzATtGW
	vvskJOCr8/UDQwVIlq2PCIDpqvL1JGQq4qLmJ/kqdy2CKngbZW6sqJ/kMKF4L0UbO+J5IMugxEC
	p2OVYJpRYJFsTdCKSFTCqu5ikFK7cliIplg6l
X-Gm-Gg: AZFdTZc6A19QP8G892r/hmLpeOIZv/GIA9EZGUjnuFQEwiP5HBc86N1EjhEMSEVyvDH
	yA0evbyFH7bSjOkpPuy497X4XTmK1hhqa6rOvqHGePN5WUWZbmv/Q0AEK5qlbg3z34m+8xQwsPy
	whL6wITWsu2pxZ+bkg/fA7jTv27E/dRt/qb/5AHACZnH5i8kioD/zkaVBQVYq6OTnrcbOhV/TVw
	zCqTCy5jpX2oRDmrVEEt/a36T0D8QNx3rQNf0bf7U/Zwu0W8lDDHRquNxRJIVdPXqBvx4vSFlhB
	uu4bzpNM3yWZGF+GdGZc81o2kqB/H2noX5Nk5kzjCQlW9X9hq0NveSNCY+teTiz6YIAj1sx9doJ
	DTydgR836sipSXk5lxm9+egGQjFqDlpmDp/ygIaWAvRp9DuZM2mQ94l+0VKSuStKWWBntHuEIsD
	gBzkmpyCksvg0bhtQ1BUbtBO87giZ3Qer2WfwjV4ZkkTz8C5+xNsIcZ3fP9HEralxF7PsdSAI=
X-Received: by 2002:a05:6402:1cc9:b0:6ac:bd53:d29a with SMTP id
 4fb4d7f45d1cf-6bcc0bf908fmr1100042a12.3.1796385431845; Fri, 04 Dec 2026
 03:57:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111754.1452982-1-mic@digikod.net>
In-Reply-To: <20261204111754.1452982-1-mic@digikod.net>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Fri, 4 Dec 2026 18:56:55 +0700
X-Gm-Features: Aa3M54rPl8di6y8JiVGBvPcOm_grqkn5drO9jlS931XdJJYs9gO8oMVw5nKC4fw
Message-ID: <CANTrAmytMSk7ONs=dLQGgMCbsbJHk91OQQ4E99eKGt0y3fXx1Q@mail.gmail.com>
Subject: Re: [PATCH v3] landlock: Do not hold exec_update_lock across the
 TSYNC wait
To: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Micka=C3=ABl,

I applied v3 on top of mainline 20eef29b7c84 and ran my original
reproducer again (x86_64, KASAN, 2 CPUs under QEMU/KVM). The uid 1000
process calls landlock_restrict_self(TSYNC) while a sibling is stuck on
the parent side of vfork(), and root reads its /proc files during the
wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v3 all of them
return right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/149/stat: returned (exit 0)
[poc] read /proc/149/io: returned (exit 0)
[poc] read /proc/149/syscall: returned (exit 0)
[poc] read /proc/149/status: returned (exit 0)
[poc] read /proc/149/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

The new landlock_tsync KUnit suite passes too (3/3: marker_free,
marker_held, cred_sync_irqsave), along with the other Landlock KUnit
suites.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon
