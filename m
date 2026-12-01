Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092241;
	b=xouevAKAM37hgozZUR/2boLZHGU6UQkyqJQw08OTQc9xzE9XoEr7nSFCTF7cKVW4rSyc
	 az8ow+gqPAjPm+hzHW6PsRDxQ0YTKzraYac5jTArKzqrn9fvkC58XDZ1fCO+Ekyy8p62T
	 sgPKBMPOA1CSpNPe5YtF/FVaLkpd0deimMLCLtG8Rd8zcckupb+WhFregJZywtZjF15Uh
	 5X+SOxQzL7XEHFpJMKuVb+Yf8c0e6fpFp+MqxPJwM7MRy/nMURbOCalI6oWD6R3TH1M1F
	 7J6F8fBkpDAaoMkbAKvPzbuZmWpOp4SF/nVHl/9hgk7rISDQzc26bJquMb38jWmxaPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=FJs8PmwSyXHckztGhHiObUx/n0aZGbZbtvU77S9Djds=;
	b=2CVdtv+ZYe77TILw+AG4JO0u0ogVzfegzepEhOF2GzHxpb+TYlpz/yWioF5cgjRBrk00
	 5gR2xzRqa5DzbNfEWyGoWvHGvT+bmtozcoGZvtEw0GmLGypMoAefzI9L6FqUciCIcbSD8
	 m834DsbKpivSei3It3SpM60yj/cE/RYrbmX929ioqOhNGiai4W6026NvBJ20TWcV2hAkV
	 JxsH0d9s5RODZ9UlUx00ZtM+7bSTqXSPFz6UgOo2lM6+sP+mtWo4+5d85CStvSO56fnTO
	 zVN/llyyJgJJ5jRgN1y8cp5Zb9wQh6P0gzQJEamegKYbbm8jtR75e8JWgKNU8/CZzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=gBIlp5qp;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF97606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=gBIlp5qp
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38692f62b22so16821516eec.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796092240; x=1796697040; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FJs8PmwSyXHckztGhHiObUx/n0aZGbZbtvU77S9Djds=;
        b=gBIlp5qphOotN17QDXn5uJRAthGWCkdp8tkKl4Ak/BwFjSDw5O4pJzAXOBFs0eklrH
         oYpEIaq7IBpOGhx9AOnMmrEDg26lzHIwUYkT1xMM4H6GeGl6kOdLfL9C7cdSiNmdMLC8
         tmMgGpTNl74IJWhDUA1VFeqQNQvguW0t6+crHwg0IMPrpUKbA0Bu88ikK3NvV9exgdIY
         hLJirQSkwDpF3+QNFzc7mVBI49fY/H3XsjUoQ+jYpemQ3O+u1lZo3a3mkOgCr7VxsCNh
         fxsH6uWLQ+TcgktzgOwK7p/r3CCsivIbir+syHCtuJNwgEmp//QHrG+gCay6AaV3wa0w
         hsRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092240; x=1796697040;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJs8PmwSyXHckztGhHiObUx/n0aZGbZbtvU77S9Djds=;
        b=byuiLVVv2A0MNJEdL9/q1K2Xgx3o35yjV4D9ewNezq42tkLcRegKv+sXK6EswApMWA
         SyaC9EUGEZ+c0F77WD/uzJ8OI3/KSVGLHJBbDCJg1Uay3qDYLq08tPuRmuaMGB3yQRvN
         NQ73C7Bbf3qLgM0xOk1/tzY+CBAYg6+gR+DlL9Xx1dEzGtFtKnP+anR57zjsfwmZ5ssN
         K2bbfwRsxlOdhaZiwBEOlC2gOLC0h8xGEDl4IhpzFUwkl6Hw6ka/ve468ukdskYrrooE
         z4H4tYyd85YF5jyz4g09SGG2fGTLRsZFp+XBDIXopPI2++Vb4Cqhkg2m2v2Nn91HBy9K
         cMuw==
X-Gm-Message-State: APuU4Z9j3RJIr68FmYYd96+ooRPEyUASwAfq2VPHH+5ZRXxASCfNyiv4
	C/ZvxZ/Lv2UWOE11GxS6ZooJdt/KaciljaQZ+LL3EgB7pQTa3HcjYCuNmrMiyK8z5T4b5ouJt5B
	+MORB
X-Gm-Gg: AZFdTZcO548J2JLN9lBkV7rYxn4Rc4G/kCfq7CTAlBjkG6rpXYgWVpvUe3pIZMMda00
	jzhHcDmNk/FEKiUlWZHx0zvNrflXmGmcCH559s+0FvnGbNQBQ8DpnD+AC2yX8UXIiUG5CDyIubb
	MuBto5OQTXW1dWbnabuv8HkfzNEn14jiXB9hVGGv/hD04Q+m1//LjzHT7GHYSb5W5+Pqip/EBG+
	RnPL7Z8VTqx8rx0BG4F7M5RtheIDlwf5neV21aum+SPiC4avyHPyUaiztfd7jqx150n6n1q5/3b
	MBTvEqRdnzWcU0ovrRWPo4UpGe9J+N2ZnBwakhmawAzX5z+N9PYbFZSvg3arN8ai1PJ3OK37ls1
	qXSnGpzZdcGQgxNaeb35hIWI8Gfi8ibtT8pI0YVRDUDb6s6DrB6/dP9s6caU3C1T+5c9C7G4Hf9
	LoetpTdlOt/uryo+jDZ7YnbgS1r0Oi2xvBXT1gptBZ/MX9QkUjmFTTwBC63f7sNbHVeY5jGcPJ3
	aUoTKyiImMecq2eWzYUtFoW2dGwPtXihK9wh+/ez2ND+/W5dVurYOSgkeeB6IGKTI2LsPDb/GZ3
	G8nFeCrdFf5V046utP9XLg==
X-Received: by 2002:a05:7301:4718:b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-3856e63b224mr34368043eec.10.1796092239488;
        Mon, 30 Nov 2026 18:30:39 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm70988123eec.9.2026.11.30.18.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:30:38 -0800 (PST)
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
 fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 01 Dec 2026 02:30:38 -0000
Message-ID: <179609223842.397729.17479286672346980447@52d83ede7c60>



Hello,

Status summary for stable/linux-6.12.y

Dashboard:
https://d.kernelci.org/c/stable/linux-6.12.y/fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-6.12.y
commit hash: fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
origin: maestro
test start time: 2026-11-30 12:05:53.347000+00:00

Builds:	   49 ✅    0 ❌    0 ⚠️
Boots: 	  110 ✅    0 ❌    0 ⚠️
Tests: 	14617 ✅  882 ❌ 2843 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b0d70eb286e1965ece27a99
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - ltp.shmctl05
      last run: https://d.kernelci.org/test/maestro:6b0e2773286e1965ecec33aa
      history:  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.msgstress01
      last run: https://d.kernelci.org/test/maestro:6b0e2774286e1965ecec345d
      history:  > ❌  > ✅  
            
      - ltp.shmctl01
      last run: https://d.kernelci.org/test/maestro:6b0e2773286e1965ecec33b1
      history:  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b0d7926286e1965ece2cdeb
      history:  > ✅  > ⚠️  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b0d7926286e1965ece2cde9
      history:  > ✅  > ⚠️  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b0d7926286e1965ece2cde7
      history:  > ✅  > ⚠️  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b0d7926286e1965ece2cde5
      history:  > ✅  > ⚠️  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b0d6fbe286e1965ece26f5c
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
