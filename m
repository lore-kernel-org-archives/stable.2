Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415326;
	b=lekzZ8Stafb+2NJeg4UQOcKL2piXqHwT9Ntc9WQXvHGlcYf5p4/6DjnT/7GN1JBsISQG
	 +D/cEciwBNxwcOIFH8pPy6nBjBr3zn1p0izGhTWNe7+ZtCsOpEeYEolY/gp3LP8fyx2Qb
	 FsAAGfHYKnf+GiOeRn8+VDKyygdOCmCHDECbdeqa9TS/IvKA+hM/rMKUhVbrVOrQKai5C
	 SsMc4/b9f0iRpLSlVumC1Tuv875knxggX4Dqu4RwRpTm/D1QvLIjP7asjnSvpSfAGn7u6
	 bv9C8aVUkapfFPYf2bpl2n35CCAI9MdAKaDMVHQOnyC8I3o23Jpq4d/9adthU5O/vWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
	b=Ow7RunfXVgHvN4MUHcJMS7Apno6eiA+/fEvQz27L0KImRUIMJB+s+QWYxNO2lGQs6Jrk
	 4OJISwksupg/d+vIeW7L8Vun7a+/GAPwCQAUQ9xHFAy64c5jf2cFDy254Z1IoY3bfjSmX
	 /yE9MVguSX3A5aVmtSxxFDM3GooxB75lAjSXCVZj1/iSktwh9SKb4ZQq9jj3sk3pOOt5z
	 B7jqE3L0FR4hijWvkeMOiBwuEzkG98on0qDd5Yepc3MXFBMhc81wZjpJB06qEDeY6D+aL
	 XQaaW6yo1n463pEPt+tFu6pgmTS49BTXl7aLUMHQ2WqPAYlJpAV8SGTB3yyENsoj2Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B6iT+bfF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62445606A33C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62445606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B6iT+bfF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17773615e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415325; x=1798020125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
        b=B6iT+bfFlpoIdYMzfz9+iFjc3rJTTkP7eKBCMnV+wD9osEPg0V3NQvEEzS9RKJh/Nx
         tSw6gq6eKcqr6B39796/pTfBl8w+gHXBJ8ypGCZKCrxK2QMKPAUAX88eY/Zn1v962pib
         lmNTYEFRgSM9YaUKa78GMkXrXViTlqf7d5WGvLsuUEOZasEWDJRXMYPDvZyNktKbTqUU
         EOD6L3sN1a6G2vK7xsfgpgZRDssjbzZzo6xtZB2/RXZhX/OGd8XgxSE1tT8DmAQ46axB
         MXL0w1ba0zhjakjfkVqDTxYxK1reU7vUqQpbX6XMNq6VHNqly6oLjLDeF4f/mHfxpoCg
         FqWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415325; x=1798020125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
        b=2iIWP+fetDTIZVVhX6wbCZDtvo3qM2lKdCDxJVU3M9xU88c1YNW16YT29pCv8rVbNc
         qCXjpBLuiWUK6h9Peu0WyjyhREY62KR8Qu/qigsvQFu1Nhe9xGGwxroypGc/3Bk9yRgN
         scz45ErWjXMxYLcAbXhoeRTw6n1WZ7hU8XXH6LdKJZ1X6xE2pIoDhrxUrPZ51+Nej43a
         mfUmWPFRZv4fZAK2LD97MGgGmDahXGuKu+7138cXnLwPYq93RUgrUAs9MVNG7cwZXWWI
         Tzg+fQ6hB/yJ2ocpGnnnlE5UDznG4BBQS2HWcvgkCQdHVsW7JM2nqiPIQ+Jxk4ZqXVbY
         27zg==
X-Forwarded-Encrypted: i=1; AL+hErGwvUJXvnCsXp6NC7aONRL655LJ59NajVYx8LmJyEL2NL1l0r8tsm4ktlVGFzKzOOKR/rUK+CY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQGZighFfdlHzMl6F/zS2kDvXPN+9l+UIy4DHyK6dnGE99AYxq
	z9nybmiKrrD6htBkHP2rI+QxZs2D7AM+EgTBW+vulfJJ6d8teC70KyhFN0Z2ZVIwkOA=
X-Gm-Gg: AZFdTZcfUJtWswbdaQXDBl2DcoAIasvP61U8P0AYX+SdesEDJw6ke6JxGAGVNvgfbt3
	ZOG30XMKDJ2CgwLgaHk4FDKM8JcKBC1jmMjKOfybruleXboJPLN71UkX2GVSONKV7EDz/Y9X4eJ
	Ay641LTb0Cl/IQmz34WM1brEwfsm4NssTVWxCGONN9+SABlJQr5e+CfAhQHJdCrFjkUekbl1mzS
	dQY6yszi0EodzIiORw9Qk/knyZg+EOaUeTeAGkEQXprAstXqMLyfkjgskbJLlhAcxI+7kYstLSi
	E5WFy10IiKHK6p3ujCykvFcDlQOQ1skubCYucEnXz8U7ivA2UXsvj1V5ndMiLJ0JYyxOSKOEpvR
	tuys4t7UahjkMWL+ZTjydaWMtSdOg+rTn4oFLFx1gYqJShYtVjiqC03kgK4a7uIpR/J5xKQagcc
	MQQ3O6sJeeA9pAs4rSpr3N2fvb+lqBJIaAe4ozCHCsIO9j9EYhmrCu9kGZydT3dSE7G//YfE4+5
	mJbFbmiSyywk9Fiv9qcMv1VeWnHrAlKdg7gn1YmgHIWXutTSRIqV/04NUlzySm+N706LUIUIpcB
	9SjHGkENdtc1N+yiWKNc4kT4LCZsP7BohGwvdLXcsg==
X-Received: by 2002:a05:600c:8b55:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bd93a096e3mr32778285e9.3.1797415324291;
        Wed, 16 Dec 2026 02:02:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm178452785e9.4.2026.12.16.02.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:03 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:27 +0300
Subject: [PATCH v2 1/4] KVM: arm64: vgic: Set the GIC addresses to
 VGIC_ADDR_UNDEF at VM creation
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-vgic-v2-proxy-v2-1-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
In-Reply-To: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Currently, the vgic base addresses are only set to VGIC_ADDR_UNDEF in
kvm_vgic_create().  So, in a VM without an in-kernel vgic the
->vgic_cpu_base address stays at zero which is a valid address.  QEMU
puts its flash starting at address zero.

To trigger this bug, set up a GICv2 host whose GICV region isn't page
aligned.  For example, a 64K-page host booted with ACPI.  This host will
print this at boot:

   kvm [1]: GICV region size/alignment is unsafe, using trapping (reduced performance)

Then, boot a VM without a vgic such as QEMU with "kernel-irqchip=off".

Here is where the second half comes into play.  The
__vgic_v2_perform_cpuif_access() function checks:

arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
    49          /* If not for GICV, move on */
    50          if (fault_ipa <  vgic->vgic_cpu_base ||
    51              fault_ipa >= (vgic->vgic_cpu_base + KVM_VGIC_V2_CPU_SIZE))
    52                  return 0;

The ->vgic_cpu_base is zero and KVM_VGIC_V2_CPU_SIZE is 8k.  (Although
the second page can't be accessed).  So the vgic-v2-cpuif-proxy will
try to emulate 32-bit reads and writes to the first 4k.  These accesses
should go to QEMU's flash but will instead go to the host's GICV.
(Instruction fetches work so the firmware can still execute from that
page, only reads and writes are affected.)

Reading from the host's GICV is a small information leak.  It exposes
the GICV state left by the previous VM to run on that CPU.

Fix this by setting dist->vgic_dist_base and dist->vgic_cpu_base to
VGIC_ADDR_UNDEF in kvm_vgic_early_init().  This ensures that the
"if (fault_ipa < vgic->vgic_cpu_base)" test in
__vgic_v2_perform_cpuif_access() returns early.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: New patch.

Sashiko complained that ->vgic_cpu_base shares a union with the GICv3
rd_regions list, but that's fine.  It's a list head and it needs to
be initialized before it can be used.  Whether it's set to zero at the
start or all ones, doesn't make a difference.  The INIT_LIST_HEAD()
happens in kvm_vgic_create() for a GICv3 vgic and nothing uses it before
that.
---
 arch/arm64/kvm/vgic/vgic-init.c | 2 ++
 1 file changed, 2 insertions(+)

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

-- 
2.53.0

