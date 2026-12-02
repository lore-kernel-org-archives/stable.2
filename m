Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212756;
	b=1VU8oFiENy5vhJ40PD5UPsG2auyNaio6rV+nMhE05A/+2vwND7U2823U0EQlClwGsFt4
	 nqzxGqfxshupNkxBTX1HG6AeK/tvMb9tCugczmU1kf6bhzQNii43JvuLFZoI4D/KOTSKP
	 6peeNlkaCcLz0jOlu3WSJJ4frFE1mpy6qZAUBoEQ4MTWYw66as2bAlXxEC1ChO8sZ2pZJ
	 Yct23VLj80bepxLkRKRZoIQcs8Uvl4KcHfFWTuG+49DDvY8njFbRk8Gc/ptq+ysuRlCip
	 1n/b2+qumre80cImJ2efmXkPhx7ZAT/ZkBgS35htRrBQT4FN+hfR1oDWZ6gBqkyDhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2KGkgNUQsfFoicacyKjyU63w+TnA8NPqvP/XO0N1g0=;
	b=FFfz6gFgXpD1Mx7/c97SSTl4wecqGSQkfsVxlHgWLifFs/oLoNhXY8froW0bwLuHRd3L
	 dG91Y/Nqtjnx5yDSous1fykTCUrynjR3IZOqL5FuhiR05B9vbvCqUjEX9F7u4W01M70ke
	 DLEkMDBEN14HjmggJ+2LEiKCUnDwJcxRzjaYuAbmePnh8s7aoLwYMNXm9Ucc6kfWCgTq3
	 1vDZs0CwZR71Z4HovyzXoMzVoVEqMu4vZSQPMTF+b4jr8MEv/pTG6zeADqaVybVu8V4Ee
	 rkHgRv5E1C8279YYV+wZjGZuJxzMR3Ya8TpLoqJPeQz+NlJA+uzY6sUII7Fs7/4NiNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhu1+lhM;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F19606A32A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F19606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhu1+lhM
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso5003168a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212756; x=1796817556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2KGkgNUQsfFoicacyKjyU63w+TnA8NPqvP/XO0N1g0=;
        b=Hhu1+lhMxv8/JHwiAP/LJB8DTKiZgv/qMFSD0noC+IshW+UQjmpNF30Z/luFsHKHku
         LXrk+oXmiwA2q9xVFvYVa9iFBsQJ51LETQ8NTV0XJC1kOWPi/Gy6loHL5dWzkf1CNaIA
         k6TKD7GmTAXS9nnMOlF07wL7NPmVahtRqhoLOsMlKnY3f2ZV/glVKEjeWI723PqIPouc
         k7E0mYx0tB45i951ssAeuVQJma244MuHFgjCAJlHzoC0upyvhKaa3MCngp0Qz9wKIthi
         zekCk3Ps1a7ECu0BuGV9PQ8ragxweuQVjDlW89nTJeiL4Zir8FON5ylkydaqDRyVmejC
         T1jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212756; x=1796817556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2KGkgNUQsfFoicacyKjyU63w+TnA8NPqvP/XO0N1g0=;
        b=zFIkkSPrLcCEcFxzSgS4D0VFq3Hv/rvA+awcL4sa8SJbvOIU+kal8TLgfcYpc5Juo1
         4S7rdjGoJ/jZ23QEzHNxN/jWTXUzViAa7Ap20PL3GKvyb0K4/YHRitlEDOqmM/kvbka5
         x5aVQLtCdOkQi5buxL9JXeUVXPC/I2MG+qXQJY3gVNXw6thBtYowHAIjyrQCWyYwh0GP
         zaS1NPM13rsGyVPewpQzo4suN+URBPnN470DRH/tLooTZZWCeTHplmTWUTUHAfcoaMod
         4QspIlkrbuIJJM1CCvnv6fAddFnaRtKOEuyUBEb+kQqLXMztn8FfRMKGz6UC6aQ/EZi8
         1+ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHNvOiKpxS4Ty/xqBCMCD5lA1X8votyT9h3OEwm7+UzZl/shGQN/gBj1ug6YZULoB5AjMOYFKU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kdg2PoHtz08cYP3m1OIvsOLbQ2xKbZFmPZOoxcQ+HGg6mxKyh
	ibyC9K+tPkUB1XM5HSo1jj9KtqY78kl0Yac8x0NXAez9jmT7XbNiyavg
X-Gm-Gg: AZFdTZfS1kQ8jR7iiUUloBqa4Kj7Wkx/4XNWtGma4zJ7HpqM6nCazxquHYvgvUbrRFC
	F5wDtMTTMYouDUtFAnlL94DMpHw0BgYHA++Hfdoza7ZhMNzoF3zseU4S4KKSwFEDcI1vq8ozfO2
	Ix79LpxzbhoK4pzPoGy+Wz1zQ0psBfahsJpl9hfkci2L8MZjnwukNeyYJYXBb15U3k7YOuCSjwh
	CEn0QJVmYBnqMgJWzEqsbsNJlyNJbuOE9TVOTB1KLrtVXy3QPIKLbTgchgtqnJJDgKQd4Bi7+Vn
	VaQJf+qtE9Z5yRi5W4LzTBmnrRtN63e65pJsquFTE+1ytAUj0si951k9vJbSoUUqMXqD31YE4Vb
	cJY8cK20rSOAM1P86mU0iA9nKeU5vNvY514CLgaX3Q+9vtIsMTpBwhzLCRs7NoDi7lbihhw6ECi
	NbD/gUdPCo2AqOwhTB0NzFK+ffktGWNS+0lC7wo1TmX/XxQbUJn6wD9lKOa6rhV+Er5P/FCwug6
	C3gcnGcciQg/lQC43vr+Y+1NlaAbPIBrtHdfuZd9B1CWv1Xr1UZqii1iOGIJZVuzz0UlODrS3Me
	04UDsrtXsWR1DqigSdT9PZmNZajKAEkijAx/fXIOHQGIB9dOKnvQe+Jk
X-Received: by 2002:a05:6300:8095:b0:3f9:f95a:7416 with SMTP id adf61e73a8af0-4014c2519a5mr36205643637.57.1796212755628;
        Wed, 02 Dec 2026 03:59:15 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm22410362a12.23.2026.12.02.03.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:15 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] perf/core: Don't report a kernel IP for exclude_kernel events
Date: Wed,  2 Dec 2026 20:59:01 +0900
Message-ID: <20261202115902.586760-2-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202115902.586760-1-ljyoung04@gmail.com>
References: <20261202115902.586760-1-ljyoung04@gmail.com>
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

perf_instruction_pointer() hides the IP of an exclude_kernel event only
when the sampled frame is not in user mode. A user mode frame can still
carry a kernel IP: a data breakpoint on the memory operand of an indirect
"jmp *mem" traps after the jump, so the user mode trap frame holds the
kernel jump target.

PERF_SAMPLE_CODE_PAGE_SIZE then reports the page size of that kernel
address, which lets an unprivileged user find the kernel image and the
direct map despite KASLR.

Also return 0 when the IP is a kernel address.

The problem was found with the help of an AI coding assistant (Claude).

Fixes: 995f088efebe ("perf/core: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
---
Changes in v2:
- Filter the kernel IP in perf_instruction_pointer() instead of in
  perf_get_page_size() (Peter).
- Move the bad pmd fix to its own patch, 2/2 (Peter).
- Shorten the changelog.

Tested on 693c2e04e3f1 with the kernelCTF LTS config, KASLR on, in a
KVM guest on an AMD host, as uid 65534 with perf_event_paranoid=2:
- Kernel addresses: samples now carry ip=0 and code_page_size=0, and a
  scan of the kernel image and direct map windows finds nothing.
- User addresses: IP and page size unchanged.
- cpu-clock with exclude_kernel: all 7390 samples have a user IP and 4K.
- exclude_kernel=0 as root: _stext still reports 2M.

Kernels without the generic perf_instruction_pointer() (for example
v6.12.y) need the same check where perf_prepare_sample() sets data->ip.

 kernel/events/core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac..4c7f173d7 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7858,6 +7858,8 @@ unsigned long perf_misc_flags(struct perf_event *event,
 unsigned long perf_instruction_pointer(struct perf_event *event,
 				       struct pt_regs *regs)
 {
+	unsigned long ip;
+
 	/*
 	 * Hardware skid can lead to a scenario where a PMI is
 	 * delivered after the CPU has already entered kernel mode.
@@ -7870,8 +7872,18 @@ unsigned long perf_instruction_pointer(struct perf_event *event,
 			0 : perf_guest_get_ip();
 	}
 
-	return event->attr.exclude_kernel && !user_mode(regs) ?
-		0 : perf_arch_instruction_pointer(regs);
+	ip = perf_arch_instruction_pointer(regs);
+
+	/*
+	 * A user mode frame can still carry a kernel IP, for example when a
+	 * debug trap is taken right after a jump to a kernel address, before
+	 * the instruction fetch faults.
+	 */
+	if (event->attr.exclude_kernel &&
+	    (!user_mode(regs) || ip >= TASK_SIZE_MAX))
+		return 0;
+
+	return ip;
 }
 
 u64 __weak perf_reg_value(struct pt_regs *regs, int idx)

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1
