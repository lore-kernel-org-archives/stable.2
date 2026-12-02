Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178852;
	b=Pn0IjIdIBeDaQVXylz24B0QbsfRDLXasL560Xd+1hbbablen6BIflaMvc3WA+dlvTLdf
	 m19VICf5yRdlAnnGS/WYnqX3QDP8/7V+5mooBkvpa8v4h6kVR+7CvV7VfmqFY+3lB/MoU
	 HRNdC1wRnTCruGddRJa2HWG/Ekax7Of1yaWSAZj7q6jmIFGiF5ltIuHvCSSSz6ZJllawy
	 FIrn6uUeKn7YfVgHrpqmhsw1znJ9H6cNxFwnsyk0iCE8/QMBxoRjmGn3FcCQ8MqIVaTZa
	 yG7EGaI4CxnQcQM23NCXYiJbjM+8n5pDjRxY+FJJEJaTmJQWlYjladr+I8HSD5riqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=yLvQhSD8e4wMnBVoqMGjix4h996tQ8+XtARDKEsybxQ=;
	b=CugO68vOgp6QC8MAnoT/e6JXoB2D/mLedwecs0iUy88HWI76BFMIPZ/F1IOWlr+BSFri
	 sNG9LlOgdATIIAx7y1SfOt1X/N4mHHCvOMl7SD5AEWFFf/8SSOHgN8PmzRt8uNlhowafY
	 uZ6cqGqG7MwluRA8YUIoLu6eiuFHIWMAHrQde3ih/5fYuLoTTFrRe1cuZ6nT8tfezC1Hu
	 BklxEJMEvTWHYuhwjJ9+0u4hKK0uxO2i0B6VO6Zl7vjEp39kbKEp69ER12npqwkzugah1
	 5flCw7Ls5wQySOn4xuyYtAHi69LPp1I3OREH5XXlZTZXADQ2dmi2pV27vpKZroRK+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=M8GAnmK3;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF483606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 02:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF483606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=M8GAnmK3
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so727801eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 18:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796178851; x=1796783651; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yLvQhSD8e4wMnBVoqMGjix4h996tQ8+XtARDKEsybxQ=;
        b=M8GAnmK37WDOktARq1xQnzoKW6wP9Tin3FMftRO/VPbzbr3u0wFSMS/D+jcvvhecVr
         UNvrzL2aCuGlfwfKpJd/XoQinfVY8dMjFucJ6WalP36mfrc7H1VkYiZFK6TeATsFHc1L
         wz+PvnYb/mT3ZGDgXeV9o/ZBXYBrD/2KGPzJ6pAItvp+ZKyX8R+XK+0GMehD4gjvIqb0
         tnFV7B7iNpSBAnbMagCYScn5bzYaCbUU/62gcbla8ga3ff8jUfAaBk767RoxnqXGc7Lw
         saAg+fP2go9sTSHTwYQBLtZETvib2HweHsQat63FBsW4NJd7JNnyZHBgcJTiWV4Ug/nx
         oXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178851; x=1796783651;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLvQhSD8e4wMnBVoqMGjix4h996tQ8+XtARDKEsybxQ=;
        b=NQI+kOfOSAMnWEhAA1aal5hZ/rco+CD68/Ontls1OB9D7VEeIcClr6HiV6NN0rlfGg
         5ukRLDbIE4aZGf3PSQ6lRS5Yi4sZ8opRJQUReucw3ytrxbhFu9A/wfR0t4Fozj+tbA6k
         KSEwIUbGIExHjxQVGImMn6ATBnu5WUYWA/addsoYK2lYH+c/QGbHJu6fqLL6ktJjzsbY
         ryXz5MksLwbZDWeLQqMixwtpV0kFTtIJ4ASQMIT8clPTufar6uw4vKezFr9IeXz7k7A4
         62sPq4MXTNNtR7d7/u+p8LqTFh9GhIFMOVR2Rvt0np63m8orinfbNwwZpxjOqN2FAoui
         gSRA==
X-Gm-Message-State: APuU4Z/tl6Xb8T2VUJBb6/YFV5rlhjABdQ1DliRk8Myh0oqWAwyeu4Lc
	Kx2JK0W6x9u+xwR0VlUB4bQ9RLiSVC9qCy6njdH/CHrIX30qNhtN5nx/fxP0awsXnwk=
X-Gm-Gg: AZFdTZdLZFYQjxypulAHHyj43kS3WtTFehCAP843/mRFTQOc3CFq/wtHzu+pBxvjpaZ
	iuQZpmI5dac1XLukhQN8E3b5ydLAo7fkrjN3IX+rLMaDeD73TfrGILq5jNL9W81W6chpAH7f/yH
	MIPljw14EUQoo3TpBLUD1+ItUmMN0ThFYBRTVBiVGeb5jUGYO8HitxN0LOrpCfwL9tyQse7ABcT
	0AJINwkxGQP0X0G1uC9JVnrgTgP/oII+rD3DL4KH1AwcUjEoT/BNfEoxlTdOqEHTPnbH9W88OC/
	F3QneZOf6l8V6DrR/7KoIeVmbQlR98QzbThzFBgi/q7DJS1fLxp1BmkuSQ+0dXMHMIWPwZNUI2+
	lEvdJzRuevZuZ/ZtgGEd7VV+ole+zomRIVf1AM6PhiK3LJxl6YAht+7jTX36cKquJBkZQEjm3Qx
	FnmYZ7uFYO8QTf4eRKhaPeuzNvrj8C0NN6vc/N14/3d1gb6D+tZiD1dQCt9wuAAutvE8PMNA4en
	RCu2NIPD6nzLGmhvJkZKsI1vsElZ77JHW7C5MUAV3S516ZM8Ch25bmdseSpsKbhVwy0puHMG8Fv
	RpZS0HF4GC3r6ZlbYB8yTw==
X-Received: by 2002:a05:7301:4718:b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-3856e63b224mr37834485eec.10.1796178850654;
        Tue, 01 Dec 2026 18:34:10 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm27393336eec.22.2026.12.01.18.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:34:09 -0800 (PST)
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
Subject: [STATUS] stable/linux-5.10.y -
 07cb8213d114e4f92a680fdc0c8466a7f4cb23e7
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 02 Dec 2026 02:34:09 -0000
Message-ID: <179617884918.451670.7017340377928328248@52d83ede7c60>



Hello,

Status summary for stable/linux-5.10.y

Dashboard:
https://d.kernelci.org/c/stable/linux-5.10.y/07cb8213d114e4f92a680fdc0c8466a7f4cb23e7/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-5.10.y
commit hash: 07cb8213d114e4f92a680fdc0c8466a7f4cb23e7
origin: maestro
test start time: 2026-12-01 06:44:04.955000+00:00

Builds:	   45 ✅    0 ❌    0 ⚠️
Boots: 	   41 ✅    0 ❌    0 ⚠️
Tests: 	 5047 ✅  552 ❌ 1629 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.msgstress01
      last run: https://d.kernelci.org/test/maestro:6b0edfa8286e1965ecf30461
      history:  > ✅  > ❌  
            
      - ltp.shmget03
      last run: https://d.kernelci.org/test/maestro:6b0edfa8286e1965ecf303a6
      history:  > ✅  > ❌  
            


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b0e9c47286e1965ecef8453
      history:  > ❌  > ✅  > ❌  > ✅  > ✅  
            
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b0e9b93286e1965ecef2cef
      history:  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b0e9b93286e1965ecef2ced
      history:  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b0e9b93286e1965ecef2ceb
      history:  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b0e9b93286e1965ecef2ce9
      history:  > ⚠️  > ✅  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b0e7e03286e1965ecee5dc6
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
