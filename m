Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610635;
	b=enTS/kMqnv/6v85c7CPEQZwaQqSnhzEPNFUrBOeNYtZQu1bCdd2Tv74I658D1epeWOFK
	 VLPuwLmEjbklZU0e/ad9WKUhc9gNWaCR2e0hce3BkJDTIMX3A7VGVaSjBfujDZt4RewGI
	 mlvhjKgBGQ+XwCXvfSIJDUX/jEo7u+IbkfPko8EeLy0HG4a+rnBWRxDDwqyUSmj4U1KtH
	 sewz6B4RecsGcX0QSFpz2490gE7LgLu45Z67hT8EC1wcuBYnOI9muU67OiuyHxKbPOOON
	 Rn4c7oHSUY/KeqMaCLD2vrg0ey/PbsNwvl0p7Qb91vmHtVkta2IW8ETpLmu5jjPLzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=8Rh2U9E3fFlLu0qUggwbmfXMSTPKJ996I1g4FF/pWiQ=;
	b=T957rheS0UrQdU+TmKpqYiNGXG7m3pVZk2K53sujVsgVsTSrudabdHRw0KUsdIdGPSwb
	 JlQiar3KvkdgWiaG4F2MbJPqvWQJn4ZP9p55vHPS/kEtoq27b2aDiE4bYXuBE1s8vJBXa
	 KUyFkuxknU7FjjS/BPMo5x2pILVyX+jelbGxl3ZqGkcEtASWOVGUy3ZN1wULXALSecSY7
	 AFXUegTtlb5NsKD11+19/DL6zkin8bYmACS/OOhvbXQ0yOFQWMo7VBBPuxutT2EcxC3XG
	 R2dSpqF1VURxPYAYqe7d0NoNArnYnvdluTPBOgLZCtxM9rA6auXDI8MBSipAAvvy4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=QeaQ4Epg;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DBA606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DBA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=QeaQ4Epg
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387504e1934so2994331eec.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796610634; x=1797215434; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Rh2U9E3fFlLu0qUggwbmfXMSTPKJ996I1g4FF/pWiQ=;
        b=QeaQ4EpgKO8TMEqjW64a+t2ZWtEkOpP3RoJIbxgXVoKtj8GDAW17KlVdQrv2T6SVRV
         r0pbXPup8ZjVYH4zHbi5/igUH0jeDNZqB5XjkHRpo240j7GX18SyspfNNYdYG8wxtUw6
         PWxEeLQ7wkf0ht6TLzeI3WvYRySC/Ax+MDainfXbhcQSphRZHJSDaJebwEq0/KpCrI8w
         RFgcEfTAMEa9GL1vBaYvlRxVt6Oh7t4V8bdG6ak67g6ahevvxE6AEX7nui3VXCmOUJff
         EHK6l6bm5vvbZQY+mCKXjdyvBNrgGLE1gVlEn1VScxDU0QEtI240HLcOox9xVFjVpeXl
         1lLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610634; x=1797215434;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Rh2U9E3fFlLu0qUggwbmfXMSTPKJ996I1g4FF/pWiQ=;
        b=FTflngsP6PWX4LRRfIyJSraXCTMgqhRLo+21xqf/N5xVIdteT+81Fq9RNNc4HftLBj
         5ApgLw/TazuKbCIGhusgzNdGX/AGHD+1MDvkk7HtmxoX/uZ+gtqb/T45WQRdnVK3a0f+
         uOS1K8w3iS9WgpRiTLgSX57KfKbogPdGdwj0G/YVgi8C6TRVtC15iY+a1RxpZxTHkdD6
         j5/otc2dpu0KVYoSDDcCeRuTsS5sMTEr6f5meXhx751wfnU6ZBniHNzPdDlgAxL6cI1I
         YhemgpeerMWdk3+ttsupA6LUYCzEYbrowV7GzbHlYP3UGO/8s666hRCvR/k4URgU44kr
         PRJA==
X-Gm-Message-State: AB4q+uEwnEd+wBlBMcQPr4sagg0a5zNzflpELJLn+ChlRLQVc4yXxs4N
	LObaHJuVSgflcm80KTxI79DnfJNAiPE8sVCId7Qt51d0iicL81rLwcZNkDkdDsSRALEu0eLICXq
	EoZsr
X-Gm-Gg: AZFdTZc257PAB8EP09+8+3Rbojjn4w9HTBBuMOhUlHNvHp5plzFoWSk+Ww5Eq+MmGE2
	1tgECrfHbeFzEyZQcwA2qVlnMJPKuqF3GJOSp724ma5iovb0IlYzE645P5uZ5GaYuG4xkAFsj4o
	FRKqx5H4Rhy+CyxM4GEjdxS7DBybpnU4bisLswiACXeWTQlg+7m84KlwcMRltxXkMqV38Ways9l
	SqB64T+w+VTsFEcHKqK/D5DGLZjoWSkrs/Jit6GxF1WzoFVoC4OLAave06o+ArVIy1aBI3LhsTF
	9Pw92zYlYiXIfAqy2CDWYS05lpnbc3UcYDNZME55QBMPiDGnAcWEC1hu+kMVr9KgZgBWLFbfsiR
	F3Zo8KrdsuBI6hp1FmSxYr8L7v0zZTy9QVuXe4DOmHWeHGDLO0+i5ZgOHIKDvtCcE9Hfpec9JFp
	tcY4LTvxUE3B6pQW5q29l+MI8Sbr4iWt21yFz/+39iotdVy89zTIAVUhyzfQvz68UQwvEq1tSZf
	EdTGSZaj8e2gnC13wptGeF8gDJuorPBNZzn0v9GsTuSS4D5m+/hW0rEB36L05Fz2uFXuWGUrkoh
	YOuWg0pl0BS0IzFS880GJQ==
X-Received: by 2002:a05:7301:3d19:b0:387:4ed9:405f with SMTP id 5a478bee46e88-38752186a1bmr12672313eec.24.1796610634463;
        Sun, 06 Dec 2026 18:30:34 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm38357962eec.22.2026.12.06.18.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:30:33 -0800 (PST)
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
Subject: [STATUS] stable/linux-6.12.y -
 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 07 Dec 2026 02:30:33 -0000
Message-ID: <179661063358.720951.16131799795017678240@52d83ede7c60>



Hello,

Status summary for stable/linux-6.12.y

Dashboard:
https://d.kernelci.org/c/stable/linux-6.12.y/9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-6.12.y
commit hash: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
origin: maestro
test start time: 2026-12-06 00:53:36.539000+00:00

Builds:	   54 ✅    0 ❌    0 ⚠️
Boots: 	  112 ✅    0 ❌    0 ⚠️
Tests: 	12139 ✅  746 ❌ 1457 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: mt8183-kukui-jacuzzi-juniper-sku16
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kernelci_watchdog_reset
      last run: https://d.kernelci.org/test/maestro:6b14c40c1849c4b872b31ccc
      history:  > ✅  > ❌  
            
      - kernelci_watchdog_reset.wdt-reset.wdt-trigger-reset
      last run: https://d.kernelci.org/test/maestro:6b14c6811849c4b872b34c12
      history:  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: imx6q-udoo
  > Config: multi_v7_defconfig
    - Architecture/compiler: arm/gcc-14
      - kselftest.alsa.alsa_mixer-test_name_fslimx6qudooac9_22
      last run: https://d.kernelci.org/test/maestro:6b14c29b1849c4b872b2da7e
      history:  > ❌  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.efivars
      last run: https://d.kernelci.org/test/maestro:6b14c1231849c4b872b29544
      history:  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b14c3241849c4b872b3061a
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
