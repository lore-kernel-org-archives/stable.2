Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701771;
	b=srfpOXSj3WGYbPputJz8yEYa5+dHDuqo+jfXYTJnFXGN6MvD9UXiRzZHv1NkPXZ3jCu4
	 UdWVygmCQJZw6YgnDfQ6Ppym7LRBNUHx/vhb2j+pL1TrK8NNm3JLDAPQ2lFVdhoUPIdB/
	 tMdRBpibxLfEE9dNMHJedYSgdx4bAqTL88MA5ECamMmVKX2G+iGDRov4l/isxyfn65399
	 M3sUJO0ekrn9ft8ny52MctTL1NnGBH794Owksw5fFJuRJTEClPo2A3RojO+mrfaiipI1N
	 zEkBEKaawK/VDz3+tsIhQH7342ribuivQm4BxeoY3UycEhbMUdft2HmPCEkSwkTbaew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701771;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nWseUQfCwhWdFgkBehJKFeabcrbSBSCyvA1nO4tM++Q=;
	b=uImPh/i92cUYwrWba6AbxQIR2Y43qU+D+OZGIpYxqEynQ2bJWjhFhgogcH7zyV88raHk
	 LKIo7gCWFGYLS1O0yfVEAeUOj5GZkFXxFpb15q5U/P7EKCUya8iz5lb3rzv7v+kUWCNxJ
	 sj5qsrbcmhmetcrcP8XyP+snbyVsrziUOu+UHRDGK4eSyeJXljtu2Hwm5PaMR6gbwlcxq
	 XVbbWBRu4ZsVnomon16d+Hj2mEFwsZmaUbns2qsde6pyI+TktZcwpmSAgiE6q4oCCKhMt
	 b5qR9l7uckcX9298qi88X3I9RXZVR/b+NpU9So7+T+uoafdDQZVg9vddEQb0MZlPLyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hcSOnrPE;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786F0606A31F;
	Thu, 31 Dec 2026 07:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hcSOnrPE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701770; x=1830237770;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=nWseUQfCwhWdFgkBehJKFeabcrbSBSCyvA1nO4tM++Q=;
  b=hcSOnrPEpxgL+yZfkcaFDSPjX0eIk0j4cvG/Y87SFTx81wK7VrBC7WYE
   Qz1i9Px01JDUxyms7PMqDidvleliGX4RXnQn+IUY3Oag0CVVoQLZCAEtr
   0vSpePEw1jnQwlL1392u+QVJW1FVUP3M/CzglqbTJNDfd/1zhaDpjA2dq
   bnfQMt7oBlHJZJD1zQx3aGZQc+PJyR325cZXZkVNig9f5HucIkEEmyN7X
   IdphOB/co4d2WNOm7omTkfzgRcH6vvSn6g2lrwjkSSrGX65Vu31vxpZqP
   GjEQY5LZhxcTmz35h2hKUV9ujuMMw2RavmV73/ufmDyMjXtq8lIs8sixI
   A==;
X-CSE-ConnectionGUID: 7mDB9r1cR0CPiNPI5p3YRg==
X-CSE-MsgGUID: 9QLGyri8R62uB2qnPka+0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626538"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626538"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:22:49 -0800
X-CSE-ConnectionGUID: PUzQ8s7JSpGZh6nfecH72w==
X-CSE-MsgGUID: 8LCtqqx8TSiNM5BHyp15CQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888161"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:22:46 -0800
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
To: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	david.zage@intel.com,
	weifeng.voon@intel.com,
	hong.aun.looi@intel.com,
	christopher.s.hall@intel.com,
	khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/7] pps: generators: fix races in enable, disable and removal
Date: Thu, 31 Dec 2026 23:36:10 +0800
Message-ID: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes races in the PPS generator core and the Intel Timed
I/O (TIO) driver. It also fixes a mismatch between poll() and
PPS_GEN_FETCHEVENT that can leave userspace waiting for another event
when one is already pending.

Patch 1 serializes sysfs enable and disable requests with
PPS_GEN_SETENABLE so that another request cannot run between the
driver callback and the core's state update.

Patches 2-4 fix event handling over the lifetime of a generator.
After removal, new opens fail and poll() reports a hangup and an error
on existing descriptors. While the source is available, poll() reports
readability only for an unfetched event, and PPS_GEN_FETCHEVENT can
return that event without waiting for the next one. If registration
fails after the character device becomes visible, the core clears the
source and wakes blocked readers just as it does on removal.

Patch 5 cancels the TIO timer before taking the spinlock needed by the
timer callback, avoiding a deadlock when disabling the generator.

Patch 6 leaves the core as the sole owner of pps_gen->enabled. The TIO
driver tracks the hardware state separately so that an enable request
can restart output after a missed pulse. This also lets patch 7 disable
the hardware and finish initialization before registering the source.
Userspace can no longer enable a partially initialized generator, and
a failed register mapping no longer leaves a registered source behind.

Changes in v2:
- Limit the sysfs locking change to enable_store() and use guard().
  (Rodolfo)
- Check the source under guard(mutex) before taking a device reference
  in open(). (Rodolfo)
- Include Rodolfo Giometti's poll and event fetch fix in patch 3/7.
  (Rodolfo)
- Share pps_gen_stop() between registration failure and removal.
  (Rodolfo)
- Keep guard() in pps_tio_gen_enable() and use scoped_guard() around
  pps_tio_disable() in the removal path. (Rodolfo)
- Register the TIO source last in probe (new patch 7). (Rodolfo)

v1 at:
https://lore.kernel.org/all/20261224170008.2261788-1-khai.wen.tan@linux.intel.com/

Rodolfo Giometti (1):
  pps: generators: fix poll support

Voon Weifeng (6):
  pps: generators: serialize sysfs enable requests with ioctls
  pps: generators: reject opens and report a hangup after removal
  pps: generators: handle character device registration failure
  pps: generators: cancel TIO timer outside spinlock
  pps: generators: stop TIO driver from writing pps_gen->enabled
  pps: generators: register TIO source after initialization

 drivers/pps/generators/pps_gen.c     | 57 +++++++++++++++++-----------
 drivers/pps/generators/pps_gen_tio.c | 26 ++++++-------
 drivers/pps/generators/sysfs.c       |  1 +
 include/linux/pps_gen_kernel.h       |  1 +
 4 files changed, 50 insertions(+), 35 deletions(-)

-- 
2.43.0

