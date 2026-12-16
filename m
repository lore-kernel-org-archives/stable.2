Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436747;
	b=jVPTqqF8WviKbxAriVE/62Rc+s3dj8otQxuk0ZEgJO1x9GLvvhRsl5ztrVqKkAAHht8j
	 /51Gfd/FR//RtiKFJgE4f6uDhtq32TjKKCvOOKJCfMD29VKicJUTgO9zHDdNWwF4DODNY
	 AeTcBWLuyXIEUDUCFsbKMrLvmDqJACTWuPBIUPUGGacz0o4QsHmzfUm+UanHnW6vsfxQV
	 p9xbslJEiG/xZlo7t9+/Y2EL+tiWmMS/BK4YQn1Pg3PwsU4jal3W3i7Y625w2NXUUY3tR
	 4oFXxkCR8ZTp4E9WTfvF2hFTOAaEpOpNkI2BsQ26MSsTNGDZvWSwUquC6AJr+slVN+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=42FVQI6NyUKMXGJh06IS62PDIgczrYqCTXNSWEx2tgo=;
	b=sj1yP8Tvq7GLckToq05sIU/Rr64idj+xHlL+BPxvfGDyz57x+5FX/NfDzKbI5H6FcP6K
	 ceGapD48ZFsryAReAiBVHjpYJucFGF5Ey6REHf3hhKpwU0Ck3x+TU+V1WrpOmOqgZOsA3
	 81w9fjdfGWmYsV9qe8i3kzc3Ib/9LRECGTNOeKgc8hdbATooZxxm5gOsPUTFKE34I7IYX
	 6ScK8jgBnZxx0WyZMf7iJX/bcpriZn6sy4GdonurUAQL4rDxYR2PR5iLWmAm8oVKmsdwV
	 +G42C+IULP44yWjmakVjVbzK9jmzQSiRInQ2r+q8TJJb+IrhtTndpUHNHmX51j2OtPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XhdtFxxb;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C8F606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C8F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XhdtFxxb
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso200834eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797436746; x=1798041546; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=42FVQI6NyUKMXGJh06IS62PDIgczrYqCTXNSWEx2tgo=;
        b=XhdtFxxbCUmhE510fxflrBpwGSShhdWZIeQkKr3vQiDx7bZPK9zsCGtQiGU2Pu5HwI
         XoqITyNvD6WH7JJouSvZg9vkrocezpMpBtTvbyFbeL0AZwRJBzdFzX51Ps0Vsty5qgZA
         ZsbVIKn9t+a2uIZ8ZWA9AFZK9lO2FIYJuiM6QbVH1KXan4kOUNp8iEAr92fYDl5VBOpA
         N+ACd6Yyyaw+5mWboGQiWPxQ7EeHIuqiwbt6NL1cXcGzHysSqwUbEilTeZ0adhlaX3d8
         sdnZTakm62BqeW0rmHrhLSSEE4DsyZk6Eu9tLoCZ/VLIazlMjREQ+8WGybmz37sqd2eJ
         B2Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436746; x=1798041546;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42FVQI6NyUKMXGJh06IS62PDIgczrYqCTXNSWEx2tgo=;
        b=qP3feSnzupMx9Eh1Njk2jOlB3ZTHkWjkOvqLCCkwwcinK+70QOCG4ATNX/bK5bzSrz
         H4W28Ams2y79u9REF/pvpYHu3fY/r2UNTP6uYTeWFqiOwXojH/5016lUHu+3Ad4XXYAw
         WcEsz34GRWQa6XLAyAuVG4sJ+XwqV8SbMrTZ57HO+kxlh67YZMdJ/ObOUv2NIoFhY9fX
         f82PdECBGIta4Mrm6ZKvidkmEymz1+wc8668VPJslnHvpurQ3K+SJ6zlO1kjwoli5I2O
         3yk1tocpeWUtqGBG74tlX8KX5LPgGQDUv08shh87QHhQF+rPLViExP261CDLs/BDhlao
         dUYw==
X-Gm-Message-State: AB4q+uF2gq89m869HvTI6ZGEr0L7K64zSbW9v57y86P0iD9HryA5nn0w
	Z2hB5MhfesRthhb87VNjbneizRNwOHrrSfaRyUIfSEoxXfZVSYsuSJk5vxjBQI8xYmQ=
X-Gm-Gg: AZFdTZe4GISylO9BetablfcS1ChyU/UqXR8FfZXIx4gqy44Ek0JgcWZtR15dgAVV+QX
	1r4DHXD6Qd5CPXnEOV8YP7QVsZB5qnRf1gGgCioRkSIqr6wgqPQMPHKIhZBNo4Nxy16Pz6aFVwC
	2KV/Y0H3yYFeDeJdl6QzglpP6iw1LduSr+FMAkE7nF9ownI1ZyKyf89W0ZXQgghi7MSop/h+aWV
	HFXbRRKiK6156qTWuW76V3pOizOOpwWj7F2Mdf9Ubm5anDjcOVb0X5aW1E9TABBJ8cchR8ouKnz
	YmytG2HwU0aMd2kM8AM5+Fsk4ewfLO55rBdIA19TYYyoQEE5XKIL6uay1bRfgWniEsdKW58hC0D
	oGeUTj/Ap2ZRcfsk/5Z2DYrmeA9MBTsxw26pwcZ+ElSNQs5iwupepVdo5GtMQ0UU1I8o69hEVRu
	LMzxUa6kGW/F8UClj5Pwp13634F4quIw/QQhipSptE6ssRVr8DO9GPCSKErbd+FB3+QKEvk2cb3
	6lkEsWSY5SMH3NxFz1Wh5bAO38s3aUtHfnEaATqx4zZP5XRpVg4U3rhDTC8zE29YaN/vC0QV16o
	gjf7v/eGFtiodZJF/knZM8iC4Sr5gjpwhBbKC5AUICw=
X-Received: by 2002:a05:693c:2298:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a6578d116mr606813eec.3.1797436746155;
        Wed, 16 Dec 2026 07:59:06 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm13129138eec.6.2026.12.16.07.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:05 -0800 (PST)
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
Subject: [REGRESSION] stable-rc/linux-6.1.y: (build)call to undeclared
 function
 'SERVER_IS_CHAN'; ISO C99 and later do ...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 15:59:05 -0000
Message-ID: <179743674488.314544.7121649646749260052@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
call to undeclared function 'SERVER_IS_CHAN'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration] in fs/smb/client/smb2ops.o (fs/smb/client/smb2ops.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
fs/smb/client/smb2ops.c:4531:6: error: call to undeclared function 'SERVER_IS_CHAN'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 4531 |         if (SERVER_IS_CHAN(server))
      |             ^
fs/smb/client/smb2ops.c:4546:3: error: call to undeclared function 'trace_smb3_ses_not_found'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 4546 |                 trace_smb3_ses_not_found(ses_id);
      |                 ^
fs/smb/client/smb2ops.c:4546:3: note: did you mean 'trace_smb3_lease_not_found'?
fs/smb/client/trace.h:930:1: note: 'trace_smb3_lease_not_found' declared here
  930 | DEFINE_SMB3_LEASE_DONE_EVENT(lease_not_found);
      | ^
fs/smb/client/trace.h:920:51: note: expanded from macro 'DEFINE_SMB3_LEASE_DONE_EVENT'
  920 | #define DEFINE_SMB3_LEASE_DONE_EVENT(name)        \
      |                                                   ^
./include/linux/tracepoint.h:539:2: note: expanded from macro '\
DEFINE_EVENT'
  539 |         DECLARE_TRACE(name, PARAMS(proto), PARAMS(args))
      |         ^
./include/linux/tracepoint.h:416:2: note: expanded from macro 'DECLARE_TRACE'
  416 |         __DECLARE_TRACE(name, PARAMS(proto), PARAMS(args),              \
      |         ^
./include/linux/tracepoint.h:244:21: note: expanded from macro '__DECLARE_TRACE'
  244 |         static inline void trace_##name(proto)                          \
      |                            ^
<scratch space>:74:1: note: expanded from here
   74 | trace_smb3_lease_not_found
      | ^
  CC [M]  sound/usb/usx2y/usX2Yhwdep.o
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:4783eaccf1900108a9b21fd37a9e534231724cac
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  b864fa88a6c5397e2eb4bd565dc9f0f98385a57f

# Builds where the incident occurred:

## defconfig+allmodconfig on (arm64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22980b1849c4b872304a54

## defconfig+allmodconfig+CONFIG_FRAME_WARN=2048 on (arm):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298081849c4b872304a50

## i386_defconfig+allmodconfig+CONFIG_FRAME_WARN=2048 on (i386):
- compiler: clang-21
- config: https://files.kernelci.org/kbuild-clang-21-i386-allmodconfig-6b2298671849c4b8723076a9/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2298671849c4b8723076a9

## x86_64_defconfig+allmodconfig on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298131849c4b872304a7a

#kernelci issue maestro:4783eaccf1900108a9b21fd37a9e534231724cac

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
