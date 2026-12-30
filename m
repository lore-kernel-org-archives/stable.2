Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798655254;
	b=Sz19XuBmEoD/RGc+jB1C1prGV5/FZXORXqMDzltJtTg8qGy6lrqSnn9cZCuIUd/lPyfD
	 sQX6dUCgx9oAZfRx4AebMpVvpNTOtm5Dh4dVyjl4iVzLjK6jRqL2Gd0tkz/87qHP7RwHA
	 NQfBkMwR+i05bkj7P8GxvI9QF9JdBfxhCAvajozuQboXUl0UpeNQ6a/kNcWDZf6LtXUZ/
	 SZHtnk+NaO+WIQUB7E7GIiBsY8cMyTf4iRkRyq6yDHI8fvXvKptlkfEVpuXIHkAWyCnSG
	 haVXycz+hwmgS+CLi2FXeaBkP+ue7qKZxq0S/odExbzi9Jl97oM1b4VrilWb3/EeINA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KzZGddZXtYSeY3r2l+t9HsAs9TGApgdXgmXhHImClZ8=;
	b=Uh2EeQIhIPZTMD6B005XD5KwYoeFQTlC4eQ6wCTIixleQ6np75mNiLdpS198pFMfF5c1
	 pgKJR3iI1QDizPxANc4sFh36y8DMsTGNnz8ZGtpReu++CNFDxwhEkqSGpKgj34E4BNAk8
	 PKNmv27+60IHCN1xLPYfXxQZ2q9pyPQljPZMky4GtZnwwvK1olNCDqcziHQq8agfkV58m
	 n3JOSe9Wv2srTndhaDZEdZXl6DqHce+aExiyjQ/KSHQhFBda4amlSy+RTVIOS4j4UMG2k
	 9UOCJl9WcjCQdfxAVkGuBJ8WwlS1tdNqlzWalqlnl0e6ZKCPPxZtgH1GZNZO+TzFJNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nx59zxmN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F47A606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F47A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nx59zxmN
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5ae7750edso5956919e87.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798655252; cv=none;
        d=google.com; s=arc-20260327;
        b=cikOg4ZcAWyAWqCLn7twsM13biCGoHPH2eT6Mc+F6je26xpZkelHVH3Vl05mJjcOae
         omF9MefGunvfUyLcnufWydk5mqLS+m+VpdSjl/TqYXzsN0p3uHdUUeVZ2JPlNSNrSgIj
         bBXkLgd07Xqdu3zMq+lB2r1nCDrh2NbB2RJBqXVstFniPQEKARl+Pd8g8hSogwAoUbqs
         sLleiSRXRFImTTI2cPdcAJeVWFIEtFh44yzI8XTG8jQoXfosHEdAMTM6VvQjii8QZycW
         XkcdrI1yr16n0sT6vQQ0xbetlhQ1j51iWWyU9+cz6iTvaK/CyDGCL8HRXuj5sZmCnbxF
         6O6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KzZGddZXtYSeY3r2l+t9HsAs9TGApgdXgmXhHImClZ8=;
        fh=bxbSlclQiwHfWvJ3KP17x5UmGF2KrmYSSB4HV6JwkBk=;
        b=dX1ZY3knk+PEtwrVYApTcDUqQ6nzgVeoEjI4o8JzLRS9O5GAhY9wgRaiMWzDhcvNXW
         WfWQUDI5D2I5AT+b7LxiDxtuSURE9RYDLsTOVzOwT5vib8GmADEpU8L6dDRLaCjlakbJ
         2CONjC3dvpTs5OsMTY9qpbNsGc0kFwAOTlKEknGjCUdnp2/w3JvReyqRAR7Hm6RDkUwY
         7fRAP6DhTfdzMyXixF73S3acZGuD/XcVQVC7R0FuzisXYB82KZOm67j1MfPezEOyGMQU
         lHBlX5GkIMSxC8TwApKdvKyMmlKXniJ5re7/e/pb1F6ie4vG2d3hhwjvzndtlyf0pA4s
         BzsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798655252; x=1799260052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KzZGddZXtYSeY3r2l+t9HsAs9TGApgdXgmXhHImClZ8=;
        b=Nx59zxmNKTyk2zTMiQj9CJH+1QzqgUq2tqfQuXcu4FM+h9VLGsPTSa6gzPz7ffNz2r
         Cj9Lls/QBig8ia37MUigMd9Sd/moj2yhCMCZpHDYLaYOqFL7ZZSIe7JrwNINmLZPQO5V
         3/jemK7GYZG/DuT1oRaTWEADSJyy2CQSxYMrW3bi6EYJ0Cc183sZvUZ8vRxIFtlV/wnc
         3hsXoXZEwGAOPuDUI3UP//EzNSXj3hPpr4+eRzowFB+VfRKfSEDZ6qC0VeFnqZpWPjFv
         RS4E4SV7hylNJ2NfhYwN6a4dnCVz8GmSkBjNIAtneqIyUgXNBO+Fiucq/u4MmkGNrR22
         Uo8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655252; x=1799260052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KzZGddZXtYSeY3r2l+t9HsAs9TGApgdXgmXhHImClZ8=;
        b=pSphcxwnI9Gp3WKljq2vZx5Bx2X9d2aSYi+nmUApYlokk0/oIa9T/kTttkfOP/7LFL
         8Hek8I7k7WnF8XQS7IanHK5DD7aaM/w3TVTnui7+qKNSZ5WTYLKd7ngut06sAfNNYCAN
         BSSXUrbiwN8gsgCU1CjPnG6xVl16JREt9VWZ1tdhgbhIdQXDMLF062wf+soDynUfv17D
         NDvCwArJub5LpLO+LkKq1o4sikxcDySMpt9ImZ3eA/LLQiFzi20Qd0E9CzwBDzpEUpKA
         nCDd/yISaIxxgWTXSqGMwFCS84+QhHlRkZJxczbpTyJcFrt/q10VZtQifa6DDmZIC5yB
         r4xA==
X-Gm-Message-State: AB4q+uEqlCg0Md1SAIQ9Wl0y6QgqJd5Er7o1mlMVVmmLIi4DWqwgVMrH
	UWurUWO+QbBZzxQAqDd0SsBwljC8K2o4wj3D7DBHVtLbLWIEFQqh1TPKrFauFJAN/Py9+15wg6C
	w02EzFqkIKKfyytZV8qrtkJPzd+qwLlwJEU8ibkqu6nRmVw3XIqRmssY=
X-Gm-Gg: AZFdTZdjKnCcRAltqVQDC/2I8MJ8KbECSIkvOQziQRN2GiPiMGSAzGZGU8FHxONTsfT
	tI0Lq0EZSGyrltYEZrl9t3K7spv9jRgZKPElDh+SriQivJj/kfu6pwzd2hYRAZVIBFOymIUG6KP
	Gn1c0oVuN/bdujwJMa8N0SdfNXEuMqNuEIpO7jlobGvdfJ/r7nwgKWlgId76MJtJTQY5ttBlxkH
	tmDk07JuKbBV90s9sBjsgBXqrt6Q+keB4/Y5RDDMm2/yk68NJFuaURy6JPTAlRPjIkcAqcI4frI
	QWXVnAUCoKEOBRLFoOpfGiwiUZPYRpWdVl2bhBVfPydQnokqjENPHjtjBJIXQ1ExxpDY4IzYd52
	49AvE5WLjBkny16h/DPu8WZ+fr5GKB6N5wl283SA70U1qRZCgp/X7Dx+rhrXNRuyx4cGOs/qx0z
	CrL4Xg1Vb/WWJE
X-Received: by 2002:a05:6512:6208:b0:5c5:71ab:7540 with SMTP id
 2adb3069b0e04-5c5a3d2e3d4mr5761710e87.63.1798655251645; Wed, 30 Dec 2026
 10:27:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215193751.1607768-1-rkolchmeyer@google.com> <2026121626-barricade-hamburger-6abe@gregkh>
In-Reply-To: <2026121626-barricade-hamburger-6abe@gregkh>
From: Robert Kolchmeyer <rkolchmeyer@google.com>
Date: Wed, 30 Dec 2026 13:27:19 -0500
X-Gm-Features: Aa3M54rKuEGIiXyUgvObhXPBZqEQ6fNg5kFlElbB8mwFeM8oirni2cznQ2yv9aI
Message-ID: <CAJc0_fxWe2zT7JrO_n_bUG5X3ku3Lk9fiLzmvMDoGkQU1==cOw@mail.gmail.com>
Subject: Re: [PATCH 6.12 6.18] idpf: avoid double-free of rx_ptype_lkup on
 vport dealloc
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:11=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 15, 2026 at 11:37:51AM -0800, Robert Kolchmeyer wrote:
> > Commit f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()") added
> > kfree(vport->rx_ptype_lkup) to idpf_vport_rel() to fix a memory leak
> > during reset, but left the earlier kfree(vport->rx_ptype_lkup) in
> > idpf_decfg_netdev() before unregister_netdev().
> >
> > Because idpf_decfg_netdev() runs without holding rtnl_lock(), it can
> > race with a concurrent idpf_initiate_soft_reset() holding rtnl_lock():
> >
> >   CPU A (soft reset, rtnl_lock held)       CPU B (PCI unbind / remove)
> >   ----------------------------------       ---------------------------
> >   idpf_initiate_soft_reset():
> >     memcpy(new_vport, vport, ...)
> >       // snapshots vport->rx_ptype_lkup
> >     idpf_send_add_queues_msg() // sleeps
> >                                            idpf_vport_dealloc():
> >                                              idpf_decfg_netdev():
> >                                                kfree(vport->rx_ptype_lk=
up)
> >                                                vport->rx_ptype_lkup =3D=
 NULL
> >                                                unregister_netdev() // b=
locks on rtnl_lock
> >     memcpy(vport, new_vport, ...)
> >       // restores stale freed rx_ptype_lkup
> >     rtnl_unlock()
> >                                              unregister_netdev() return=
s
> >                                              idpf_vport_rel():
> >                                                kfree(vport->rx_ptype_lk=
up) // double-free!
> >
> > This causes either an immediate SLUB freelist double-free BUG_ON in
> > idpf_vport_dealloc() or silent kmalloc-4k freelist corruption leading t=
o
> > delayed GPFs in unrelated callers.
> >
> > Remove the premature kfree(vport->rx_ptype_lkup) from
> > idpf_decfg_netdev(). idpf_decfg_netdev() is only called from
> > idpf_vport_dealloc(), which unconditionally calls idpf_vport_rel() afte=
r
> > unregister_netdev() has serialized and drained all netdev operations.
> >
> > Mainline is not affected because commit 822cd0923344 ("idpf: avoid
> > calling get_rx_ptypes for each vport") moved rx_ptype_lkup out of
> > struct idpf_vport to the adapter level and removed both kfree() sites.
> >
> > Fixes: f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()")
> > Signed-off-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> > ---
> > Note for stable maintainers:
> > Applies cleanly to both linux-6.12.y and linux-6.18.y. Mainline fixed
> > this incidentally via the larger refactor in 822cd0923344 ("idpf: avoid
> > calling get_rx_ptypes for each vport"), which is not appropriate for
> > stable backporting.
>
>
> Not true, send the refactoring if it fixes a problem, don't do one-off
> patches as that makes it impossible to apply future fixes as well.
>
> thanks,
>
> greg k-h

Ack, thanks - just sent a 6.18 and 6.12 backport of the refactor.

Thanks,
-Robert
