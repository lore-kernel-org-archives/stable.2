Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443236;
	b=ueZ1WV138mAeiPs0XIYmOOqwEYujvMmwEe6m8lIjI7MTkGG2EwUrAP1eGWEnHrBWVrX1
	 YZ8RyZyqf+Xc5c6DLbcCh5/AjUKk/L3AA+S9614gWb1pODcYCnTP9DD6yy/9aDfcRLm89
	 WoukyEfTW8WbFHcVBz3il0l3J8cFuIIZ6b2WpXOAHW1EziWMTYsSh36Zgv5J0xZuCT+VX
	 T9gGQpNnYuUCFQXaLqtGnvIgblyj8e2PALDCMVFTOotu6d5pYa0Zycr/0rZXgoxdPiAOD
	 jv8HQaanbGdhy256MfBEdxVHvJDHn36y9pQRxquK5FRE3/Lf2/E9LpsjREqD4UAmwjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=r3zT6xTo38nNod3kZFNj0CEG4xU+eamx6YQpdI4IDiw=;
	b=bT4TfEOOAdePLo1VQSaO32LY6u+UHs8jBrojlQ/qvY8mc9sB6SNt2YxsyxPn0P7aEkoK
	 j2Wui5TeeVYbjA2gNLuXysxj4I2XUUM3y6mYiC6y1Ne3Pn/w+gOz60K+Nlk2AC2blCbnQ
	 mvSeyzAUc8xtRevHhAKnSVlZGK1nn3rw+Y9AgQJJ+ediECgNRcuZ5WmkPP9un07chLX7d
	 uyqkv1o2RW6SDYbGSDEXE8I2rgsY3nSyaD2fpf6DunNlVB4/qpmsAFyjZe5tsxFtUamS2
	 gxEryHMwjG47y5tVjUpspvMP2Ng+KWv6CAC4KgdQ8gAdFOl4jMBZ4Vk8SJ/Uw2aAFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rammuthiah.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MPxOfM9l;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5E2606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rammuthiah.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MPxOfM9l
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so9966041cf.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443234; x=1798048034; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r3zT6xTo38nNod3kZFNj0CEG4xU+eamx6YQpdI4IDiw=;
        b=MPxOfM9l3No6voWOFevoHA0oWyiP8O8BYI26h+e2r0T11s3NePag2UYQrXoEy09xA+
         wzbnN5WdTSQhg05KEnYYqm1xgvkOB5wFOsFlMOFF+zkFH4hHZ77ZtaDLnCe0M2+FiG5C
         ShtquOfj7tHDpCQuiErvPLjejiMqzuVSAgNZW8RFVGUo1yQ3GSeWNWoaX31clLHWwAuX
         65tzIEEedM6DGLO+1AFaO4g53ThY0D9rrMhcsNWIsht9NJhTFrVot7tnLrEBy3Jz2w+n
         esF2/7XeTwFjhuIK+oL7SIIKhRm6wXuWmyaMvyV9D6jPpxmN8V2VWpTCZCZyPuqhGA9y
         P5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443234; x=1798048034;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3zT6xTo38nNod3kZFNj0CEG4xU+eamx6YQpdI4IDiw=;
        b=hB1yeL3LGqySbpaEd4jywghSHIriDxLbxyaONy8fK6ZvaME3ej3avepoeeXgpVlfPK
         6DkS/E//SoxPP/ITXScLUyt9JHY/rzGhdwr1NmIwAHLEC0wX+GWx6CRiaDVkp0bzVCOM
         9pMae7ldBSdxxAmXFRulMV2LeBn9GKWA8JMk9kVS/4vTVgebnZKcNFDUG5YeroCC3y7W
         Qp2sw1VvUIW8WzhBOM9edbcRbOjNYDa/5a0qIJGHlcKyj2Z/HbwIR8CQ84/MlJ9HPRhx
         +z5WQvGqE3eBeGNc2z8v2KlWzz/mrQZ2IVRS6ikQLnlOCRrQrFbj3OGbW+LRI4omV9E+
         eGaA==
X-Forwarded-Encrypted: i=1; AL+hErF4aQRXo3RjbimyM1uzXE/n1pKyRRp0TZfYkkd8KeYme7P9TzMKv+UKR2mKKLEltKUX6G5VXUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq+ZVsKp1gLFtl0qz9iHFes2jFfyIqKpqykPTYiS29ac14LFdt
	0PNor54q7SVHn/VhU+PuFwE1Pk0MCzNk8zbj38eBjcPV3VVkcENa7403mQIEXzDTAbhiTDem8F1
	YEGzInBLS64aYEulaBx9q5A==
X-Received: from qtbf13-n2.prod.google.com ([2002:a05:622a:e18d:20b0:536:546a:eb2c])
 (user=rammuthiah job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr49606241cf.48.1797443234374;
 Wed, 16 Dec 2026 09:47:14 -0800 (PST)
Date: Wed, 16 Dec 2026 17:47:10 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216174710.536504-1-rammuthiah@google.com>
Subject: [PATCH] misc: open-dice: allow building with ACPI or OF_RESERVED_MEM
From: Ram Muthiah <rammuthiah@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Song Guo <songguo@google.com>, linux-kernel@vger.kernel.org, 
	Ram Muthiah <rammuthiah@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit deda667260ae ("misc: open-dice: add ACPI device discovery
support") added ACPI support to open-dice, but Kconfig still requires
OF_RESERVED_MEM, blocking ACPI-only builds with CONFIG_OF=n.

Relax the dependency to OF_RESERVED_MEM || ACPI. The driver's only
OF_RESERVED_MEM call (of_reserved_mem_lookup()) is stubbed to NULL
when disabled, and open_dice_of_match still matches via ACPI PRP0001.

Fixes: deda667260ae ("misc: open-dice: add ACPI device discovery support")
Cc: stable@vger.kernel.org
Signed-off-by: Ram Muthiah <rammuthiah@google.com>
---
Compile-tested (W=1) on v7.4-rc6: x86_64/i386 (OF=n, ACPI=y),
arm64 (OF_RESERVED_MEM=y, ACPI=n), and x86_64 (OF=n, ACPI=n).
Runtime ACPI probe was not re-tested. Gemini assisted with drafting
and compile-testing.

 drivers/misc/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc5..dcafb3936 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -442,7 +442,7 @@ config MISC_RTSX
 
 config OPEN_DICE
 	tristate "Open Profile for DICE driver"
-	depends on OF_RESERVED_MEM
+	depends on OF_RESERVED_MEM || ACPI
 	depends on HAS_IOMEM
 	help
 	  This driver exposes a DICE reserved memory region to userspace via

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

