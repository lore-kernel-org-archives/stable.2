Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325505;
	b=qyYywl8KxRMMHeSjAwCGMvWPGgoO7QW9arx1YbpDzZC+gLVACNbmEGFH9fG613y/Az9X
	 Hzx8uacA+oMfuQKN9XYBQGZwZFmhqFqo3zfG+LBkWpwLplu6DZGfAhvRpBvkzwx0Cb+K3
	 EfRhMlbF5JfrQL0kIoIJT9pdaO6Vx0Fz7gvL3aZD8cDoHtlzaq7haQvx/jiN3r+bPml+M
	 rLJCIYIA8ackbA8XoTEeZqCZV4PaBHurSooQyBp8GYwoAhvfZdniSszRkuROPuoNgBPWd
	 mlchVEWl4buZWevdxJTZuRU+V68z8GEihJT7sYcMDyyfvRVIqHGpzCPK+CLYVXqFC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wF6fEfU7/FAzBEIv/hGC9dKQaC9subpPbeCBbCmKngA=;
	b=DYiIma4PSaR7XZDxSaJvGSazM85dXWbLwwg0w9H5AWznF7tPDSx0Z/0qKbgTWarMzlLk
	 mqtf7brti7L6FAYhz60/1wEMpL60izXkL6EZF12Dnzb1c3k6TpfN1Qa97p+zrNArllaQt
	 h6veTOG1+hJgs1K7wLVjKD+SMw/53gKSkZa3kkTvnBxTRfXb/fDY7PreGmkZJemYOpuE9
	 MPqYK2rs5OtD2YLvPK/iyEoily0eyGmP+5UxVvACOuUnjdtSiQkqVKPS/6+EqYMioQLWM
	 OmW3f2vZgzNrtwl//0cqsVy3BHzsUFw932LOOFwvdBb9J+MwVmfAf7hVRj7uvupW4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elsk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HomOZPPd;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12308606A683
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12308606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elsk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HomOZPPd
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-703a37d970eso105683eaf.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325504; x=1796930304; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wF6fEfU7/FAzBEIv/hGC9dKQaC9subpPbeCBbCmKngA=;
        b=HomOZPPdsc53TItAyBRgs6gUbeyplOjj+V794Unt6KWyldeLag2onE4uT1JjMkU1zN
         KOab1dchEjJfXZc1EV4ZxFhjQk7Z1oygQZNnof+crJMPEhoIBbZtWBcmYCr4RzbZfWaR
         A1J8+kJHURMEB3aEMlo6hwH0F5vRliGQGLLvrQU6jCkbq8IB2pa/HP/5dZ49/K7l3ers
         TargKO9mAcQHqw8uO0xxvdXNdVdP2sMeOWeifK9WDsEvYKvIr5P7Y0km90ckPeOIOR/6
         0GVqoQHbzPGPOC8QMSVpIX36C4BMo7lQjewtrp4QPFDpxwJjNCEMgUx/CzpIeOvisZ6s
         a+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325504; x=1796930304;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wF6fEfU7/FAzBEIv/hGC9dKQaC9subpPbeCBbCmKngA=;
        b=0UfBQFnbMj7DHZ8qQzBqbuYpegsMOGp53NaFta715Ke70V/CX0v5yxVedV4pVc11Ks
         +56UkncUd4ss50KXHexgqUEW07PnZncL2IH3maEv2M09zIVQbhK+MVeu/mCrbWa6yEdg
         LsXC5qBTgGMmOEje+a3QCrJVu/0ZIvaVMJWg9PWXiLesbUih9X7Turc/n//RvsMb3mfE
         DdAf7vKbgaAXH9C9U9NwIc97xdaw52CZ4DXuHsWmOSHkSKW7jctEvJHrvGKm1XpE9Kz4
         V+pHQiHqU3DX6QtVQfTvdahPIXAcIMCQJTe2rl2X5knMPYGJ1qtQ0Cmf5b16Ic/iwt1m
         4iEQ==
X-Forwarded-Encrypted: i=1; AL+hErG1PHE7xHkQMrH+S3DHdMttTm4cu/17CMegJQtlok4ODul70tLiNS2vJT7/QkCOhk6w13zeLiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mBxslFptQdJCiScP2J6dc+G+rQEmuQl46xRhxvtvlIT/g0kB2
	Nap39HTmYK4zk7SfusBk8tSUjEfCzr4PDmS8aFisxAHQHlmpsFzj2Tt+26ANTlRoZn27/FCaxQ=
	=
X-Received: from jap26.prod.google.com ([2002:a05:6638:a5a:b0:619:60f2:6a27])
 (user=elsk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c2d3:20b0:70d:dc1f:8886
 with SMTP id 006d021491bc7-71b39528bc8mr29401451eaf.19.1796325503912; Thu, 03
 Dec 2026 11:18:23 -0800 (PST)
Date: Thu,  3 Dec 2026 19:18:20 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203191820.2576904-1-elsk@google.com>
Subject: [PATCH] kbuild: serialize scripts after scripts_unifdef
From: HONG Yifan <elsk@google.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Masahiro Yamada <masahiroy@kernel.org>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel-team@android.com, 
	HONG Yifan <elsk@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When CONFIG_HEADERS_INSTALL is enabled, the prepare target depends on
both prepare0 -> archprepare -> scripts and headers -> scripts_unifdef
with no ordering between scripts and scripts_unifdef. Both targets
invoke $(MAKE) $(build)=scripts concurrently:

  scripts:         $(MAKE) $(build)=scripts
  scripts_unifdef: $(MAKE) $(build)=scripts scripts/unifdef

Because scripts/Makefile lists unifdef in hostprogs,
scripts/Makefile.host adds scripts/unifdef to targets, causing
scripts/Makefile.build to include scripts/.unifdef.cmd as soon as
scripts/unifdef exists. If scripts reads scripts/.unifdef.cmd while
scripts_unifdef is still writing it via fixdep, make aborts with:

  scripts/.unifdef.cmd:1: *** missing separator.  Stop.
  make[2]: *** [Makefile:1400: scripts] Error 2

Make scripts depend on scripts_unifdef under CONFIG_HEADERS_INSTALL so
scripts_unifdef finishes before scripts enters scripts/. Keeping the
dependency under CONFIG_HEADERS_INSTALL avoids building scripts/unifdef
when it is not needed and preserves "make headers" without a .config.

Bug triage, instrumented reproduction, and patch drafting were assisted
by Gemini.

Fixes: e949f4c2d6a3 ("kbuild: add CONFIG_HEADERS_INSTALL and loosen the dependency of samples")
Cc: stable@vger.kernel.org
Signed-off-by: HONG Yifan <elsk@google.com>
---
 Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Makefile b/Makefile
index 5aac6f1b011e..787e041b5d7e 100644
--- a/Makefile
+++ b/Makefile
@@ -1518,6 +1518,7 @@ endif
 
 ifdef CONFIG_HEADERS_INSTALL
 prepare: headers
+scripts: scripts_unifdef
 endif
 
 PHONY += scripts_gen_init_cpio

base-commit: 63fdb511c27afcebce797e3db580b3534ddfa639
-- 
2.56.1.915.g69d5ec7298-goog

