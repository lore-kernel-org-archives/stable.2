Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775202;
	b=QbeGVtONLdKjAnXmaBTjBXWF3IR5zD3MQTE9DFHJKFwjlegrI2YHePFegeUtxsJea0a2
	 ytw/Rz6zt5fbYTRNwvAUUqrPoRijofY5vl/BXf5eqxTG79eZq1DcEgpuRWe35/tvocpu2
	 FLe8AuxlrmC+k9fDUZmog/BJdi9KpMnXvyWb7xT9ajVJ5ieIMg7/B27DdB17r8quUV1Np
	 j55UtYjc3dqBfLbKiaPs8D9v14aPqX1HjP0Cp74TNp24WmYTstGyKrg2EjGbbiHBWpRZj
	 JEWg192xA9huJ/+VXszIfXWtC5hklCxR+RhcDxLFAgNYCQ5mzqiu17XG82cR2jtG88Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=latzeJHx8sCkjfTeO1YFaF2+568OUV7BOYW/B7YUQFI=;
	b=wX+kln4e2P/xDp5g6JPLhwU3Yy0fjM0JzzO9oMJdkL0wYjfoQn06LxPSl38DIpiYiYWx
	 U0ham8heNp2vDXtzVx30vuwePoz35nivoWG1UWHlqe+YIJgq0cGK8ddmeGO3EmMKiTp5/
	 /M419afj6pqIUVkWz4S0+jvmw4mqLnubE/vuk5wNQmaDYHFcxqyNIJwkDo8mz3wKAHUDJ
	 4GNAewVbTXM+piP7rD7JcW7IQKwu2AL7O+pP3lcNxEmKZodqloBZ9xgMDgxcyhg6vMvTA
	 rGtL0EBMdxFEEHJC88YOSRftzu7DgCkdRW+XoMsCr1KDrzRuQrBKS7VwrQS+wMGrtEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2kSQCKL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED50F606A333
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED50F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2kSQCKL
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so7782231fa.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:00:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775200; cv=none;
        d=google.com; s=arc-20260327;
        b=ZmEMSENJHtxm8+P3RQJlUPVmcAvsmdigyZoWURKnMiXTXcV9XevKsn4mkzEmCoYAk7
         0Hk+r2D+C85HpM4ddnPczY+NAW/s2I2llsWrBPzc7IQNHyRlpq3onDAF5J9dB5AvnCKm
         pxUpxRz0s9aUUQ8XP+v4JuOIkADEb27zklHOws5ptsbyIV4WLB89Re13nF3EDnHS7QRq
         woaMbDkh1ZQcCnk5yE72VdXnGOFehlV8poDoFyrmOlzwWceNWeDz2z6sgsVZ0KqHzOG4
         lb13XJPBOrYv8yhb/0qDh5MeIun5XL+GfIGY+bW72FL/cFb1+mrc73upLjFihsvvGNlH
         mrQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=latzeJHx8sCkjfTeO1YFaF2+568OUV7BOYW/B7YUQFI=;
        fh=le3gmRE8TyvMqNC/Cq880fGmgCDPPximNfOjpc0KGNE=;
        b=mBHM2Z4sqS7TPMS7Db4tWVw3Iq4wr2TvQVsfvNkS51x0AevMh65Dl6L40VxAdbM9FG
         7M4yWWTV4MQCD5Tmx6wbWNvY7Lv0kipb1NLzkjBtqKDlewszcjqPLiX8MtitwvtPq90f
         n1/yf4TvgJCB5UflkSjN6Cv/MXVAKU4p3BmF+jtOzMQ+hhB7I7pEi8n9/nrhs+EggLJO
         fMP+7TJKMmbf+R003gp9Jt7EKaA/l1dboA2CzwFL+u9D02yuXV2lRDeNAGaPKyzwEqFM
         9jBYXRxCq5W9qiy7z3wvTLxvj81CoLULeiDjnTergkjIDOnPBgnqKYap0oP99PA1yX6C
         67Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775200; x=1798380000; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=latzeJHx8sCkjfTeO1YFaF2+568OUV7BOYW/B7YUQFI=;
        b=o2kSQCKLD9opklUbkPV3MjO4+wcRj7UZeuMqzobr4fHt7ahL7c5uGOwdlMoYEJxA34
         A+eDA2b+piaqK6uRgfVP5qbQYqdRSugh86TztTG32Nrg/dgk7BZaV5dUR5zHI/AKtoDo
         JknjWmMgitaDEwdyECdF0RNJyaXlGkwQ0qH170ENquc+r8RPmOvLDSydsyYgD6WvSml3
         0gyDloSE0iJELcdkaCThE2Y5ZDniVGtp+KaSMGrzRZSFZR4Tbj7ANvrcBnX7DKsmkPRu
         ILjBoUU6sHbbVwc0cS52C5Gs6ReE3einfalQRJ8LzRLanNPeBS9SbQxpChrpzV6bcGqS
         EMeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775200; x=1798380000;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=latzeJHx8sCkjfTeO1YFaF2+568OUV7BOYW/B7YUQFI=;
        b=jYeOuRh+07M4zlAMI0spkAZuk1pQTaqgJuko4GDh2vlf1aFx8OmEsS3Cni61DFiMl8
         B5K685XIraMrWwbfdoTDD6va5JQ7AsuhGzClYheWinT8xaN5KrUGloPaZHTaGAuTvIgw
         z4IIREazTrrKF3fllWUOiPYBtlTBR+0/70WiOsejTsEweu1Y0mb4401TZut6P+rGnYaM
         sI0KLMo+MkPEbYSfYtZ/0y4YTjwT2uSD6Jq3to8nqlFBwxdMQxLrR41zcNoLWzpbyywb
         I7nh+2pTm6Zquoxh7ANWqiu+0PmW/na7hKEQOyEb/hXT1vsQYatJ9BIh8gydUyiu5IGN
         y4yw==
X-Gm-Message-State: AB4q+uGdhFqHIu3pOW4+n7kSjT3HCtM1v1HJvHlR7DmR7lcCsMuToxyy
	0v4xkaRoGv7DP1aODuI6f2LO1om/dPmJFHRvZ2KDaBDves5gsO4G4xPkWoCRJwjT71NV7xn2NaQ
	V/42F8GMjB08zdTBxzeuf4pLp/debq7S56w==
X-Gm-Gg: AZFdTZc2WThOu1Hby3uOvsEPaL2zEnekMYdWNnP9bBvv+rAKF0eLKSc9men/UdWxmJT
	JYfejra6qYIqap8bKteRFi5yh2kM5PuO5igx1Gz0JiCG14dr2wtSydTHolmxc1o4cF76TFVQLyr
	NLthIlyEU0cNEoRe0RodHvKcN8kVqHB+hElwMKv+XzooNEwCWMJkiFxo69qu4LyKDejUwsIftJi
	p6HzfjmbBVpeQGjNvVenvizCXRjiZhkbgzI8P9kEhWgS+Xe2m/+H87fsnQOoYisDNxqhC0bJwO/
	7aPBfzKDsh7fwF1ITVyxqrlGDkT44is68fEaJh2sH+EYeVph8fuaF7HvVUl6BJcQr+4Q6nL7BNe
	O/TV6blh7Sje8N/foXXuTKZvJ0klo15PGPzmgafI+v3TLbwILh6aLpnOsL0j37Zog4NpaK+QWu6
	WJeZZ0Gn58vVEHpdgybKjSpihw2j0TcuNr0Me4sprQfSnu6NcmjLDKcbZL53EyFEoVRcESe0JT
X-Received: by 2002:a05:651c:a1ae:b0:3b0:3707:a0f with SMTP id
 38308e7fff4ca-3be72b07683mr9096681fa.11.1797775199834; Sun, 20 Dec 2026
 05:59:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Tamir Duberstein <tamird@gmail.com>
Date: Sun, 20 Dec 2026 08:59:23 -0500
X-Gm-Features: Aa3M54q4_2FwH1PJlcVd-u_U2zHuZ7HrRgEcdve7eZE9vmvMO_pDfHjIX4yDuUo
Message-ID: <CAJ-ks9n_fxUs+rEDze9Wi-DAz_1ZtvDGYQX1Rkyz_RT3d2tv=w@mail.gmail.com>
Subject: [6.18.y] regression: mount namespace files can't be bind mounted into
 older namespaces; please backport 3760342fd631
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

6.18 has a regression in mount namespace ordering that 6.19 fixed. Please
consider 3760342fd631 ("nstree: assign fixed ids to the initial
namespaces") for 6.18.y.

A mount namespace file can be bind mounted only into an older mount
namespace; mnt_ns_loop() enforces this by comparing the two namespaces'
IDs. Up to 6.17, a mount namespace's ID came from one global counter,
mnt_ns_seq, so IDs increased in creation order.

7d7d16498958 ("mnt: support ns lookup"), merged for 6.18, replaced that
counter with ns.ns_id, which ns_tree_gen_id() allocates with
gen_cookie_next(). The cookie generator hands out IDs in per-CPU batches,
so a mount namespace created later can get a lower ID than an older one.
mnt_ns_loop() then treats the newer namespace as the older one, and
binding the newer namespace's /proc/<pid>/ns/mnt into the older
namespace fails with EINVAL. Whether it fails depends on which CPUs the
two namespaces were created on, so it fails intermittently.

3760342fd631, merged for 6.19, replaced the cookie with one atomic64
counter, which restored creation order. It carries no Fixes: tag, which
is probably why it was not picked up for 6.18.y. It applies cleanly to
v6.18.57.

We hit this in gVisor's syscall tests, which bind a child's mount
namespace file from the parent, on Firecracker VMs running 6.18.57. In
32 runs that recorded both IDs (from NS_GET_MNTNS_ID), the bind failed
in every run where the child's ID was lower than the parent's, and in
no other run.

The commit also adds the fixed *_NS_INIT_ID values to uapi/linux/nsfs.h.
If that is too much for stable, the part that fixes the ordering is the
switch from gen_cookie_next() to atomic64_inc_return() in
__ns_tree_gen_id().

Thanks,
Tamir
