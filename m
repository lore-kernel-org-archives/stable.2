Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684207;
	b=x10gXOx7RPu358GTaRDcLyaU/CU2FBnQisUUy6voLwiMIVDQ1eOGtXz87sZw0OCx3Hhe
	 Vm3h+h4wYvPdPVYF+Ra/fn800tlk5I3H0X1sEaEgW6DdZAo4ymqZ3shJikJXS6QC0CkYl
	 ZkHUZ/63+68rZqDHvqRDct7Mg1zW3jdirPiRz0pNJ4cb6yZuNtAfDfxk21Rj9thgOX6yx
	 t9odOBOXC2Qq/Q1fcOzrebLbouLdH/qoYzHlmVM46K0GzcJmd2LpdjJ/TZR8LP+aOTZLx
	 qmNR5Bch/WY61lNjTqKvXgDVnDgTe7a+W501BGXcQU9Kn6SYfG6hIKdr83AA46MvKOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=3pm/wwVvJ8Epma56xpUz8KZeDGVl2WsSAOcVMfc4kTI=;
	b=AhAU1uMr835+IIDwlDiXzthfaP65T0SS3YQvXTL/ELDkiZRXZd7qTotntmgC4Ra0bjoI
	 TlutuEa9f+D3HInp4VN8duVY6Fbok8eKg1Br9VWRG8+vBTEXmxT8FnYVuSHINhmC8zNho
	 50vDJF9Na+lMbkCDqKHt3JaKNayBSdgrXUe9ghRn0aVKNoaU71h/mf8/q0e4JLGXGLR9X
	 jAn8HUqBNEcn5loZW3GMuPKXrU2IerpEgjHpEySu4svsxhOzJ9tIGIQIJNMdUhVjTe+zy
	 tcCxW63sLKftTbl1d8jpxh8N+e9Yqz4MX1X8zSHyTlG4Vt2ks2uKKlf1ZOL/h3ElaYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="NB8Ea1/L";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6D5606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6D5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=NB8Ea1/L
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13060201eec.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1798684206; x=1799289006; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3pm/wwVvJ8Epma56xpUz8KZeDGVl2WsSAOcVMfc4kTI=;
        b=NB8Ea1/LSmAKxRArYEpBEhxLZ6u1LHPOdV6VayQvoX7tQtzvIqMVA3X7/qGTk2ysW2
         Lh3TdolcrR6movCvs3pBJjHkMcou7nZ7UO1LjP9HwLl2YX8QWSZfiPvehB+d1+IGtzVW
         4zZhFmra0JDHra162ydeT0Cf/QgtE9qW+elsnghU9FyTaIdI635Yy9In65bAH9BxgQF4
         elqKTLVM8T+Hy+V/kmbMUkIFC72WROwGsQ9m8QAkuDfOcRTxuamaID5JZjuybNQ7Ubgp
         U7gJEwXU1JVlJ48e6jQK7qwu6fqCxvsgWnAurX2gKaD18Wy3O3aPCbU9qemfd0Jjg7TX
         Spxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798684206; x=1799289006;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3pm/wwVvJ8Epma56xpUz8KZeDGVl2WsSAOcVMfc4kTI=;
        b=r2iN+FIMHpRqVbinakP6kJ7jpfGUKihdrH/IE/kZRf5UZsd50ZetDgNuLTg8p6aRdF
         928SHtBaf5d4t0KdJqatHVG58Ku2gY8JlBygD+Pi0P6XG/lQTtKwfM6MzrGUj/B4vWRP
         IyqRXjSEi6+Jd3+5TDlPf125GjwW1qgyDDWXUWP8gPrIIALQFP3K9fzm5a8LQS736wU0
         Q3y+0BcDWXq2BRVmyrEE2rkvYMSGVK95NYjupCsQoPHpE80sNFnAf5Wfd175w3DAYoPB
         PRleiKpXUPhCeJvhlD70lJN5R83OMkMJZ3HiQfef/Ak0AILdfftr2r7aLvqD7aIsyWss
         TXGw==
X-Gm-Message-State: AB4q+uGFcl3ORUaVqZcBtC4SczhUGb03pdgz/46C7Zym2T2wTXPhjWVw
	Hxq0iEUct8tCflw+pym55JMc6Z7yx6J9Hzni0ksIkyrs4XrcLM4QwPaTHhcUTrm910FKzkT6A9K
	sTInR
X-Gm-Gg: AZFdTZfSr3XwEIBtLy3zsofVJX4TUjMwnlzowXHdUoqbUztFg5ARyv/fDAgseLWFVG3
	lfF8ebakYs5l/yzP5CvxqGk8BzSBH+e+EL5mOjQZEl+5MlnNr3kXPH/6VGYXMMYwuAAuMMqKuyo
	dHhkCHti3XDTfPXoZ71DfQGAt2t3aeqmgIP3XTM1oIC0W1u5lQ5WDHEQ1DbNf5uGVjJgD/49q16
	RxKX8GqZVcjaLiD+N96fcZv1B9mWHLEbOuy4WSZ3hFgrzUVKggR8ZOov5m4W0OgAvX81T3WWySO
	NkGEm+ozS36Ou7aOf0SRZis6xXlSy/lyEq+1wh8pftp8fEG/i3b+FflDtTEvzbiHfSsQ1V/wpCW
	mMXDDLIJhDXVK7GspKpAPl3hdvVxecv+xDUboklckwE/lXD9vR2XIPscHqESTvaKjPJItHA+RvY
	9/sOU4HafbRh38BWQHmTr+KXznRxz+4NjUi+HnJ4oNiap2PloLj7yPXs6XRPi/yotJ2KOmQidBT
	wz1QQZHOZ09wl1bHmN76I3wcxM0ZrYBzNo/qphybMEs/Zs3ZBI9hAZAUHjgDSu6tHUWU15cvNfv
	nTTwUsdBuWvDfSiaI8ZhGzy9KUJapDndk+IcA9Jn5xM=
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr36180854eec.6.1798684206012;
        Wed, 30 Dec 2026 18:30:06 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm79409878eec.12.2026.12.30.18.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:30:05 -0800 (PST)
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
 09a2004a91529cb0d1d87b7b0b10c9c344595113
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 31 Dec 2026 02:30:05 -0000
Message-ID: <179868420493.503045.15850509245367678460@d6824bba8b18>



Hello,

Status summary for stable/linux-6.12.y

Dashboard:
https://d.kernelci.org/c/stable/linux-6.12.y/09a2004a91529cb0d1d87b7b0b10c9c344595113/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-6.12.y
commit hash: 09a2004a91529cb0d1d87b7b0b10c9c344595113
origin: maestro
test start time: 2026-12-30 13:25:41.066000+00:00

Builds:	   53 ✅    5 ❌    0 ⚠️
Boots: 	   85 ✅    0 ❌    0 ⚠️
Tests: 	12958 ✅  781 ❌ 2307 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b352c95a12a50a48fddb9bc
      history:  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b35858fa12a50a48fde863a
      history:  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b35858fa12a50a48fde8656
      history:  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b35858fa12a50a48fde8654
      history:  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b35858fa12a50a48fde8652
      history:  > ⚠️  > ✅  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
