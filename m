Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795653;
	b=VTbmK200WZZ194oUIlgpcCsyrOLIOuy9F6SYyTyvaoyWlC0DlfU2RQS69pqmu54NNtZD
	 hDxm4tWj5cHOyUaZ/nEbuwxkh4+hGbXP/INbi6TGwILTxWXUh9wAcfBEFP92TrgjU+zuW
	 Oyjf/PFDzkDQ4Gazg5E/t+owWwOe/UjGrbggRV5rSmYeSyEHlwLZtOyfj+47rFsujo0Uk
	 B+ijQjb25a3AMPskWl//wZrYCuzK044Lj3DlFOEZvSvgylAyDt8gG74R5KOt/fWxRLI6w
	 7/fVPsRzhFxcfIWkTIEFBJCuKGKFmPrcRlvTVoN0lPkEr3e8ST4fqh5sntoKFJOjR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
	b=A+lCwPmtNYPL72obMLVnZmX3jz4yFN282nUsVkMc2+N2Vk5z7d2FrG7C3FqGwMsI+GWc
	 xWeAh8yYmJIdxvARp+zi+4Ds9NKcSB01vAQOQ6+qPU06Ii4mjh4TAclsviymPUT5Jchy6
	 aODPzCi9WrqOC1YlY/T5s4ezOo3QfEdBUQAxTTbXtzQT+f5G7foO7zyzOsAbHgvpryTZL
	 ylfPxYWAeb+blpcYTAYpNTa2LNKSMGhStsOj5l3yqQ7DRh0WOKBxhpLn+HBkJpV2AeK8V
	 g/0wICF12pUtPVMD/3RiU4M1tlwe6rY2MSYDV9JksVeIp+gs89IgwYaPy5hB3+hG2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C23606A336
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C23606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c649bfeb0so351565785a.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 11:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795651; x=1798400451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=Jau0QttWOBBv9Q0Pfhf5zDJu+iePeYbM1U4Ms5rLy0Go8WraYqwZm60T9CJDVfOvQw
         JDKFjk/GpUtVPNUI6Yy9KBIcNuq8MPbpjxkDS4cDwraqDQMPIbXtf1w8JfQyl8nLVvsv
         VoGPXsGXlhfqm4H5KSuOTRDd8PLUKH7yn1gxsZVcKEfek83pWaeQUMK48vyRUs9xTjSz
         QZcbJAMgrSY0zzi/WPCiHRsvyD3LhuiGM5GUs2YgbX4Ck3nROws9eTfqzeegAa/5t2LW
         4xytW+Z0nb6l2da0Sgn70A4k4z+WgBj3w61bQxj89q2Uy6v6uX6gVOlgenxxXROCTZBc
         GQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795651; x=1798400451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=bin3Z+OOXiht/HYhyEwEVjmR+0mMCcrEuhzVVRlefxXk+TwpEVc7oV+55zyYFRRSjz
         AmD0bWopOHDJ7Gu53d+P+y2+LlsZdHtIEIZeMhMGlhAH5x2GQRYiPugL+igsc2ypdfQr
         knX2HIj/xWEiMnQ6MXuMRlHHI5O1V5YinfjP8UjCYxj5GXZYxqqU2b3ngpOu7gVhVmPs
         DJ0QUffEgghUOiO0qfm3S447sgKrx86dsVyqIAlsnkBA1+lcsSVw8pSc+mGYgvEUc0Ah
         IvEzykEuk8MtYznnGT3jlW5XdAl3E3bXQTQJS8ZiyZsBbYiqk4MlmFgd8ybUf6XkRTIB
         V+aQ==
X-Forwarded-Encrypted: i=1; AL+hErFjBNW/6dY1pBXgZkvRJNDbiSlYkH74pcCWHg0hnu2e94LICXcIZflZLYF0A36emghvIfLMq8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDYrd2PU4WBC0fX7ikQjWAhGMfy0l6ZaPsNI1jqNK4T7uqOC2L
	rHUUCxzWzvPnXqWWNe67VocHM2EBvucMMZiN8sl+Eesavu/KCrH1D+kb
X-Gm-Gg: AZFdTZcxdTZ1dqun0PW2IoEySce5wJLfvEcFGu1mf9drdMir0gQ/HB68wHsUIXfUVHS
	4TFyj1bZ0w2ea/d0/662UMy40FTcDFZ1rlj+pLriPGNeiqtPMV3AmIh2Ee4RVKXx8RqVcQ5bgom
	ApCFa81lkaSFr7cyJYte/DJN8HvB/7YsMHujfWdgBtfcGsgurz46ajVuRr2DB0rVFtBePR+ODAC
	3wtN/gkvpVC5kyo4tDZvLpLsB+JZBHex1iJDiDsIbuwacOyoFFYaJXB9OKIe9EHTStodnqNDojf
	cQpdZ6oCxIzEgIKdwy54Eyz17Wb4Jpb7nvZlD4meFJC0cEBlibzeq5mAyWx1Rmfn9kfD/2/nFLU
	37yAR8KYe8ejQFL48mmUcJ1w+hbXw+XMY1Q+SZllqe5IAf3V5JXzh2TGghr0cII17w9pWlL6W3H
	JByvC9sDa6nVq6+5RAFx+FcXSdxCBfboEkyM9Wbp5wRRh9ErcteGdjeHR+bxgVc6SiRw2MdLIQ+
	dWNUKdadEKNfMibaYSIXx1h3iOYn01LewC0rbS9MuX3ZzBDOTgnM7fmmUxFYhjaCYyMnzWL0oX5
	68yJ5mlUoPGB9xqS5k0f90/5W6d76uUCoP8goGALgXbR7e1SOgzY4Jb/ImcgFT5M0/oVOJOUlzu
	FwU5Q5uP2h7luvQCeFNp+onvcAA==
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr665546485a.69.1797795651661;
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952e6bdbbe0sm248735085a.7.2026.12.20.11.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 22:40:37 +0300
Message-ID: <20261220194038.58967-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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
index be43c6ece2c8..2f8eb10889a7 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5296,7 +5296,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

