Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206363;
	b=Q/4vd/iUhSAIkUk8VPp4AO90GifPam/LptHkA6njRLBLuuNXCNBJsl0W++NPCHVb3LmN
	 08lmXIYGMIDYF6O8V/ExvV3ZKwq8NrrX0C8R9OMJbMGa095PharPmQ6LD5JZ2ZA1nlqE0
	 /QffWWuC1D19YU7Lklj8fTQ9ag4MXSOmuxJrd5NI+P01fu5o69x77MtAe0kG/e2hSHbC3
	 7gTEj1nNxPoO1GVpuqvrS5EFIvlcpd/p7mv+IFFjiu+F/ULSUJVDGfvamHrdhFhhgM8Ee
	 9us8TTPBvs1eCuXFz615t5uuUahF0XiwKEAx5AkYgxL88oEFtWEasMd23n35Gw3mepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yWyjm7+1Fz1z75W9J99Hktk9THW1RH3HWWpsSPhI7dc=;
	b=Pm5+TUdT2e8n+zJS6ZKS2XKtnymFKn+E3/dZ73wRDeZBaQrrQFj5Mv6qo7OThizvq7GX
	 M5sj1vrIrh6fsyTwSI5PFaHac5GbYeQv6kb6s3+MzTPPdw7vamtYR3RDDT/f1vS1d/4mC
	 iNnNBPxZlDSrFoUtUa20TwkS6ON3yTNwscaGiL3v+Z71fMDT6/9gr9SXEenKEgI8BI/CR
	 dwi2N3Gb89joHYTZ5S6aP4x5oKzFAXZmU1fNhAiIKlAN+WqgeE9moPv2CO1phbMBkNWRJ
	 ngQMbWj8nXnNbaZ08VQePFlL+ZLUDWa3G5I7byEESL4GDPQxls/7hYD5oj+BJa1ysyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6PZ0+UT;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B298606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B298606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6PZ0+UT
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4997715c88.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798206362; x=1798811162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWyjm7+1Fz1z75W9J99Hktk9THW1RH3HWWpsSPhI7dc=;
        b=V6PZ0+UTGxbaslycs2HCceuK1FiciTswCghWxN/Nxqz47TAQgA7ckpM63OxYy2PHah
         XS5lggIfAhtpCnOhG0zNIRuhUaZopYyJh6GXBaGtPUJ8QOn6NA96HF8jbVefmu+cw94Q
         RJrgisyjVBnFTe1tOtOA/BcbPCNo9xAPynW4JZEePqg7flBJz5Y12f3cUkcSbH0b9xQo
         AkdJF6hPcIwRcCtmToTSWNJV3BZEo29xEUylNfRjd92rCKtKrv24K1yLIUEZ9mriQ9J8
         C2LBwIBwl4SwYjCaXyN5BwszlpoEMTWxnGWxuvwcRUtaUeBt6MIe2rrf1ua76OyEnCXn
         EWvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206362; x=1798811162;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWyjm7+1Fz1z75W9J99Hktk9THW1RH3HWWpsSPhI7dc=;
        b=jcYwOBTfj/oiffw7RKkgF9BySdhpjsf4TTplBBCQ+3qZd9gayiockgOofPDfgTDdQm
         jJcr0rHVKFYMqTbHyERTjqfR6A0YmO9d1Cj4J3CIeELIxKdu/homoFa8HVTKcOw/oVtT
         PtyOSylto5T1oPvOp+0L3UE+g6wvCeguuaVzjSepbeeMl3QmpnOmvx8Gekucm3kJDdrr
         o/JpcwkBpsU3YmI1OI/tvruhR8sDutUS3JLefzGqo2z+48hHu5QT7kykClI2THOGD/uV
         pF0KtgJmJ1VpAhP+45dN+ZuOTPU+2bqvo4vPc7eQDDcpNYiZakT1vvOLFAuNJYPv3cuF
         xTFA==
X-Gm-Message-State: AB4q+uEDKu9v3xxg1gkFaFZtmLCabmikjfe7KnC1qN6tdgl+ooDANM5d
	b2AS8iT+tOrT7BC641zNust8gmcSoNI8dnpL2AbEIGLPmnFewjsJx9VardmlQhQ2vrc=
X-Gm-Gg: AZFdTZfzxvdfpB/EOuEs/Zk8k/UTKdovMznJqhEPGbIB7YqUZpC6oirWpPZnmOiZxm7
	F/RN3BoxU7/l82wr+dTEfYylnHl9jhCBe7nQgmyyv5+9mnZNHFcKpNLlGaXZLNJxTBvzMmHY7HZ
	r3RXaS1VyUrunXBjAiMnfKoXrmCdYEU3TW6DetsDuWUZd7vSsj760HMI5ZgADEs7qp50N50A3hk
	AQ8jCArTS1GgJgwfAvB8290n+pnqsvxcNRKo9k+QJqXMrbcmqWg9wPDED7P3cHhd3iB3Sp+w88H
	lmJR0m6/YL2C2lfc6eQpbc/bAtZb+evFueE+MROGUQpTahSTnek0sLH7oFsoOFp1Yx/uVNo7xTP
	GfqErAqz0CKV5PZ98HBm/WOGMw+cIUFY7CMVKRKIL+F2Dnstz0vVDp71eI1Il9sbdSxoMLGYTlP
	CgOn/O6HohXygL70n6sVl30AV+3NqQghz/fLyUsjk2cMH0pXmYKFjTkKEmCEG+U8fZGdJLopyQc
	Sadqav9TVhPV2uvwUCszhBoaOaqR2vem9pnjQWBsa6f7VahqHmREEkDywSgH+q621pK+b04A7Bg
	iYYneoRccpQ/9ePCLHUarqqtqxJ6mBKgGPoRAkzBR2WbY5JJ1y+EB2md/gUfYwqwXzBJEKf+0NE
	OYK0=
X-Received: by 2002:a05:701a:cc01:10b0:19a:20d3:a3d6 with SMTP id a92af1059eb24-1c9b26d2bf3mr10978301c88.1.1798206361411;
        Fri, 25 Dec 2026 05:46:01 -0800 (PST)
Received: from braia-desktop.tail4f0134.ts.net ([2804:30c:2737:df00:5f52:bfca:4498:c227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm48368865c88.4.2026.12.25.05.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:46:01 -0800 (PST)
From: Gunnar Peiter Batschauer <gunnarpb@gmail.com>
To: stable@vger.kernel.org
Cc: Fangzhi Zuo <jerry.zuo@amd.com>,
	Roman Li <roman.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	amd-gfx@lists.freedesktop.org
Subject: Please apply d19964f7f912 ("drm/amd/display: reject invalid per-mode FreeSync timing") to 7.4.y and 7.3.y
Date: Fri, 25 Dec 2026 10:44:18 -0300
Message-ID: <20261225134418.7632-1-gunnarpb@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Hi,

(Resending as plain text, the stable list rejected my first mail.)

Please consider this mainline commit for 7.4.y and 7.3.y:

  d19964f7f9128c3df499c8ce603991ee23163468
  ("drm/amd/display: reject invalid per-mode FreeSync timing")

It fixes a regression from e4dca268eea6 ("drm/amd/display: Restore
FreeSync VCP code check for HDMI/PCON sinks"), which is in v7.4 and was
backported to 7.3.y as 69c40b908412 (first released in 7.3.6). The fix
has a Fixes: tag for that commit, but it is not in 7.3.11.

The regression: FreeSync/VRR is no longer available on HDMI displays
whose EDID has no FreeSync VCP code. My TV (Samsung QN90C, AMD VSDB
version 2, 48-144 Hz) is affected on an RX 5600 XT (Navi 10) over native
HDMI.

HDMI connector vrr_capable property on the same system:

  6.18.68 (CachyOS LTS)              1
  7.3.10  (Arch)                     0
  7.4     (kernel.org, unpatched)    0
  7.4     + d19964f7f912             1

The commit applies to v7.4 and v7.3.11 with offsets and some fuzz in
amdgpu_dm_freesync.c. I compiled and tested it on 7.4 only. With it, VRR
turns on in a fullscreen game and the refresh rate varies again (60 to
75 Hz measured from the vblank counter, in a 144 Hz mode).

More details: https://github.com/CachyOS/linux-cachyos/issues/1267

Thanks,
Gunnar Peiter Batschauer
