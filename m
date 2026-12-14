Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260712;
	b=H6K9QhsVlwbglPzm4ENOfYZZnT55OE/SzrGGNylrU0crNnk1Ie0cl4f0lBTVcYVgI9+v
	 V5AYG9IPIJ5Fx+1fdwN8W9zV38XBEMhBYqAjLVsrQuuSzWBVDiqyh2ICmu3vTgpHebBwS
	 OFS9kCsadI1x4BJJxlEFvIf8GPattk5DE3+23XQdpR7adEUaGqaeT/bo7Xz3v7sL+y8/B
	 n0tNPV+WauCEwnWLNr3e0jsMSZx1sPDF5ELsxuYANN78tLYBB8ROLQjXEXpKZsaarW0Es
	 M41rLswAjsqw++HLxCcfDNGJBCbgnn+wETmBbMLWqIq0P2HLAY0U8Un/MK6j7UWcbqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
	b=xnPOpeJzZI/I0pYpQUTAL3PKZgMoCZiqp0EzJ+Q5lr6SmOSYVWmRi4/2Kyh0gQmmP4KV
	 ATAEeV/BRJyW6aBuowgOFgx1Ty57ZdUj18kIcMbD61fvgQoHwj1jPcrhKlVjOyoHsYpf5
	 4aylH0TWqFXSSepTHNwglQyOBl3L8UPqYauZoATOn+jsApa4df92vpAIoejha+Lksg8FO
	 q0C45d3fRaYbF4nZLH303Dr58PMY0vTG2ZTvcmTet2698gNkkgZd8RqbRL/OSSauDm5Aq
	 FLuC2buvE55BS/BMaBep89QiCHXVVG6Mhj+oGvN4ScMjkx5+OAqlKRUJmCXEUDcCUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gwAttk2b;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A33606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gwAttk2b
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ae474103so506945766b.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797260710; x=1797865510; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
        b=gwAttk2bjYxmXmXEGMPlP3WoCVON+lPsjwJKAawC6VU1sxOQvyqmEyFtfHulAQXzQG
         TfL7RypHYMYSpT2Z7qOC8JYXQcQK6T/ggm7eVFDSNwBGQRPSDPgzsafYMnj11+12yN8P
         xZG6vRzMJ4TTQ5MHWuToetoDP8sIMA3sXx+kMvfhIo2a7wXuwB8VMRlX04hxklwZ+1EV
         JDVF/icPuYz+D4VISM1wyAOgBpPxISC3a28y4FUr1Hs0cYMYHbdPPhPQQ3GpbD+KxHUL
         z/u2b9WscOrmAQSgB1rkCZ4x2qhV460x8EpkGb/QHnfc3XUP+FC1wdzaYjel3G0S9FhY
         jIyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260710; x=1797865510;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
        b=K16mwMY6BWoFBJl0tF/PJnBTQNSyuOyxoOB93Xmb0B9E6fboz2MHyLYVj3XZ1RfM6A
         j6O+cQru3tfk9+IlkqFynFA/SJuKxgvc8k/AvF1UhC9G4uiz6Nvlg47Fq1mJN6i4ueO+
         ooJbmDdX41prFCHoOCheig6u5pLHH/UPLkwXrRfW+GNzUEJK4evfiwmqe0bOR9YdhxiF
         nBb1AKHk0i4vxVWRq8CyTmfA0/mIC/0FeMOEeFb5fb41NcozmB824qaZq5zRCxKT8XxL
         PkjxSZzUjHF4IpualttH64h1/l/4SLxeUgM2CDWQkhgqZYdtSxytuV90SowQ7JfjxJve
         DUnQ==
X-Forwarded-Encrypted: i=1; AL+hErHCqtb+10ZQJwNIVXtU9PlqqRFGrdne4vt+5N1kThtD+LpJSdJ0HWWlbzXykOBuGATnchygfWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqBXdLEAOF18Hc17YMDDCZVV/uOHVCgoWdV5jlc2YTPsnSjtg5
	vXTQD0K96fg/+8VxIIotTvBgUA7AjE9erUjssT/98Cqz6/kV1P9JNSetsJzvRx3kpps=
X-Gm-Gg: AZFdTZcWD30vMRlkrB39NMLjagcPd6pr7CUXNWPL5F5wHCGjn1aTLP9xuIPZrbG0MF+
	Q9q7dK6gEhszAZr4SJtIiWREGMdzEFhCgmwQfAsAIWjKQ5XsB19ABA24LXQrcpRcT1ivhIgDEp5
	xOrs+jwPw0eIHKEOb6Lt+vJ3WsUdTeJywIjeroKxelxrxTVINRnrja0/cdaJQzQygCbV/H5ezL3
	PBuzNP1I8iwWaCtX2lHuoDvobNEkCcXiVxgbUihe+mD+C4hJuefEP0FNcyhyDijJtssocSxZ3GR
	LWyCjOjBD/P0DwV8ewXHxn/VvGrJLKpiU6PEC0iNgMadatWtzAmJFljk9ZEq8xN7e6JuWtTBze+
	YlsUJrehT8ZCA9YS7iqO2KLynzpOo10lvk4FqE/OKX9MZcA0WVmWByn5c1looc/DlG7hMbD+PhL
	9GQGdiCdzrnsUNVWRiTXNXs4S058y35zQ9OSxIKl+jmB4PbNWr9SNRhCYRlXEpW5EFptXmy0lV+
	gTr9RkOCYFmPxsdQPP5OtUOCvLzObToxiikPGDKGAnAxfmqPr7nT6UivFdDMeCVSbQlxz5SKd55
	y8XvdBztKfZekZs8lwd5
X-Received: by 2002:a17:907:6611:b0:c42:102f:15df with SMTP id a640c23a62f3a-c55f382619emr397054266b.8.1797260709662;
        Mon, 14 Dec 2026 07:05:09 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2616casm10777277f8f.50.2026.12.14.07.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:05:09 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 14 Dec 2026 18:05:01 +0300
Subject: [PATCH] KVM: arm64: vgic-v2: Don't emulate GICV accesses for a VM
 without a vgic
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
Message-Id: <20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMQQ7CMAwEv1L5jCXiVlTiK4hDkrqtOaSVDVFR1
 b+TwImTNd7d2cFYhQ2uzQ7KWUyWVMCdGoizTxOjDIWBznRx5DrMk0TMhKsu2xuHnlpqY1+ug7J
 ZlUfZvr7b/cf2Cg+OzyqpjeCNMahPca6vf10N4Tg+GafQapYAAAA=
X-Change-ID: 20261214-vgic-v2-proxy-d72323c7d721
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Christoffer Dall <christoffer.dall@linaro.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 stable@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The __vgic_v2_perform_cpuif_access() function needs to test for if
guests have a GICv2, just like how __vgic_v3_perform_cpuif_access()
tests for if you have a GICv3.

It's pretty hard to call this function without a GICv2.  You need a
GICv2 host whose GICV region isn't page aligned.  For example, a
64K-page host booted with ACPI.  Then you would have to run QEMU with
kernel-irqchip=off.  A configuration configured this way prints a
warning in dmesg:

GICV region size/alignment is unsafe, using trapping (reduced performance)

In that configuration u32 reads and writes to the first 4k page of
flash go to GICV registers.  Instruction fetches work so the firmware
can still execute from that page, only reads and writes are affected.

Our formal verification flags this as a bug because the vcpu can read
a few things left by the previous VM: the GICV_CTLR, GICV_PMR and
GICV_BPR settings and the active priorities.  It's not a huge deal but
it's easy enough to fix.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index f0605836821e..fe931c6b8817 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -42,6 +42,9 @@ int __vgic_v2_perform_cpuif_access(struct kvm_vcpu *vcpu)
 	void __iomem *addr;
 	int rd;
 
+	if (vgic->vgic_model != KVM_DEV_TYPE_ARM_VGIC_V2)
+		return 0;
+
 	/* Build the full address */
 	fault_ipa  = kvm_vcpu_get_fault_ipa(vcpu);
 	fault_ipa |= FAR_TO_FIPA_OFFSET(kvm_vcpu_get_hfar(vcpu));

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261214-vgic-v2-proxy-d72323c7d721

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

