Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903946;
	b=AIdUJIy2oxTW9GSaZed6f1fBpOyq5AhaDWFZbbVK2KTn66FoUaPMgD4uzYGxPCIirsoi
	 kuTM70hA4e+b5DxLNrjxmkgEeq5F8W/2VJh/OUGgxy2QF5mvfJSy263vHP4RdsYo6Uq3t
	 ioHvKK5XP1CyllcVRqGprQZlbhcF8+H/Xi8LW+OO69YycspWWXoT2bjpzVfOZnYPju5iN
	 YYoVzPMGlccfd+NzZd5d7wPEos/Dmk5Upd7BYIRsuoiGrtoNr42bPgykQWVvbzjdXK4QV
	 v+Ling83MB129OIwNaBvabIvv7OYHYJF5CNo8zYDQJBbZi18m8CynzqqQBBqaNETXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=f79u9M7HGJa5ub/T1zNchf2cmwKD0iDuvzrUrkQ2FyQ=;
	b=vP6fMZVI5uuQEnIJqS8LzyBpKwjNHiDI858ukJQQrh6RdqdVEj6PLG/KzE9fRp369Mk1
	 Vxuc6P0TXGgWtCL6AHgQhz4x9esTjLqSLMkHlXbtM7PmzOdSx1lu0vRSb9TqOr9dpEHFw
	 foTlVV6ctfATT9VWT/BGhSw5NBqGgdtRRdbhGYd070WRPus6JuUaKrQ5k2QaEQvRusZdT
	 OXWiXh4Qvh927bV4yQY0YUBaZXvD7xAVXyETVP0n90bNXML/0Ytsr0VXLfnPSjDqc3USc
	 ZGqkVuwySO805XWaFcU0gcdWTffrbz7PTQXjb2zVfeEJqp9pw2kkDutNCFRRXXdTWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="HgrwPmZ/";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B999B606A331
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B999B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=HgrwPmZ/
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386c336eab8so948831eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796903945; x=1797508745; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f79u9M7HGJa5ub/T1zNchf2cmwKD0iDuvzrUrkQ2FyQ=;
        b=HgrwPmZ/CkBMDGOrjbgZaOebsXIuR7bHSVPnfEIBV9bHdVpOiCU7LgHq/D5Az1M5HC
         k3cfM+jr5LmRsFoKzYP8BOu+g9PpxYKMGm4vpcZ9YCWeGK2BArLpfy0jEiF1h0GgRmJ2
         1Gd+xlspMYl7sv7vhcoJDxvFDNQutZKgSuw2ZdDauiUYVsy0N+6t4fsQf4uDrL3r8ATj
         afToACFqqbE0UsDkHAwRU47gaBBcPvgU7C6bASJ6h9T+ewEJ+snu6k5EhdsJDYHCyYBQ
         5efZsFleRHF1sENfwZr6LG+y3vdnSLQC4f6BgiVV9gd6JTmTWjnQznMwUDtkFHK3eRGA
         WXcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903945; x=1797508745;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f79u9M7HGJa5ub/T1zNchf2cmwKD0iDuvzrUrkQ2FyQ=;
        b=UrhnJqcl3HOxu3XOTWspHwVKRAxEyhEx1tjNpY38mUjRLGbmWBrm/0vo46YA6Q7cOb
         QSL0a43Ud+Lq7z3z/WleR10U/1VTzAES8XViaqSSG//1v9zKueaHEX5v5pjmpTTnxKmc
         kaOWO+rt9+6uKEXaPdTDGFoe+LoDBxmTdd2e749leII2Nj3ox0ApmgILXEVob04LJc3F
         Gf/+EK6Zb167HD+Niip3dlBXbqgoL9ogc6+j/6qP+CHYyzzU25XxmfJsOaKpCuWI3rRO
         rnqG/sEBEA+Q/glj/M13D48ezBAsoLcnirhqCdqRuqEqaIhST925PeaY+IvMBJP0dNof
         UcLQ==
X-Gm-Message-State: AB4q+uGB8+jMEKofmVULGcHM3qqy8aZCDEiBfhcUb9NQzGRjDcbw2BLo
	A01pERHJLX1yedtnbkOOXNM5FYLy8mTE45WiXs1OjqjUdYORDr+jfGZKyis4Rfk8khA=
X-Gm-Gg: AZFdTZef6fWp9cO7bdaEudFg+3REOUQvAOOcvTllHizAp6vlaH6HKvCNTRiJJgmbpXw
	gmS2EFpOUoiZLZ00tXh6AioNRIupb/4FiD6/yd+Cjw6D51j0EH4ZFQrAQo5B9qKP4CCA5gNydQU
	ShQqIFwRakUWb8PDuZUDCr9Q5U9bjpN6KOfe56PWLn53lmeCoWbOukX6jv1Wjzds5GQDu/4XRj7
	o3QevmEb9gb4gWGkuV5UdeZc+97uOnYcs++NrBpnejM4GY7J0o1BCx+Vdqf6NWEoLgzj2MvxJ24
	Pe25/ZqcWELxA4OBWFXP9ARIgwsgRDyU+tEvJnH/MGWUjiCR07oDa3RiIfy4Zo6JNX9DG7jcViF
	bVpABHlVOsHwq4W9d70ZRPwe2JPSWMqaRZLhiLzdgwOxD/w9CyHQJD6r4Tc6hUM+MZv3fWFiRYU
	EGZlB0iduZ0pqpeWn9ZYd0dJtSPjP3sfvzz2KHb50e2bjRVSfjB/wAY0Ss/s8XJNAa42h5KlhV1
	ZKSDYN3qK4uVJBi07pKNnBYg4b6WgBhZ4Lc8Pume9+i24LorPVdRfrSeZFjsJxEvFVYNb8d/7zv
	gy14D/qCjwgA4nSEBkYZpA==
X-Received: by 2002:a05:7300:4349:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389ccacf499mr3370001eec.4.1796903944732;
        Thu, 10 Dec 2026 03:59:04 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm20347381eec.15.2026.12.10.03.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:59:04 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] stable-rc/linux-6.18.y: (build)variable has incomplete
 type
 'struct cb_notify_lock_args' in fs/nfs...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 11:59:04 -0000
Message-ID: <179690394364.33866.12181818153068015655@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.18.y:

---
variable has incomplete type 'struct cb_notify_lock_args' in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:30: error: variable has incomplete type 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7333:10: note: forward declaration of 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7337:19: error: no member named 'cl_lock_waitq' in 'struct nfs_client'
 7337 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                            ~~~  ^
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:3ed2d8289801d9b60e70cbcaa7c8b6156c877081
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  a5d95d6933dc672e05b786f14196da27514113ad

# Builds where the incident occurred:

## x86_64_defconfig+kselftest+x86-board on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a847a1849c4b872e67518

#kernelci issue maestro:3ed2d8289801d9b60e70cbcaa7c8b6156c877081

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
