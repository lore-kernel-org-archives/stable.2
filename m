Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928450;
	b=pnwfgOHqHFRRERmaYukGBfw5OE2mIxEJXX9ESEgowkaiafM+QKIIBwwH5g/zxBHMEBW7
	 hGWH0wNnwSX146e8Dm/++B5NGa5cyewhnWIqVLsb1DrHDvPWyfiOhsQ2NGAorNb/XSUhR
	 2U9oC6O55rBxi7556SXrqRScHmr9HOTkKx9ps2gSVUv5IenHfI/TkyS8t46soAAJPqzpi
	 pBuWoyy+mLTzQfFl9YnKB2bZn/nfncecDF+4U6ydzEwKpDqYXRvI7kmzAoMpva54Wnm7n
	 xyH8klZ726bVPJEhLgd2RbQp9mtaUTPQSYtqoJbAyD9e9cv6Diwq1RlvqXMmlDaLI2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
	b=s7hh8+iwE+KkFvtnY40vGbqvecIZKlRhab5K3ArPdCgiiyrHrrOReXcIQtQ8DVQ4nOI7
	 5UlsDT7b/Qak96+ffoi9dOfFCY1+ob/l00M5d2ZJETurZww0X97NZl0ypcK+NyzNsUpMe
	 cgp2Rze8fv24UrASqI+KaUcTrD3Uf20+4nMrNIUIMwl9A/BWJsGSuEBi8CN/MYVVd2iCY
	 U+Cy0Y3/T8XdniBKJpWxssAVQAyAdmPXTceEy8L0u4FqllnXUNkVYwPQPKTQDoVozGVFO
	 2Q5vfeqjUQqWvPREXTiuGjtsh0Yo4m6XV/q1v5yrCMyQjxX2/WeTuEHK4seCpT3BCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV5ITIvD;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64197606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64197606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV5ITIvD
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86452e0ce56so258516a34.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796928449; x=1797533249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
        b=CV5ITIvDPnZNi1PnExME7CA3cIqZo90xKaw48ar1MfzeMSrEAGIyhFCwf+F3hGzs1L
         hwVzInTHaMLquHnOk8y5EwdNj7nt5ExulnpdLK2HDFDHTSMO7VUUdA7lqpyaatfH6qTF
         jmoctHRKTNkfE+lSYedEOXoDyxRqGYKYkwEORO+QhFmbwWaJ+XsRobZxwDM/QMarRWcd
         h2kSTLF+g1zTZOZliP1LoQXLiLYlGOjA/oD8tm1C8aR7JXhPuFEWeHSccHjH/HOFsizb
         UonD5NYez2yoPC3ePN6uFdul5tOi2s6BJjiYCUls4+Ej8fMN3T2c5ggsHNBSP5jcbtRt
         /6gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928449; x=1797533249;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
        b=O7DAnAoG1tBIcPP8uFsfR/o6Q+tq49XkEiwwU4EZEySTryxoYkmzdQThUj9hma98EU
         bvCWfXVAANv+jxhosxcZw/cxu3U1svKQ5wDwfjd26sTFtWymzhBEJYzkVXzWH9/ZLgJm
         cVEnuzxwIfENbDgOPcRrnIyA9rwdz3fMqSi+XdyA4v96F4pMDJ1J8DgJ7nMfaz/qrbp1
         2nAP3zsc+S5kPfVWb/yXs9sikvliDJn5Uy5FHfgPfo8Bjmv/7wVw3v0sK1sndvn3PUOw
         xueWq9CokQlllAkDL+uj2zAnSet0Kuua/Ejda/NJVctBDIrDMdfn6cEnqr1sLZrPUmDw
         A0dQ==
X-Forwarded-Encrypted: i=1; AL+hErHTaBOzTpnGo3lmDu38vxmNHGNrmjDt/WB/Y17NryzPBW6TExMLmaGmS4fD3P7oKMqHYZuBrRo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mkoL5A6GtoZXD4IQ0GErunf4kypJ9dGQmRJ2HoNf06xkrfOkN
	h9LRhkpnuaK7Qx2MrL06+whTcVsxs2NwXEVJOLhN9z9i04LQ6SkpCEgng/yEFWjvHmQfn489Elg
	fQ7GvLw==
X-Received: from iljf19.prod.google.com ([2002:a05:6e02:c73:b0:54e:93f1:313b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6904:b0:4f5:4eb5:1cd3
 with SMTP id 5614622812f47-57fc635146emr208431b6e.61.1796928449049; Thu, 10
 Dec 2026 10:47:29 -0800 (PST)
Date: Thu, 10 Dec 2026 10:47:27 -0800
In-Reply-To: <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
 <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal> <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
Message-ID: <axrzv-nJrtZIxGQg@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> On Thu, Dec 10, 2026 at 9:26=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> > > at me for how awful I am for clearing sev_vmcbs[] redundantly for
> > > every single vCPU being destroyed. I thought about it for a bit, and
> > > naturally made the decision that you wouldn't agree with (as usual).
> > >
> > > It is an optimization, but it fixes a "regression" introduced by this
> > > patch, which is why I didn't add it separately. Previously
> > > sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] o=
n
> > > all pCPUs.
> >
> > > Now, it's called on every vCPU destruction
> >
> > Why?  I don't understand why the fix isn't:
>=20
> I think there's a window where the VMCB is freed but sev_vmcbs[]
> didn't clear the pointer yet, and if the freed page is re-allocated as
> a VMCB it can miss an ASID flush in the meantime. This can only happen
> if the ASID is the same, so potentially with mirroring or something
> like that. Maybe VM#1 is mirrored by VM#2, VM#1 gets destroyed while
> VM#2 is being mirrored again? I don't understand SEV enough to know
> what is possible. I do it on vCPU freed because that's when the VMCB
> is freed and can be reused.
>=20
> New mirrors should flush on the first VMRUN as last_vmentry_cpu =3D -1,
> and new migrations should be handled by the new call in
> sev_migrate_from(). So maybe it's safe to just do it once in
> sev_vm_destroy().

Oh.  I see.  The issue is that mirror VMs don't own the ASID and so the ASI=
D
(owned by the VM  being mirrored) can outlive vCPUs.  The flaw with hooking
.vm_destroy() is that it runs after vCPUs are destroyed.

Hook .vm_pre_destroy() and nuke the ASID there, problem solved.
