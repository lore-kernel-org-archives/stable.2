Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414278;
	b=jRjpe7Xzx4/8aRHnOarx99dhJQ6J0uzdpMkz1m/YGLAYJGyDMk30FWGBzWDHnOzpALwj
	 F1DC5g6HcJuHcdexqfnlQZKerKqrFeERUKT+iO5mrPQ2YOBXqy4DvhVXbQEL3Pv0G8/3X
	 3Rs/37OdzM0+sw2VRowBc9T8UH7uXDm00nRQ5gzP8tYe+YffvAkqr1e6zndA3jjsj+84Q
	 0xnLBXjwPKJmOZxfLm2gerdOWad+zk24qQYpIWThwRyqXgH1knoO9eT9XL9hjh/a1hwin
	 sgBlbW0IX2akSCRvaVeeIk0jRMWpc/uRdPUZwulG3bKDkLjC8D15z/42UVhp7jhcTxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414278;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OL71ccXUdL7Zs90lHtkUzAXXNQDzve2YUWAaT7wJqh4=;
	b=4jV0ZsgCC33VAPn/XSs9PuLzQQ9dJhWLm9HlgkkkUQq7kYVlstcQAR8/sKV6xX3KBHbl
	 E8t5ECx7UCjmXfCl5+1+Er9coeOyiPBb8JbCLrPgFec3vW24WVfVMhQaLfjfUf7rQdpLy
	 Aji8JA/5oPjvTQdRDptH6H5Q4gP4kUHmwCL38prG07KYBYLt6GVcgkgQdKxpnrhWxTnr/
	 SB7RgxNCOqZyqmximRXhWOdNxZHOoW9/3Hj5xcXxDDeTkHj7B15WXJJQCApQEWaqQLJ0n
	 Pw905eJaVduGAhFwNtVtFAkDe6plR69OkoB1vI89GP6gIVo5mbZQj3e3q1/FH26j0Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=j5OAkW1E;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1509606A32C
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1509606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=j5OAkW1E
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f712c0186cso28072235ad.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:31:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414277; x=1799019077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OL71ccXUdL7Zs90lHtkUzAXXNQDzve2YUWAaT7wJqh4=;
        b=TGvDRivlfMjUQAvhraHSk1b0IjRirynSLY0Gca1+OATgmdWK1wZySrK50HSLJEdoIZ
         fID3nm3966VltVr/oiU6mxNI8SdsmyfzbTSvzs2esBw6jNpLQ9KHj/Hmc9ZhJrjxvCS9
         T2KWJlzTDYpP/iPMr9xck35fKN17Dth670BVGcrhcvjtcmdGgADJBz60qAr4w50SPunw
         Hqg3T3BR68mdHBxJp9bV1/bGrBAximRK8ib1b0HRznBP/2g/Mz4Qh8QMNhTcYQOfpztV
         gaQL2vPymAMGEnxz1HReQwOpDXy7RRmSIaW7PKp3Sa+AaZZ7eqKJdpaiq4Df1n0oR+AQ
         eYlw==
X-Forwarded-Encrypted: i=1; AL+hErGMs0cJBxFgBhHFqSs+oRqE3qwyqo99nPICsrpY2jJiEeqZLT19F5AppnmHBMVihQQalQB48Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKjj7pqq80d6Un8obiY8t9MsOSzPB69vWxM2XQLJ30oDQ3dobl
	I0wafRZZj8UqDdAoNhjGxwj9Rgync5tV0sHrS+owbZ4FpgKVOmNgbtVQnffzY7h5PpHJJGXGa1l
	hq8/dtHCL2JyUeWuvntaqVWCEm05tGKln7dvn+fw=
X-Gm-Gg: AZFdTZdqEfI1Uyt4FCx2I3T9mcDc3l9aDaQdTQ0SXoe9JfiWwetoMAO2fb5nJGM4glJ
	yi672BPsJFcJXhwVOpRZjZgBdDcy+igyXEhfzhSD55oFtctboiapxRhjHxW8uQ/xa9dSkoH2PvH
	vv7SQ9mNIuIDiBMWL6Z2MVJmWfEd3o2YcWKIkkrFS5xgkviYnXfwzr0SWEoQpK9uGbIdueiv0oB
	BA6uVQPJN5xBwMhXT3GD9XlfgrGA8vfRZuEinm6sEpBTFtxXNsIHUSwyT+J32gACBWr7qaBsG+K
	eMZ+zCguv83aBmZrFgHoVR64V9Q8m5ynq6hMjruSs1nk6Bw76XdnC4VSQRGe4US21eh70D3Hddj
	uW5sosBoXCINb
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr10276911a91.20.1798414277108;
        Sun, 27 Dec 2026 15:31:17 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm18282428a91.1.2026.12.27.15.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:31:17 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1798414275;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OL71ccXUdL7Zs90lHtkUzAXXNQDzve2YUWAaT7wJqh4=;
	b=j5OAkW1EBN9tZaU0mmjWh/O+UV+910ICLB+VbDs6G2r2M8YyAp6C6bZx31SMK9rRLKwWW7
	x7xRiTB5hieOe14BlqhwFaQX5kwr3219UYBPGCtghPDyZ7dTKAFzKQhcAjVg7f6pmwHUIJ
	RS+ytQHikS0GaVrHHrd/jDgAqDnz8TM=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id 923fdf75 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Sun, 27 Dec 2026 23:31:15 +0000 (UTC)
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	stable@vger.kernel.org
Subject: [PATCH crypto 1/3] crypto: x86 - require SSSE3 for PCLMULQDQ GHASH
Date: Mon, 28 Dec 2026 00:31:02 +0100
Message-ID: <20261227233104.250660-2-Jason@zx2c4.com>
In-Reply-To: <20261227233104.250660-1-Jason@zx2c4.com>
References: <20261227233104.250660-1-Jason@zx2c4.com>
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

ghash_blocks_pclmul() uses PSHUFB to reverse each input block, which
requires SSSE3, but the initialization code only checks for PCLMULQDQ.
One probably implies the other in the real world, but of course it's
possible to make a frankencpu with QEMU where this crashes. So add the
missing check.

Fixes: 0e1227d356e9 ("crypto: ghash - Add PCLMULQDQ accelerated implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
---
 lib/crypto/x86/gf128hash.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/crypto/x86/gf128hash.h b/lib/crypto/x86/gf128hash.h
index 6b79b06caab0..1957cd698c12 100644
--- a/lib/crypto/x86/gf128hash.h
+++ b/lib/crypto/x86/gf128hash.h
@@ -125,7 +125,8 @@ static void polyval_blocks_arch(struct polyval_elem *acc,
 #define gf128hash_mod_init_arch gf128hash_mod_init_arch
 static void gf128hash_mod_init_arch(void)
 {
-	if (boot_cpu_has(X86_FEATURE_PCLMULQDQ)) {
+	if (boot_cpu_has(X86_FEATURE_PCLMULQDQ) &&
+	    boot_cpu_has(X86_FEATURE_SSSE3)) {
 		static_branch_enable(&have_pclmul);
 		if (boot_cpu_has(X86_FEATURE_AVX))
 			static_branch_enable(&have_pclmul_avx);
-- 
2.56.1

