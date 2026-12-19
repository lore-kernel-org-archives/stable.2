Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797674007;
	b=26OIJOEnfnsOUSSncBeR6NBujIzrUmQ7hgGXcfpfyArbN/nKcNes7SX/7tP2aaHnwdaq
	 uwhi1nO0HtIL5zBbx8+uJqAa/wm6MRK9ni4ORiTQMbWifKHVHPdeixQ9h4EQM/xQ+nItz
	 wlfwwGzo9YbybzMXkjwQvdyNv8kglyY7jPrSqJ83ZfK2nhtP0QgD0yEc3D3kgFfWzo+nv
	 XK732yck9FHy6e+hvityApvmFv++blQ3V4+IgdEI0DyxSnyrQE+cBxS67tnARra1em/DP
	 XeG1CUEZcZyhYTDVWq6DbIf1JuJUO+/kqrM0FbkCSxNAQZMmGWEGX+uLLptbsyju8fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
	b=OPdwNR0HYOH1a+f0FcaUWpyy/sSwXzOG9za28r5rJV4kC5o5hnGViDlHB95utIJx9yn+
	 rBBy7bC8g0uM3mkbi+odRezzwFvdH6ogqIm6KEL02eOHMLN1pV2qop/m1Juhlkz3TrggA
	 L+QBYlEQpDV3A6OrXk+5+khQK78Jtv5AblSKO6M/5E1XfbNQ8Z3TxwEwKJR2hlCeWFvLA
	 FXjkNKiejR/EO5AuoDzNGFZQgukZK0eYVieYtGKuw+nynF222x28BqzuJJ6g6Psw8qeFJ
	 /7Agx+dhblTlNvgotRhxy/rCCPKtZMKl8z0QOuTyNQlW8eUAdV/dgAsbvFM9ck4me1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKzXDiEU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E5E606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E5E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKzXDiEU
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681d7999c8aso257383d50.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797674006; cv=none;
        d=google.com; s=arc-20260327;
        b=ZX2V4T3CTfEmi+v0FvGxgKrMATfdoGKIPyhF7cQV6oVUo1SY+5VUxR04Fc/lJtjPcc
         eccUXZJhEi4XSTDS+OflPWHdNy54G+FFu3GJWKXc5jC0vPzsYDyiA1di1AjOv54Jrna0
         kqyjjnhFJ08cb6rBDc1PoKO0sf4ZA3SQniOdfQSMl88iEiqBT0eaJ+rUBCoQ6Wybkene
         CB8Usox5K6/oadlw92hh/aqUpviPla0yNMWLGnSTANF4K3UK6F3FFrnz52YLadsuqCyS
         YLXtASK0ule0SEkW2SCTFyWNv2cSCg2pR4KHmyAVxBtRU72jxzwuo1T9mWICYZx4x7SC
         0iwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
        fh=4eeKBduC/S+3zqEYL3iQzMTWUQMf+JSt/iL9paMnGco=;
        b=p+rDkUnDJUVbS6jh95Jjn0HgBBEJ2R8gOR5c3nw+v8slqY1ismghgkbfVDv+aIlPym
         RIZha3PbrNZLis9fhpsg9pgEY4+auQY2KOSIU+dDzTf4bW3IpGw8YTq6qi6Q3Hyi9g9l
         pAzuD7c23qrxLMlA5e7Z3fdhzEcjOt7ffU2/CKUe+Oy4hiAkKuMYnA+I22cec084Qoyl
         fakaKJrhuDiC4i8bhUnDDxAJX4G3RdkpH7QDMtxRaVKymxyDEJQLESPqn8QC7nhUVFoC
         HeiaEYogG3kBCe5nO/HhjgLeUZaevNDUuh7KwWDiihmoj8yuDn5icOvuJ/4rmlmsL78R
         YDOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674006; x=1798278806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
        b=nKzXDiEUqlgMaDBI2WYj5WiYd2lF3B/32X30RaLVE9TLXq+Y5aqOp9X1REKosJ8P6s
         UGirFxypz2wdcp+IJgpnLH/fT1NxKknYn4OvY+DG0DleugeZsy6hcGylFdu/1w2fH+/A
         HTuoyUHKZQRgD0fxtNUtjQ7Eo4dFhV5H0ZVRLqVfqRXLBas8pKTSEH1M9JMszVambirf
         AD3SIxooU2sacFdABc4Xx87JIh4ttFYzdf9anlyBDIZxWU0uKGEHgNlS4eYXye2fTwr2
         chVcNYS53tqDON0kEIMHuIryAlNDfXnYg/NR8wgisvZNRAkztjj3DB6WvMGkcDsJAM9B
         Z/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674006; x=1798278806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
        b=RPmr8XNQ3VhxIl4J8qRv1bGhMRwH1tt3uFWVFrZG1wFrxrPiyPJY16+ylCaIIbMPRO
         4TZmGH+SoXTV2eBXvdwXeVbZBMpIU+RHsI68bJNtSXBExUUYmk/PzXhpKWPJwf5119pA
         DRl/L3j8sLS05My7pmiobfvf3vtEXxhupAEbzotoOTsMbwI8Oogsc+dSa5qn97AvL+kP
         VTfxBhAsLLQIox43bKNs2rRtX1uGUTNoUr2c6wseB/wj/8uMIV3xaGvC+eVpf7pdCOJM
         9HMStC9xdtCatFj+BfsI25jikJ9aeGrA3Jqm0a9YMcJycgDztSwPJJwonOAVEqSjQ0jv
         Fqhg==
X-Forwarded-Encrypted: i=1; AL+hErHTPf/IdRKAyhXXv+nrizBylvENmf5MSQli4YaGVy10COibuVXM9thHEmmSJL3pBUFyWk6F3ZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxf3cIyONPynNTXbub3GAsocEZlqJyBef4q3ZmRevcUPCWCbgz
	Uyryc2QmAWKQ4YfyWnMARoZaBIn9RVewLMF6idTJsDkwlUEYT/tLoIG/SjoMmmqBRmmyxUwFpaa
	S6NljX3waHQlZ+3Jqa8HUGPb4XAAb95w=
X-Gm-Gg: AZFdTZf0XjrcPLA9ZrU423xOY/Yk1iTmCI1Kgnn6e6f16L5KglwdaA/l+pExf6Ls6Yq
	too3sn3/ZZvJwCB71nA3tlimiNgq0IyBgyqvIu2n7YUjGuBv5aRG6EqehLFFAXUuBOW2/sTaV/M
	0giiHOxx7Bs1WDokQv7RPjUrYotdw9/JFBoBAhuqm5IkymZwyRmU6dRfiwWImafRV1fznUGtP3c
	3R1bDcceLfq0H1mYtC/SMPTIqPAZW7sV5XpXOKlKx05956uK8F2Atm9mDjNIphRvyN/95P43HlF
	yrpfg4RbfsfxfiNWcqbtStKLCymZpBXpVc4M3uYeXSHI/vBUUCIfNeGMxixD1s0Jp3s0NwezZQY
	jCSpHe/uLwPz9gsz/NgBDAOzUOWA7GfSYeo7rqyUQUA/4CzZOub/GpvhQszhV
X-Received: by 2002:a05:690e:190d:b0:67c:10f8:ae42 with SMTP id
 956f58d0204a3-681da908f41mr282922d50.157.1797674006271; Sat, 19 Dec 2026
 01:53:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
 <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com> <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
In-Reply-To: <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 18:53:15 +0900
X-Gm-Features: Aa3M54q4qvSYeuMZOg6l2Ib-1txxaLSWxVpTqkqmNG3vtoQKxvqn-jEJQLMKoN4
Message-ID: <CAKbEznsXT7VbaWug5fnuESgOxZACFmNh6U3k9i+eFxPXwmFgiA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in pvr_vm_unmap_all()
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:46=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> wr=
ote:
>
> On Sat, Dec 12, 2026 at 11:02=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com>=
 wrote:
> >
> > Sashiko's review raised two points.
> >
> > Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as=
 is.
> >
> > Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the=
 SW
> > cleanup drops the GEM reference while the PTEs are still live, so the p=
ages
> > could be freed under the GPU.
> >
> > A proper fix (an unmap that cannot fail) looks hard, and I don't know h=
ow
> > long it would take. Until then, I think we have to accept one of these =
two
> > on failure:
> >  - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
> >  - free in SW as v2 does: less leak, but a possible UAF.
>
> Looking at it again, I think an unmap_all() that cannot fail is feasible.
> I'll send a new patch.

Hi all,

This bug is fixed at the root by patch 6/7 of [1].

The fix splits the bind paths into three stages (create, apply and release)=
,
so that the apply stage (the unmap) cannot fail.

I put it into the VM_BIND series instead of sending it separately.
Fixing it on the current upstream first would mean reworking the same
paths again in the VM_BIND series (immediate mode, bind path
consolidation, etc.), which would greatly increase the diff and the
review cost.

[1] https://lore.kernel.org/r/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e8=
3@gmail.com

--=20
Thanks,
Gyeyoung
