Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585002;
	b=o0f+ROIhREKf9eBEuQsbk/t0P1EaV1CpZvy0C373yEll1vL7Rsh7vcnOv7s3uMp09Y+B
	 kJCuDb5sPsrDBxWTeOxX4uegW9kKYgrqoquHib/o6TPAsNx1jAbxSmXX8s+3YJtGmATYe
	 ZA9WZOgXQfK6qIVc0otveXtyDMOzPijkyBep27tMPPYHZJUlCHa/9C8197bK7xIjc+xLy
	 mFwCqWjXzXBHMlg7m1f1UIrA1ioVF0F8RiwpIfnYAXpdGyhGgcxFk5ntLnQvlsVBfwX6c
	 wC4zn5gExZy0zCHyPxaPqTxA1ly29s1wer613dz7Cs/bF/CeIEdGozmwcYPesAtFt2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nv8SV8e79cyBbEEKQHjRVwd4zj661fkKC/EEfbc9NJE=;
	b=Ch1KF+3rw4PeE1i47DNwBzGQx9XpoiaSwCpXYJhZkEMjgx/gPwaSGj/SHwryL9VBtT+b
	 u/u4kNVH5vQ20OeYaj6C9Dr2w2LuYso7gsiiSxUw3ldzuGh10203QRW68gSbvMJeOq9ed
	 KryVhHDvsXRItLWy3F1/kvWiEA185I7D8jE2igOHlqsi0YyD4EWDcuBdso6UJQ3xv51Xm
	 5J2YiSRPsMiQS4amfY2vz9JuT91LdV2YyldLFkKb6kz2bgo2A44CYXr0NA7FHwvjWqLtB
	 9DzHAkbrWFaiPeNnA+FB3bI482dmmUShFr2SWfjwKeAsLcZKoQnSh8MQUKPJ+ZpyDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtV9fCQA;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C10606A684
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C10606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtV9fCQA
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94caa6bc4d1so899243785a.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798585001; x=1799189801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nv8SV8e79cyBbEEKQHjRVwd4zj661fkKC/EEfbc9NJE=;
        b=LtV9fCQAzDLp8ellDSL3w7bBW/tMUgEUnIn4KbQQxCu52s3ptde2fumSdwVLqERzHJ
         f88H3fYlVVpD2YuZ4zMv2gmDc1wfamQ4KD4fzvRhe2QKSFMP1a5HXlXy+kS/YCD+cmm2
         QlI/5ugafqoSvTHK7IfzvvDgicQiFyuAYy7ZfYYephbEOND+7pcpAbcBrDUhwNopXHnM
         spqe521Zz1N9UN5kV23cZNW5QCOsusne9GqU9wpiIN7p7z0sw+80Ip0q16LV1T4UVUOp
         bopfjIwj2auQiAQmfsqdXubLyRdghb4PWTP/3iUWaCdAGrWQh5vG4EC2TQ+fKRk7cds4
         Fqlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585001; x=1799189801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nv8SV8e79cyBbEEKQHjRVwd4zj661fkKC/EEfbc9NJE=;
        b=iruMavipKx/XVHvDrwYjCAsDmvGlRPNXjDy8O4jdWtC4kCk8q8Ta00G6cuLIs6FjH+
         LUvgIlWpHlgcNjYfJjwUsBWsZs631X3gdoQfjEQkGX5Stm21+bE3DXAR1IZBBh8eoTqc
         bfrvATs2r2X0ZbEwwGY5VHY92nnLsyIv0mBXHC330vnw/YLJv/2MXfAVVmq9XGB8GBqB
         6HVotFbCN5M5mOIErMkLcAEUkuDo9GXKCLOIOV5zKyD+dtqpyjtT2wq7rxnMfVDEFSv0
         Rdo+N9YIEI+Z6zTa2lg0zWnZJvaeV/hF0wW3YiMoIbpLD8rXz/mGkhXxY0XKqCOw5qov
         ZIog==
X-Forwarded-Encrypted: i=1; AL+hErERCZflmzjyOqJb42QPGxC1dIqHdjZrhIcbIWz/e+lZb3OB/bXIxV4C3rRrbOyVNTLHAv8zEEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrzZGOua+biWrPFgUevZiOathPILFgBM3ngiZjIhZ7lEQsK+rK
	pe7QZ3OsSTut7f991eMa40ts/tks6rQ/lPLXmw4sRzStLpdFc2JhGa4=
X-Gm-Gg: AZFdTZctwKBNmK4MX26LHzNBs4hSuJ8260HydcaaRylz28n5xrDJpK4HAkh8jD5wpvk
	1ssH+NjlPjC007e/kMaAFvATDGxf5vnUgS6Y8FaT+96iK55pI6n5+r4YRzx3vs38NAEFWL2kxPN
	AODBT0eVnX20SrulRRcz1S2UhgMe4XNNTUbH8HMx/ONth/2Iydl0Jg5muJN9l73qbAZlQqWuyNQ
	+E4KvLTvIwevahr/0JB4Nl655R3NKnpD9p7WeG8QcDGuABVwt9sLJMeBD43KTRHZYlQjNmOeFoo
	CXib3aNOBiFgY02sfGXdC+2zm+2c+5RTN6qJtMNJO03qatAw2JyQo0fftJud8Oln11zKOVs40bd
	0puVF9YrXHYehyaFnUaF3QSEAG/LtsyjY3ElpCdkkMLa9FpvXdY4cI3ImQ91KEK+dbf9zoGSbS/
	RQWo2CYyxsCIWr29mY0/uEJv6GjUh5grWmFUh7pATCXkTJmsvbeV1BdFra4GVEbb5PuGzOml0T/
	659j7hNoASCbebG0w7vV97W1jF0G3Fgbrx0CgLf+aFSACPsTyWd60AMcBLlPCbXVlUtMYUbvvqg
	mSKTr45ONjF/iJ9+9WHRWJ7SdbcuObHJ6Z/znZPIzIT6V/EX3Kfg9qIqNQe58xCxmNs9zS9wHk6
	0iOFMMqsx/ApJ5hL+ei4=
X-Received: by 2002:a05:620a:c41:b0:94d:4dcf:4e71 with SMTP id af79cd13be357-9562926311fmr3963125185a.2.1798585000544;
        Tue, 29 Dec 2026 14:56:40 -0800 (PST)
Received: from earl.dab-ling.ts.net ([2601:46:900:b332:15c3:6348:9e4c:d2b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm2485024785a.30.2026.12.29.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:56:39 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: andersson@kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the OOB QUP clocks
Date: Tue, 29 Dec 2026 17:55:24 -0500
Message-ID: <20261229225524.52753-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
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

TrustZone needs GCC_QUPV3_OOB_M_AHB_CLK and GCC_QUPV3_OOB_S0_CLK to write
non-volatile EFI variables. The firmware leaves both running, but nothing
in the device tree uses them, so clk_disable_unused() gates them during
boot. After that, every non-volatile SetVariable call through uefisecapp
stalls for about 3.4 seconds and fails with EFI_DEVICE_ERROR, which
efivarfs reports as -EIO.

List the two clocks in protected-clocks, so that Linux doesn't register
them and leaves them running. Writes then take about 0.6 seconds and the
variables persist across a reboot.

The firmware TPM needs the same two clocks.

Fixes: e8fbbca94db7 ("arm64: dts: qcom: glymur: Add Asus Zenbook A16 (UX3607OA)")
Cc: stable@vger.kernel.org
Signed-off-by: Burke Cates <burke.cates@gmail.com>
---

Notes:
    Tested on the A16 (BIOS 314) on mainline a79543c10b20 with no patches
    except this one. Same kernel image, with and without the property:
     - without (1 boot): 3 of 3 non-volatile writes fail with -EIO after 3.4 s
     - with (2 boots): 6 of 6 writes work and read back, in about 0.6 s
    
    Tested earlier on 7.4-rc3 with out-of-tree Glymur patches and BIOS 312:
    the same result, and a variable was read back after a reboot. With an
    out-of-tree TPM driver, the firmware TPM's first command fails and the TPM
    stays in failure mode in 5 of 5 boots without the two clocks.
    
    Another A16 owner reports the same EFI write failure, fixed by TPM patches
    that include this change:
    https://github.com/FixItFoundry/zenbook-a16-linux/pull/45
    
    I don't know what TrustZone has on this serial engine. The other Glymur
    boards reserve the same "OOB UART" pins, so they may need this too, but I
    can only test the A16. Would you rather have it in glymur.dtsi?
    
    The cause was found and this patch drafted with an AI coding assistant
    (Claude Code), including the tests, which ran on my laptop.

 .../boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index 39d6706276b2..c65e80144522 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -500,6 +500,12 @@ vreg_s8f0: smps8 {
 	};
 };
 
+&gcc {
+	/* Used by TrustZone, e.g. to write EFI variables */
+	protected-clocks = <GCC_QUPV3_OOB_M_AHB_CLK>,
+			   <GCC_QUPV3_OOB_S0_CLK>;
+};
+
 &gpu {
 	status = "okay";
 };

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

