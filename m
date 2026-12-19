Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671853;
	b=BXUgMbh9fBheVVa2fthns8MV3hXM4AGq6dpMZVWOJ3qRixa2auVjtdbDUqzBlpqp2WlH
	 qE2cSv9zzKq57ciIcecgqq/LH4m6b3ZOmlki9suaG6l99lSlkDj+F0Scu4EGGuE3+xEY/
	 qSzO2Dk8AWQG9oblSZRrLQR/x6tsXccsZxbU0wXnauvTJSNpzm8kUr8cisWK1urxG/t9q
	 EYXIrYbAwqUmuNADwzUhanoPgAnU3GiI9cPX8p1GK7nUAQLtmiSA8dLPCgduZ3JLiqiHc
	 bqKsRqgH3fPjBMY774NZV4t352YoJ6c7UlQh1+tfJKMXSaPUQs5Fifob/NEGkcsyk1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
	b=WYz52AngWOyObvWqI3Y7bYC5MqgEFV4Bm2CosUK0C2kxOyLS56+acUkRWKiqJ7U3mf8s
	 rgVWuUWrmvfv2ZamXFRQVz3xbEbeuikVtlqUBHl+voeNW2Soxq2yu4BC0GH2yb30+9w7D
	 9plofjlJN0ZFT0Ktoae262GjaEQxceLSB81FCTWoN6uF5s/Mwm8q/CgwRbDXHWZWp7UH/
	 nEe28DXvlG/t4piQaS8D7iVblBUg4yuAlVrYT7nz/smJenqcYCtuQpdrTGXlSbPjvUKXh
	 u3J1ONfB+uPTCIX5d0CgBIps5TLfjluUDIKnk+XJjBA4+QUZZ6pp0GsVoyMA9OLmWUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AA4606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AA4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67eb1a27e56so961863d50.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:17:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671852; cv=none;
        d=google.com; s=arc-20260327;
        b=MLgvyhEvMakSw+nxICgKM2nLvD0ReQBsThgvDeTT3fxB24aGICSuKWhkZE87Gv8wNh
         5JNlAuD9gfKSZZFVLFBz/UJcyOykiZk2ysYTh41IfEHWscav2E7ZUiiQ6TDb99vXGhOQ
         Z6oaKNK8g90ElRDK20LBHWquSm87p/LuLsEtuM6gfILduLIywwGxHESaiTfB5Wep+cAG
         UoYWkutyof1OJIM1vaCLxCBBaywO3kPXmWv6nLxnREv4t5/uxGNM+Czwjk4A68xTTfZj
         S+iAK5MMnwOMli9PDT1PsuURoc1GTM0hw7+7MDYDW/uHYIsATJsdHKzRcCp9qa8fTjGy
         DsKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        fh=ac0WD6XAcDgky8gB/gEsddJmYfmuoPy5sbrfVbQl7w4=;
        b=hn0nPE8qXmcFWRrS62XLosRf1Z+1Z9RduHWDT6SFNlYcU/SRwdE+j5LyW/NjQ23gP4
         p2ZkntrCUAZ+COV2vK3JLSO1yXZiSj/GbZN7e0Qp7T2kCrgvyAwQdT3v6anesHNqGqju
         cYnNOmPtOMEKv03biSk7QcbP8pHZsb3W2bcpebG5tN3804mrDrlOYspb1XBuM/xjxxP5
         F4DYfPEzUbMuUNS+1AReKPim7LWDOS9q4UFRwAQ45B3iFKiu0wCuS52psfIBK3BlZXye
         5856XV4KLLfDOifdkhiiAkrnONPlLXDacIBWROJD7kQKxXtHXneHbMsKWJn4KMNaoxtf
         DM2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671852; x=1798276652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=pQhU0eCsoRw3vb7Yf+bwEM+IAnxuQeJA/VCJWPDNQdxAjZZhcO2RsveijFeeUOlm1x
         h17RFCA1+pIjtqUEyE8gFeCiBc8/5N50Vuo+DHFo9kTlHhTnRQncgzxmNm5tIPmQZJV6
         JmJ5S1j3Hz4DwaAH3Hcu1PmufMqL0D6/soBr46APThgTAczdM4y1L8bZRCAvnOde5u7v
         wXsPQaIr3f20GYR4v34s0UnsuMa5atp51ZsLDznH5AgnNwmMG98Nc2S7SLrXo6h+VfCe
         OLAXY21wymHrmrUr/0Ze+fwX7diCS+RaUZBO4FhjLwk2CJ4JYaKXo5+v3bfcLT0/y2yS
         rDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671852; x=1798276652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=S1OYJUCVxDbIxGHSsJ90eZSfTmGKzVHmekDKW3RgdJ82p7Euqrw3CzjS+sgBr9hxGA
         bxzs37rHOGZPJ68j/eRkW/qKxtY56iMhTP23K3ZrZ81ben5b7Pi95ECuGmIHDSEWK+Cf
         5KgqhpvLN66Za6XHEXSOhvoIGwep30V0hwtg6bXELxEEakCoOu2l1kxNs3TzsZ5HHbUu
         mNMjn9fVf+lpeaD+il1mr32VtHIyO4GtkknQ47bFyPW5whP8uWeq0MJZ5TsRAJP7m3Iz
         cIYu7AIAWoSRSb6FeYd4FPS7OA6xN09Y6BnvI0/nKvI0aPglXPldC/zCh5UTyMF+QIgh
         1FNQ==
X-Forwarded-Encrypted: i=1; AL+hErE6zp7gYJ6SvcZx8Z8CKgBjXcGs8PvvWEb3B2MEyE3YAbpr0gnayIFOPbFsaudqV+Qh3ZaaV7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5TW4hTmOZFmXp/cwbxcdspO1rAeeHHor89rc8AUpKZxySgnD7
	5tSv4uyKEzZo+viAG+YYFxboVICLZPr+1GOOnovWpGUuKuuoWe0uxuEGBrbahlntq+xP6n3eViT
	JUzVihfjsIfTNI4TBvE3jxkFU/4jyXa0=
X-Gm-Gg: AZFdTZfsZFBy/jcIeRzSUTLo4/2JnLbqPLHe2MEl4kcmklU6inzIEL5cx/bInySaim8
	/4HegZe+HiKsUPYgb1/ZSSOwqpNXBp9ePMtbRpu6jCKPR66pKN9sd5PXXvI82FdfE+dT1mrRdD4
	LdcfEoW/BZ3yVTx1AoIErfqsQdv6znERGlYwCo9r4mpRI0706rEKLDOByTyKX+47SCgSmfOy+kn
	/Z8LLPZs2Ro6UnlavxOjUejseXyV8QozHLzvq4riyHhXje1CzDuOch52Cqi7gzFsJZTxvI7aT6J
	RiNHd9XrD82W87fLPSdd5KZg3aaB+B7twqf+VYeWO9iLUEHVBIFFHk0DtYFYLryNyT1hqt7pTQX
	4bnpxosNit8vKz9itLEQ9AQCYaDp8CvbsqzdrKfHF6ZxvPUzLsCutWXft1f+43fef/W1knmwiO6
	ve3ho1
X-Received: by 2002:a05:690c:f8d:b0:8b5:6e9:2175 with SMTP id
 00721157ae682-8b8e33c2b07mr5081477b3.33.1797671852219; Sat, 19 Dec 2026
 01:17:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
In-Reply-To: <179765572588.382735.10520326073756202851@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:18 +0800
X-Gm-Features: Aa3M54oghxdKWKC-6PU8nXfa8Lx9FmvCeShVNSGzOI-q2gBIlW_fOpzd76McjFM
Message-ID: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
