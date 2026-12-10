Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905921;
	b=Jdf+yVWNI8CXrsrRfEPbWIy8aO46LF/eRNYUm2y2sG9HA1GOCieBnbRg3hAACJObZHIc
	 VaqROREWMvinwEDs1hd4akhuNdWWWuCHyNAuQH0EhvkcRaNIHCoqAAJK6pPVOWikhAnhJ
	 vjtsmKkm+sp5sDdoo/VFjsv4Wy3EFFovu4G+jjInBKUzmLNvSK7mozoYp1rZ+TK6h7J9A
	 fV7gbOfXtA/CEqm+58Dgch4eKFqb5QpPl23NGBtNmLw9ZjO/6BZ8o2WXHCnrWpSnXF1ur
	 hUKAC8+kl/34B1Uh+CDpj5q29hjlPOILxyNVfDB4hGP2hQF8Ld3qGLiW+L3bDGxUTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLpg9KKFYaeNdYX663UZpItyXffYKOLYLkgsDHGGl+8=;
	b=MOtFJTqIWfGVdUzKODrgeJezDNUkTcac1+tJDxl1MyierVkcFFO2xWSgsbZMvislbFik
	 mvpm2JM0o0ywwY4R+LUJA4CGbEv6Nee2FaLQmeytSKJRM+PPlw82Eyt6K/NwlyiF4VMDg
	 BTLW2f0AEaa1jXvv6y9ffEi5tz+3iN1rApOuljFJgWrxEOeu38Iqdy0AYG/2TZgTqY3Cf
	 OEFEyyZWChAh1+yccqH4eDHd4J12UPlnOzNsDOSI+U+5ASeEQWXbK1G3EhyEiiUgi3tQi
	 toO3enogHA1gMPZd0YNkHmPL2uA+9uSfco5OuucvonlsOQdBw00n+Yvkrn708VJYrxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh27mF8k;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DB2606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh27mF8k
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso1012161eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905920; x=1797510720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLpg9KKFYaeNdYX663UZpItyXffYKOLYLkgsDHGGl+8=;
        b=Gh27mF8kXiRuPXWHKxksdZ0zM35fCnSVkJ7HIvSgp3Kuf5J5tOIOoBGvnOEmMzfCyo
         kF2m9sgKCmtZyPlbqkUxWRmcIxX+h0UBJ8wIi31XMSU5p62E4Yfn+7VI+qFAthndGlyi
         VSh1wIK+U3g/W7RaFwOnCtawCe9ZT2wbPKcJoTj+nJf+AsUHAz9ROlsA0q7K3TPeSeDY
         Filjeo+0MsmaZnKUV3S1dJm5dPxKKkd3aZTIldacEwl3pqhHTeDuk/3g/+8LWXBmCRoK
         B6ZuLbUgRYtqNDVfBBPXPVIiwbgS/3sjtGaP6qSzFSjqLtcS9iiZsVnuANe63h8UdyME
         e6Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905920; x=1797510720;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLpg9KKFYaeNdYX663UZpItyXffYKOLYLkgsDHGGl+8=;
        b=sf85BdP5Sh88H5gB7Ap4f4ePZO3paL9BiWrhwZAkumOSIWt3HQk4jpMbzj5zjC6VfO
         wrEfbFFDTFx7ckicw14YpDLBD8NWE1PYFHcTazaXMu9XchHq3BEeZlgW7HNwcqsgsgnk
         IMMSQi2c+yfFkA9D4uH4qT3ZEmI4W00amVzJrFZbOBsJ4HaG1wFKJFRB8Gc0H6xgX3Eh
         e5+wURfw03uY1k5xmgvXH19hVg8KgaFKyKe3z+pPHPzkNHYIAUQak47g7wZjm0yuuPYh
         9sD5mrn11I5sFjIy6NRoG+BIgmKNX1TW8mn98Bq75XWYS2YCuTYNFwxw6klmC0zSF1JA
         KCIw==
X-Forwarded-Encrypted: i=1; AL+hErHP/BbA5W38HlOx/qayE29+KYkxVcf5EkFr92zueQB29DG12LqeAe23xPhmG2H1Zd72ZsLZbBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jg8nXeh/AIP2NnM69rJcTgtXaaP8aAVcwrSS52B1ihTkWngv8
	4xVUsHQ3GmpVhR404q+nQEKfnYVSXfyES9Jn4gojFXtq5pHUucNKbPGT
X-Gm-Gg: AZFdTZeSryTOTueYiRIwK3t1wGry1KIlQMTu7QVRdTvGlEXp3N871+1FREp/J6CBY/W
	Guinv37kqetYWxToYUSuFooNJjRMOLyPQeFoWweixEoedC8toAt32qlQGwCvk4o5SSSAzE/quk1
	Jr+s2YHB2WB6fcm4ANlP2SEr/bzVyek7hPSCq+e6T7pDCfI2leMQyzKD6zjyovKQbS8vBO31QDm
	/Hlltoq1GyRgegbudo19+TPKTKVh8veeAts/BwfkBCdmPYn65Bq+5DPtiJWEzXFyNRGWzLRM5yY
	RONOkvuQCl/u+16YSp1VrQ7FbSHLTg2Pi1iRJmN48KrvH6ATDfO+gFVTNoQBZOIlF9akBEzUIGI
	/6ZtVJEKH5N5C45l+ElDW8kktmUbpgbIIY0UzyQ9rRe206u23UwTjAwlaAOQOhNVYvAYa1nqD4x
	W0fElZbXUci5i9GDXq7hNyZQUixTnicFoxxOYCP0KZ8ZQDZACz60nPtOTACJqwPoVVKMdfLSRsB
	nSnGrckRpC6aFnwo57i9F+ggkNpsS3qvUwDtoRsp3Y5WnBX/SBsoW9x+jR3WAA9wZHwiVV59DQP
	E38/A65vvvXI5i05Lu5u+qUDIZPDHN3n8l852a6yriCWHGzjzf6MX6vouEY+cnL+aDSTPbMX5l5
	njPQ4yv7aBGfpmjUpzqfrUQQ=
X-Received: by 2002:a05:7301:3d0d:b0:383:9f52:e54d with SMTP id 5a478bee46e88-389ccaf5fd7mr3566232eec.8.1796905919987;
        Thu, 10 Dec 2026 04:31:59 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm19984471eec.2.2026.12.10.04.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:31:59 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	co+ee82944c9f40b611@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] perf/hw_breakpoint: Publish attr.bp_type under bp_constraints_lock()
Date: Thu, 10 Dec 2026 04:31:04 -0800
Message-ID: <20261210123103.1212333-2-bestswngs@gmail.com>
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

modify_user_hw_breakpoint_check() updates slot accounting under
bp_constraints_lock() via modify_bp_slot(), drops the lock, and only
then updates bp->attr.bp_type. A concurrent perf_event_open() for the
same task reserves its slot before taking ctx->mutex, so against
PERF_EVENT_IOC_MODIFY_ATTRIBUTES on !CONFIG_HAVE_MIXED_BREAKPOINTS_REGS
architectures (e.g. arm64), task_bp_pinned() in that window classifies
the breakpoint by its stale attr.bp_type and admits one slot past the
limit. Releasing an event then indexes bp_slots_histogram::count[] out
of bounds:

  BUG: KASAN: slab-out-of-bounds in bp_slots_histogram_add (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:662 kernel/events/hw_breakpoint.c:244)
  Write of size 4 at addr fff000000703d410 by task init/72
  Call trace:
   ...
   bp_slots_histogram_add (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:662 kernel/events/hw_breakpoint.c:244)
   toggle_bp_slot.constprop.0 (kernel/events/hw_breakpoint.c:479)
   __release_bp_slot (kernel/events/hw_breakpoint.c:615)
   bp_perf_event_destroy (kernel/events/hw_breakpoint.c:622 kernel/events/hw_breakpoint.c:943)
   __free_event (kernel/events/core.c:5808)
   _free_event (kernel/events/core.c:5874)
   put_event (kernel/events/core.c:5952)
   perf_event_release_kernel (kernel/events/core.c:6062)
   perf_release (kernel/events/core.c:6072)
   __fput (fs/file_table.c:512)
   fput_close_sync (fs/file_table.c:618)
   __arm64_sys_close (fs/open.c:1574 fs/open.c:1597 fs/open.c:1584 fs/open.c:1584)
   invoke_syscall.constprop.0 (arch/arm64/kernel/syscall.c:35 arch/arm64/kernel/syscall.c:49)
   el0_svc_common.constprop.0 (arch/arm64/kernel/syscall.c:121)
   do_el0_svc (arch/arm64/kernel/syscall.c:140)
   el0_svc (arch/arm64/kernel/entry-common.c:797)
   el0t_64_sync_handler (arch/arm64/kernel/entry-common.c:816)
   el0t_64_sync (arch/arm64/kernel/entry.S:606)

  The buggy address belongs to the object at fff000000703d400
   which belongs to the cache kmalloc-16 of size 16
  The buggy address is located 0 bytes to the right of
   allocated 16-byte region [fff000000703d400, fff000000703d410)

Inline modify_bp_slot() into modify_user_hw_breakpoint_check() and
update bp->attr and bp->hw.info before releasing bp_constraints_lock(),
leaving unchanged-bp_type callers unlocked for atomic ptrace paths.

This change was developed with assistance from an LLM.

Fixes: 26c6ccdf5c06 ("perf/hw_breakpoint: Clean up and consolidate modify_user_hw_breakpoint_check()")
Reported-by: <co+ee82944c9f40b611@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/events/hw_breakpoint.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/kernel/events/hw_breakpoint.c b/kernel/events/hw_breakpoint.c
index 7a606213f33d..5c73bc155aae 100644
--- a/kernel/events/hw_breakpoint.c
+++ b/kernel/events/hw_breakpoint.c
@@ -645,15 +645,6 @@ static int __modify_bp_slot(struct perf_event *bp, u64 old_type, u64 new_type)
 	return err;
 }
 
-static int modify_bp_slot(struct perf_event *bp, u64 old_type, u64 new_type)
-{
-	struct mutex *mtx = bp_constraints_lock(bp);
-	int ret = __modify_bp_slot(bp, old_type, new_type);
-
-	bp_constraints_unlock(mtx);
-	return ret;
-}
-
 /*
  * Allow the kernel debugger to reserve breakpoint slots without
  * taking a lock using the dbg_* variant of for the reserve and
@@ -779,9 +770,15 @@ modify_user_hw_breakpoint_check(struct perf_event *bp, struct perf_event_attr *a
 	}
 
 	if (bp->attr.bp_type != attr->bp_type) {
-		err = modify_bp_slot(bp, bp->attr.bp_type, attr->bp_type);
-		if (err)
-			return err;
+		struct mutex *mtx = bp_constraints_lock(bp);
+
+		err = __modify_bp_slot(bp, bp->attr.bp_type, attr->bp_type);
+		if (!err) {
+			hw_breakpoint_copy_attr(&bp->attr, attr);
+			bp->hw.info = hw;
+		}
+		bp_constraints_unlock(mtx);
+		return err;
 	}
 
 	hw_breakpoint_copy_attr(&bp->attr, attr);
-- 
2.56.1

