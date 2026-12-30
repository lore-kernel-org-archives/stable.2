Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644492;
	b=NH98sKQNbn9kH2IgRMBUMci1myNLdkiCmBIk1uToNbKdVkzduNuB5QKLR6t9FI+F0dSu
	 JAcj8tcE18eYQVXn88zeDsq6me321n6Kv2AQw0D6AnRGB7i8FfyiXZHUZigW4l/borzl7
	 PQ7mPaKz+MG/+mhQ3XgOVmPCPyu8rX+PdCbmXr+UdbCmjssZ6O94ZOX8Tnh8eYRef1T8T
	 Il2YWlVFRftrGOQAUc3Kd83XAs4Nwnq9fkU7MpHsQcildKL2op7ffXv3jU56TCKnsUICx
	 FsgqFNSErdWXP1dsw2/62ZuwUngk2TnfN7M7lQ2A9IRkE/tEcyYZUo6eR5o8kYlKNrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yiRqFJLKWSXXGTgfFwTWdUhiUXb/hWzd5fzTUYkdTjs=;
	b=jBpxCDfPAGWq1Xriizwz4uLw4+HWNzGaPow9OAv0iLLJVXifWbFjcFxyC+bdkIo/qJlM
	 otwTf8d4fPoceAe1qh6cPJJ7DrJXzxBwZs24w6kiBi/6zm5Ai4oT64J4VjKmYxA9pPH5G
	 7gDsC6gto+Kt06l97TXswntI11al7ei/T/ge32ZkYZWGB7xfK58fGuwWuRtbWPgMiJngD
	 jdzRY+iXPnEV6ax0jaXwrmGrivTta1q8rSS7h7P2JDoxKpF28C6xB1J3vqPCBAv/h9mmf
	 TR0u31IKFJPEGqjw9gkD8169xdfNaOMNbdfyW1oheqeWqPfdq5y6eA5GbZbUPe8u3ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUPPbjkQ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D04606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUPPbjkQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f16f23042fso1550845f8f.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644490; x=1799249290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yiRqFJLKWSXXGTgfFwTWdUhiUXb/hWzd5fzTUYkdTjs=;
        b=KUPPbjkQhTsznRxr/UY2iOvb7B9O/2L0H/scaGjnpbbMT2YbDOG3R/y68QMH1e1dPk
         fPzMofnNK+PA4HHSUZVaysye84bhi0zgFntwJNuCu880IP7IsXLG0bhNSIxZM92nhM+q
         RlfsIiexEXk6NMT8nE8mLIjUhEFqbiioaHOvP1NBIG7+O+BOoLWYd1jm1ZcwP77CLXZL
         OYwYzhegIOk7daLFNr53XnHPuYxgKNcV2U83Ft5fjYm53a8DQT09mmooX7PKZ7cABGwK
         BxsuAps7/r64WSKlJ7EHaTz+8Pm82QHMdyBZRwSduZ3d85G3EGCsWpdk4axId2WK+OeY
         kFtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644490; x=1799249290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yiRqFJLKWSXXGTgfFwTWdUhiUXb/hWzd5fzTUYkdTjs=;
        b=l3F3eyamXFFna4hN5CKFHi8d6/hKuDKQ2KRfI/tSTONyL5yaXv1xNtyLbaOaq49cI/
         68K63uZNOxfJPmdoHfg8ai3Bn/dpDXIFGztuavQFvnbTT/YURNaTtr5UX3ZJ3FvpKia3
         Sj/O94uHwuZnrn4nSpZxBmI2w5xjVo5qvgNTISuGdOeuWjHxvuGjjJ7qHHcIkouufaaC
         Eajw0w/o5rn3T2t+cJ/38e/M/lp69DPUOJ/yErgbFLVrIKJWvdRcDqozhWy1VMdWJU+G
         3IsezmSaZW06bapkW4KETECOo4+b4wgpUQ9M+xhGnB/u48EIM25oYpzWrwBiphZ95mlp
         my8g==
X-Forwarded-Encrypted: i=1; AL+hErErqKz8DDdwhPgjd0PxUCFKG1OufGoruBv8WpVrkUGS4m5czaG9r8NWEBmHk0NlBXPPnMuHTbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvkx3stNkBER95l0Tt665nldnzxfMi4DbzfY74fXjFskKYG+jA
	7ibFoNWYRkrghpFUx9MHiY3RZXNqeV0qkTBP33B4nn3DCRzlIyvt1+sf
X-Gm-Gg: AZFdTZcKaYFFViBp2omGIMHtGWEoqWgnF8BFQegqu6Dfi16UmJ95jR92sMdCHjb763u
	i3GMuuXtp1rNn6d8/TsgzC4kSxm3I0DUMEIhPKbIwsnwtFvWBrgoQJmM4AfhqHZONyTw3D2xFNK
	mrsx7qVVN8joZkiLpYzpbzUizIoIblv1O1uHJIh1PXxrzuriHWOzPhCCSafwb/T/uoa1yKv2JV8
	s9plHArkeJVRvd5JxdZP8gcVXYgZDHZ1OFnLTeoobbs5lsF5ulJqqe3CC3emVSyz+l0/01cGfQ4
	DIrhVRTGrYKIbWsm1rvgyAT5rGFSdPC/vEy2oTfgQbSmB0eF3sQFCZUQ2FVAmTOWmC/s6QQNcEU
	2yR4FogBXBaWCD8sKnWFsh5tDRkXkJGuwPjBG0y7gmpM3iwOfZBfoKbUBrClUX9UOp6SKtRe15X
	sdEka17H4U+cZIIu7E1IidYJC3thbBnpjMLjsriQmQREN+eKFiV8dFTrte2UuoitA6jrYOxYLYy
	EH8jqrXXS3A3oqTTzGAChrb2EAGG4ed7rgUKUvlVjYA/0XGp4B9JuCMPNyB4q2oRomPEcQ+L758
	qykq3G/FcQ5bFseBg7PalM/3v2nuHnpDmAN7QOLGdXQ5hwu2mShGJqNSukKMA5kYLARgbMUMWbk
	oWmX7/nsSGbyYfzpbim8G52QdeS45OTnq5w==
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr38155431f8f.41.1798644489935;
        Wed, 30 Dec 2026 07:28:09 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm31192220f8f.4.2026.12.30.07.28.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:28:09 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] drm/amdgpu: fix two userptr races in amdgpu_cs
Date: Wed, 30 Dec 2026 16:27:52 +0100
Message-ID: <20261230152754.8294-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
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

v1 brought back the bo list mutex. The mutex doesn't help when the same
userptr BO is on two bo lists, so v2 fixes that race separately and the
mutex doesn't come back.

1/2 keeps the hmm ranges in the parser instead of the bo list.
2/2 compares the userptr pages after the BOs are locked.

Trees which still have the bo list mutex should only need 2/2, backported
by hand. Without the mutex 2/2 needs 1/2 first, otherwise another
submission can free the range before 2/2 compares the pages.

I ran both patches together on an RX 6900 XT in a VM, with KASAN and
lockdep enabled. Four threads sharing one bo list did about 150k
submissions without a kernel report. Without the patches the same kernel
oopses almost right away. The job in my test for 2/2 read stale pages in
416 of 1000 rounds without the patches and in none of 1000 with them.

v1: https://lore.kernel.org/r/20261225032700.373286-1-gyula.sbk@gmail.com

Gyula Sebok (2):
  drm/amdgpu: keep the hmm ranges in the CS parser
  drm/amdgpu: compare the userptr pages with the BO locked

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |   2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 102 +++++++++-----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h      |   4 +
 3 files changed, 51 insertions(+), 57 deletions(-)

-- 
2.56.1

