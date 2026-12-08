Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740220;
	b=UJET7JrDfNMkqPcbl70NFselgyuBW5jCjwEij1LauSVLkrAK76KJxeI15tMVW1+Zotjr
	 E2q/cY+722drbY3acQusYGKS9YVACaHyT/uHU6OYEAGNdDAzQEe4TUxocQEb4KJITBkat
	 uEAmQ7H6ue5MgaS6xxWvmOxk8MqjOpDa9WWHpLdFg6ax0lbi6vOK44cWjOVXqn9C64+jH
	 nvp+rX9xkRDFGeuzINEdhkApz03bYPWTNUIFZ5W6OwjA5Ny3VJWTX1v7uHCjU7UVhbteQ
	 H9w3avlJA5tespLMOkbdZ1y0fa/FC8ux25ybu1Z75jc3AZTYtrkRdQTjavvvgkgLHQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
	b=iWvuTjWqsIE2DC5s8ziBihLPKIHqNsO9nPzTPPsnyjekseya67KrsR3hNshs5iJ66UlM
	 zQEuyTSFfj3WJGHUrJabRgm8Px9fsXqBd03ytGdsQVo8b8KggVXksDLFK+VuD+kgcQZ5X
	 CJt4BSQED3SJmYLDBouU4I7EnyRE4e7Ua1uFu2uw6Dv3EdPrFncTFjqBPfTJn+ZNPnDCH
	 UHMvIK3fAPeWDNM6qt//wvrJ3AKTuN3hXZxtKWHr8IMyjBTmoWP1x61+gK4bwf2umH3Ha
	 bxa4yElLt+99GHNWUUf3UgpSjx6LeJCObgU/lnate4+ZGqNGlBY+qYp6rKsx2hUpFMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBCD606A680
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBCD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so1081851b3a.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 06:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740219; x=1797345019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=y6zubu2DzDsE+Ly4EGFvJe0s6McQUzGxsq/PulB8Hg+RHvNZLF4q4XoqOF7/pe5DzU
         CiQC6mEKrWhQAHUW8RHR3l0lM/NQ6Zfdlx0GqUPSg1XLF5uxoDT4Ijp6G6IlSR/2vw9/
         IQ8MGmL3755s7uQNx7NO1dXZx48wsHfJUknKSWIGCeokMuNGB1f244IKrFNUkDdEJQYc
         T/0+MxGqURz+lvamaojMoFe7ZRYuxPX0LXOED47cy+vW9MnS54HoqbdRtTW5lhj3SmtX
         a/mmhRaY6NNcKRF7oOziRcekF1cTavF+zPghr4OU4T5MyNXRRNGfPr+yq/T6tKxe5vqq
         Kjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740219; x=1797345019;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=RLOoXmAjefNszlvttAG65pDRYFnsN9VCjEjjXschFjZyzXsCvxVZyYS7SQmhWMiz/J
         034SG2IJfDx5u6A9l4uCbSjdlcJ5ix2F6CbbqLLvEneTmcc3tSucd80mEzsCqbJiJj/5
         2d5kJv9oW6N/UsZIfjkNnNnl/dbFdyslAoUwajfVdr9Lc2VgKq9IHJvlDQLNchfUFC0m
         E+0p1/YYpgecJM0chuhJ+lwymjWJArML0H1ajhsvECKS+8pcpYonyX3S3MWpoW4MH6IT
         vcg5XKjZnYD/GaRr7ezeu0yUFBLWFnFcEKr1533vNRTEMR9jtAkXkmDZ24K7a4hXyxUm
         vsSg==
X-Forwarded-Encrypted: i=1; AL+hErFdBARxCIO5UntMeqFv94Wr1DQB07pYdaBNkZYPieVHbacBuSHiy08eiVWVV97MJdFxYO8XW6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EX34Sd0Y0HmnleIuE+SAUpl29BkUd0JJfCGDcntkDiN4uwo61
	ppYvno7bb3Q2Gush3BHpHuzoE3p6Kyuiry37/kIB6ovJtsq7i08U1chn
X-Gm-Gg: AZFdTZfluA38dtTcGJ76quxxoubVFIVLLBmg9zCSuJz5bh9WbsrWCBxz/Ai3eBnLUPf
	Ym7qxtQ8Eh9R+rsY5UIcVfGy87BrE1rH93QtU3FtIxHyaUtGj4E25uc42JKvMaV7yHvexWQRy2i
	lmd6+vdJGmUSsl+NQSSU8PN3GFY/VOtuDEVvBj44aRgj4GEjN7EZN3Yk5OVxs8d2q9HvrfvgP+U
	VS7eE5a9fkoYpwLH/Vta1yH55fwQfGVnO+ck5qa9/61ADJUZLHS9Bxb7W0SWR4drt3Z7cJ6uOAq
	wVPUvv2kaew5blbqxVPcH0R7TUuASn3wGdmFeVVBHru1s0GTDKIhoTQC71r7bYNeDLlj+TWFwRZ
	ZlNf56HmY7amXJliMrY60n7Fx60u3IEZKlSWZqMCrEq2ZYeOqlPsxtUWrVV9JRPdwZQag9FP9TJ
	KipogNCG9GXnI3ILfOP6zdPcjf4oOlPEu3cGY90lRaSt9P3BfD2ma9cvULQbu7vLz06ZDRXKbr9
	aKK0zOQp7yLSr+pago8xpFL68FF49tE/rOZhl5iQcTRfQ7idHH/w+Qq8QFfXn4AmuykgvHYMiVi
	6DC9cO8ntHOOoA==
X-Received: by 2002:a05:6a00:a256:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8de2a98ee7emr11856903b3a.2.1796740218688;
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm8068242b3a.38.2026.12.08.06.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Message-ID: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Date: Tue, 08 Dec 2026 06:30:18 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap no-map
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
(qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
probe, without allocating it from the pool first. The CMA pages stay
available to the page allocator for movable allocations after the
hypervisor has already revoked HLOS access to them.

Once memory pressure makes the allocator dip into the pool, the first
CPU access to such a page (e.g. folio_zero_user() on an anonymous
fault) stalls the core for good: it stops taking interrupts, including
pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
failed to stop secondary CPUs"). Nothing reaches pstore.

On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
stable. With this change the same load ran for 2+ hours, including a
stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
down to ~2 MiB, without a single hang.

Make the region no-map so it is carved out of the linear map and never
reaches the page allocator.

Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
Cc: stable@vger.kernel.org
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
The same pattern (reusable remote heap + qcom,vmids) is also present in
agatti.dtsi, glymur.dtsi, kodiak.dtsi, sm8750.dtsi and talos.dtsi, while
hamoa, lemans and monaco use a fixed no-map region. I could only test
sm8250. Should fastrpc instead allocate the pool before assigning it, or
refuse a reusable region? Happy to respin either way.

 arch/arm64/boot/dts/qcom/sm8250.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -867,9 +867,8 @@ cdsp_secure_heap: memory@8bf00000 {
 		};

 		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
-			compatible = "shared-dma-pool";
 			alloc-ranges = <0x0 0x80000000 0x0 0x80000000>;
-			reusable;
+			no-map;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0x800000>;
 		};
--
2.47.0
