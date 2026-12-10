Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900348;
	b=SkRQdHdWyZbaUmEi1SqVa/E2YV+1kVkQzsVB3Y8GWkSvAO4R0574rbb8Iy2mb4kXJK95
	 LL75GeEdccdc8/P9h0hUeUwy8EkT2tFJMjY3vokVdmjWgfhV7qT1ZLfKNvx3LWXPrjFMw
	 cjOxA8ICj4i0OC3mHIYK/LefFpECekwTuM2n0W99IKWTRFBc86x5203KBEs7fjQKujRlr
	 +bFVgZ3avkWVLXsDuJFvldSoVhu7VJ4ro8T5PU0oGD7PpVb8oQ12qoFi+IJtVIhW6MVeH
	 U37BfaEbGCtSiMgFd9a2hWiLosSFoAvouVJRh37a7HvoxTh+JDU54eeU2eGemV4672w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=DDZIMhkG8Nwapmm9b2Ueu8z+ttKi9sC5bSii/G9lc1U=;
	b=b2LxsGCa/TKaAH4dD1Vy5yadsQRxo4+KwZtCzUp69OaQ5qp+3IAdYGWOYUYdPlssRzT6
	 EuGvS7WbH6tjsmXEfDKlxBkLFKM8WUdNy8dgri6epzuMkIAXySa8ckSVF3s7FaYpeM0sY
	 3LvsZTUJRbl7LC/CsGHmK+I9renjyrDKzoquDC6at5iGU7kK6wTTe8Z/kd0flKAGmrz4l
	 zbYRCZUvLtXk2y4HdGFaZW6szu1RJcIjBiMcKqinYjGypuc3y1E7wR9wgtYIYM61h4FeD
	 +K7OQsVQEv+MBX9G3qEsNr1/knLSsFF+ZZWXyRrEV8cFcHDfge2FvR0gtSlmyCZ4NEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=hH3XNvjJ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24277606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24277606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=hH3XNvjJ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso3855834eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796900347; x=1797505147; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DDZIMhkG8Nwapmm9b2Ueu8z+ttKi9sC5bSii/G9lc1U=;
        b=hH3XNvjJqmJKka/G5eDPX8sZ0ZN0epdJZa1a4UR2o/2e2msnxrDsjY9Zo5TwuUoJIn
         fh52LU/f+PGAIakfMWAtMAOXxRsKetuaqYJ2PDyVz+efH1h6QYQ0cAVtHHJumHsGJcf8
         6AK1Dk2JCgoN35h+tacqizUGz4WL1OF+KE4C5E4n5C8JlqZEHy3ulay/q/HrRuKdahUw
         8MCFeNValGPY4SE0UdoP+v+Kv4BF3tcQY7A9tS0UyNmVhWhm2JS4skmqNU9TrSfcjpcq
         dZGJZ+jz2HYVBmclzdAqyYK0cHRjZmfZE0QC5ym8pCzQnL1/MUBQWeZCY6CLH7KrpmBk
         opIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900347; x=1797505147;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDZIMhkG8Nwapmm9b2Ueu8z+ttKi9sC5bSii/G9lc1U=;
        b=16GDaIxW6MqC9zaPECQ4aQalwV4PubioRkr/8HW/1ATjwiH9/QZKfzmxTCzMG7FOqr
         eo8hX7n87Ptw7Ia8Ki3P1Hbs7MLn7dVZKkCAoZX8lGQ2NE1K47HjeZba1fgLj/aYUkee
         X32RhsNsC8UCpoYxLvBOjfpgEl7BsxDwEmJ13wDW3TrPxqleLTlmNMxQLE4nOizMe0F4
         ToB3JwEtlXRni7o8IyxY0vW4WKx53KnQvTpNZUuMkSuNTbw0T49THpONleGhZZzTYJIO
         u7Zs2CQxu6w7NJxgH1Js7OUbC+kKTKno24j69qRzCa3BDW9nrTTsz6ag+0qI9jyr2TEI
         OapA==
X-Gm-Message-State: AB4q+uGE93nxLLdKztaNDUSPYOU4/tRqVnkT2G9zW7wv4hhfSNURsjdq
	3SLAoJjJHQkEc5hNWRCaKtDGh8UxafEZoRU+WQZ84TonePm5tJO05dU17q3nbyNpmxc=
X-Gm-Gg: AZFdTZdDYss1EuiKCy1Gx4q99rKaytJtGr60h0NwPSmfCrPBT0mGXw4xnxWMHj6xSsv
	ToxRudvZVD81fLrWs2ZZGC0cOejjnrD8MKzCLmkJ4kUvpaYo57zoAE8/juMz9Sm4KkBpGCpKn4L
	Hi4boJoaNdxuncg0BVCMTGKod8fqaP/N4lVJMPw32xqSEUuWsd39sDO/IUsgekkRssJpOwEIma/
	iatPKIEvC3zTz4bSmucPSYxxl6SIxkmET+a2jCM93hjQ8QfElb5WrVuSRlEd1xWL9voZLIr7EBu
	IKOWSJ63pCN4Mj9uPkjeJWIQsJGBDzYlTi64/M5CjWGkYnRCpmFZ5/A+2TzxigxlfrLeF33BygB
	Puw2S3/xf60mQ/R+FrIGGuNBRURvWyw138YPaOuhcZToZrTiGltTk7rOv5yjOy9NTNtUATS4TFj
	FMHwKfkF4TjjDZEPsAEFK0k5v9R7BWKLNJjN7RwUnds2mPY8O1XEr6lHVLJL2Mf3cTQ1DM8WBOo
	aaX7PmCMDOro57DRjLvkKprBde+++y9O/1r3AR14tiHD8chqwKOwtm4nA92S/ZQPNf8QaB6ljQG
	Zj8ZYMkWNVkF9vRXfZ6V/Q==
X-Received: by 2002:a05:7300:2392:b0:387:4726:abb3 with SMTP id 5a478bee46e88-389bc5c9f1amr7615594eec.29.1796900347190;
        Thu, 10 Dec 2026 02:59:07 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm21834022eec.29.2026.12.10.02.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:59:06 -0800 (PST)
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
Subject: [REGRESSION] stable-rc/linux-6.1.y: (build)variable has incomplete
 type
 'struct cb_notify_lock_args' in fs/nfs...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 10:59:06 -0000
Message-ID: <179690034601.31678.17988158522869346412@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
variable has incomplete type 'struct cb_notify_lock_args' in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/fs/nfs/nfs4proc.c:7115:30: error: variable has incomplete type 'struct cb_notify_lock_args'
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7115:10: note: forward declaration of 'struct cb_notify_lock_args'
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7119:19: error: no member named 'cl_lock_waitq' in 'struct nfs_client'
 7119 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                            ~~~  ^
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:3cfc8a3a8298ca85f88cb0bbbab68bea0b06c075
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  d3d62e781f1df74888dd00bea0eb52b4e6923f84

# Builds where the incident occurred:

## x86_64_defconfig on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a821a1849c4b872e6697f

#kernelci issue maestro:3cfc8a3a8298ca85f88cb0bbbab68bea0b06c075

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
