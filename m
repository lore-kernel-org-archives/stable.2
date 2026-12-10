Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903951;
	b=z0qy92MYLUTwfo8InL2VCs63vBJm2uvgjDzS9iisEYFJf7WMR4c9McvCWnfQ50oNBgwr
	 Z+uJ48Vl4oWE8EnpDxF+xpEV2LvECS0hgohmXij8MNRsa7qF6ygMDtZoKYr/PZB+kmesn
	 NBSXKLsBU9QPjgQrq/Tee0LxLPhufwQ64kWc0RTWZQaRgZWA2vZ1nwGMfk0gsUkZqNxUx
	 DWLkxmwrnuvYyzfwDWtTDDjeRq+7jNcIlZdt+Mov5lGgJ4Il5Q8mFA8SvtNOxhypeN31F
	 GjC41TK/ReLx/Rk+3pIIjJM6+otRCRVbpVko6ewLyHwUxzzZznv0/Z9iBYn5upAgeMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=vqfVZ6JbSaxLR8qhW/D/LKLpcY/nRLTDa5I34yJS734=;
	b=AlHXKEPptENW1W7y9aX9dw6gg4xUsaNbXt9wme3XNfuThL3EuCKLIgwLFmqBc11bA4zl
	 EA5FX+B95vx4OcOQFhjqMN/6ef2hxByZlamPM9TcTEsoy1Dwtkqs1UcjOz5MnbnA+uW3t
	 tur/ih2/k+S39CrWMZPFYxfHIlHjunyw4cj2n8fqQ+HFZXKaazaa1QYvuMCFcdt7INLEb
	 eGMzHyjM1QHs/up2C8OkLMPwV9uvLngSfaHWlaqpXupVez4NL9en/8kNAvi72FsEdCVJk
	 vdGTR4A3eN9rf9AuRgD5nX59tR/nt6u2YjAxj+3PIr2oZPN0sX39FrUHxyGWDXbkHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=SeAkFtsN;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CE5606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=SeAkFtsN
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so21541c88.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796903950; x=1797508750; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vqfVZ6JbSaxLR8qhW/D/LKLpcY/nRLTDa5I34yJS734=;
        b=SeAkFtsNF1tftkyd10hCM5cRHeuhXth2bMZfiMjReO0pjSDoxkIGbCdMFEiEiUy44D
         806cnmzkUkpyE55H0dXoTG1acWcnBZidIFEaqMk869sfhXuPfq+pDy78InbSy+/Zo8zB
         767+zyW7e7IL7A8sxd5O79IXinOtVcvexokdYK9ZL4HqZO6cL+vtU3HylccTvWE0y74U
         ivSrqdiVb2AlOipjPMys1ZmSFjjm77WPhvUDcp90s5Eer7MKKUvQPd5Ip3QehBgYaOQb
         1bnXaa+251+vZXha8RRutV0IWyfkzQYROQK+3NOm7eIrESZxpOpyZgd39zFPGZlhRRt8
         KZsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903950; x=1797508750;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqfVZ6JbSaxLR8qhW/D/LKLpcY/nRLTDa5I34yJS734=;
        b=AJfQq3DfDodvB4jZPiNG6cXgVETjb4erD103cCqlT5q0BdGpxC7o/Xus06wDutd20A
         ACxP9kD3ig7bGkehkbRW12HC1zS5tNDvkj3VP5O9iTy+KCagO8ujIeCBnka7n1rJxKxf
         2a7m6wE/kfHOC4EopGKAps2RdBn418wHvUaHU6Xx/HdAY32EKvNolkuOwoH7FS924CnG
         weX4pxtg9i8dpBzvGeV2QJfGyL1znd3nWiq0eyU/Ph926L6okLgHwRSriIsNiR8GWYXp
         qyciC/fX+VJRo1c9n84OfO6QIQmX8KwT8FENl5ncOklGWJTeyQWIgBA6DuukqWMykilb
         GS2A==
X-Gm-Message-State: AB4q+uFTRkTkz0lK2UR6zaPOCDSGNLiOu0kxQpttzos61pgCzL9LyzFW
	lntSpiWz5ol1KXFkmHUhp3JS0xSc0rSiNSiaRuGSqHk56g1659XE4HdodU5YccSDp9QvmErgxQM
	DzB/R
X-Gm-Gg: AZFdTZc4uqKv5HSsgEPIe7H2gSIayRWhe0LaSldNsAIuVQsGdYYLbqI2ZYI4wXOX75g
	FFYwFOOrwutXEpI1fHmNLJfgY5Kzcjd2gNRgLndeu50NMQcxXxkPXV0v4nxiTVdi/RzKAQEaptt
	mmagJ8FhbSNEqFdXSZD8FmNd4qp5EM6+rEfwumOyHV16FwkM6A4FMpewg1DWNVs949t0ULVU7+P
	kAp6th56fXjBZYezzHzIab71RjZI5kuxs6eiAm7BatGjKYI5hIBkWSUHNuCnU3oarObm/xwZf5r
	1fDwp4g/dQRC2PQGTUP8eOq2oUGD1Ep1+sHKoS0srFp7/A5kr1f2twJm1e0xCpDH0NjNZRbLfRx
	+nZS3K7zace01heMcY6Pb9uuQk1BaGvLWek/3S+x6/YCmwIUyxMd7AhXF0jlE/KGdE+XqZvidvo
	Wgu1HaSSWtw5vKDoN5zijsRjo+02GLCFzaSbCEENGkeG9DrCOqLYhOBHqTGmHqCTt+RoHxSj4wT
	nnTK5bCVBOwQ51lq4o+kjwUgLUImgCPlUub9y0SBYgaJvRcKFMaI6CTqnfd6NG40DUc43v2CW19
	D2lljf5nWj9q6v/k7qpysushnnswhJR5rhYc36VzZ3w=
X-Received: by 2002:a05:7300:aa8c:b0:389:d1bd:4585 with SMTP id 5a478bee46e88-389d1bd467dmr2177794eec.40.1796903949670;
        Thu, 10 Dec 2026 03:59:09 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm20348118eec.15.2026.12.10.03.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:59:09 -0800 (PST)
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
 =?utf-8?q?=5BREGRESSION=5D_stable-rc/linux-6=2E6=2Ey=3A_=28build=29variable_?=
 =?utf-8?q?=E2=80=98cbnl=E2=80=99_has_initializer_but_incomplete_type_in_fs/?=
 =?utf-8?q?nfs/nfs4p=2E=2E=2E?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 11:59:09 -0000
Message-ID: <179690394878.33866.6373681877563331751@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.6.y:

---
variable ‘cbnl’ has initializer but incomplete type in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
fs/nfs/nfs4proc.c:7110:24: error: variable ‘cbnl’ has initializer but incomplete type
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
fs/nfs/nfs4proc.c:7110:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
fs/nfs/nfs4proc.c:7110:67: error: excess elements in struct initializer [-Werror]
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
fs/nfs/nfs4proc.c:7110:67: note: (near initialization for ‘cbnl’)
fs/nfs/nfs4proc.c:7110:44: error: storage size of ‘cbnl’ isn’t known
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
fs/nfs/nfs4proc.c:7114:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7114 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
fs/nfs/nfs4proc.c:7110:44: error: unused variable ‘cbnl’ [-Werror=unused-variable]
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
cc1: all warnings being treated as errors

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:d060916ca7d2282b49294e8c9fee04461341bf11
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  baa25dd74d71ce28c19ed211b0d337ff947b3d85

# Builds where the incident occurred:

## i386_defconfig on (i386):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-i386-6b1a83241849c4b872e66d7a/.config
- dashboard: https://d.kernelci.org/build/maestro:6b1a83241849c4b872e66d7a

## i386_defconfig+kselftest on (i386):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-i386-kselftest-6b1a83341849c4b872e66d92/.config
- dashboard: https://d.kernelci.org/build/maestro:6b1a83341849c4b872e66d92

## ppc64le_defconfig on (powerpc):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a83491849c4b872e66daf

## x86_64_defconfig+aws-ec2+aws-ec2-arch-x86_64 on (x86_64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a83681849c4b872e66de5

## x86_64_defconfig+kselftest+x86-board on (x86_64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a83751849c4b872e66e03

## x86_64_defconfig+lab-setup+x86-board+kselftest on (x86_64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a83601849c4b872e66dd4

#kernelci issue maestro:d060916ca7d2282b49294e8c9fee04461341bf11

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
