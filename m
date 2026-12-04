Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385547;
	b=TgQmz5RsJgn/O4vEF7DExi64KuG0q/hL6iVRsoRYbtD8RnS8I8AdsMxgJJKfELGyoDyB
	 AhZU229KhfYhcxDCECvtj2Mhl7RZupR+fAANcY81KvVTEGihSq044c3/yDkHe9rIqbF0D
	 DDOBh9BRATdmJ8dpr1Vo+5h5kn3RPSX/YfBxRDGfASb8bxjHbUZV3ZKQUYyNgMP64il2D
	 bfaSCBSyLIHrNATdrQ0WH+P0zHXgvifsEc/CC6gqrML6KHb0Jm9RMjf4sDp921z0nnIS+
	 vj5Xk0sCm2LMYqIhADSC09UZK2D1zy3D6WYkeeH9WYmZZI9XXaJsOp3NIw5llzSfSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=vHcDV9aBfen0D8STG8I34xaZBDNy0gVSaIrQNd4pYyA=;
	b=N1viCFhhh0J3WosqQ8jLGjaSMQKL/q1sZLEOLCRsvtLp0yksyRYrShRJovGGNkZ1IY3C
	 Z6OhSzfygYay9Qe7/EI/KD88OkbFLPtdauLQnBV+xfCWTVRCJNlkrUXzcw6FeLl23USie
	 g8Pp20kiLNDcYaDIu0yzzk0K6kQEchvKz4XZpf/+Y1Ie42TgTVEVR1J1cxcHWzZNy5YGD
	 tUJevoSjJ4w9QSMIsE26hXofMtpW9ybJMofIiGuNrsFwKsmas8o2t+ZzzxWv53yb4caOw
	 Az2s8Hc0xHZ2mCMnrHN8xpbfsPpjAxI+DjmPjmd7IBJQAAxHL6djXDOhV5Y42OpoIsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=BwOF2qhH;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E5D606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=BwOF2qhH
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so1368410eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796385546; x=1796990346; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vHcDV9aBfen0D8STG8I34xaZBDNy0gVSaIrQNd4pYyA=;
        b=BwOF2qhHCuJlcO5djmw6D22xDoSc9jEPXqxfhQomcJlNfHQXhMMjPuSI5JG3D7u0yS
         3zN0DQESjXTT90hqtNB9Ge/jkpqtzSl9p9HvXEOxnkanIkFiFZGLt2NLSdukOZRPMxbl
         80N22QFaIKgTYtA+8bOg1BDjPdCnIHH/lsaB0ZZ57CSGxDVX3apPzza0VPVjRdPJW4R4
         POLS0lePA1er6/tB7Bo5WfRnU5Y5fiCeDmxT2qzY52gMER4wJTAccQVtNmkqRJ1ah1qm
         zhdAOvgtB4a4mV7Xov7HbqzNDrzTfMJVZxPkqJehAZS+Fc90S8vIdhd9JpuA1KvJg5JN
         dU5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385546; x=1796990346;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vHcDV9aBfen0D8STG8I34xaZBDNy0gVSaIrQNd4pYyA=;
        b=FjRhL5p2RVrI7NIjXChTRrrJZMClsnv3xKCwFi1fRg23LfWnF2vmbDnngICi41Wijl
         IHCU7ZpSXCoxhTXrUQC3VcIR8x81vK9IZTSHjGOGxBAE4+0yRcQ+Ax+4UhAhr2KC3BUx
         6dOhXKeKdWVwZturz7V37lWdt1k4j75WTw9NR7E+zIS2gUngmi6iUkhWZoDlO4BiBBN2
         BYHn7NAPowgbC+9hMLs0/iIRRdIo1xKpMcojPjcyZabGVKQ4hlY52zf73soa1/yABeSM
         7lmV/ZkVeIkLdes57elEtuwehDSsB76XYAm/bXybBnYyqG88JFLrR1m/DDiywsluqLk+
         Q+8A==
X-Gm-Message-State: APuU4Z/7i4gl+8t8V2TEcUnl/2NxJOYVr85g53jhi1I1ko6G40IsY/MT
	v554umD3wVBXyeHq0LzPAccIOhszBn3Z+Ceaqmv6WC+1KgUdD1+NzKk9yi0NmFDsFOmE7xsBlvh
	aqjZe
X-Gm-Gg: AZFdTZe+/Zm3VOcOVIc9H4nkVCdVfYVX1TSjCXSPjIBdIW1S5qWyx12OYgiG2E/xCQY
	cTGZoGNIzQKp5g+CwlJ0/ZbaMJOZx9xJJy+2XzHhtEqWm+hmu9MEKZyYSQtSZx8ub/tefC7qyfk
	J6hTJbR8QZ+YOn+n4LuNLdDlDg9P/LL1tuEDaDmGkwGw7NM1OUW/LHXhxLPpifnQEHNbvYNjuQ9
	vlYlqP7sW44DB3oCk0fEDrIsbg836Oi+Qk60ACySrS2jqSa+3U7eY3vpQOw0wg3k4QPcRaGIe9Z
	INPxADNQmEQZpF1kywul5PWHN0glcsp1qnCzsx/ewmbAyoP7EhheCmnPBHcsVtkeERK8xn28EFm
	zO7/uw9ZCXbMUJkFM/bmH5xVQlaqB6PheiMnOfOt0AnlCRfsbup/Bh2qzijRvQt3lBI6NX5a3qn
	KXi7IJQaIKWft517xzd4uJtBdGk1DlnBEssHEjAf6STZvclmoKEeK8AWPuHshjvJch0djpmBA14
	aT0ASz5ITkJLQZkcb4Q45+G/CBtBsMchr9T9UVXq5qCtEkXd7ym2yv0emVHnONzxdfGN6CkGlg7
	qEHE4eQH96i2NQhCb1XhVQ==
X-Received: by 2002:a05:693c:65d9:b0:387:4455:b38b with SMTP id 5a478bee46e88-38752194207mr1593171eec.24.1796385546219;
        Fri, 04 Dec 2026 03:59:06 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm7507239eec.13.2026.12.04.03.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:59:05 -0800 (PST)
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
Subject: 
 =?utf-8?b?W1JFR1JFU1NJT05dIHN0YWJsZS1yYy9saW51eC02LjEueTogKGJ1aWxkKS90bXAv?=
 =?utf-8?b?a2NpL2xpbnV4L2FyY2gvcG93ZXJwYy9ib290L3R5cGVzLmg6NDM6MTM6IGVycm9y?=
 =?utf-8?b?OiDigJhib29s4oCZIGNhbm5vLi4u?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Fri, 04 Dec 2026 11:59:05 -0000
Message-ID: <179638554512.581550.998347835954554146@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
/tmp/kci/linux/arch/powerpc/boot/types.h:43:13: error: ‘bool’ cannot be defined via ‘typedef’ in arch/powerpc/boot/cuboot.o (arch/powerpc/boot/cuboot.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
                 from /tmp/kci/linux/arch/powerpc/boot/cuboot.c:12:
/tmp/kci/linux/arch/powerpc/boot/types.h:43:13: error: ‘bool’ cannot be defined via ‘typedef’
   43 | typedef int bool;
      |             ^~~~
/tmp/kci/linux/arch/powerpc/boot/types.h:43:13: note: ‘bool’ is a keyword with ‘-std=c23’ onwards
/tmp/kci/linux/arch/powerpc/boot/types.h:43:1: warning: useless type name in empty declaration
   43 | typedef int bool;
      | ^~~~~~~

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:1e5cf90c249febbec6d85480425303d393553b56
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  e9a2d946c91ceef741bedc393f538967dc1caea3

# Builds where the incident occurred:

## ppc64le_defconfig on (powerpc):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b129fa91849c4b872a16b75

#kernelci issue maestro:1e5cf90c249febbec6d85480425303d393553b56

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
