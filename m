Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786760;
	b=xnVRRhiRD0dBfd5geVAluvTNLkK6c7gAVZTq6HeOqnTdApZmNAcVx1OkoK8bvxBxWs9u
	 7LnZcw6e7GYCuH7AiioSkepRfitjW1KxHMWs1X9UwJ++qVhjfnZZrxh5AS7FfT+M1hOzP
	 yku4Zp9/R8tVLb/hB6ZTFwSQ+q7kXmvgC98h90Cwa3u9gmydttV5SHFa7ZzhxLHA6NSOz
	 dTlWQvrEJ40ii3ayUEvOnFDW2c/rTKtRk5OHRlouf3fLcLJ6zScraD7ZkUzLTwC6EcRh8
	 uq/gDTdbx/TzMosHHHULubyScZuvTlXNvTkFjyMQqjUCp9xgQUwEr+trfqDkzyS+Qsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
	b=k4XGNZeVHSxy3Tt+OTocGzkbzXq3WV4P+oulllMABVX9OlP5NPqbp6JqRIwBRudIwlSO
	 2YpQ56SzOUybgf/9pFgrLqzolefcIaPt8Tg5FrOMTXUvlxKhRpIW6g4F/OKUwNt0VM36q
	 0iaijeATizgL1eGM8HFgdFFUUUbjRvIwXIVjPZf3z+dSCFw7mKlr5p6zL/0TVJeSUvs0y
	 f3pNUOUYdS1KzC6ZvKN8dsCRuctC2hUwcVfzXVPK2Mr3j6+3LHCNZcZjDOWZewv6ziXxJ
	 AhM8T02o9usZD3xuuP4EbDhuAMNpBL9HP7+9yNXW1w2S8Pf63FErhGLbADCl6nG4yMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69930606A696
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69930606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-95275a6db79so110387485a.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786759; x=1798391559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=Sny8cttYy5tn6D6HopsAXTtMdccX2eoe2MIsRqhHx6dOJ7wrHvEXLSxWCZfpLtW3ZX
         mnFIG7Ee2F/l6clD4oJ1f+A4ZxtYbfcT3bArN8OSesEB5tAabZejZ4n0xUX/fAtfIfU+
         hxLJ1triiyL+284mM/cF/2XBdyt8mi+ng2Hogi/4809iTcOzlbiK5DmZacstpWisUWQW
         UcvEhM5Ab4Vlwm9EqzPqFDhaD5VwnXYFWzcYbsFkFzJL3dEAoFjm/bZKSHCGhHk+4/jL
         w0NeR2rX6lf3ee5gBJUymPNjQFqg99yIjumWOUxCFDUGv28HDMcNc/7SS++Ud8ESGj26
         mMfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786759; x=1798391559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=BLrcu/6a3sCoFWtxHrhNcjc3mW1jt75lps4ty/wj+wlVFV+OLkRm5wloCMkVN9om3P
         wMKO8RXfQYFw5UDEwAflkHppijlfNO4UZi93nHbfIrk1ZNOcLgHQATVVDQIUs0Uw1/rl
         R0Gd05r15oXsqQ5j5Ga6kARPKEdCDMhN9TbdQzwaCYcymD0CucWxW1kw/SVCLgmjB2g8
         lsQOZGr/l6OcTC+G9T2WHWV0tGCSKZ1xVrNe9rNTbYYOHbHfUVbRjWxo7MXglyXbexnf
         n1TiMOjHXRZ3VF70sJrV5BdzMo14+lD+fbAKKluonUEafU3rIAPfQPat5wrSE7e1m8Hx
         d9pg==
X-Forwarded-Encrypted: i=1; AL+hErGi44zM7ftBFB7DtvYhmC9Isri6k8IbqshDKqFFFuNTDFRqTIWMaIire6gIs7xmyf5SRYgmRSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxZoYVWjsM/7n4Uvzp2QZQu+8AiBiKXZZ0t/TCcy/B/zki/Rj+
	TqDDs4hs8XExXARH9ou0U95p8rjd/+Zb81NVpDnFTqtXq4NsV4t7wCqJ
X-Gm-Gg: AZFdTZdgLoe8UkJ0mJIAWnvW2PuvQrYt/ohJ/Py1INlFfT4hOsgOlF3evMydwCQPh9e
	d91FMdNzddCAslYdfpQFWORjRVxGe2seTzEDHJGls7OjApGI1hF6GXENXw862vM+0X/FzcCjvDi
	BBO+dx4fXCU5G9QCcKj1ajxJzba7O9TxMWkt/EZBKHEiUPwVGrQPU1pVXFFuWwKg1D2XhXIZ/NH
	Vq3i27elO/59zZAvey4wOUExADmv2yRFy8kZoyUn6574H8yHXw3FjOfKY47Ldgil4gzcUHL//3E
	b21Fy7O+TtFI7azICb/M1Vn/2mvh9LOoDBtiAZlgPOdB9zd0GsyryTr3MwuTPkt2t8zr3XwuDRr
	2TAyjFOtAhjbKmVm+9M82+vdTUk8LyziFGxim7s3gSC/KdE5kISyS4uqGy3ZA/8RqhdW5fMFGuZ
	PNEwP7pN6F3naosVe+dK7xzUhxyrygdoiWJuuEtu9cRxusdSV70CeKtZTE1qDbK7BJWAUoZwjB4
	MWLYLsAYMZYuDSYe1aoH77fLRAc8w6F2DUgUTM0hSLuZpSkXTv9B0+VfS3YnpH12XG1OFn4WuuT
	GspgfakKfvU6dNMMJ0JOgx4upVoIq0RzMEBQ2hZLfrUIKRrnvmA0H3A3csbM942u5e8X7zY/C/q
	ccOWhi7soh3CswohZOqhdhzy9jA==
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr593045985a.35.1797786759458;
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm41749285a.11.2026.12.20.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 20:12:28 +0300
Message-ID: <20261220171229.35156-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Note: on trees that contain
commit 01cde4eaaeca ("KVM: SVM: Add support for expedited writes to the fast MMIO bus"),
apply "KVM: SVM: Report event vectoring error on NPF" first.  Without that
fix, the newly detected vectoring return would hit the old early return 1
in npf_interception().  Trees without that commit (e.g. 6.18.y) can
take this patch alone.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 65eff5793220..db897a7d70d6 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5289,7 +5289,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

