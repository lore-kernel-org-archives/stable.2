Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320588;
	b=j7R3Gr0WOG9NnFqzKZCLrWPS27snDtGb1tCBSXIF2BuDwrGte1c8gbYVXq712V/jVfqk
	 JZol/AeCf15WykIj0mL12wFSJ30z3afZrTIEnKjt6+FkxsuRmeIxrmCJhUxlmZba45Oea
	 A5ZIzj9sKi3zicMpVjoTp/ve1I2w3wN0eeJ3Hf5o6M1bRbySdkai6eTv4vC0h4hr3U/jm
	 7XZIPlnTUPi6C22QwDzBmBykgOc1A1cnU+EbrUFXThz3LUVgAsJBshpJf1qeya9PXUgGH
	 QuuGLxd01mQF7y9L2bwgn6cmERdzWOtJEO8Brrm4+QgTXm45GFyHsLJhnWBocIT7eWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
	b=Pj2xup9GSzGfJzUg1dsKwChIC9ba3e5BD4gn++ZUoNy9HzY59VMGdPE5LYFLjTTIwToU
	 PhGgU458sYxgrqmK6k9wL35Y7TcmuJehRlOz1+7fTUPsAxScmTlas2Co3rXdwCYzTzeFF
	 6xbVC7Pe+tTDoUFKAtio5QPoGeoYz0MRgp72ZvG3sC8SP1GdhcPV4woQDAd7Fe+c/xOXO
	 M0iq4vRFSfuMIL/4BmF9YxQkZe4DX1wqrrecVr9oIxdNWgq8OxIOQhFqcOnyUF430m/UZ
	 OvFmSlIteGTlC01DgcyLqYF+G++MDS4MRmmipsYwLl9w276okKijzBs03Rzx3Oi7rZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=V0UREQp+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA944606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA944606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=V0UREQp+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a357b1c649so272921f8f.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797320586; x=1797925386; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
        b=V0UREQp+sSZugVeKhaZqsN7YiwPJfSq5B/DdHOs8mAL3gaT3UfIhLAYbeT8rEK9fHH
         VqAQs7psQUf9L7cstafqpww9baLvK4dGICtsjCU1xhrGVCyW1rGS+9R+OIMCmunv9/sQ
         FdbTXvUaWCj7zwnjHIvYVt4FYBTml+L7lbTSOFb/8uJdacqR8W3ha/xx6NbCSc9cveUr
         EQDIFtvB/O3Lti+nh1bFG8erBjWiesZhpdAvIOcUSR7Z7SbvZUyh/wiSr9ewKRL4Tqo+
         +OyzuRxyRCN7hWD0g1KFdSBkyYYX3vQsJdgA6QTKOrQRNfaT2bzhVq/5ptTuyAp2BaG9
         VmUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320586; x=1797925386;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
        b=j5q41HPWpUsUe6wINihPeHAZH1Za6pKTJt08hH7wIzr4uwFFmHHKZfDr79mjsb3rz5
         UdselnBkAuj4JNZBEmMLiZPXBKIEeuHtrz7+0oKCwLpHgwsqvePJ0uUGpYmMqZADyE/v
         u25mEmf7slDXkPH9y2dImcshgRJLDdMlekYT7+KftvcBb6m0K16N1Aexl7Dq/BDrnRxf
         xLddm/zuM78UlrP5IeGt0RykLDUdPIdB06tTkT7BR5LWy1FuigQzlqE79LSFj2WZHswX
         nckzsTsVSva/zES5OfIZXULmnwTmKt6uy53WxWBixESZFc+nvW1NMsRTAFhcS7WdjILk
         WJpg==
X-Forwarded-Encrypted: i=1; AL+hErGAAO893Y7+2z54NJeFLoHUVc3fT7+qMjImiHiH2qhmIEr3L2esI5Vzei/Vyt6Q7ni1q5HHG8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC3ozapvCuwXIkCV8j1IXu9/rPCoTrIK4XRoyphwe/7DAKPve1
	qJvSqZMlur5t2/X0IYB81Ut52W23gSSWfcd5HY4SwhA4R3/RjlgWI1Ua8QQTdX97B7g=
X-Gm-Gg: AZFdTZfUYLQEIX+4BPvMS7SltQ9r7sH1z1sdE8YrL6NpoajmlrlLOMhxPY+KwTausAh
	yxrlcUglS94Rhqaws1+j6NKTjftIRkTo9Q0l5SfvRG89Qm1gl7X1nYToUadL/Gr4m1EG7Hakuze
	xtXBvEbItEGrdwFjfmws7D08wTZyzBwTz27BvoHY1JuChrJZDls7nDMFmrsKNSwSvEVDn014PMJ
	bSVT+po+pMQWhsRYCFn8UXTTkSzwLF0VozP1wjbW7E4tZJRDW4J4gFXZhsy7IP2LajGl7ZQQP47
	e9PPEGeyy8twuhGbCUMyA0rfGVgR+j8eZ4bJfGLr9q+baIqWDsMa4G8jpAsamcOiOYUV0H+0Vwb
	NhtBthB7D64L/xUsf/c+y2G9TBQVLHCUwuC1oSvJzlQ3eDT8gzEdhFJ/ktA+xXTVYC23F0pR4AE
	s7jVMO7yYTeXDLL2bNNhYsNzPP+r6XF5/7XTZR/+Dq9JQc0RcSYrKqEt0Z6lZc/zbfXD6oOw2hl
	ltO2cnpTyPUVft5PqyHxhdZXPlNwkyB06wYLjnyf0uzKu4agAMbNI5HGUg0+KgHNpGdZ645oTP4
	LF1oKLULa6GeLbwPE8t/jmLm8XrrtroQHwsTKbmxig==
X-Received: by 2002:a05:6000:4907:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4e924c51b39mr1992864f8f.9.1797320585565;
        Mon, 14 Dec 2026 23:43:05 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429a11sm1843318f8f.18.2026.12.14.23.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:43:05 -0800 (PST)
Date: Tue, 15 Dec 2026 10:43:01 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: vgic-v2: Don't emulate GICV accesses for a
 VM without a vgic
Message-ID: <ayDvhcAkodpVRXO7@stanley.mountain>
References: <20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu>
 <86h5gfvkf6.wl-maz@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86h5gfvkf6.wl-maz@kernel.org>

On Mon, Dec 14, 2026 at 05:31:09PM +0000, Marc Zyngier wrote:
> On Mon, 14 Dec 2026 15:05:01 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > The __vgic_v2_perform_cpuif_access() function needs to test for if
> > guests have a GICv2, just like how __vgic_v3_perform_cpuif_access()
> > tests for if you have a GICv3.
> > 
> > It's pretty hard to call this function without a GICv2.  You need a
> > GICv2 host whose GICV region isn't page aligned.  For example, a
> > 64K-page host booted with ACPI.  Then you would have to run QEMU with
> > kernel-irqchip=off.  A configuration configured this way prints a
> > warning in dmesg:
> > 
> > GICV region size/alignment is unsafe, using trapping (reduced performance)
> 
> This would appear at boot time, without even using any VMM, right?
> 

Yes.

> >
> > In that configuration u32 reads and writes to the first 4k page of
> > flash go to GICV registers.  Instruction fetches work so the firmware
> 
> What flash? What firmware? It really feels like you are assuming
> something here, but I can't tell what. Are you expecting something at
> 0, which is conveniently messing with a comparison with
> VGIC_UNDEF_ADDR?

Yeah, sorry.  If you don't create a vgic the vgic_cpu_base is at 0x0
instead of VGIC_ADDR_UNDEF.  But that's also where QEMU puts its
flash.

I *knew* that something was wrong with this setup and wanted to add a
test for if (vgic_cpu_base == 0) but that doesn't work because that's
a legal address and there is a selftest which puts the vgic's CPU
interface at 0x0.  Now I think the fix is to do what's in this patch and
also send a separate patch which does:

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..85b9347b44ff 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -54,6 +54,8 @@ void kvm_vgic_early_init(struct kvm *kvm)
 	struct vgic_dist *dist = &kvm->arch.vgic;
 
 	xa_init_flags(&dist->lpi_xa, XA_FLAGS_LOCK_IRQ);
+	dist->vgic_dist_base = VGIC_ADDR_UNDEF;
+	dist->vgic_cpu_base = VGIC_ADDR_UNDEF;
 }
 
 /* CREATION */
