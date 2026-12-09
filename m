Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776032;
	b=T91kV9GTup3yy219jhJKCebFp7OQUcVhe6qXMIWFKy60cPNqYsaK4pwCKjZiz5KC15QJ
	 RPHtI1zibtgv9EnAR+wD6zjtngsXakSL7WVAX+5gaRIjoqK8RSizD3WUpDdRSYg6oEPYt
	 vgBQ+LTB5tPGy2zJ8Wx5lRwM0gxZuGrTzEpWAwIvyVwN2c+KvpwxG1szOitpoTRgwk6cw
	 QVdcDlIR/mytXEZgh7pLxoDN1KJBcaaZ9Tnha5as6JbYckrkdMJ1aQFzPsY2o7nMX93ro
	 IvebZnGx4Fr9l2UPvY9yvrNnDekdmC0bGy/cVVuOUYgf9AMxvNzd50n6SjRJV7QIOiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
	b=vdxJu50Qhw7eM2RRFilxyPu72sxmaD208avGXEwJ96L0pKzrJWYU52iqDlbQOgrromPD
	 /1KnFW10+ZHUYuYAmxQQJwFje/zNMDEshdgSdL6kzkXXntp2Otux89Kapy84GjMH6ozqq
	 aUE4MSAZPqYXW+Eu9ALOnhXTolJrdrIgwyfSqhdVYLh0Dl3FP/x3HadCSg84p4ix6aB2B
	 M0CK+PlbR2hM4E8+zO4BSDKskuXGRakkvINQal7hj1i7kUgiolOID6WnTl1wlZOsD4nqz
	 yYC5CIHKTigzLXigvJNfnCVlDlPtHulWJjzCwu5iMKT2Iw260+Lap49v7TW8cdMJSAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nfmpdkjQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D245606A334
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 00:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D245606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nfmpdkjQ
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso437230a12.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 16:27:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776030; cv=none;
        d=google.com; s=arc-20260327;
        b=WqLtQ/9u+0hUvizDWvhfcOSFWTK4ZAsyrhJzq1OYWtju1vxQ73ID6GelHWQbFf/AB6
         dbxpiAyLHzBkbOuJrEVAlFuuJocHw3QNN60yNWcrdnGC0sGKsA2wQXKt3l1hSWcZ7coS
         /7bj4ZDLxX6uGdRHI+b9KcXrNhn/d8xPnVY5vTAHhjU3pcjhbg82AJDqDWO9f7vo+mTX
         zSep/K7gejEwOYimyY7tSTPCByDcjLF/ut0cxeDNPzPCGYO5BkIsDgRHHCp6GoPwKWqb
         lHv1Y/KDkU7xDhOVPruwEKgfpS8tbBwEyW4/gZHJRMsnxDoRl18xI4o3ivxiIipQx1hI
         XeaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        fh=mO+SNB5ityDsEus5BB4KTCvJTsYY76byo5NldptRzws=;
        b=Ti/tGjR5iAlth/5qH3FlMS6jFpetSR9ku/xCC+YrLIEbx+x+PVgvoaUPVM4rutCGlD
         d7HkePeRYg77enzrIqspFYyPf7UKsT+ldKRAl7EBIpdFKDsrljCu6GoIbd/D5gmUiCjo
         zLLz0ERydgS4N7NI0sNZ3zHaNIKFWF6TIXIcEaAySlr03g91Ig8VIafVgpmsneLmQNiH
         ZjFoyfD63Z97A8ut99oeGbpN7hkexgD8LAX+vLtQrOdtqygLOz9PQOR3skjl7fIPc+kJ
         /Y1qdGjrvXh0wPSvVr4tNdVe7CCUlh5HbEoa3sKCsb0vCIyMTjfQyaUkXEsgzTATJYZ4
         f/7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776030; x=1797380830; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        b=nfmpdkjQyVrdk/F0gruSuTv5wJuTldIoM0iuE4spdVrdk3BRsfsE2sZHjjZGRm/L/z
         9oRbVKDcaDlLqxkVwle4qDPl9GnhpsrZQIF6b2MYXSMB97alxXA8pCrqIEJq0r2BuXOY
         Nc+eOSNLxkm5jgfPGs9t+uCdWkr1M/IE/Olh3NE+GYkB403IVwfIMwq8WCte92qJzdDS
         QOvq8MIwtZiOD4oquNFmhRRZj5RNAO4mq3T3O6o9uqIUHm/qseSXIN1M6Qbfjw0yjxrR
         lrzLVoepmtgBP/lNlzryg7e9qJjbPO4LCWPrK5XGMpEiJe3IiHQAGOgMpaRPYZXZIB5B
         WhZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776030; x=1797380830;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        b=00nOkzhUnmGedkzMbhOS0M6REK2voUiTe8a70IUQuQo3dA4kTJjrvFtXevXdEAaMhy
         flOUclE/BT1W6taTfkqGkCg3KcNATfJO27iVPwxFMP4Lr8JvToAXivOKd0kpXD6zS5OJ
         qZh2BWEGsRIxuXGy2SAImjWrd54q4kP4dwzG9motDsogtxnNIxjI3vjhIA5kl5iCsuiZ
         +ETfV58HrR5Q+k0wPm9f0VbD7UAdz7oBq9pC5LjNrS1qf7JKkWgMpJQ4sMhqMDKEX6gP
         8JYwYrsW356F9F2CnrrlXMN1OapR4Q0A4QmsJtZsvot5PJd4LXGE6lnnO9yvyT1gvP7N
         4lzQ==
X-Forwarded-Encrypted: i=1; AL+hErHB/2/w789mOmLS7Xitjx91sjWzzG+Zti6TiPFexeDCmSuKZrt3IP/nuYAoyO6wa6WaYZaesac=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3aJnKrtxuR/6oiUimSb3rHLaUW+AfkY7/ox1wrD2P7GxLVw4o
	x5/hKA2f1z1iqmocHHSQ06aA4PAU+X78vhSdl5h2mEncNbCnwj4BXrT0eheL5NtvyXOZaQMUyMp
	6KSFwEnDXCl1bK0ALuT5a/AbES1Vw8KOmUqxAfPFZ/w==
X-Gm-Gg: AZFdTZdEthvB19HzGEhpZykT1CJnIDBb3dJq+uiVKdEIZdlZVrFsGxiPXuAF3fJ6iZf
	Kip9XjplBhgrY3wCVa+CAvblxjsWMdAyOdiRI1QJkMnJlsFDrFo6jXgz7aw/dShyFNS6P69gcjQ
	++eHOeJoFazd+gYOVvScNydk0WK97uBhsI1DQLgD7svqHWFHEL7klIZi4+V9v+M5xX9Te46se01
	R4BVg95pWFqcsNB974jaRx4pqZ/wvmnGumKYbnpx/dQ1E1/FsXh8hVpluHzA//vBlEH3Tt2N/J+
	LqIvZLpzwovyxVPt1mHxgTjlPrlJcuN4HVbnUAWH4R9jiiducnwJa/Y/Ti98pAUb5sRq1GoZ/bv
	LkIaEFaQmvTtvv/KItpKHAkvHI6mDOHzjDbsY4xraMYSM93IN5QjtPpXrezomULIFVJqnZqF6wf
	CB99gc4is8cuTGhvDaCGQ9CMP9VnI=
X-Received: by 2002:a05:6402:5d3:b0:6bd:3bfd:abcd with SMTP id
 4fb4d7f45d1cf-6be65df1597mr504482a12.21.1796776030672; Tue, 08 Dec 2026
 16:27:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-4-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-4-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:26:58 +0100
X-Gm-Features: Aa3M54qHym3biE2t3URmKcysADmvKzPhgx1jhwRTaMb5ODRYAJH_JL-E3_G7DpY
Message-ID: <CAOJNxRLYTM=JwjuGHJH-Ofove69hVgw7RUQU8+o=ytoWxes7ig@mail.gmail.com>
Subject: Re: [PATCH 4/8] libceph: skip only the rest of a revoked message on msgr1
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> ceph_con_v1_revoke_incoming() skips what it takes to be left of the
> message: in_base_pos less the lengths of the header, front, middle,
> data and footer.  But in_base_pos counts the header and the footer only;
> the front and the middle are counted in their kvecs, the data in its
> cursor.

Reproduced.  With slow replies on ms_mode=legacy, base + patches 3, 5
and 6 (this one missing) logged 190 and 198 "try_read bad tag 0" /
"protocol error, garbage tag" per 2 minute run (and ~240 with base +
patches 5 and 6).  With the whole series: none in 4755 (1-byte writes)
and 4566 (64-byte writes) reads.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
