Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684210;
	b=C3nSkm83h+3Ai9+EZcdB0AEKFrLUyLrISsq3CVCcFHBQYSuk4ju9JOiTnjdtX6INr94H
	 FxvRNeRYZir2FoywvqLdVXzYhypJ6qDsTRU6wRNqymMpI1bbFURtd1A+Y9A9vOJyb6uAt
	 MYQlK0NG7t8MigEtuuFiZhRKA1ojwetB3hN6X5ChEWZfzyKUrAhjMNmALMVeWGfINY/j/
	 3rp32p2iI1Du4rPeY+dvSXMqHWoflZ3V7ct9J+5MI8KcozF0C6fGKvcrhP/DXcoByf3sx
	 SOZc0Y/V0xMXoE1ZBb3i2RISnZJf0N3JGVT9JCF8noFVtyUd/mNlqpV/jCF6hKOs7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=GwOAX7lJWyIPseIrmMHv5VyTkWcslWDBHiM50orAljM=;
	b=nxjt35Du+JbI8CSXT4vOgy7OQlzNIbgdekXyxtfcGyMsVW/Aj9xv1DHiudtyUr7d/LzK
	 GUYHDqprAgMIceRKvv+cBvZjp7b6hccPZU+F/pPZRcEPN1mbJgcqAvG3MQfBadG7mPEaL
	 550aGJky1rVT/JvuS++OraT5cWExR4rg2RoUt8NV5g7VO2j3Qq1xu4HiOZNWQg90TStND
	 5dNoj4jaO73X0kgExyWklg/0kHjJc7Y28bW0+kWXjs6lKxyYM+RUq38L6gj0th4cJLiZ9
	 SuxlyY8z/54MST/XDfrmHDydII+LFdmaH9iNuPpCZf9jCa3/88Bk2faY7obmb1J82FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="M/CpziuY";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA43606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=M/CpziuY
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso11954240c88.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1798684210; x=1799289010; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GwOAX7lJWyIPseIrmMHv5VyTkWcslWDBHiM50orAljM=;
        b=M/CpziuYk5uAZg4XwgmVlMdrAi3T/yH6ywhUa+FafisxMcKqD/b8i8neEz26KaG/C6
         uCXPPN5bA7TH7oP8Tcp8dYsjiIQSNWw9wu3Z1Zj/EfsBoGrKpiKr1FQcjpGzuDOWSlyu
         gyWYV6nSyn57A32alQ18BFjAs2U5RLgPFV4RLB/xcE20iWChuG+/cd7Zg7xLMqTz/1ow
         2oIUT6mTcrieJdVPQnamLJkJSCx+exVrDY0+nmpsQfNl1iNpBD7wVbXzhCucTNI0AlZL
         WQhPTturVu7SClzITeVOjYUGeEETCnr1b1NfpcP4Qf88iToUADEUlkexoKxVY+/fkPAh
         CTaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798684210; x=1799289010;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GwOAX7lJWyIPseIrmMHv5VyTkWcslWDBHiM50orAljM=;
        b=Us+uXOO2SbkepBPcKbtdFGwiq1OD4NpRnm9nsXiUAK0A6fIAs5/hNY77+69hoaqkbQ
         7l0HNiaZY8id/znoInd7jeFRTdbji71LPyuvLF5E5yS4VuEPKEbHbFRxhqF7B1kg8JBj
         l2Yk1OHKoSw7EJ2KDhp4552QLS5R6UXEbMe/cDKZSu+cNBM/WEwt8P8YkcC1wD0SPYak
         r1joqW8R2iTm9EFZ6qym7TSV7BMXy5sLnBHXyOdnk/ZhBwyx1Al1ScDQkcnRK+IgzZWB
         tj2tCb6aytzmymIQ+T+8104Cp0aTyKsGjiFWrtOmhiw9Gugwu+Pz4ZFAdv2WLAMJH1ds
         BMOQ==
X-Gm-Message-State: AB4q+uHIGdNpSnL8K3yYcxGx7QVILNQQ31K8L3h576mkqxRiLbIvtoH7
	fU1HZusCKISwCeSLfrahzAbNusEciM2N9jCnjBi4fajP09GFRh5rjsNyF6Z1TPq36J44uBvEt+u
	0Q7tX
X-Gm-Gg: AZFdTZeRwlPGoPS7U3bdEw/BF4bNhGNfvU/0YdevYZzIusIduDJx0pn62mLliwGoNQk
	Ia1YDtDZTMoc5p4A/pDGoTbYel4fvL/MNYqGMtm+/5sIHw0ZXdphByiNycpmaNtmxzpfV0Rvndk
	BfDxqrWH3M98FGMzpOLGFgaWL3lXo0yL/vdsD1hq0SdLWjUrla4saiVxsVWkwD0AqVSSSO8fjck
	Eog9Ibevrd7zbbacL0jIeLyjlj/z2kTNITr/dDgu8SvDIdizSJrrUEQ/FM7SYzY6up4SklDjVbh
	AgGSvo6OvAGM/sv6gNgG2NfKfnxXWkQGtTfJa46Wp3gNkJZbfTvw41zeFmFpJYWJ0lRvwi2TEwH
	d31zQzAJ14ZzmLukY8RAEJtZ0g55dlRiugYI8xzIqDWePEC0Qg78kYtuGot5E2URVQJP+W5AnCc
	MJyQFhMGsaCQlfFph08CR07tH+PcfUiXHAMJdFGuOoZHWTOS108OKI+FoAj1DAhRSmsv14JOO6e
	mpWqk1tgaR6RURPJJqEbn2KR0oVBS5XsplZI2iCjIWceejX2+beDzj7lInsGGXQX3J8lhiXVTRp
	VRnIVZDsLHSntvD5/0qbhi1CiFJxfiTBYbFudi4LHDdKeD2jl3DqAqc9lR91j4A+
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr8791328eec.1.1798684209564;
        Wed, 30 Dec 2026 18:30:09 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm79410410eec.12.2026.12.30.18.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:30:09 -0800 (PST)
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
Subject: [STATUS] stable/linux-6.6.y -
 dc1e444b4f6a788a92def580e7e41aa4046745a7
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 31 Dec 2026 02:30:08 -0000
Message-ID: <179868420870.503045.4528826142834630381@d6824bba8b18>



Hello,

Status summary for stable/linux-6.6.y

Dashboard:
https://d.kernelci.org/c/stable/linux-6.6.y/dc1e444b4f6a788a92def580e7e41aa4046745a7/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-6.6.y
commit hash: dc1e444b4f6a788a92def580e7e41aa4046745a7
origin: maestro
test start time: 2026-12-30 13:25:40.597000+00:00

Builds:	   51 ✅    6 ❌    0 ⚠️
Boots: 	   76 ✅    0 ❌    0 ⚠️
Tests: 	11542 ✅  745 ❌ 2568 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.msgstress01
      last run: https://d.kernelci.org/test/maestro:6b356dafa12a50a48fde5eb4
      history:  > ✅  > ❌  
            
      - ltp.shmctl05
      last run: https://d.kernelci.org/test/maestro:6b356dafa12a50a48fde5dfc
      history:  > ✅  > ❌  
            
      - ltp.shmget03
      last run: https://d.kernelci.org/test/maestro:6b356dafa12a50a48fde5dfb
      history:  > ✅  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-16
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b353236a12a50a48fddcbd1
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b351a5aa12a50a48fdd7e23
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b3531bba12a50a48fddc611
      history:  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b3531bba12a50a48fddc60f
      history:  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b3531bba12a50a48fddc60d
      history:  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b3531bba12a50a48fddc60b
      history:  > ⚠️  > ✅  
            



This branch has 1 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
