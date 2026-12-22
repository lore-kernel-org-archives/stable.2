Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970815;
	b=n0vuWrur/ahAbbYfRAR/6T5Ez2bMBPWKnNCo2wr8eDoDZ6XF4b9g1AA0TfG0huefwrZv
	 mGYO1Il9QFkPMDbAymafSAhqAP9q++74z3gOqWLgYyTfDUoEqbkvmtevu6A67H1Gwj1pY
	 pAblA0kfv7hrxtVRxt/8mFdLtFk4x9k0fqrAIQTDetWN76Vg3T3Fi6WE2c4I8bqwfJWaA
	 HKvPy9k8mh/NH0RbKZ0dCTujehvzbEtUCZA8EA/UTV1PDPuY2jDmO/AOX1XbG2frXm/7q
	 AkeiWVEDAErYA0bHkxhFCJFFLSuZx6Y1xr32YINyVdAI9Cwf613iyx1GinfPhgdCQHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
	b=zemfbfrO+0MDX9U+Z8aZkx9ah3oIyKGweCd67ykroxVrJ94KlUVVlbpzbNZIIgbhxO/w
	 NSq+xVBDs2TDWigNIWe4L/rNJnQwWQg8bd5snF1pQhXFWeigu0gWqTFD0Sz1D1ftWrhlP
	 OfoyygkTM8CrWURApd+vGxhJLAAYonJYA5oVVk8F+jcXIWN/f48mEUrjSXXHjRCgEvQx+
	 60QPXfEXmQJGw4/2xNoUGpnPfsZyW40vzQW0Rj3RPu4sy0m7zwfy4HSnbNScnJ5BFjbhv
	 8NQGVW7bRtQpGLnzqVR4iYDYKEhRy1KrBu2E6tNyopf3A6MEwOrneQbIatFeFNv5Bhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJY0jevO;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C9F606A33C
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C9F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJY0jevO
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so1254012d50.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970814; x=1798575614; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
        b=RJY0jevOHhFC6Vj/jqA4KFV3M9YyJQe83EaWga50CRNhcS0xabL17p/5KP4uuOA7EW
         em9Ou54/9r9lFYoCW2aQsUG31lqEq5mdMG+wIXUNspN1icSRFh+xNw+MRGfQ+BPFQPKb
         ZhW1U76e7PlrCoMFayf/pWVRKHHYsXQOl9qNOME5tcIgw0IRzRyaYJkqN1DDKaGKdNts
         hH3rf4K81AUhuxdBDkVNzQB27LUcsFyAGCxL9e/cxDimtf+Vto8BIN96adJPLpNmtOCN
         wpjvlRk2KHwsUCPKlHjPWnMboHYX1PaQeJfYAkM8khFr8PZsnp5c9HnO+gwkjfuOyF5I
         Zm8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970814; x=1798575614;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
        b=U8ULoWlEIuvlO1Lvn8DohB6RsXYFuZqehOS6k2ZUV5ozIh/OC0MwlIyoS4tFgVSpc7
         cDTIJH6AeZtYtIt5KFenAk5ao/B3iYO5A7IiQxBaV+e56YL/fDvUmAult0ZqWP3oISob
         uTGFtTzAuDBU25Y6drSsTJrgNMu/zSSg7wPSgY514xaP016wgZYiQqbK/D8d9j7Pzw9m
         N1pRsW58tN2CJRYOIsALsn+7H+ki0qO6JlEEhWoJVJIO4EBA9GUHCfzY1+79Q4GW9Y8H
         wWJI7mTrQ3IjZuFMwNW+7ZbhmttixGlAKhJvzjfr8uA8YCeHrTnshVITI74a/skVVC7w
         b9ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFkeT5QdaxrH7WOloS3BBLRU7z9a9ww7LUzlm6+WSQTAGiRtF+GCXiKI3h8VrWhrncMkteMsp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEzIFR+Dc1AYQD3cBVdFQaM1jJVADhUrcexUKmPW/uecDq29fT
	LkudPTAcyhL2YdWe/Z0kth6e8bQLOT+itKIqcPI+ILJhr//NXhFkVT7L
X-Gm-Gg: AZFdTZcuYA2NiGa0cnslZrwjaQdXste1+U0XJHw8QnsrLdv6vyZ7zeZgTWc8Co+npsK
	o4bhzSstXCy0uJLIPTfKzuebTacJehDr7vGvleufL3uu2NpNzFwSAkIhkL/E79/PD6MGTxO0sar
	oMe5QZePbyUwP3lLIjNMUmHKOx+7KUKLCnWP7Iyjp3e9REO0IHuW/7cUGZ3vIOD9B9lkspeBrKf
	Alm1BQw3WUvd4CDSmDdWzyL2Aq4TFjFUAtGrx2XkDOXj5Qif9K0cTS+uRBLu9/N/Lo8F8yrKiH0
	NgohAqaVArGHHT/U0GqqEIC4wxH/nu6D15Oye8hIBowkgMWaMq8vreTFj9L7O6a6m6ugH9RGIet
	BBHDR3zJ5XgrKLmZ6+Kayfo2b+UVHjlAUiXHRrOgB21NIOEUQGkRTO+9yZLSr58mQI+ozVebvij
	kmdRBDMtHvxOoXure27EuDrQRNt3qyu66KQzRcPG2cjp6NbB/7H5fMNbNBzsqfkmzkSVaXYlloe
	9Ip2XdhNaKoZ/dVXO0XRfnIxWArLJwOrFB/Ck6b3ma5tJicsUztbPZziwryOV1t4Q8StK8w/j2l
	/f2/rrWrCZVoHm0RLiRoqMTSBMpeF6uq+1KBuria5ZpmdkPlmxt78udZkeX1bbHGWmAhwHicJZx
	OkvX9yJOT3YnlVBQQibSzt+dBVQscdH2/UAS0rZo9ACYNRQlwt37gN8+iGrGQI7o=
X-Received: by 2002:a53:ac93:0:b0:680:cb3d:1a06 with SMTP id 956f58d0204a3-6820ebcc182mr956210d50.110.1797970814393;
        Tue, 22 Dec 2026 12:20:14 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm45818197b3.39.2026.12.22.12.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:13 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:13 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/5] drm/radeon: bug fixes found on an HP C8000
Date: Tue, 22 Dec 2026 15:20:11 -0500
Message-Id: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3LQQqAIBBA0avIrBtQEaOuEi1Mx5qNhkIE4t2Tl
 o/Pb1CpMFVYRYNCD1fOaUBNAvzl0knIYRi01FZpLfEwWFygnDDySxUXS7OP3kipDIzrLvSHMW1
 77x/FRC0pYQAAAA==
X-Change-ID: 20261220-b4-radeon-fixes-96e7cfc40014
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1992; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ZYmQw3dqGLO5LWVJYiWR8LAdQ2R3eXpm4dPfzuYwQtg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btcsmbT3Y0Sp6tNrW3Stl9U8mNSUVu84o31intsHk
 cx+gbycjoksDGJcDJZiiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGDFwcQrAVE/4zMiwK2s+w4v5bUsvSzcG3zskYKN0hf0IX5Mx0/wXt3uebW/4yfBPXWP34Zi
 1S3qVVa1UNrRIXLu6fPo3zrTjKf2fLHcbxBxkAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

I found these bugs while getting Radeons to work in an HP C8000, a
big-endian PA-RISC workstation. The fixes don't depend on each other.

Patch 1 matters where CPU physical and PCI bus addresses differ, and
patch 2 on big-endian. The other three bugs are not specific to this
machine.

I tested patch 1 on R100 and R200, and patches 2-4 on an RV730. The
R300, SI and CIK changes and patch 5 are only build-tested. If you have
an SI or CIK card in a big-endian machine, please try patch 2.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (5):
      drm/radeon: use the PCI bus address of BAR 0 as the VRAM base
      drm/radeon: byte-swap the CP read pointer writeback on big-endian
      drm/radeon: release the GTT test objects after a successful move test
      drm/radeon: create debugfs files in the device's debugfs directory
      drm/radeon: free saved ring contents with kvfree()

 drivers/gpu/drm/radeon/cik.c           |  2 +-
 drivers/gpu/drm/radeon/ni.c            |  2 +-
 drivers/gpu/drm/radeon/r100.c          |  8 ++++----
 drivers/gpu/drm/radeon/r300.c          |  4 ++--
 drivers/gpu/drm/radeon/r420.c          |  2 +-
 drivers/gpu/drm/radeon/r600.c          |  4 ++--
 drivers/gpu/drm/radeon/radeon_device.c |  2 +-
 drivers/gpu/drm/radeon/radeon_fence.c  |  2 +-
 drivers/gpu/drm/radeon/radeon_gem.c    |  2 +-
 drivers/gpu/drm/radeon/radeon_ib.c     |  2 +-
 drivers/gpu/drm/radeon/radeon_pm.c     |  2 +-
 drivers/gpu/drm/radeon/radeon_ring.c   |  2 +-
 drivers/gpu/drm/radeon/radeon_test.c   | 12 +++++++-----
 drivers/gpu/drm/radeon/radeon_ttm.c    |  3 +--
 drivers/gpu/drm/radeon/rs400.c         |  2 +-
 drivers/gpu/drm/radeon/rv515.c         |  2 +-
 16 files changed, 27 insertions(+), 26 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-fixes-96e7cfc40014

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

