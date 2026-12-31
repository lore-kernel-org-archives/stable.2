Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684209;
	b=M3K36CGdkwCcB+EQSX9P9LJZ50pqcmhXIbcE/Kh+N/YkHfMgsJirogXLwzQ6GhMStgRS
	 yVRD4Y/R1Z8BANyLUvz09JU672KKni9m1RElookK1Mj9luDUQWHPnn3mwUOs34DEPfG2B
	 A9hxDL9FocBacx5o7goRIOiYQpKiaAEM0Ad79HFs/wn19iA1+xtUvpREPawGygbQiT0r6
	 fPKznIuHd0Cprjb/uDSLTYxF7s/kma/Co1PM1uKUTbHQbUz2YXQWBbU9YiuFldazeqVZG
	 yiD7LOYSYYc+CYsLwLRTdsww1TCM/tEC5RBu37f+ehRg6i6oamf30ywGoq09gcfad2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=VrhuZYP0SjrxLDhJqGcX029vbrkHDcLF5YRywgPIYws=;
	b=PM8q6Q6vdXX5UvIi5CMdeLPSUP+u57okGe5SbA8Kxr4I2tW0uz1xS8PgWp6KUyw0p0xB
	 FC1MAYX75AFHpYV7RaETAfVczaOMqDarcVCmWf7Wlw5bn6IqzMYm5pU414GOCKxKcYSLA
	 QlFYn198R1K21LnkA48EOJZDTYl1QVToRPzvdQFUmo6ZYfYrCw+Aq6G9J7sgkDDiFWZbk
	 DJibYqQSlUnt208W61Fl2w93E810TwNJyn/8/8tRP8IoNhfETN+vv9hSrGX5AaQ1b6Vqm
	 CywoTh8OtMxYmCBjCbx+gC7DmRV8gswcvG4UrLNKHGBgjqnN6/P9HzB57Y8CSrq6vGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=DffNkMVK;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0651606A68B
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0651606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=DffNkMVK
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4725428c88.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1798684208; x=1799289008; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VrhuZYP0SjrxLDhJqGcX029vbrkHDcLF5YRywgPIYws=;
        b=DffNkMVKO4cxmaznIJpCxGc7A2lOiRVAy7K6MterHhIlMfuf6tCwzqYh89GO0Ykko0
         NgGxwZXipQ2c2zwKmBYTKkIwUYkqLj4z0Or7xCJSegvymKAPisW/UvC+hxVQesUEWm/Z
         K0+dfbtoh6Hz65T4HInhS5/YM1IOqFrLxO6vgdtTxDN9Og60tqS8L7seIdVFAG8SeVRd
         Gqvutp+Cq1Y3GH10QScpxd3cbYZmcN3/0XYEv9K+I37lnda2NH5lmDpaUibnf59uiJQS
         NcusOIc2CK4zbiPCaB9oTEgEjzTi2H2mD+6LvNIxyXImNE/Dd9W9re42jN2j/NtJbRKV
         195w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798684208; x=1799289008;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrhuZYP0SjrxLDhJqGcX029vbrkHDcLF5YRywgPIYws=;
        b=rvERx+z4q9iK+tEsxuU42KrE+LbrVTGBheH6G9WHgrpfTMlT2wGQm+u/sh+OCryuZ/
         2BAAlCLC1oMV1Io+FNQxbHDTq1LPL8de+80rNUYnb8WtpPO/JmEYsNbM7LEHzsUjPxBn
         T+u5N4wkrRBfxfk1BpYHa5wAxQRZvyknWjj76Ci+SurPmzaTGCOwjY5Fp4KNmubAU+qs
         253wEjrsPzydCOWTwkyuI49zhzBZzZNd8CYXAuvpqyZAAJGFCtOf+Jfkp593W4HiPRyI
         lXdT19EeMbxaBo4k+QvTA4MbqR8iU2/SIRKs/nRhgFZmggHoGlQVxGQSz3EJi40HbdPP
         bqzQ==
X-Gm-Message-State: AB4q+uFR+5WebYfM69dZQio6MSJf1fHCgrcT4muuToGY0sPAXxcqnhUE
	OAOSNrvK+yj1ozKA8sAgSIQJmlmQb7qa7QGHEGTblW+jpKSmzgK5p/f0a0050uryKmekYp8sqQ6
	Ifjgc
X-Gm-Gg: AZFdTZdoLWG6JvfCiDCt3MRCMlZro/hNEyPoQ02b8R0VFL+ybhijnLQwfT0vNymsMaG
	yl6PqB8L5tE0IijL/DLJFS68MKlgky61FtaiUJIn6F9Ld0INbkdCqyb38BaBYpsFIJ4ltYMYMh9
	qC4dLamS9zaPtoN+oEu5xes7juFuAdfEWPOGwbTOPXVqwC9m7xxAPtkJy1gBFYRKrHDteJ8OPw1
	EUqW54fFEhTnynWKg0aFULSwXW5citZJ566PCXpNHMHR7xIaq5VM7j0piWhq1XUR50uQZVxEvKn
	SJtH7SwfsHZtlMV+WjHzvvCNHlRP/zmZ9KAJLC6jkUWOX/4Z5QBbgeKmEtHSdhIMRCF53sWTI6b
	VvRlALzijhc+HbGhd7WIy9iwjB3/fQLrRSIOUwGTMHFQKeOeRHFlwb4PPYdznHX13tQADI9qjZM
	on+Yur5Z8vdjynxQkAcmln8X6kDfYMJ2CZTM3DKkGaELnpVU64cJB50Ii73v4Oz2CxSDMk4ZX/r
	EY3q8bmdPjNF15HfalcGW45uXa8Xv+W06/POJam9FzFheY4fjP1zhAP/MZc6grXl/bXQwjpAA6Y
	8oign+3TfIcMDZPlyKawI7MFk0Px9BYtdeuWQf0em6tf+0co8lWkdxypEkuYOVFk
X-Received: by 2002:a05:701a:6951:20b0:1c2:a14d:7eab with SMTP id a92af1059eb24-1c9b76f3770mr26749211c88.10.1798684207692;
        Wed, 30 Dec 2026 18:30:07 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm92375642c88.2.2026.12.30.18.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:30:07 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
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
Subject: [STATUS] stable/linux-6.1.y -
 711867e49b17461b56324210dc09b65cd7417bb8
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 31 Dec 2026 02:30:07 -0000
Message-ID: <179868420665.503045.15109245313451294798@d6824bba8b18>



Hello,

Status summary for stable/linux-6.1.y

Dashboard:
https://d.kernelci.org/c/stable/linux-6.1.y/711867e49b17461b56324210dc09b65cd7417bb8/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-6.1.y
commit hash: 711867e49b17461b56324210dc09b65cd7417bb8
origin: maestro
test start time: 2026-12-30 13:25:40.024000+00:00

Builds:	   47 ✅    5 ❌    0 ⚠️
Boots: 	   52 ✅    0 ❌    0 ⚠️
Tests: 	 6599 ✅  483 ❌ 1212 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-16
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b351862a12a50a48fdd79c3
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b351fb7a12a50a48fdd944a
      history:  > ✅  > ✅  > ❌  > ❌  > ✅  
            
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b357102a12a50a48fde6850
      history:  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b357102a12a50a48fde684e
      history:  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b357102a12a50a48fde684c
      history:  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b357102a12a50a48fde684a
      history:  > ⚠️  > ✅  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
