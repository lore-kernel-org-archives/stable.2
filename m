Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073556;
	b=Qns01YxLVX6V7aGhIYBOt93T5ssaYzuO5B4Pg7fgVh9wPow9R9A5bF4v5manJT3ixJmA
	 CmrKv9Ot4V3KNfiiRlzPzEUOLW8T4kd3L82NwegffspHbahhNvurDUjk9SX5pHUPws/IQ
	 AEaQQN3jywgDAopkkAhyfHiA1PSOY5vysNsG7Z2seRYR3A4kNxhdO+g6g9McSfDDByD/c
	 wBr50Bfykv2DIpIsfKSd8WaCEsOCzOtl6zw+Xo7fg7gIKz/yHK0F3RlfbColIS4DdPgC4
	 5RYcexlinG45xz9IitzTmriAttfQGZ08iAfP5xIYdLO/kvMUjWYCri7JHk8Uv+4PDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073556;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HLHh1ZuC3qWpAv5If68Nt0JGZILj8oUpZtWI/HVhFZ4=;
	b=Bo8IztKh3vWSYHjnJ5NQgFf/a79TtPbkiMnHBOC11zllIrSmzjIQuW0digjdbqu5Y6JF
	 sKEJUNx41BWY+/sbnwEnNZTsEU60Qclxh0ihaY9sd1tYydCwbYWkjDWYk3u0QFA4QlfJx
	 zvSgmvXu0ldK+ye1T2VNRTK7xugOJucGZaTDfOFe8TilNVizfb3N8mjBisM/TdNnG73iC
	 iEpOM/gf/kZGnhbb00TgnDDBzLFGdRnCejLHzouDZXA9JA3UmwOZUgvBT7Hih7WFzA6Pe
	 4zcA2uuvHWj4h/6DcpICD0qKcSnO3Y8+IqyLUd5fTfVGQc2zAeQ4xFuyJ4g07NfM9WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hYzJRu1z;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A070606A327;
	Mon, 30 Nov 2026 21:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A070606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hYzJRu1z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796073557; x=1827609557;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HLHh1ZuC3qWpAv5If68Nt0JGZILj8oUpZtWI/HVhFZ4=;
  b=hYzJRu1zktsNCYowvJWmAOeIODEHmrdOvM66GFz9lhDhr+TnyF9ZhXAq
   88mzygbPzgffr/WUxvDTVKd3i+p4/54smC7LitE2MIvuTg9Jbxp2PaDdw
   9eed2JI+Rrdc5I/SaA3DY4Tw+fuwfEpPM4Etcoq78HDDmp8J2/xR5mu/t
   y+WhKhJwyN4XsgalxOqwG2hD6vxQzuRFpyNj7KQeJ+lnBUImf82XDQ6W3
   7nLBiZN+Ac1PwiiMowoQDqMIphDlvsT3+/txiK+XiFkIbEbv9FO3d8bGs
   n7+Sf/sRB0XWPKNgm+R52Niml68WDEuz7MfZHFIZtFnoRg38xDyNIdlIG
   Q==;
X-CSE-ConnectionGUID: AZr535bISU2FVTl0zXbkWw==
X-CSE-MsgGUID: m3oFlfjqQP+kXPNfcHPhAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4989745"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4989745"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:19:15 -0800
X-CSE-ConnectionGUID: C97j7eVCRBSI8fdcpWD8Yg==
X-CSE-MsgGUID: v/nrWeKiRR2IUI2jB3K6Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13166745"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by fmviesa005.fm.intel.com with ESMTP; 30 Nov 2026 13:19:13 -0800
From: "Chang S. Bae" <chang.seok.bae@intel.com>
To: linux-kernel@vger.kernel.org
Cc: x86@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	weiguixiong@bytedance.com,
	omermetekaya0@gmail.com,
	chang.seok.bae@intel.com,
	stable@vger.kernel.org
Subject: [PATCH 1/6] x86/fpu: Remove remaining fpstate reset for init_task
Date: Mon, 30 Nov 2026 20:51:37 +0000
Message-ID: <20261130205143.1258369-2-chang.seok.bae@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130205143.1258369-1-chang.seok.bae@intel.com>
References: <20261130205143.1258369-1-chang.seok.bae@intel.com>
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

The init task has no FPU storage, but the fallback path that disables
XSTATE still invokes fpstate_reset(). Remove it.

Fixes: 22aafe3bcb67 ("x86/fpu: Remove init_task FPU state dependencies, add debugging warning for PF_KTHREAD tasks")
Signed-off-by: Chang S. Bae <chang.seok.bae@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/kernel/fpu/xstate.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
index da303714379cd..f69eb0a596f44 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -778,8 +778,6 @@ static void __init fpu__init_disable_system_xstate(unsigned int legacy_size)
 	 * XFD MSR.
 	 */
 	init_fpstate.xfd = 0;
-
-	fpstate_reset(x86_task_fpu(current));
 }
 
 static u64 __init host_default_mask(void)
-- 
2.53.0

