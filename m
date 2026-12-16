Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453513;
	b=wMZFxEZBNlCN6m4LcRFXgNGPx8otk++b5SRrxPWZQ0hf07w6Xjq6cQbXJubArLjOrx6i
	 YJX/OI34W2xo2AzQkcYaB5cTYOw9s8CFYqkaWJ1vqthbbEWJW3/2Z2Qf2Dxh/LDHTbZ5N
	 Q/8vyhP2orsvjIVPoUWeQkK9VWpi5yw3CT1VeZG5kWz72yeYY49xMN+TBtUuqUFcZcsgp
	 ZehZA95s8pbiALMLSIQIEsqZ7WcdNiezxmih9F8zWstexeb+zFAoQILcTuaSLuW4/CRn3
	 mR0RIlMvjspVbtgPBa7WIVXyje30lgtbEqyXaqKat+SPGDGO1y8yKl8pWZghH7iElOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
	b=w0FYR00VxiPYPE+6j1cLPy+o3kYxKyhb91X6lMZE7YVVFkeXxlqRbii3U8eAGQg4Kxvs
	 yuR/sx1rJkLieWqcHuA1a7XYcQdBIX/hTyUE6ZXvwMgEeR7Zge0s8BZPaJBsbEQz0nuMV
	 NYKDZfYZoCwqKot5WmZOarqnyolL6QPEqzWCYfYKo0AzB6dCj5104Pj+g0R+YnWtY15WF
	 VXHekbL4ZJhGQ8MZuQhK5E7T8uugmVWV6W7tOjBGn+m5Rs6UJXKLkpd9vkoFwgEB/YOeG
	 zNipxs1Okb2Q2lo90caoNbclXJJZ7+yEDYY4S9kIngQym1y4b3hWnuS8fPp4RcdYDEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXcwLc8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840D9606A6B0
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840D9606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXcwLc8y
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4c2da74c0so23796557b3.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:38:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453510; cv=none;
        d=google.com; s=arc-20260327;
        b=kc9F5gk5MD1oXexHPq9MX2qD/KIe2ZsZM7H2HcOfxKs7Q9RIyosl6EPFaftVnaKQ5r
         KZHzS4CGL4A1at2Na3L2cjRS5nmDsAAM/YeAdxg+4h0O0YjGrRV+TrtJVh1Kcy/U08P1
         BOMZw63id3rpN8JBqltnq/E6L454zv7vON4haiYSrf4fRrvYe3991OJv3/mq44Zt0vbw
         hXGHsr0KyrOXDJOFr4QVccx+Badxcfy9B/b1k68SrlSri4ZLMmTS+2OjdgGi+1D2pfLt
         e8I20KXrhfmh7GPjT+1hJIKX6ll+2TLDYUb1nHSteNFugXgVfg62GcqAX8PwEAfTbYi1
         zlQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        fh=XRQ/XgP7hXrZZlTbHYnXxT/9MkCTDjuOPRuwa/WI8BI=;
        b=gcymltO4CyQVzSHD7TdCCRRuv5r5lj9Snl18yjqAbQTlFndG0+MAsIvBm0lMuSQpgu
         +K9uRzyM54M53nWv0sCfVexph0Jy/Iq9ZuqXNqo2aTNuVoOFb230sBuryIA+jdVcOqUW
         kpSK8SER5Zuv4a5u2WpmMJzNJE8aLfMk5WFP+zIDBffR06pQhljQBLOIqcWM89dgwipG
         Z2k4BgzxpPdYAGlzvZz1x6844EkT/XrsI5Zpa80/hIUBsJOkuyW6rmJ9M8MDbMX26KQf
         vp5Yc1xvC65g/tyLFNOW1IQZZJqhwgnW7F/TCKm729gKOCTgTvRfh2i7fWltydUhbwHB
         MaGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453510; x=1798058310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=PXcwLc8y3vxN/Kf6J7ddSD8Q0InkryRxLV/XgemFu1Pzzd7tylTa5Egaf005r7y1k9
         PdOZzwp0Q5p3c9QqmzCvVpDlvJLzI0v/u//gg0ZK3uN7KAZHpJnhNXq3Jhi9Ayq0oa7d
         XMzSR6QbvZcDNPZCEfdMTMkIpXHaAVUVX77p0rSQdb0aReVe/nV8yprjU3Rxptalcdwx
         ZC6WVuMxwXKqc6TGVi6LfPbJ6Cl8whsciL7gsHuQZSALcHjpz1HPfu2DXy9bDNjn3FBl
         XtFPTbKl1qVf8pSGW2yZEzWBiMkBnfTVtgSVnRK4Cnd4A/OVbyjNv3PmHDN9+S65vWHJ
         iyyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453510; x=1798058310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=XJ72Q0up2DB98gl5JxYvPqJutydi9vQ5V5aaSOjS94KaLgwbJr9b4Zk8SJgPdv1dht
         3Y/rvL+U7/dQMKEdyK/EvqpJTz7cvjGy4AXH7rYmJznxH+BYU3CF+9VDMovO5JHIoOZr
         u2JFAae+tAQX8nGHfQLHEg8qKiaXa5Hq5NgjCJQmx2LBXtxbD/fKtQV1QYXIZDYTj0mW
         MtzcIkSuJcwyecPYEgOYf7wkHJdstSbteU7tcjRyTLeWWGDbAcmSNBlT8tk35eR0JWUY
         SmvilaRtJI1580bkGWh7U55FDRQd6NShaLdeXq+wiIO6KENG2DxsUbuzcrNfJRdtLKRx
         +Oog==
X-Forwarded-Encrypted: i=1; AL+hErGEjQmyAcvND7ypuvWbO1hcMAdyuvy6UwjMXDIpM35xolylY2GkyWEnXV+b4zgz9KOWYW96c10=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQJZaga8EHgrg9mlSOPG20rMKo6RkV+PF+/NBfLJ1a1PvDd2tS
	Tpb/CmO1d/ww3NN/yWyq0rmlh6uC9V7M70U7v6iihANgJOVyI4Bq+MRdLQysP2o2BFrCasVAt7x
	nPnkdWTeSyb+COri0UOvtHSWH0R9fjqA=
X-Gm-Gg: AZFdTZcbNVzJd5AM1TODpwPxsbccrCM8eYvLa2c1drH5fnl1ucptPBf43sGuRS8lQ+B
	8037eni3T7iK6Nxnmlzq2WtXm9aiP13zyC+kukgB1+ORQP9PV6aLTo4LECO+qq5/vSa6w7lYXJz
	uTvGXeJ/PXPeP18uHMJ+Oo5MrXcWRI2FGVQev+4yROqbZvU74Q25KmdmQE/RuGF/xuj2P6DuEBY
	Q/tYed00a0/sVlw8ZN77AST63VPLsyQKBl0yNTbJv/5OZHYCnd9mNcIjkkZHei17EZzGkoPw3wX
	0dYvgRpGD51ISNfhdQ6tjT15rB6/hwaBM+Yzy0koV1FX+psG2iuAfbTyVWGtUIfdF5qwLm+kM/E
	k/oddJ0lxfDLtt58CQwEw7rA839nXHLoWRWy5J82Bv8iszmhJYj/gjhUNeDcX5Uh7Q5mZvRxoTo
	bCWGVZh/XZEvUQPuiaf/rTykxSQsWdm8VZKg+yfIfxER1tq4UGuzRY+pU2nM1Dmyf8guNuQ2Gq8
	41GLL0i
X-Received: by 2002:a05:690c:a206:10b0:8b7:a371:193a with SMTP id
 00721157ae682-8b7bedaeeb7mr9240927b3.1.1797453510669; Wed, 16 Dec 2026
 12:38:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203120210.2-1-kim@sondrup.io>
In-Reply-To: <20261203120210.2-1-kim@sondrup.io>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:38:20 -0500
X-Gm-Features: Aa3M54qWItUFe-gbmag2K1V_wYuEXpKUEeK24bKbrBs2suF1kRM3VC29E5gV3yE
Message-ID: <CAEjxPJ6hyWRTDdritUpRCNzq=_pxU3N861Sy2H3r4+CxOVy4rw@mail.gmail.com>
Subject: Re: [PATCH] cachefiles: Use the cache's credentials for reads and writes
To: Kim Sondrup <kim@sondrup.io>
Cc: David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>, 
	Paulo Alcantara <pc@manguebit.org>, Jeff Layton <jlayton@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, selinux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:02=E2=80=AFAM Kim Sondrup <kim@sondrup.io> wrote:
>
> When a confined task (such as a container or VM running under
> container_t) reads from a network filesystem with fscache under SELinux
> enforcing, every cache read fails and data is refetched from the server.
> Furthermore, since commit e2d46f2ec332 ("netfs: Change the read result
> collector to only use one work item"), in-task copy-to-cache writes
> (such as through memory mappings) are denied as well. Each failure logs
> an SELinux denial:
>
>   avc:  denied  { read } for  pid=3D... comm=3D...
>     scontext=3Dsystem_u:system_r:container_t:s0:c355,c657
>     tcontext=3Dsystem_u:object_r:cachefiles_var_t:s0 tclass=3Dfile
>
> Cachefiles opens backing cache files with the cache's credentials, and
> Documentation/filesystems/caching/cachefiles.rst ("Security Model and
> SELinux") specifies that it should switch to those credentials when
> accessing the cache. However, cachefiles_read() and __cachefiles_write()
> do not switch, so vfs_iocb_iter_read() and vfs_iocb_iter_write()
> revalidate access against the calling task's SID via
> security_file_permission(), which gets denied.
>
> Switch to the cache's credentials around the read and write operations,
> matching cachefiles_prepare_write() and cachefiles_issue_write(). Primary
> access checks remain enforced on the network filesystem inode, so the
> task gains no unauthorized access. With this change, cache reads and
> writes succeed under SELinux enforcing with zero denials.
>
> Fixes: 047487c947e8 ("cachefiles: Implement the I/O routines")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kim Sondrup <kim@sondrup.io>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
