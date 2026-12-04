Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374111;
	b=2If/Sg76gpTHoG24k0TqPvKXluvHtH1/lHZOrFGHiTpdH//YBTc5lQo/2u72O+e3NKcN
	 pHPl1NOs5tR2y2XNXTfzt0mHJsohl4agfQpmrZBENYBX59l+wwAaLIrCCN0Fg9nXtxsxG
	 /ZkV/6tEqnCYG3rsplP4UukGwkP77z5vxDlPidDZtL8tPp454DRtyBJtC+OqPV8OtwnzF
	 PyMXKhNzifj7S0aRt+BNLtX3d0U1O7RpL3YQttD1FYBSVL4PWNltVqPMJF4aW+X8kNUIq
	 zrK1B64JEuZiBYqXtK0zGphtc6c66BWAXvEYLDNZWUuDESnhBQtXbp4j68zKpUonnvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
	b=pwCGM6fzA/REvBKrnrJAv5Cch4sO1DoX+QCe5qFEcQFx4ugVjhhZjnwXDjk8adqmlCGW
	 ktnOf7V4TqVCBtxZRf/91ZFHVEEsCDQyuNnIKC5QOPFiBijMPyOtvnzBDFzb9XaYv8aGT
	 h3O6wDZtrVDJRhYl7+PwJ3XjGD6zTFC4LPnAbNLB/lkJYj/dDQxbmCXudOgedjlgr82lb
	 /ZKzA0iYZ2Lb7Dl9bRBOaITT8A3NayBX/Nz/xKOJFGyPOIRXYIEWUJv1dFrnI7R/xndKZ
	 RTvrpgCyj3B6RkH15+pVQ0axsK52HcxmNhTn3WzIhjOhxFMPBSE8dFRPMs6BHvMgDWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96EE606A6A7
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96EE606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so2923665e9.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374109; x=1796978909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=P4b5PzS1tB/wXC8wEqqdhXuJ46s5m1gGtfFsGJgF2eHcZamvzp/BXUUQPxmMNKWO2M
         tBLGxL1buRWZ/uHx72iIogWIP9aDfHjn84WZMvkcZO1ChHYmMWAo3+NkEyuu4Kv4fAhv
         NZzKrK8s3w8HQdHcqW7rMccUvSNsK/GtQF4Dm8JvlfB0Z6on+S89HGpA9ddZOh7LAfKg
         gUVUkMoOM9/9EmVJcmVsh13b6hd1/uh46T/OJY+Zs/yqhq4P/t8TftlfBXjsQYfSa3x6
         PfQBru+TaXB5FjJFEGglXlLs/Hvi8UjRyF2NOYecFNMNcaSIt8Gh+Ch7OHGuQPnlIycc
         R84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374109; x=1796978909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=JlVYRjj6mfA3VEBl8Xdd/PPfoBXdf/sGH20nSv3zeidaO607u4ZWNdQbZdbcbvqkNA
         mbQVp/u7xHd6/5VYo8W5E/mgiu9YoQX0P2/+6XWlEUMS/PU1VuTd7+mbQeKNxndRpmZe
         wSvshwarH54Z1Yn8xhMuViKWiWbpeTUAOBw1O4vjGig9IOww1cvr+RaffOUSCs5WOnCA
         K1MHzunuJ86mbtFiEHZEKmkdqlJb8C+oXl2Tg8K7pVjreGNGMf6EL/6sZoU0oOvno0yc
         G80yLykak7zFfpKtNG/urWrLB5W1eAmQ8cMZbJIcNOWp9zc3sMEfEr7tOUPCx9cKzPfx
         ByzQ==
X-Forwarded-Encrypted: i=1; AL+hErENDw5gviH2kFgDp7zh6+LNDHuDy/bWwVr5Epl9XKSi0C2SFjVifnvAacIWcDqAjnu2vptzQPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U5QKFAoQm8P7mPZTV5vsC9HGj3pgDq/azkRdCnamkamdNbcpL
	zNGctp/nZSrkRs6zlhP9kMu6vxU67hY/m12wQZeMuvOlTYfUBID6l2xO4/8Z7FT0BiM=
X-Gm-Gg: AZFdTZfNVEarjC6E8iqSDRBsYJU+3zVa7jYjtcC2aU+iPbXqrNPjPE/fmzBb1ylWw+B
	goaz5G9d2eURwTsX8splQERAyJ51YCfj74vNseRuJGwSBVFNgABtZL2pzzC/9CCoUzPzLV4SlkK
	n7YBePlKrxEykOv60PMHGAFLukBULIpvWEwj80LnGC2H2/sn2/MGbSlwkmcOY+lMVB0ytQrsK2Q
	elHtChJ7o46kGpGP3dMB8qKkJDajfhSFrXJ4GCLpxKntLvyQt5l4LVvtJTat3e005xeeKGLabws
	ebm3tRRaVPHoJSvLU///p805QRotKv6goaqzspyssgAI12R0LwAVsarKtmg4rHOPKw3qGd286wY
	IBWqMsArFEaAlKel9M8W0F37Nwf5eIBOTmeYYBcSE9R16PqdQJlac6Cy0RTKUiiR7R2dOhS0AIU
	sOGdxuvcH3dvrbkGJyxBjphRn1FvJv79jNybw6m2EoiyksYiSGrsWXQUnIt3y6fpKEao9HnDoCw
	/O63lSoCxu1NJq/KTGMKHLaWxM1esZgb94rThpjtBi7JMVdczchIqdhnCMlpR5XHSIqC2ZdFWSV
	T+i+69miKfNCpWyvEGr9oMHHlZKcBa4hKS+8DbPS
X-Received: by 2002:a05:600c:6291:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbeb8bb713mr22940815e9.19.1796374109328;
        Fri, 04 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm143303625e9.8.2026.12.04.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:28 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:09 +0300
Subject: [PATCH v4 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Message-Id: <20261204-double_exception_v4-v4-5-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

