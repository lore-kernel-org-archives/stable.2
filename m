Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671879;
	b=GsfBR2B/W8PYQy1K0un6PxRD2qi9or7gSfJ88UwTAAfKVtd415FHmv28iOaPv99TeDii
	 VS3B2w2sx3clxqlz+N8PFw4yGW5mJY0hbDo0QYSsgZKxM0ISjmZhLOgdkTIOX2Ut0kxEO
	 GL/I4uSCZGX3Zs2mn3A+rjpW4pnlAFj4IVCkXow9j56njiE3eDxz0Zd29DWzVSntf1vcF
	 wnz7LlQtoHp4Ng9zz3aBLReR0KW9UK0Hn16fDcalz0sDSZy57qE6x72iCol8MYDPmsriP
	 dJk2VMnfTBGRZFNU+w+ew0tt2XTGsQDchGOe/t6AoSD34pPuh4wTV10vwGu8u0BZX2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
	b=dfd78THULccItsxdWckYLA/X+s1IcAvBO5rD/jdwz7fp0GAGaoFgf42tyaR8FD4PS7BQ
	 8ee8rqP8YjzoRh5oJ8OIl4zOdIIzgvWtbZyFXuNZZI0OpXVY3woRPxjvJ/G4mbUxy9Fs0
	 zFtbnhHmS6ncM1usq2pPZWdP/IDqj3F1QpnfuK8NRw2YVR/CHM7SPWQZpyiuwxBm9mm1C
	 tG7qkQVeCBUiC3zky2rzN3NGAikSmnSQxpJjovKz7S8aOT1C3jACnvGs7PU/CPGKz30xr
	 /kAe76gvW63+FBw2smP14stX5f+Q4sFyAlnLkVchkDVYpS4dW7Oi8Ahe3VgVEquqrjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiKLt3sg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EF6606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EF6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiKLt3sg
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so7871947b3.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671878; cv=none;
        d=google.com; s=arc-20260327;
        b=Y8hfw46TkDI1vDmsGc2D03bZN+DSIui1OrjBxWA0aPIn5+IpputVs94fR7ir+J4+8C
         VsyD7wmd1tM9OL4CUaSDay7JfiRNnTv1LvII1G38x/tSJJun9Bqv8Txjclbw3GTElS+r
         pOiC2quNR/UsieQfluNRHRa/wLkswWgoNUiejg6/gv+9xlouTjyQMyVDC/gHGlffP8xN
         1+HoblX9o2DgiWSGdnHPEAFEL/l/YYBk690R9kz/cH+pElHXhaPXoACMghMnsA9Uf+x9
         WMh0c0mEQmCMrw2GBDSS8eWkb6qru3f0YFa3NGIUTv/YXgVdlYPUAZYs21NfsYQL4kVi
         g8NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        fh=yCGf/4q8lsADCin0ObN1IOY+3hnwbitpj5n3Ivf34tA=;
        b=aV36DeeTMwIJXT5+WEHfWf/hJ4C3p7Sxy3aW0pFpVYGTU5yl6DkTMHR/dD320v7ncy
         xbU46NLCudSodsfR+IlGCWXVn0qamftXUplnG0TcttRSTD0aMzd7HEWe44wKNVdrs5tp
         zh6j6KhJsngRRIAKYdlVqQHGxPADpF8XVAM0e+YeOcXLoWyJJ/3paQRuPFZtZD3ibMV0
         JC+8DIpXxeTZpYQvP4P1zYBNIEKU/Upw4tq8aXBV/qyNZ5BPkFXdh8pqOcffij3yVN5i
         vujPqkyGBKAQbIzgPD5N8Miui6SP4oHpMXHRhq6PM54XZRPD7rS6bay9ob1wQF+UjKDk
         mKgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671878; x=1798276678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        b=RiKLt3sgX4yepAB5jxD1cRxzGkOFM6TT8UZ1uaC+hW+4mkmEooRPPHHyEBUN9hNolU
         z6znzvuM6sQJQhjMLn0lVyjwYGoVMOj0LSY/N6N3+SyAoGdCzo8NcQoKyty9bslEKZ/S
         G8ULmHYP6lIeoGGuY3Jlv4xuQzx00IW8cVJvpIkgmh9Z0ncF54/01Jm5UxhoIDFjNPkQ
         Vt4PX4vCMQlCjEk9it2+YWaxw//BsK0gJunISMjvq96XLEo6Jb5Ew8V4/4Xs5K5oUpJU
         L1ZABLT19UvRthp5FNtU20fgPkPAaJLuU+LJtX2FX/Z27+skH/nBf/CaGn5e/gp51EHl
         2K9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671878; x=1798276678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        b=F6ToH1SlmTcrAVky+y4Upedzgw8Itab5oQ5mQZpGgQY61k/d57XahlPLuJiXcz90Bo
         z1YkEeyAll7xLO7Gw2PEyL7JYgkrtBKVAIGkSjiIGgA3jVHy110u7gyi0Z5vCyKxL2tJ
         8VCIVP/GhNP3qonZB9ZLqfk+eMWXPTsM9IpLKYe9V0ds3+N/6qzWPIv4HgGOv4OootWk
         ClY8mZwSzrYzaGuAk2y2otlX68ZbTVZWKAZHf0QN+j1THCb2uxl5EQAhPJs1A/RGCoWF
         hoJyaSszgpnuhTyt3i9rvm4vz7+SGgW9ZXvu7EZJo+dCmTUpy7NLpjm4tQ2fjg41EGAM
         QukQ==
X-Forwarded-Encrypted: i=1; AL+hErHw7WGyq4JB+Q9Q5gRF7ylI1f1vYVzZeygpHrw7UhymTgyLg0rrwplBCgvYnSTPZdxqB7e6xak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoVSx6FWffZdQp1FzSfub8AZY0VOPbkQXD2gazUH4+mAdBDuhu
	712Hh29p08/jZcXJUlISLCI9tnYUJm9QfcmkVROuY+mTah8RmRN84/TpcAx0XhiMsxJOTHMmYVU
	87d/mgGAOIuLYCDzDuqKeU9kVz25c+kw=
X-Gm-Gg: AZFdTZfDoSQQjpJyYnvKTFGB+57hJFvxAUaGIkkdBM/hpgQoLpOFVJQ3kaSOcVxeabF
	2pWcDIwhwAit5cnMcVdr4Q5zS4ZSr9lsCG/OhDtcwbN98JrNSQmgJ9asFAm2HRuzMV5ZRNy7jif
	DEH79UM7areszm2u6nkppu3/Bq2eshP45XemA+FoAOqlHlHQBMMiPuY3b39ESpVp3ox8TyPxB7N
	kNLsXw9FQewRWQXBV40hqcE7hM3hGnupC3Kg4OzqmVGQrgv5Cg+hxAwwzLAaAZvKn3D7uaWwI1O
	fpKvSH1Ql+kg0INtOVEfdQ8i5DKxkWseiISO4URXjQw9HedoQYW2F2XotX0y7bs8A/yHt6uYm6I
	jtt4dtBKSDci52cV2itGmrCxjdPAXjEP3KasYa9KNSHSxilC+knSdu6OhQQU=
X-Received: by 2002:a05:690c:60c5:b0:8b7:ef86:ce09 with SMTP id
 00721157ae682-8b8e4dee354mr3781237b3.32.1797671878547; Sat, 19 Dec 2026
 01:17:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
In-Reply-To: <179765524472.382735.10746955999223823198@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:45 +0800
X-Gm-Features: Aa3M54oz4L5cYQm1s55FLSMNAnbJpLzHHc4WcPNmeCQlYQvtn9meQzHoYtLPBrQ
Message-ID: <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
Subject: Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
To: netdev-bot+sinfo@kernel.org
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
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
