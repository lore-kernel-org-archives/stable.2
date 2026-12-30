Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654120;
	b=yE6ulyHS1UpCB114ZQJ6BQ9aSW3cZ5vDUQoZqgr5MjPVk0hyHE7h1s/phMzvoW1+g7PK
	 UBVttt/M5B3KZDDPBsGRXXGXzRJPcsf4Ko4DeEUcQKQz1VTRnSeQTNUe+IozEiUnlk8Jj
	 G1fU90SjmSIoEnb6mkl/oXLr95iJoY+aFtm46fWQpZwpXXtY0uDXQo5sh1NK4jrk1Fbla
	 AGGJiv4fY3LL4a1CLr7OngzXabjS/08PIVAvh89lTuS9C8XssAyU/Gkyjfquz7ofAA8FO
	 GP1iTV+CIh1+U3G4wELSDnjxEZWNdxiIUucR2u9pbMHL5Vy0pgHdBB7rEtdON2zfiWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654120;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RRpjSKlTeMPUctwwuMiWS8oPDzIXiZePchjY97pCj6U=;
	b=dlr8GxEuVmWpD2/paouISyL3OZP81Y+ua32dBpfrZ2WRbNWhyj0gLzZYJKt1zR66EACK
	 kiypdMtkYWE8G0vmcrl58heFCQWRWFf1TXBYELAzliyi1GVuffk24mp7XO4rbl9YL+9aK
	 W4OEqPcbzkHOlbUOlMlOTQ6r/SLXRR9MiI+cSZYbr91RoTMYB8pR3Ofl2ybu50dPdZO0g
	 lQzCqbWigCxCFqVUHcjqjQcUr4VPT7noOGBKs6ZrGMfp9o96ZDTVZLheGX0RVXCm9sAae
	 C9mN2odJOX3M7b1SRjSrnV62oh7+ty1BStiiQeiy+mdVkxm3DCWMztNVS1bfEvwYF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=hFnQCCXd;
	arc=none smtp.remote-ip=178.154.239.200
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net [178.154.239.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FEA606A683;
	Wed, 30 Dec 2026 18:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FEA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=hFnQCCXd
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 1868280F86;
	Wed, 30 Dec 2026 21:08:31 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id T8sGxH5UnqM0-cqZtLCHg;
	Wed, 30 Dec 2026 21:08:30 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1798654110;
	bh=RRpjSKlTeMPUctwwuMiWS8oPDzIXiZePchjY97pCj6U=;
	h=Cc:To:Message-Id:Date:Subject:From;
	b=hFnQCCXdiy8ocfX0v24zxT0RZMlYkgzInnJH8nb5YV5G9iv0LxeIARGHEsGzfelk6
	 cyTphVNwZmzK/iEjCxVU+HPuxFjmvryRF2uaTBAXVJbtc/rdtay4btyDpplNywNnSK
	 36AfEEOqmb1HB/+Sn1zUdbZ90sibBMbZk4iR3NiE=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: [PATCH 6.12 0/2] selftests: net: Restore traceroute failure and
 skip handling on 6.12.y
Date: Wed, 30 Dec 2026 21:08:18 +0300
Message-Id: <20261230-b4-stable-6-12-selftests-traceroute-v1-0-356510d8a726@yandex-team.ru>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCMBAAv1L27Eqy1oB+RTwkm61GSivZrQilf
 zfqceYws4JKLaJw7lao8ipa5qmB33XA9zjdBEtuDOQoeDo4TD2qxTQKBvSEKuNgoqZoNbLUeTF
 BZu4p5mMO7gSt9KwylPfvcoGw9wTXv9UlPYTtO4Bt+wD28Yo7jQAAAA==
X-Change-ID: 20261230-b4-stable-6-12-selftests-traceroute-ccc42ad5d609
To: stable@vger.kernel.org
Cc: Petr Machata <petrm@nvidia.com>, Ido Schimmel <idosch@nvidia.com>, 
 netdev@vger.kernel.org, Amit Cohen <amcohen@nvidia.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Jakub Kicinski <kuba@kernel.org>, 
 Mikhail Rudenko <xyzzy@yandex-team.ru>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Paolo Abeni <pabeni@redhat.com>
X-Mailer: b4 0.15.2

Please apply the two attached backports to 6.12.y. Without them,
traceroute.sh can report success when a probe fails.

Already backported in Linux 6.12.58

  selftests: traceroute: Use require_command()
  upstream 47efbac9b768 -> 6.12.y 51d35366f917

  selftests: traceroute: Return correct value on failure
  upstream c068ba9d3ded -> 6.12.y 317d3bbc2222

The script now calls require_command() to skip the test if a tool is
missing and check_err() to record failed probes. On 6.12.y both helpers
are still in forwarding/lib.sh, but traceroute.sh loads net/lib.sh.

Running the imports and helper calls from traceroute.sh in isolation
on 6.12.124 reproduced these Bash errors.

  traceroute.sh: line 280: require_command: command not found
  traceroute.sh: line 190: check_err: command not found

Missing upstream prerequisites for 6.12.y, in application order

  1. upstream af76b4431818cf7a73cf0ec19465ad3b01cdb159
     selftests: net: lib: Move checks from forwarding/lib.sh here

  2. upstream f802f172d78b8b96dcd1832dc7c8da8ee9dcbc29
     selftests: forwarding: lib: Move require_command to net, generalize

Patch 1 moves check_err() and its related helpers into net/lib.sh.
Patch 2 makes require_command() available there too. Only the placement
of the helpers differs from upstream. Both commits are in v6.18.

In a focused shell test, the missing check_err left RET at zero after
a forced failure. log_test printed [ OK ] and EXIT_STATUS stayed zero.
With both patches, the same failure reports [FAIL] with status 1 and
a missing traceroute6 reports [SKIP] with status 4.

---
Petr Machata (2):
      selftests: net: lib: Move checks from forwarding/lib.sh here
      selftests: forwarding: lib: Move require_command to net, generalize

 tools/testing/selftests/net/forwarding/lib.sh | 83 ------------------------
 tools/testing/selftests/net/lib.sh            | 92 +++++++++++++++++++++++++++
 2 files changed, 92 insertions(+), 83 deletions(-)
---
base-commit: 09a2004a91529cb0d1d87b7b0b10c9c344595113
change-id: 20261230-b4-stable-6-12-selftests-traceroute-ccc42ad5d609

Best regards,
--  
Mikhail Rudenko <xyzzy@yandex-team.ru>

