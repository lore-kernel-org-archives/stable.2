Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206147;
	b=nomqWE6mhY3EmGeCsHaFlZO/2oEyhGzkfZeejy2lUFQ1YHZUkNwz9IacMlIMlBB9nhSw
	 +R8uYayGl/sAv3FnXsWpZif+nQTUhPkJoMw7+TgkZRtEyL4R+QI2V2S0v7bzo6o7V4ax9
	 6XEJ1Up1YrBhpR6oz2GAlSIrk0v1RFFfeHiA1W/HvMhNlMsedrU4Kf4YMbQHa/rI8lSLI
	 QGgK95sX+WCEW66A5e6zlQr5q6qkAGGGawFInDUd6UaNKZe8u0uVR3kVKBYPqkE2MrHjG
	 PnozIoMjAtz6knrMYJeKftPVlGjAAWwM+u6rYYMh857X99cesjaQPIbNfbS6T1Y2S4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
	b=1fLV37/1AdRhhPUGfAwJKdv1VMZMzESgYKBxXCwbsvz1IeEj+Cg1eexkYqHWQxfj7mvV
	 tvk3CK/+ILE4x65knBwiWI11qjFszuju+Y9FqN8deFzpmPLsJpyqOGfYq7Uejew4cLFhY
	 N3qUREgypvX94nI788J4c3j+rjesFXj9Dx+eZvB4lpjQbIrfDXRRIk5o7kqWx6cVtamkj
	 1dOZNVcCaxRgxp9nty1RZ2H4skRGw28bHAE1rOXONYlcMy+XtSrFUxCtstgO8zQHfXyU1
	 Nkj2ezPpJT2PIgX/anyuZ+3Hobc0HsfisO+M4npMbvoYunqPZCv9zOJxLScrPShy0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=VDtV0GmL;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3E1606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3E1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=VDtV0GmL
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12271718f8f.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 02:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206145; x=1796810945; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
        b=VDtV0GmL3IXvPePRwu5l9XemMaSLP974CewP/sQQeQENNAJRQf7ltwiDNrjuq4WEhI
         nS0xMFKzWhP5vD92mIlkhZV+O58T2R52/WdpI7OXdqwIRru5KdmLyoCqPqT2edmuU1Ld
         8XqJpHNioEg2BtDDryRJmoxmAMURmdxIflbs3gI8wwbHNChhkHVGvvFLXcRG1I/EGXlz
         0Nojx8JU6UysrGlOcWeYPtpHwbo8bhNxRMYK56MlncScc+6w+j9D11zqPgpxNomyFh37
         2y+xfFUliBmo63vSsRs+56qxD7tQauAXoXvOjqSe7aaUgtRLvKXzQAPhmEEql4ghh7KR
         vqiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206145; x=1796810945;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
        b=lADIBexxVHAPkoqnb9LhsNTzC7lAVQzyvLksGIgNKJOvS//MWkoZMBYpq0mnS0NPs8
         19J3uYpVi+cud0L3xlC97iPprOL8xWjnDktQYYNIp8875U45KptCHWI9pDuSCtgtbIv+
         hqwtntGKrtFaVnXar1/2WzR68DjrEvm0MA/QWz/KQNxxZgwXrot/BO88pdac96zT24Rm
         xUnRtD7sOi0lCrfRyvs5RYxpRPguFVI5CG34ia4di6U5D5kBZ2X53A7hwWlF+/KH14Ey
         pYla7hwxJjQq8CjEoZMqW8uVWU6T2cl//hbCu/fhPQOdQ6JCX7HrqMrdRpzOlhzOSmzp
         +2FA==
X-Forwarded-Encrypted: i=1; AL+hErE8Q+wvGGa2KEiQ4idrD1B0+5ITRWuw0K6S2fcOf8mVotxLG4+nXesvfcXKxTaSJe1X69RAN/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZKOtXnPdodKat+sncECn9oSaemstg5JGYaQD6MbAWkmR4sw3U
	JNJPbzbrXvSNtHg1iK7x3GPImPPqSimasE3rlehBHoxNwlo1cpJZykvrTL5C7Y3somE=
X-Gm-Gg: AZFdTZe23X8u4omjk20FymbYwT7ggxWy0ySi8F+pguY+Oa5s2jGY8MAE/5yz+u5EOe5
	BXMnN/7J1GaC3/tFhFsJDKL8n8Q9vZqUJfRW4sWjf3YTZ9npWEvqz/E/ukcFaf9iGXOjK50KLSr
	iOpwAvYbQDx2gXn/ASY1IqxcuJgvm/qO3DojP11KTGtEdOTwySmdrOv0gOsDCbE+P+Aca247V7P
	ssRDUoAoHOXgB7TDpPn0D4wnh/cwQEHBEoDurWzrOXyxPYyd+kIAZz/zv/Om+Eabt1Bi7tsipyR
	V4e1Sv+IRB2W/+V0k1Dlh1IXBd4RvvQZvWqhcrHAY2Dz67AT0WaLdhHvNCbssiYySfEihvIWWZa
	7C33bflEIsUIYfl0U8f1XV1OxdFjwAfzj2vPl5eW4Wi/Jh4hRpxSfRbH2yOdNozk0bSSDgKLdy9
	uH0ijqKpCZv9IYoZQ2xu9FJoTVnqMmXN2BWjj3/lNqUmCEmkMq5zfS0Mh89uebsLcB3Z+n21JLC
	Ny6pocOdnMpAjTwqAKRjz8ZhmkpQ/iwP8uqiIPS9u4xgLmciijgTy3aNtNHnznF+5vzPFEFyEnu
	77oh0fAsi6N3HdAnggM=
X-Received: by 2002:a05:6000:4a15:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4abb2168f46mr77786177f8f.9.1796206144904;
        Wed, 02 Dec 2026 02:09:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm64336435f8f.46.2026.12.02.02.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:04 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v4 0/5] KVM: arm64: nv: Fix AT emulation for nested
 virtualization
Date: Wed, 02 Dec 2026 13:08:55 +0300
Message-Id: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWM3QrCMAyFX2Xk2sgsqwVfRUTaNHP1IkqzFWHs3
 W39uQl8Oed8KyjnxAqnboXMJWl6SIVh1wFNXm6MKVYG05vjoR6UgjNlg2W4KktEGp1lY53rbYS
 6emYe0+tjPF++rEu4M81N0xrBK2PIXmhqr59w/xe2GLbtDd37CVyaAAAA
X-Change-ID: 20261202-nv-tcr2-v4_send-cf75e257705d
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
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

This series fixes 3 issues found by our formal analysis at Pereq and
two extra bugs that were found during the review process.

* VMs were potentially using the TCR2 bits which weren't intended for
  them.
* It turns out that guests could write to the TCR2 bits even when those
  bits are "hidden".
* The VMID wasn't handled correctly.  Roll over could happen before or
  during the AT execution leading to invalid results.
* Sashiko pointed out that we need to test ->last_vcpu_ran
* Also ensure that ->pending_unmap isn't set

I'm not totally sure the rules of when to CC stable.  I included it on
the first three but I didn't include it on the last two.  Commit
94d0e5980d67 ("arm/arm64: KVM: Perform local TLB invalidation when
multiplexing vcpus on a single CPU") is basically the same as patch 4
and didn't Cc stable.

NOTE: My AI review process says that AT is still not safe under
PREEMPT_RT but I'm really trying to focus on Pereq bugs and I'm spending
a lot of time fixing other bugs.  So I'm going to leave that for later.

Changes in v4:
Version 4 adds two new patches at the end.  The rest are unchanged.

Changes in v3:
In v2 patches 2 and 3 added traps to prevent writes to hidden TCR2
bits.  Marc didn't like this approach and to be honest, the patch
had other issues as well.  Marc suggested that we load load
PIR/PIRE0/POR unconditionally instead and that's the approach here
in patch 2.

The other thing is that I have been trying to improve my review
process so I ended up fixing a bug handling POR_EL0 in __kvm_at_s1e01_fast().
That fix is now merged into patch 1 since it feels very related and
it gets backported to the same kernel.

Changes in v2:
1) Sashiko pointed out that we need to restore the original TCR2
   bits at the end of the AT command.
2) Clean up based on Marc's feedback.
3) Trap the writes to the TCR2 registers (normal and nested)

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      KVM: arm64: nv: Check for pending unmaps in AT fast path

 arch/arm64/kvm/at.c                        | 66 +++++++++++++++++++++++++++---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 40 +++++++++++++-----
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c         | 15 ++++---
 3 files changed, 101 insertions(+), 20 deletions(-)
---
base-commit: 5a7235e9adff42aa043ac9473dbeb0354dca0967
change-id: 20261202-nv-tcr2-v4_send-cf75e257705d

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

