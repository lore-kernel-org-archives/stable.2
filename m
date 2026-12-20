Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778104;
	b=VtJ5HpDO+ckGvEJMn009KeCoLRcVZVY1u3XvwixfJFnGQVo18Jd7ss8Myyhc0Asi8QPJ
	 f7TEn9fPa1Lbe4+hjgBWfjPgboJbIdTVyyIHTeWqPUIiWoZ41zkwwcIPglVR146b6iyCn
	 KwE7S4D2YNLDWMjXxFJROFEDL+kRs12XMu2hzHw259c8Hm2ER1M3l9KMaa0G9DEzXAWUG
	 /pt10IGaR/WwhpLKZNI59W6jmN0G9pyLaWQ0SrPfv16HFsK94Sl1XIZMNZ/GaTfeo4nZh
	 8ecm+vfrwd+3UPuzglE91BQqM2/R+BX3f647bUz+BXBId1DM/77G1ErMePzSKSHwWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
	b=bd5XnV0V5dQLXb1/E1nUfyWiKL43D4apYEwlc/asvLPD8nD7tAg6eOoNoMO2bYec0s9Q
	 smMq0z3Egz/sHzG7Nh5XPiQ6/tJUQMAtaWjhLhdF3x9QTKRKm0Rwvbdh/IN7WIKW3O8ff
	 hTETt/xQ0ka3wtrwgzL8qSQg+n4AUVjSvBDK/CAs22h6uHtdFs8+uOsCF21iCwoTgLXl7
	 aaHidRszaG+3jU2uhzkQmpAldevs2ytmS8KgOXnOTowQrT7GpfJfH8MiMwq0NEPsJmetL
	 I2Eb3NzeQeP/NWonQ7hRrYbts27L3ENzAk1nk6TyNMMywhA4ayfwCV0Wylw1yEfPyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F94606A690
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F94606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91c847584b8so23735126d6.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778103; x=1798382903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=ZKBbxaO4l6Isrv1LYcPro/4ZwhufzHrG06SaaPUQoAgYhoSBL6FzmyziJ6Iy2rkToy
         G1fSPMD7NZG9OGOpY3ekBQBWXixssj0UbOwIJx6RIvC2uq+fdYTRCbHxgw1JBREPwKL4
         cN0zP/AXJtXn5uCQTCpgjuyET/iZ4IOF27oPdR+naYT5Uh9owjMdx6OuueQ0UH2qjvyw
         fAOuvL7GuDkxtTy5qBUPz+Csgkx1CfiMzf+nZvDHLxSVpWP5NX0qXlS3DFWCjPctlIxy
         RhYwczBYTGvBS/7yxuGzbinc5MW3xtUGDlXbJpiCQI6JPAVxu309vhbeXkGYZW6wc5xr
         zrTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778103; x=1798382903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=YOWDC6EPmtcMcY4z3DfLFoDe33xc13fOwiUtRHA7Ts0YPtvexn/IjgE4LV7DcEFU9q
         Uv0IE+q+oW7J2fRcYsBRmppx4c7nv98R9S9bbooUT0xD5DXg2K6FsOJKzin1HFSw+vKR
         +qH37bOpF1gYpW9MnrO7dd1FUAYH+Y78NfJ6thBUD2Tp6qBySbnZlqpgKt34MRIIOo8h
         pdKz/GiI2yNHwUC5cuwNL96NhyVfg5geCO4ZaXhRTyA4vPQek4iMHP2h3DZj/msW7W8e
         plaks6YclabDodyG2bZuxxUOZRAJGZoplwLnhqINSPaTTY7aT3eS0F8WaNGzYiKNSEnN
         QZoA==
X-Forwarded-Encrypted: i=1; AL+hErFeNajahJFyC4FWPjUivTnVLD/BRurosTZpcgYyhNsb48V1O9zx5YNqiaQBbHI6Xj9ALLqOAo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr109SbNvU4W4UUGDFzRjUgXxpG23z1+vYnCocFiY7OgGZMwCx
	403gWJ0srbD2p5spTNNLyFI40omOOg0UvfcjN25yapoKHpGr4rKGZMp0
X-Gm-Gg: AZFdTZe7bc3nBo1pizVANgH7LF2rLRIVBCZ9Xra6CKry6Z9wdc93zJp1qIpYs/xmCNN
	YOJmSLVMh3SKlhIMv0xXMAzoE/2nGIeYlrCm3MLoPP41HteWlY64Py0hMfcrdHzyJZeE5ixqg0m
	TAryvkBAb+usJ2iDVNQQewKKXB7X1cPKPccpAf7juuxec8FZfUNSK1GqUjWI7qtfsKJ6lojxhL9
	6TMklaRtmWlXM1ss3UM83u6GxqXZtRmUzHesRF4+9lVR15zog68lhonmi4gdwKLCK9S1HJxlGzs
	ngncDBi4CAVuxZHRJH+qr6dzg/Que+Ujealsl8lAcJTYxE1zcZSr2UgzokOvOzxP+TRgrYyTI4f
	40kutZ3T298yK8XFkvVJfvdC1nLMQ4JhkdefVlb/exUSjn+8hS/A3+ZcPTbFGaINjhcC3z9IB4J
	AhS/02tdbeoL21bMDk7TAXPWUUhkmWgAnXFGnXjfRedyXiHp/warpoGWPZqspJtJMyvZgzMz9LN
	mmvdJ/aWSHumIIpRT4XOlWNS5TN7EqJ4UcNk8zvJ3corTz38YzgkqQo6WYOBeoEwjnhCqV4TQKt
	4rpi6R7L7+aEx7Di5CnaWghZZabHzucIYq6FwnSfIuQ6qR0OTx8UkfnbHo4OaE7jvglZAZgFuqQ
	G8nltVXWxQBMJoL53CqondJxEgA==
X-Received: by 2002:a05:6214:c6d:b0:924:859a:3b59 with SMTP id 6a1803df08f44-924859a3b9emr27641976d6.20.1797778102857;
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm33855206d6.42.2026.12.20.06.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 17:48:14 +0300
Message-ID: <20261220144818.1169-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
which made vmx_check_emulate_instruction() return
X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
is delivering an event and the emulation type includes EMULTYPE_PF.  If an
EPT misconfig occurs on an IDT access while vectoring an exception, KVM
re-enters the guest with the event still pending, immediately takes the
same EPT misconfig exit, and loops in KVM_RUN without returning to
userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig() by
preparing the same KVM_INTERNAL_ERROR_DELIVERY_EV exit that the EPT
violation path reaches through x86_emulate_instruction(), and return 0 to
exit to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..c28892bf10aa 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,15 +6009,22 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	}
+	if (r)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

