Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900350;
	b=ZUvZm+3wshSZ48fgM2x05IY5+Lg8lxLW3rAqpd5HU9z0xN6sUYPTKFunOsLGwpY2f+Ks
	 JzWTo784wCnnCJ3LXskReSEG3szFgt1Q+lPkAdZ/CdE6W3orRcm0nbIxkf/p0dVM6Hl5R
	 ZiYAKIKS/e86Tj+9yantIGDB5JWnTLJFOGHLDcLzl8uEfka2C6APZd28ZY5ygL2gtLF8Y
	 zqj1By5BZ9getDQiCjQcyHLVPldKi6AmrSd2cPRMBO6KidNcdA+YppzPdaE8q7455xu27
	 lkhg02yn5BbMMWwn0JIer1rXPtyq2ngbimYi7FJHUn5oImd9xjwL2XLcJoIyKFuqyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=oqQ/LD+4Ep5pPqTX4krI+e4iLH2SBn224Dz4ZvM9NuY=;
	b=PptxAz2w9vf5xoJEVgQfCO0AWQKoocCIKJ+UKefexXSQ1+RIeYjZ/pGB9q6Vl3UqU7TV
	 0AkexY9jktNUi/GZs5jfCfJ9+LWBSmJv98ZyDCBDtwvnOH8Sb868aVxJSx64qYlmEk6ZC
	 4nqD7B23VUMQmNVNsCA0t6jLNMNWqYXPeYA2lIJ5szbYK3lO0rsdgik92pvin4wu9pM+t
	 BcVke7w+FbQQRHDfmbT2TXFtliIrpcmSrhf8fpygEyNifey7lY1H5KzZTLgRWD5Vl3QE9
	 TgCDTUsLJPKNuRq/6bcxrzsfhO67k1MubXHYRXO/tHULdkVaBWeyDSABj4S/FLC+hEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=IFA7pzyO;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5C2606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=IFA7pzyO
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so2875926eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796900348; x=1797505148; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oqQ/LD+4Ep5pPqTX4krI+e4iLH2SBn224Dz4ZvM9NuY=;
        b=IFA7pzyO1/teu6F83OaznojNkr9gad7gQaX4NKY9mVmlOyLcn+ZpvkjtnfHgNyQTjP
         bRsSvFQyC9hXFgJkLDh4jM5cyCO1qB8SgfIN48oF4dBjQomr6ZFOFGhlfmJYt/N86sNL
         U2wJ9Ahsj0S8Ip3S5nRJuL9yzFbQw8x66Z7zKwDmyrQXVVNNcpTEQ7aIhjZEzAqXUT/O
         /csJGwyIZfkObohj1kO+nyFBPMVEtbdtLZQ7eIEILxSt65fG2pZ56djAmO8W3aRwbqnj
         F9PAnxLOKG+A5+CbeaPNqey04sLuJsLQszeqfSJJtRRlwR9CMCJhzAuR5bZANeeliQGp
         8Trg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900348; x=1797505148;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqQ/LD+4Ep5pPqTX4krI+e4iLH2SBn224Dz4ZvM9NuY=;
        b=p1tJxo3HxaN+z58XTmpHXRPHf+o1S71mp19uHlceDge8nlo5YtYfmXdPVdGEXGYdx/
         wJ7Iwj29yhvlmbHEQQKOBPc5ukkfeH5JdkbGR/sjpMtXZ6E1VgOsDpmsyBNE6e6l1oqG
         J8Tofxbt+nK5RC7y/Nc5/Z2CjSZQv+mTyM/VYWO2SxOerKYR5JqkY0GOqbnJF7VuhB0x
         Pwk8mRnEuo53PUChAy0hwb78iv5q4tc+PXb+GCq63jMtlmuF5PQci9SaqiUrQaotsGeQ
         ZIrriLynR6eHQj4MVTc2rSj9urzEpu9zm1MIxOouBXHRTaj1i0YAtLt+zIYI76f+WIHW
         wWYA==
X-Gm-Message-State: AB4q+uGdq+4XKqVT8+DPUjSTJR06ofw1pqjMWXSJyqzgUgqGPCt+pw7D
	m+sci1aiRhsewnLe324W6ws4mmrNzs3sb+aDuhZhg2D1j5WAoRO6ZdF6qlZb+8XQaYG/6TthgqI
	hShwU
X-Gm-Gg: AZFdTZeHlHXNyPRkkdHUaseW68+KEfoN2cK9YbEpvYRPLxQwfSj9YEZP0qPLq/eYkP4
	Q/f8/dvfnp/vtjgoosTleQuCcgLjmylOC9LmOq72Tv7yNI7THy0uED5hlotTpPtNt1DiheOCYIF
	N0MbyJbLpUcsf+fOs9G4roMKdAq4Axk8X63F9peUsqILWVNX4iy7/glRvlCoCJXrB8lWCQm4+zG
	9CrFegx8utcP5SeWualWV/bkGgFr5OVu68BpGQrcywcjKygbO1tFonxjkPDCzI1dhZO8me/Ics9
	3koCfvWLXL9w+uk+Y4KNAtFIXkk/yqE3rh8SDpe/hb+7uq4BOOYKzNj6Dk4o2iWEOcpam0YeAuv
	26I6O2wSn96Ba/iUV6YDJ6Kibc7yFBVh3V5zPRXJyrAS7JbbYPhoOICSoT20Km/CsgCs7ZwzWwp
	b/5e2UROptbx8fIHmMjcrS06mgfdsa0pwupeqoVTk1BuaySASnLAIBx2jjRESie+f2Fcpetot98
	qtHlCUbe6texu+E7KJytPL7tL8ZIQ0xyiiKX7Cw74O+ETGU6RdUM7RmNB1pA67rKrZLcylSrisK
	6M79lX+tCJ7C7GXNtPZL2A==
X-Received: by 2002:a05:7300:e60d:b0:389:c43e:5e0a with SMTP id 5a478bee46e88-389c43e61f0mr5290790eec.37.1796900348414;
        Thu, 10 Dec 2026 02:59:08 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm16527445eec.4.2026.12.10.02.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:59:07 -0800 (PST)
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
 =?utf-8?q?=5BREGRESSION=5D_stable-rc/linux-6=2E1=2Ey=3A_=28build=29variable_?=
 =?utf-8?q?=E2=80=98cbnl=E2=80=99_has_initializer_but_incomplete_type_in_fs/?=
 =?utf-8?q?nfs/nfs4p=2E=2E=2E?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 10:59:07 -0000
Message-ID: <179690034735.31678.11339815716856695357@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
variable ‘cbnl’ has initializer but incomplete type in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
fs/nfs/nfs4proc.c:7115:24: error: variable ‘cbnl’ has initializer but incomplete type
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
fs/nfs/nfs4proc.c:7115:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
fs/nfs/nfs4proc.c:7115:67: error: excess elements in struct initializer [-Werror]
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
fs/nfs/nfs4proc.c:7115:67: note: (near initialization for ‘cbnl’)
fs/nfs/nfs4proc.c:7115:44: error: storage size of ‘cbnl’ isn’t known
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
fs/nfs/nfs4proc.c:7119:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7119 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
  COPY    drivers/tty/vt/defkeymap.c
fs/nfs/nfs4proc.c:7115:44: error: unused variable ‘cbnl’ [-Werror=unused-variable]
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
  CONMK   drivers/tty/vt/consolemap_deftbl.c
  CC      drivers/tty/vt/defkeymap.o
  CC      drivers/char/hw_random/amd-rng.o
cc1: all warnings being treated as errors
  CC      net/netfilter/nfnetlink_log.o

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:4f3016817cf67b1c7f5bed936f5f8855e4bed708
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  d3d62e781f1df74888dd00bea0eb52b4e6923f84

# Builds where the incident occurred:

## i386_defconfig on (i386):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-i386-6b1a82631849c4b872e66a6d/.config
- dashboard: https://d.kernelci.org/build/maestro:6b1a82631849c4b872e66a6d

## i386_defconfig+kselftest on (i386):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-i386-kselftest-6b1a82711849c4b872e66a82/.config
- dashboard: https://d.kernelci.org/build/maestro:6b1a82711849c4b872e66a82

#kernelci issue maestro:4f3016817cf67b1c7f5bed936f5f8855e4bed708

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
