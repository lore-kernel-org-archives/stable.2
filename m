Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900347;
	b=hMgR1TcGbYNz2Vk+xLd0PVIkSR8aVKVE5AnO2/OJdecybiXceY/cKJUzvqw8egWhrQkG
	 YRgk6Jwna6RbXyYLfX7fEl26BG0wfWw+V2oO0WproStf/L51iQw6wMMkSmsb9KRhtt32g
	 K4yDX692gf+YgPWsCr+oRnXq5MWOmuIeQi96BDI40lFegqW+tvgY/1pPwoskui5b+RYnQ
	 04Sk2gfp7f/foLDSbXZAsXPs22WjeZU6tX19maHTJwsUkeyCBdzdyrmhy5ruRtj4J/X7j
	 h8UYbQbxk8Tp0P1YQcRF0x3Zx6baf7/pGDnhjKIMN8bGr/ZqZqi01LrK7bMgKLRbAjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=jXCdWJwbQX277aOdi+JuvaA2A6e0ZBGIEbOqYn39PqM=;
	b=wfAY0PWvUKTpagXdO+FSlBhh3oiiWSy4+JhWOXewE43w5UmJGc8stF1SwWd3iGEFYWEY
	 +T+5CB8weitCrRKj2AY/7GkIftklQIVoviyM34+bAlykUdAwRbadka+RFAgMk+nv7E0xz
	 6hQnGYLBLch6nMISJGVi6cnqDwWoYYvIQTmdikar/jh8LsMMAl/x1q6hFNcp9PLaJ21jY
	 LL8S4FoNdXCaPojB7Gbb1ouHBjhrvLnrTOu1AIS9AhF12TKyJfIxaBH6Jiq4jpXem7CFG
	 BGCtsR8oAt+/zs0tvxil+6VGC4mxVCCtf/vxNu5VKxdXrKGzI9FrWBRCiyjg55wL4wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=NZ+yaEsZ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03524606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03524606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=NZ+yaEsZ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so2761685c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796900346; x=1797505146; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jXCdWJwbQX277aOdi+JuvaA2A6e0ZBGIEbOqYn39PqM=;
        b=NZ+yaEsZBEsTlq9QRqOJTOgNL6G63BA94SOO6k8IwJY2szPUeLvJDG2oJnszFOq9NY
         xFRT5Bwvs+VcWPct49sbEXBHcPOmdd9yCSwWL2bwuPL9RthBvq5YAo7DWQCkm6BAJuDE
         3o4sekgp7ZbOZITixl9EC/Yt7YLaijEzt5xD2uLxi+z7lOTo96dppVnVZL5zXW1qlOz9
         SFIr5mGwmEAFrWwL4v5VHhREJkoSA/zKDRRMaG3tPOh+YIQYP+9Ty3jwsZmTcC1SvZX7
         vgPAZhahRwIt3I41uTWVin5D2M2QHTu9NnWf7gUCDlqQcD4cLOZMyq6a9eWKbrqyEBNt
         IoUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900346; x=1797505146;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jXCdWJwbQX277aOdi+JuvaA2A6e0ZBGIEbOqYn39PqM=;
        b=RVYq/vJtJnr54J+yDQXQpw6Z2/+Ws1Rt+0xwW+xrBQQwQYfm4iD3+uxdQcfmAms/Ww
         6OLbFWvKfPTVZumyca2mlta9T8LnY8vhlx7wao+4E20FgNTsMEkXjhDUe+uCvZvTGTaB
         Dh35B0vDjL5wfoaafXinJzl4LwDwPkrgl/Cd/vN2IAJQ8xrFrrjYgHfI4RasnAH8bBTv
         s4R9ADucNFz3CgxvH8h+/iRrpMqpBXjQmMr3x5DxjuwKPAUqtxPdzAPMwezcv772FxrF
         fYDVX72Osnfo8U2Rr7MF66R+7ZPuHx3xMtBXUrdMYgf1ofO+ZJjeVfRKoKmTsO4ukdgZ
         JPgg==
X-Gm-Message-State: APuU4Z93GgU086EFqb/PwRC2zK20J1W8OECWgkPnUmoWuor8439NnfY1
	3JgA5txjmx572zAd+04KEbimIfE3oVYhOopgAi7tUOhBeaSQmbiBNw6d8Qd/ifTSl2M=
X-Gm-Gg: AZFdTZe5f8O03X0frbDcTNEcdH/ebQliPXB2qhJ8O2vL5qTfPqKT/a14kk2LCZ5V1Gx
	wIk6Md/EMMdPK95jDO+EOjYpHgutwrgqce/MzIP4XoApDxPuKjEU+eFlL7AwsfoylrsrJAaZI2C
	VzuuuZ5DSNR6txRPs4kM/huJJmhBPu3oTiE9lMU0BI5ciTf9Wy9RQbEFyDObhm4FKgOFibWDFA9
	2cchJpqbhvbwntwSSsSrZTVDdmh9mq07gBxbhsMB/AY1+QZZbqzs1yXziJaYWVFnEe+uUVnqq0d
	/XIOdoS4XcuIECyjXOFRL+k1F1ldR+RKytv4rgFkTQSPky1CSdViu7FemyUrvztZA/CuU4NHm+k
	Zk9hjV3PBjI5qCrno9HgQNx6aIsMPcBwz4lob7u0xTJHv6MdgiG9wDesemX/px+NdLHfx9gI0Bx
	mI7DQWCSsBbTVKWTWjbtibuTjsbc+8pIBUze3EHcXGcstFpmH5u227m9Qnr4zfz+tmX9W1MgZc2
	IsnJiSZZrYG4dcfeltYNjk1uD6snRLO0ZyQcl5T1A7fENjH0Pa+IjcdV9bddts/yRUWTEKp5Okg
	tLE1iV/kKr3MqPefudQINw==
X-Received: by 2002:a05:7022:f902:20b0:1b2:32e1:3bb4 with SMTP id a92af1059eb24-1b5fe82e53fmr4676668c88.18.1796900345858;
        Thu, 10 Dec 2026 02:59:05 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm17082917c88.11.2026.12.10.02.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:59:05 -0800 (PST)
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
 =?utf-8?q?=5BREGRESSION=5D_stable-rc/linux-6=2E12=2Ey=3A_=28build=29variable?=
 =?utf-8?q?_=E2=80=98cbnl=E2=80=99_has_initializer_but_incomplete_type_in_fs?=
 =?utf-8?q?/nfs/nfs4p=2E=2E=2E?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 10:59:05 -0000
Message-ID: <179690034498.31678.9891735036161741630@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.12.y:

---
variable ‘cbnl’ has initializer but incomplete type in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:24: error: variable ‘cbnl’ has initializer but incomplete type
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:67: error: excess elements in struct initializer [-Werror]
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:67: note: (near initialization for ‘cbnl’)
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:44: error: storage size of ‘cbnl’ isn’t known
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7287:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7287 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:44: error: unused variable ‘cbnl’ [-Werror=unused-variable]
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
cc1: all warnings being treated as errors

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:d1e2e506630a3e0da9feb9e25a891b5ff9b00cd1
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  4255f8c24fb38a29268194af2245a63fe34a0885

# Builds where the incident occurred:

## x86_64_defconfig+aws-ec2+aws-ec2-arch-x86_64 on (x86_64):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a843f1849c4b872e674a0

#kernelci issue maestro:d1e2e506630a3e0da9feb9e25a891b5ff9b00cd1

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
