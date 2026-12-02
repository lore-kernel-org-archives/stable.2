Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178888;
	b=QUJFP/RpYmAGjWNDVJMKxQMl40Hg2figl/fZcQS3am/UTVthiwJvOe0xEpQMIhi8NIvh
	 xebRZmwkdg4IrxABiw2D46BWjszPaIzGufBL3stpSOG64SWNm2zaB0/iGcn2VE4f6C/ih
	 BKPdiJ7wqtCOIWZq+SwPX30b7STe7U5goDSFNhbsxbyMU9i3bw+vRA+REbKcamFYFxvNm
	 vKO1xKG8aUQiFBiwQF+ZLLELmVv4OenD7+uHSRNBb7sCf650c3RDAAbuyo2MSLGlJNjQq
	 tCcneh9LeThN0l+n2W8rFP2EZCHIgZzeSvuvLRIt9fZTu/DBw6zjpmgr3I9+IV1jNHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=VXCYOc0qbJQa/EfloqgX+AF7uYjUFbpD1/cVZ1TCfbY=;
	b=Jb9uqzipuWIqvct2kbHgnhwl4P70ylDyiIWmqp4EGZiK3RRr/r61wcvQlZ2mWF7MHWZI
	 Z2eyHn4cfHKqg9d89F5iCooJyvgbilYYZ2nBQ0LChd3fQTs4JRC5zuK9/5vGJXcNVRqcL
	 1h0k+2ijFZ3b++cRaTt+qt7a7cGxteJNz8V0afKhXOoQCA4WNn2M2g86Qvnl7m23on8Ch
	 OOWaRHmeKUSTVYzYypVndNQwvDWJIe47GTcfeGjaHGUFkjsOlpkznzDvSWVMHw1/1+5r2
	 NG6FTknPoKXL9x1qMXnPeJio2v3cny7ZgNFhpbGcmCLwS66838eHb2okxR2ki54Ussg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=S0S8gIYS;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32342606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 02:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32342606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=S0S8gIYS
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so20408295c88.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 18:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796178887; x=1796783687; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VXCYOc0qbJQa/EfloqgX+AF7uYjUFbpD1/cVZ1TCfbY=;
        b=S0S8gIYSNkgrbeE2kYxQxFjNqQqVy+3LombVy7F/WjGq1xEgFGqJYlEiIzUn9X9fcD
         lvMbSmJGk83tVYHE6MY725C79DC9jgEXKP3yJL+pb46eq8YtJkpmy3ikE6ignXcsQZUd
         Je5OL7ns8kqkNSXgobWL6IXhNkJkclsxqy42oIsqZkQ02kJ5n1EGME9RroAUBYqOuSfh
         5rLkMsloztDiukAUGQms0hpGayE9cOUICRllhxIdhs96Gm+S4cEnn1Sz4xr1SfCT/dWM
         yOqrL4YIEr10//c3yA5JE2Yq/dgx7Cq+YRsi5FRiGHdeZsqnLRj8D9OTKZnEn2W2CxwN
         x8qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178887; x=1796783687;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VXCYOc0qbJQa/EfloqgX+AF7uYjUFbpD1/cVZ1TCfbY=;
        b=H52n2mX7WidqAEOspRda4yp6N+CRHiONim7gMg8zYuhQOHacXGqpZx089SvynP0NvD
         UB5FZKmxY5piG5ZeBVkRrL98Hcua2TAv62ys14B2RRXDux9dxXBbN2CK3LXx/8ubpHu/
         eAuO7CNFvziHrq008J+amgbDnEy4lMzte1MLGyXk5vVPK4dWSRgfOAjE0CgQVytc6L6J
         V3t+QEVBruzRW1/CJLeJfcCQTNMHH7zkiqH30dU0cv3+zdUYxyA/nAdjIL7q8DBWkS5f
         mdEhsZ1Bq0prg4zRkF87tx1XTC8FJw2o+z9p5ntXjSp/tfmlW3qkIxTKa+eaSiWBQ9ad
         aPDg==
X-Gm-Message-State: APuU4Z9u0WGYTAst/zAbY5Di0swc0bSkpiF2M3IFkIR9lF0Bw6AawKr1
	dCdm5qdG1UgqRVjREqBKzcOM1YL5GF8j8+G9gEM9fE3FlA6bit5hHevZNH7fq57pYvv2mgATdHs
	VLBzC
X-Gm-Gg: AZFdTZfra1GFdbj7qTTSyBivf6ckD8yC4c/7Y1JM7rl5sFF7fm2ikZX0v/mBhRur/Sm
	+51PSGWT478B348UPM2pRDp8Hw6l7PxdFlLMHDPHag33e2NCq0f5u9gaV6LiMnvNKOv135JPLgm
	7YLtJuMtmlG4rSv8zU8QhwNTO3HLlq8yU9XfK5HLU5lp2zfVwDMPnmsI5EGLpHx9PFFxvgCXhRD
	JzM8GYFGMBUlVEHSeP4mS5qEAA2Nguwfx1weuVapB4GIlFuggGWgFcGKKXeekGHQN5qMDijI9gc
	zafVLPMIDBAIwpjB1fzfE7aVtBpey05kUT2ywQoHsgWkMDX83GyIZcvMC5+0i8ZVkKldtGqRcDK
	965N0WdfBo0oKqtdXxfvRDmd+zTni+HE+tvlyUwklfD4AkcVR/fP3UmEN6gbx75qC5kp6YXoWwO
	EoTTgoGyP50krh8+9lzoOVqQDsdUJO8DJ9sYCgt/J1VMfcXjcB7ootXJiaOzfFhhTLKb1b7b38n
	hYDziDpZnRuf2sEOo6YWhW56j+fkBVAn+26PoIqivTO8Q6eVPkbtUywY9WGCVCU5uIFRzGU1r1R
	zfMt4FuZvLe0oiOkD1ZA7A==
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr37179209eec.29.1796178887137;
        Tue, 01 Dec 2026 18:34:47 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm139482422eec.10.2026.12.01.18.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:34:46 -0800 (PST)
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
Subject: [STATUS] stable/linux-5.15.y -
 9bdc23a21e3dd189f7352bc41f3c7f225a21ec07
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 02 Dec 2026 02:34:46 -0000
Message-ID: <179617888632.451670.13685946714195210549@52d83ede7c60>



Hello,

Status summary for stable/linux-5.15.y

Dashboard:
https://d.kernelci.org/c/stable/linux-5.15.y/9bdc23a21e3dd189f7352bc41f3c7f225a21ec07/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-5.15.y
commit hash: 9bdc23a21e3dd189f7352bc41f3c7f225a21ec07
origin: maestro
test start time: 2026-12-01 07:46:12.045000+00:00

Builds:	   44 ✅    0 ❌    0 ⚠️
Boots: 	   38 ✅    0 ❌    0 ⚠️
Tests: 	 3292 ✅  345 ❌  656 ⚠️

### POSSIBLE REGRESSIONS

  No possible regressions observed.


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b0ed458286e1965ecf2ad44
      history:  > ✅  > ⚠️  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b0ed458286e1965ecf2ad42
      history:  > ✅  > ⚠️  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b0ed458286e1965ecf2ad40
      history:  > ✅  > ⚠️  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b0ed458286e1965ecf2ad3e
      history:  > ✅  > ⚠️  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b0e83cd286e1965ecee938b
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
