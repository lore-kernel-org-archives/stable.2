Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903947;
	b=Nar3M1Nfa+0i263CKje7iWVT7o4IHFrPNO+mphMUjr11hwHTgEOYLFq+UzP5e0/IwCr/
	 9cBMG8g+enBvn9IfpYjjTFVa36PeqGi8w2a73QB9EO95cxb03odq628vLEv5Nw+ZNYAP8
	 EctSh8e7plxTM28tnJWOogUanf3RmGsb0h3VCCymcKI5qFJhvfe1CV6LRon+vBOen/agS
	 PG+0IodjMUe3kDvzoT8zZ6kezA5l2agPKn3Xblv5/cm42y+UuXntiMZLLCW3xkj1ifuip
	 ISGRl5Gh1T+fx460MkQREiG2XlWEzslpCp6l61+uVTCKr2msrsa9DZ4eyCkZpgjS+8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=43A28IUc9yobINr/bODsOGBz+QQazwwBp3iim/yHKCM=;
	b=SCKcMQ5pt9qi4U1foQ7vqleNM0itaFAAOnaoJAE76yxPF2VbjaAZTXnp1yQ92Als+2uN
	 Q4Ql3vlvKn5sjZSXRdZI2QNzY1PR2rUpmcIBvlzYPPAM9jYptjoscBHcE6L+DgEI2M3jh
	 6sogQ3HRMo598K6qRSExIOwM8Yo9Dufk3dnB+yZ95fnQH0PZKGjnp5ncIsetighMocj3A
	 YTJvgl6D9eizjJNZGaw+PbATFHlTy57t1kRP04gINbBZNpSLuY35jFHGtYtJSWQFxG/xt
	 FM05/wURUfIbF/BrdCGQUG00g3u8LZ5w5GNFyaG28/9zL2ZiLklxH3CxFphEt+6xLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Jr4twYNE;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB5E606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB5E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Jr4twYNE
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so2827513c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796903946; x=1797508746; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=43A28IUc9yobINr/bODsOGBz+QQazwwBp3iim/yHKCM=;
        b=Jr4twYNEOeLNUId7TXa1OCOlSl9rE6rx069vbMvObdsfCL8IOoCIAHbccjhvZGpjEo
         o5AP0XWRFk67BSV6LdLQlF5/mr/W5Hj8UbRyv98H4G79faDc8xlG67ypY3NpiYXwqLrw
         uRhXYZD/NEbBYDzIgTJA9EYS9C2B5TvzXiN1KuS54V5nSIpbZ4CHubBOsjDIpUP6N9DH
         wCk4D8f4eKawaxFzqMOwREX3S7yjVcYhE8HSqoq1otZK591f3JZypuALR1FzP7vhIKiH
         fMHZR2BqMqL5Evk88oARzkq9SmWgxqhdOf3GPc1LRlIVR5PXrXEv0nCYhA0Xw/wmB+Ii
         zs5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903946; x=1797508746;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43A28IUc9yobINr/bODsOGBz+QQazwwBp3iim/yHKCM=;
        b=jifyXRv52qz9iqDuAnPsLSFicgWkLnp1aBVR5+4xKu2B/ZxPasb2qwD+944/VTXzpg
         oLWQif86pzZflqOc9aN53TdOZVhbzZgHbJf3rJ9LvJCCC6gB+StTHgz4/9z82Iy5KsyN
         B/g9dq50wyY6RXZ/8nUAl/hAm5Kv8YqwzAJIufJHDHAzV1vFcVEme1/EfyySmKyvZo57
         a2dQVYKOjZykvUZhDy7DMDzQV3CuUOmFaisI+0NXmsZhSb1hGaOabIq8GxV0pZvtMgR0
         lgKKbhUNjhYxABr7Ry8S3AsPUulvyh8wsUQCR9vRjCShlvxXet6XRqcUfsoJY5sqjF/+
         /n7g==
X-Gm-Message-State: APuU4Z9PFBb5c0D7Hx5mOosOYr+7iob1WV0hgQOTLBSkiTYjrkqdeLAY
	1GahdX+LiIPvrZjzcLACjsfoY3CfChVc5NiLAMvUWsRQmVRy2J15GPVUroeuS0BgU12pm4/j+m5
	JNvNt
X-Gm-Gg: AZFdTZfl4DOijX415J+S/Ffr2QI3nktQCqy0SFcvdQsNH4kCadzh2u+f1GLck2umU7r
	o7pePvhv73wv8kn2NFaWf5TkBL7Z1c/h6R4fbvLid71eVwrffUy641raCslV+CFLh9g4y9tKmcn
	sm/oHjpsmlvCtuc8Nau1g3Dl8089+QAIxjfRUGvNUqrbnNrLZIP3SBvad7gXrIjau1xXETfJLVW
	S/oEaCFk7RhLJdZ0oqOAPJg1/1fvRZ5ZwCIDrHhdl5ltd9MRJurH+/cKekg01EW/y0NmhwcxAB2
	MSvbO1JxC2wW3kD4T6zAYukm7A6y4rqT5cN/gE8XL5MHq0+HlJNEsUd6fydOtnVWVFx8yq3IeXr
	pGR0i0X1ulDK69d++Jw6ht2bJULuNQaWWH1Pw2p4rVrs1gRFefni8I32xNGrDx9Euvi2W+MPaiH
	4aT5L82fLZJQeFqueC9Yf+iVtuL7CKn/Tf9X11JoCdLB4PR11cYx1BdXKj7uevVSAZSCrTHXX6t
	7OIZVsmKH1Lof82SiA9FxI+xnBYZU9PwBiSvwdiMFQZWqxWYI7btAFvsbe3qfiv13J/SxdA0nQ2
	BlaAj9IJBdeCXnJQDQcOyg==
X-Received: by 2002:a05:701a:ccd8:20b0:159:2c6d:fcc3 with SMTP id a92af1059eb24-1b5fe86a6a7mr4499985c88.33.1796903946043;
        Thu, 10 Dec 2026 03:59:06 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm17378905c88.15.2026.12.10.03.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:59:05 -0800 (PST)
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
Subject: [REGRESSION] stable-rc/linux-6.12.y: (build)variable has incomplete
 type
 'struct cb_notify_lock_args' in fs/nfs...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 11:59:05 -0000
Message-ID: <179690394490.33866.15475826761490448730@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.12.y:

---
variable has incomplete type 'struct cb_notify_lock_args' in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:30: error: variable has incomplete type 'struct cb_notify_lock_args'
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7283:10: note: forward declaration of 'struct cb_notify_lock_args'
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7287:19: error: no member named 'cl_lock_waitq' in 'struct nfs_client'
 7287 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                            ~~~  ^
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:a4f78c0e416f2b10a49c0c5495efe4b5b928b614
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  4255f8c24fb38a29268194af2245a63fe34a0885

# Builds where the incident occurred:

## x86_64_defconfig on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a83991849c4b872e66f7e

## x86_64_defconfig+kselftest+x86-board on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a83a11849c4b872e66f86

#kernelci issue maestro:a4f78c0e416f2b10a49c0c5495efe4b5b928b614

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
