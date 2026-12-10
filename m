Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903948;
	b=SYfFanI/8jGrQdlfvQKYknbnQh8Mmse7oSAE0DtqOsLdbBzbeZAwFbMM2rcqMCd6EFor
	 oDRZiiwT6AJnY3Wmd+pS0PLq9Oi/HqgogKMXpcCGOiIthjL59CpEmj3EndXAf1n2z7RXQ
	 mmK/uG+p7dVnOedjvq+EKaU6TLuYLKI9v9cS3XYha1aACpZC2Hj3K5fJujc/4d561pDr/
	 QiDpoNo1oTDFeRJAyH679ywBlsBammFIiz+9bVFb2+GWagtPtD5UO7qxWgvWDICBGAyHc
	 MXioPUKr+gtm8gspc8QPv+DC1DLgighRfpGWSvgCIagKZfYJrzyZ17EcM7mpUADHzPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=MYD0dBIRURQwSUD5vSCEBHWPkD5Rjb/c24RvghLRJOg=;
	b=hEi4LbgmPBgXMAcPA3nyYh/1NFIvsFStnhVNiZN0a1DqxtGWreCcwTCHQTipLX61ZWCr
	 5PLaUHT3Ttpfm0jW/yw+TcktToCXzwCa1ZSLHFfFUV+Dpq7I+7LvmR/uQZ3BrzbVKFYeg
	 p+fZoEQJnCsfkx3MsnTs3xs97eCBZLJ5MYOpjID4xKJbOnXD2whZsDa1SHM4g0FldClF2
	 eVXMestxKGbBtfQwZW7cO7qPhBVbO7evyv8N5jnO9sWzgtPk0krNSx/nTOMrTCZQpbw3f
	 46lTfU0hpXGQ1T8gYf+1rL7jt9j4lzOgGNpV+PLl0QMsbHdSBdg7wysBLyCMGngXN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=fuyH8dvx;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482CF606A330
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=fuyH8dvx
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf7625cso635372eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796903947; x=1797508747; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MYD0dBIRURQwSUD5vSCEBHWPkD5Rjb/c24RvghLRJOg=;
        b=fuyH8dvxuSnYNTBLLimchivcy1vbRzTLqGcIjzV5Wfc+Hx8SGQI7hyukrIF6ANU+Rk
         to8vguOrEPVHldc9QR8KmAvCRnYTdhJkcEJm2P0CmXrBSfQM2Pz5KvaE6C8WkwDWT6Gl
         jtF66Oyt6W4JTYjjI+4DY9DB5AXanhzxSGSDxuh2UfqLH4/lnYPKzKB2CaRMp6/wqvBf
         gJDJXBz/0Pl6VWZFj3hAdcpmPWqAUhun5D7znc9TAGANdNNxjDbAAx8y3rQUFwmUE7ES
         RW4QSgfuxsJSdVVas/UULEnGRpvqxvV96GWguV8ji+NnpIAOhz8KEDKSSSADUbEXB0cK
         pQiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903947; x=1797508747;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYD0dBIRURQwSUD5vSCEBHWPkD5Rjb/c24RvghLRJOg=;
        b=utbnASKBz2Vt6Qd5itjUDEDqlm+eGHIIaKRYDyVFYA6G8HiHpdwK8xNQzze2PdhXyT
         KIUzNKCnMSpO61l6Eqco4+0012kLkt+/nu2F6zZoI42i056yksk4pEAxt1KYUaAUNX70
         Z5SsSe3VkQ7rxavsm5FrIIFf/19Pm10+4ut4vxrW9Kc4vLbqCMgsE+G2GBhPylKDDN5W
         7lf1AGN7lYmCjt7W35eLspmgHpMHY5baaw+yCiKuGwk1KXth+gjMF5NurvZcsQHMsRR3
         Ub0jWjEHK+mJmYEslPNNJBX4fcIbjGlxGeeX79ffjd0ND3LrZEEgf0C2M/CtfLRpyzAO
         01cA==
X-Gm-Message-State: AB4q+uFQn+MRmu0p9cVkSsmm7P0ZvpAVmnG2fp5EoQgm1KsMO08umL7g
	TPH1x3DtVmxj3juJh0hwyvlXgAlQ7WviNKSvq7g8IDGfSO9rtrCE9fU+x6yOo1s1mXA5XJmZjjS
	5ckl8
X-Gm-Gg: AZFdTZdrHwpP4Ew5/wRwMg8Tnvl74Y7fHBt1uroyRlBL1x+ZwtlFqz8JFB4uv64GMds
	LCY3kwEPX7LUC9CL7yfnEOvNKSD7Rm2jygwcmsVj6VKiAZq0sHzu/o3M1SDJ/p4UuZ/nPfeWv3u
	jlL7OtDhsBjLQNscX/rGUJRxU9b3zlANiVqoY8Z29fkcQ+uMdDIOXiGpPtWOuPm9E0w9jeOHdmh
	/zBsMwXi+cJiCXrsHSHnrnsdSvmEb0GQKC5hvLnBlgFBA4lnvqrH30I5nmK8omw8bSqfR6X1OK7
	aMfh8eYinP0ipZkzKTgxOKZ4VjJvi/+KXpcHdQzhoSRLrWNkGLyrT0FE2mJDpiXNmxEobqhetyu
	TJKMqXKk1aipdA39haksyJrBeFql/8LgYaci8mGPW1yrSOPSvOq361/H0K7xz8W8f8eNL2CfXKE
	VaJVh3Ny5c9Yd2lHLiKuvT/oISt3szUndEfCZQ9cIXU6coYjyxUAV0oLV67gg+uEDFzckJzyIEk
	Tf+bu3vqgD9ukFCbAcdi6NnhmXsshVlDJtDW3HxWGSNP15q40JB2PQloTr2HfawNFNdrmurp5/u
	SO4VORlh+kS2LcSjuVZRMg==
X-Received: by 2002:a05:7300:f405:b0:386:240c:19d6 with SMTP id 5a478bee46e88-389bc54e94emr4661215eec.6.1796903947367;
        Thu, 10 Dec 2026 03:59:07 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm37710250eec.3.2026.12.10.03.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:59:06 -0800 (PST)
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
 =?utf-8?q?=5BREGRESSION=5D_stable-rc/linux-6=2E18=2Ey=3A_=28build=29variable?=
 =?utf-8?q?_=E2=80=98cbnl=E2=80=99_has_initializer_but_incomplete_type_in_fs?=
 =?utf-8?q?/nfs/nfs4p=2E=2E=2E?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 11:59:06 -0000
Message-ID: <179690394622.33866.5669177436862544302@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.18.y:

---
variable ‘cbnl’ has initializer but incomplete type in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:24: error: variable ‘cbnl’ has initializer but incomplete type
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:67: warning: excess elements in struct initializer
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:67: note: (near initialization for ‘cbnl’)
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:44: error: storage size of ‘cbnl’ isn’t known
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
/tmp/kci/linux/fs/nfs/nfs4proc.c:7337:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7337 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:44: warning: unused variable ‘cbnl’ [-Wunused-variable]
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:fc53c6b094df4e468f9e86efa2e12e286ef906fd
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  a5d95d6933dc672e05b786f14196da27514113ad

# Builds where the incident occurred:

## defconfig on (s390):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a850a1849c4b872e67e36

## defconfig on (s390):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a850e1849c4b872e67e49

## i386_defconfig+kselftest on (i386):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-i386-kselftest-6b1a84e11849c4b872e6771f/.config
- dashboard: https://d.kernelci.org/build/maestro:6b1a84e11849c4b872e6771f

## ppc64le_defconfig on (powerpc):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a84f21849c4b872e67756

## ppc64le_defconfig on (powerpc):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a84f61849c4b872e6776c

## x86_64_defconfig+aws-ec2+aws-ec2-arch-x86_64 on (x86_64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a851b1849c4b872e67e83

## x86_64_defconfig+aws-ec2+aws-ec2-arch-x86_64 on (x86_64):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a851f1849c4b872e67eb8

## x86_64_defconfig+kselftest+x86-board on (x86_64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a85281849c4b872e67f36

## x86_64_defconfig+lab-setup+x86-board+kselftest on (x86_64):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a85171849c4b872e67e74

#kernelci issue maestro:fc53c6b094df4e468f9e86efa2e12e286ef906fd

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
