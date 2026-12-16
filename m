Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433158;
	b=uGaSdvIwtiM90TA9atxNCHWefbsLjJCvw2dk915XM6xXM+rD1PdmU1DO3z84ykqWy2aw
	 hB4eVyom0IXDU5URIZ0Tab3/BE6nlunTERoGejug2LT6A6OavSVCPQHXaWQRRJoWxFqv7
	 61F+fCburRYhpECHERQHBTy71ftK81k2Aav0o1NlWevF6+dwPco+xDOXQnPdRVsN4o2WA
	 lBzlHi4IL+T0cm+FXepv7Bi4eqM2gs6QOGygq8x1TNromOl2FKya9ESDC69VMWh0OCBPF
	 vjQGqUWdb1V4Akac11Se5X2nd+9J6SQyDr/meI+iDh4YcfbACXunTUCledsRob3fWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=LOb4boRXSd26d3Fh4di8qSSnOCpdePPRheQZpUORmW8=;
	b=eaixqzuPmmDoDtYJifux/H0TCyhGeTomKEF5FOz2J4dvTvlU2EC/RG9QUjKdVXDEPTEz
	 R2w8rja+knoGz3pqVLcebQMSOqr9XJoueEm0YHkRs+UeyVrCObqjhoG4YYg4HKmp9ivuA
	 /sRceNSuBJTKWPM+4IQpR6Ibj7H0yZQmoCYGekT8dndpAFYlJzxNx+OJRyU+0jrrVOsbb
	 nrZt0hDwuTFyJPiHlVP3rU2/Z7kOtcG/SKhA3bMIwh11u1qLcqOwKcvVheCNm9MROndJ6
	 UG0KVdrAlIhUs0I+v/eLkDidd9T2imgtB/OBvOWAAkxxiHtsGzMU/fhD17je5+n4/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ZubXExaX;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9190E606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9190E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ZubXExaX
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3726586eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433157; x=1798037957; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LOb4boRXSd26d3Fh4di8qSSnOCpdePPRheQZpUORmW8=;
        b=ZubXExaXC72Np6ggQvcVpMj7wCceFb8wCckhKljyqNZvM0uXMeYdo5DbuWx/L08AoX
         cWbhKBE8gKmwEzJR7q1s23xIfKcWokMJTCTY4t8GrfABd26NHO/mhGZ4DengnRjV1nEX
         M/n2IUD8jH9e5yadLZtd8TeFp4VTyo10L8Px7lUXo6ygU+WYyiDKP4BThoLP4A9RYwAl
         81quVEMq/JwJ5qc3WqNwUfNw4XdQgVr3AJ4BtmesqxJaPGba7fqwQ67h4R12iW3A0YZd
         J0hJgzIE6b7/WvTr2dujZf+iV1mywq6aNGFbYGyxc4ttTkKXHuWYZSsruWCAfTzp8LKd
         ResA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433157; x=1798037957;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOb4boRXSd26d3Fh4di8qSSnOCpdePPRheQZpUORmW8=;
        b=hLCuFC3WxcEr7SkSIT66zWR3scecES8o9Z3+NBGugXEnc5tdgfAOMRUF9c1oD0Tnei
         bCSx2cjBHWH4Q7N3i7QmfDZyf2KSvNB8TrM4MCOwC+bXRutwJkwqA2FLMuDhRvma8VPt
         zyx5PkJP4ADFCchiSPO0VaRTARAT8m2IHR3rTJ9a/+XjpHLTzeNVSJBBwPi/i4LKo+C2
         XleKBsxnNZ4IRiw8BybUrKhrg7Qj9V4758lO1VwjNeVdeWczKd2llO7oWOQy34/a5WgW
         ue1Gcx869UJP2Uv9XQUp90/SC0Y/I+alBuBZkUzrpt0VVhAm0Ly4MsaaYsow3ZoAv8jo
         t4dA==
X-Gm-Message-State: AB4q+uGICvAO0Wdt3LzqFTKqD3IRpbCGgoeWIAG31QS+SQi4Fkq05C6u
	dO3Z+38UVd+zhEo9jbSBf7XeByDQqqDH1TBUE3FtF3ZZAPZkSEx75IKCC141opT2iGd5J3j+iKp
	rdQAC
X-Gm-Gg: AZFdTZcXm2e5A4D9QYNTPQK/pdXw+ZWHGWy/2djlClJ1Krfm2MG1N9B7gwDhsq3DeLw
	UuXHK6zPpOROVI7j5B/Wwe/A2eTnYMhMgIInxA8w3npgmxlwsrMxtFQLvTMeQiwDuzWzXWr/vbk
	633qMCwqB8GrrKpubmTbkq6C9UQPViuHT35v/j9xo6r/cuWkqbW88Qm95Nh2p8LAjxzUgU87K4Y
	YO8zGwPPBlkuKYbepp0paM5jRM/U9tUgxoFYrsk6OsGOUvO8X6RFlrAvtORDYOECNsMFJ+XN3U/
	oMgNXptmNoRjutxU70/m2Hvc1IZYC+fsDCpPrBpPVdr9/FSxxhJpk+rAHrovNCzoQU4nKl+MfYw
	YRPlEnHYWQsD6PpDDWMkGuj0s2PxPJ+HuE/z+4dhoyihX+LESnPVlfF41kZZpWE28VipcgkQ+k5
	CfBSETX1I+x7HkPo8yvxtLeFlnWgaVPf1ttNeJochKNOMxzioIPDz8CBbVfN/u209XVdaAgis4k
	qUDlOzv6ePUaDxlhCvmKU0uYV5GDbWPcE2Y7s3Y3e4zCl/2pIK7MSidICXyYu/fMKQzB8qTazN4
	sbaOo7BovD2AR7oaRcBJfvZKAOoUDx9u+kBD+SEJt5w=
X-Received: by 2002:a05:693c:2212:10b0:387:3dd4:e79 with SMTP id 5a478bee46e88-38a54445c92mr2918161eec.26.1797433156561;
        Wed, 16 Dec 2026 06:59:16 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm12824374eec.6.2026.12.16.06.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:16 -0800 (PST)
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
 =?utf-8?b?W1JFR1JFU1NJT05dIHN0YWJsZS1yYy9saW51eC02LjEueTogKGJ1aWxkKWRyaXZl?=
 =?utf-8?b?cnMvbW1jL2NvcmUvcXVpcmtzLmg6MTgwOjE5OiBlcnJvcjog4oCYTU1DX1FVSVJL?=
 =?utf-8?b?X0ZJWEVEX1NFQ1VSRV9FUi4uLg==?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:16 -0000
Message-ID: <179743315567.312299.12917512768754960491@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
drivers/mmc/core/quirks.h:180:19: error: ‘MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME’ undeclared here (not in a function) in drivers/mmc/core/mmc.o (drivers/mmc/core/mmc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
In file included from drivers/mmc/core/mmc.c:23:
drivers/mmc/core/quirks.h:180:19: error: ‘MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME’ undeclared here (not in a function)
  180 |                   MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
drivers/mmc/core/card.h:113:26: note: in definition of macro ‘_FIXUP_EXT’
  113 |                 .data = (_data),                        \
      |                          ^~~~~
drivers/mmc/core/card.h:125:9: note: in expansion of macro ‘MMC_FIXUP_REV’
  125 |         MMC_FIXUP_REV(_name, _manfid, _oemid, 0, -1ull, _fixup, _data,  \
      |         ^~~~~~~~~~~~~
drivers/mmc/core/quirks.h:179:9: note: in expansion of macro ‘MMC_FIXUP’
  179 |         MMC_FIXUP("IS128G", CID_MANFID_ISSI, CID_OEMID_ANY, add_quirk_mmc,
      |         ^~~~~~~~~
  CC      drivers/cpuidle/dt_idle_genpd.o

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:cbd964f8e43a8f685d2e1897ac4544949361c539
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  b864fa88a6c5397e2eb4bd565dc9f0f98385a57f

# Builds where the incident occurred:

## 32r2el_defconfig on (mips):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-mips-32r2el_defconfig-6b2298781849c4b8723076c2/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2298781849c4b8723076c2

## defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y on (arm64):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-arm64-chromebook-6b2298041849c4b872304a47/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2298041849c4b872304a47

## defconfig+netdev+nfs-root-boot on (arm64):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-arm64-nfsboot-6b22984b1849c4b872307681/.config
- dashboard: https://d.kernelci.org/build/maestro:6b22984b1849c4b872307681

## defconfig+netdev+nfs-root-boot+kselftest on (arm64):
- compiler: gcc-15
- config: https://files.kernelci.org/kbuild-gcc-15-arm64-nfsboot-6b22984f1849c4b87230768d/.config
- dashboard: https://d.kernelci.org/build/maestro:6b22984f1849c4b87230768d

## defconfig+netdev+nfs-root-boot+ltp+crypto+ima on (arm64):
- compiler: gcc-15
- config: https://files.kernelci.org/kbuild-gcc-15-arm64-nfsboot-ltp-6b2298531849c4b872307692/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2298531849c4b872307692

#kernelci issue maestro:cbd964f8e43a8f685d2e1897ac4544949361c539

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
