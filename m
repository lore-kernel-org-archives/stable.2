Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145774;
	b=xubomIEd6TgeFJcCgDNREfUTIrksTLeRGMfEGc+tim/s23GewBWSS/FyTdXI31r5YpmP
	 iv9NJBRShrf0hHur64BRFeBTsB1QS0znhLREbnCmyWJNUvfgmAHsHdQnvsmrzUsyjCXmp
	 W/BHWooiOIlXoASz+DTUmovnQzDQud2DXoOjHp9o6izjoBsdvwCMMdWmXyqOtv2tcndtF
	 nydfQgFFLz3l4HPHtjKd3fOEVWGWT9ZLouqgZXpcDxiSVBp30nBfSIQ8vY7YFIBIvBeIi
	 V0dY4LPF9R45Fl9QZNpNgABv7851EVB4hukNuyaWbqRAW0dtvyQEXlnNkXOeySfYLvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
	b=Bp8WJZmSbrwgi3piWpbXXAiajojSX1nKSlKWqqgVogKnOhZGRs+4c22+6jkSeaGUTAHA
	 +A7u0927Cz2HNvCv9Os/Mi0m6gzYuo8tuqQuX4BNoKbg4XCSvanG+bCBDx/iXcnSB9ZGj
	 QwiO/CQX7fZk84y+1GIiKdfoE6PgG+F4ASo0f3XYwUv0Vo7EDrQjeAQ3KTsGLUcyNYxA0
	 md1HzOisN/FawyLt/pJfHkg+tiIPWjtmf87rE9T2sAGd4fJVPZT+fZaQhLIGBAZboMm5D
	 6BRymHeF899Iz0/Wk63hYbgQQ4URfyfmcjDPr7cQW549tkcrSfIKJDqZb5m1vDDr6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lx7QH8KB;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFB4606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lx7QH8KB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso30317055e9.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145772; x=1798750572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
        b=Lx7QH8KBhquPQS79DgOQkD6OYcng34w/c6OumWs6rvUEw1Y224wdnUjEOk1pNvPdWk
         MQAoNtbpgKE0vMPl0VAJOZ2oGAeTuiSASJ+rQGdCiRePUGcwNNjg/qcBQnO9yZti4OVg
         naJZ3zbazmCtgFLinPLrRs9BP7oWi6KrI7jZ5X1p6J1Z2mbisnafQNZOOFWowCdk0MYI
         VvFPi5liAD+f1LEcm+kTLkj24WYX9etOEML4uDDnFmZVujGi4yqGTGzxR0qno9vweVoQ
         yQIdU1rSL1PwH2wn3asUt9mG3htA9puBUc7C5jdi12Mic0p0K/uKeFwNLph4W2ggH8/G
         CDzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145772; x=1798750572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
        b=WdrPFvlKXN1tJeJa+iktjMQVDtwFhpdOEMvFQJoS+QTHzU1XBhbpQeh4UxNrQq0a/w
         lho8v5Jt9zv7RsSXhoOAQY/vClmmLzf2wnNToerPG3PPJWvewbrbSleYjMrIQ9nXrw8S
         JT/I8W9mwkB00My6AMsxJssedoX7LyOMa0tq4rJjmLcmpkcoPPgMPCJYI69ZilB+qetO
         l2rfc0YOA0orb6/R4dxKwUguNJWgIQJgrfDOUezKPYAayYAdXJ8E8hsMqFFhmc7xjgy4
         OYSbmI/ZXjim7826GaZW9n4z32cJU9RU+Ml/ZYPcMB3DKrscpgzxPd0ejv8bGlfOLo8s
         6QNg==
X-Forwarded-Encrypted: i=1; AL+hErG4pRSkVRuHDWeHaqSdjqqjcS2eDEev3zzbhB0Lblw+hnsqwzpYKefqtVbCCduuWt4UbHaIUcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbfmEa7izOWLfrK9j5/pg8QSSTJPPICEpLRLGb7ZGfhl/18h90
	7CCbDyFiXX9c9rMD603dqzRoWu8BaYvD+BJ+/QWaYio5eaie5qo3QhIg
X-Gm-Gg: AZFdTZd9RCS8np586ZOzMBL8AO+n3mOVh0RAePU8NoaRLjST01Ww5PGVjQqP9Je2uXd
	siYfowZjlydV+WWrZwuEuThnHCd/vjfruJ7MnOgm8V1ot+KbKaIzMd9L7cCx/21JJRMP9i3a4sK
	XGmFgQj0zDJy+Se6BcaO9kqc6PBfiY9EzzlXlupFtpUiUiKE9nSze8elbDma1S1dVIopGr0vaPT
	56qOlayppyy8XLDAokpUWaZcSdo+EB2Sn8CuvIE1qpxRyeBdiHAwvmQ0esUP1Jp4lfVDytFL4DW
	GUNjKXYYNTYbZ26tVAUt9U1teQk/sRF7bydvkfC4sgGpuPV5C40nM/h83K9Z0eLirNlR0hm97B/
	GuMLkOdxDIpVJJRkGy/DL8+o3o2rarlLIGFL7RwLAraaSecCMcbA8Ik5/nmC+c6WALHQ1eYKSSj
	asJCorSZPJ1kOQ9PEjQS8nBlnru4BVgCbsk9RtokOcS3rFMhU3J4gOUTd3e+eRqU6qXwul6QO8W
	4StDERGDmLfmJ34zFJTjVCoMUusiRiaVt1ZChLun04tBcIBN4kYDuWHWe0bob6WjUon1jX8xuoM
	xUlCqk543Pt05QyxON+HBp1XAw3T8Rcuq71o9AJboVWteXOSfFSAN8AOoPdDfJbunHxxsBS6lEJ
	1z8xBfWoDqeVF7aJp6g0wguI8M81Y6hf8PTom9unSfqgC/10k2fVRfBwHxXSB5O1EJij6vEI8nL
	rugLwjZTMuEmlg34lEUUBRtlQ7bIYXveS/eJRs1h14p06+aQzTW8EVQM8JCfawoNKboEH6i9XYJ
	34cOgvjuENA51dnETkiw8fs
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr162529705e9.25.1798145771931;
        Thu, 24 Dec 2026 12:56:11 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm379870235e9.11.2026.12.24.12.56.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:56:11 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/module_32: Fix the debug message about a relative jump
Date: Thu, 24 Dec 2026 21:56:09 +0100
Message-ID: <20261224205609.40642-1-pepe.schlehofer@gmail.com>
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

With the debug messages of module_32.c turned on, loading of a module
ends with an Oops:

  BUG: Unable to handle kernel data access on read at 0x0104acfc
  NIP [c0016504] apply_relocate_add+0x27c/0x50c

The message uses a part of the address of the instruction as a pointer.
Print only the target and take it from branch_target(), which is right
for a jump back too. The messages above already show the address and the
instruction.

Fixes: e0c2ef43210b ("powerpc/modules: Use PPC_LI macros instead of opencoding")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..58bb13e4c 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -266,9 +266,8 @@ int apply_relocate_add(Elf32_Shdr *sechdrs,
 
 			pr_debug("Location after: %08X.\n",
 			       *(uint32_t *)location);
-			pr_debug("ie. jump to %08X+%08X = %08X\n",
-				 *(uint32_t *)PPC_LI((uint32_t)location), (uint32_t)location,
-				 (*(uint32_t *)PPC_LI((uint32_t)location)) + (uint32_t)location);
+			pr_debug("ie. jump to %08lX\n",
+				 branch_target(location));
 			break;
 
 		case R_PPC_REL32:

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

