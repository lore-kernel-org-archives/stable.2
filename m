Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101975;
	b=yStYv1NdPyplufyO+EIniF5qqFzWB/YQo/9X+yFGTXMrtNFi2NOyWbHRFtftkQPymDbv
	 9BuaPd20Hj+0/b+rLvAkkJVcyGeXS+cAK1Oj/oZ5WBEXshQHcCNC86gXRpssT1vmH2DZm
	 JjvfMYhgFVGAUeax/hUBm1hW67k27IT7IltgOSX1lMSm+YBjveqCWtdW+4zlv2SEnetMV
	 FabB21s1Zr8sjxT/dzMM5bl7+k34xALfid6Do+/Ldrxopj+taS4omnTRER2qmvf27Ludn
	 1kFtbht+tuSpck5V3qvXBrYPpqHzPV4e025x/VfzlITj5ji6Y3/WliM9CMv4ZUoZ0wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101975;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z1pbJm/MEaBGwLf8phC3d7wWyIhZyxN0+H71J8NQkQY=;
	b=p4eRp4Mufpj0RbVhQcw/mtwFecsX1HBhJC0t5DyHkb2sH3JtXaykJU3kODnoMPy++6rW
	 zG2l/Sh/UUSvuOaizsPuvUXy9uC01jkBKaa0MEvBYdlJyJkVMnjY4rh1GugYKMkVRypt6
	 nfg76x+1u66di1atRaFekpX8burNPPiVM420HF70llfV2v+QMVgTLziCXReYgzjqA51P6
	 EKvGPlhO8es1hHMrafrFHJ4PvhI3BM3h5bdg8Scs3Q+kKG2O/fV7JgusuzgOdY51vxjUp
	 t3PJmfocl43xc3dfArBFgjnuhbi77uTXkex9xxQNgYfyBGN/oEkN2TpiUtclqfqoA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N2+1rf64;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76371606A31A;
	Thu, 24 Dec 2026 08:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76371606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N2+1rf64
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798101974; x=1829637974;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Z1pbJm/MEaBGwLf8phC3d7wWyIhZyxN0+H71J8NQkQY=;
  b=N2+1rf64aIUZom4g+EBSHw9ovsgc38rNe0ZEZhLyxeQgTCqcYVay4Y/1
   h3ctzBh5JLib0N+cGax3s/+u7pA8cvh02wMAzG+XUgH/n58trywfs1fa5
   np6IcZZwJzoRcqdQjWL2zAMPxgLmAC/d+FJNhBPQYx9z9dg0lUx+ru5c6
   YktLYPraiQg7jKWNWplJNxySM3gAUVUDogI8zU95FrHIPLy1uxNuSMREt
   vKzTGqe0oV2FvxkmSrBIi6tyIzFH9ggJMsK8BIFdizyydrECfP5YdTI4Y
   ibjMNm+XPCK1A+HlEG6XK0S8xl0X5Eo3zebtp4Al6zL8m+IV+9dqorG30
   w==;
X-CSE-ConnectionGUID: WJVTouYkQmO9ReeNl1CPFg==
X-CSE-MsgGUID: cqIJCt00SoeXJvXumh5D1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7217745"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7217745"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:46:13 -0800
X-CSE-ConnectionGUID: Z6Vfur4vRtWqpSUcoPo2+w==
X-CSE-MsgGUID: wzw5XHDmSYinBKomP7Lz/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21422355"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa013.fm.intel.com with ESMTP; 24 Dec 2026 00:46:12 -0800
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
Subject: [PATCH 0/5] pps: generators: fix races in enable, disable and removal
Date: Fri, 25 Dec 2026 00:59:17 +0800
Message-ID: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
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

This series addresses races that can leave userspace waiting for events
after a PPS generator becomes unavailable. On Intel Timed I/O (TIO)
hardware, a disable request can also hang, or an enable request can
succeed without restarting PPS output after a missed pulse.

Patch 1 serializes sysfs callbacks with ioctls so that an enable or
disable request cannot race with another request's state update.

Patch 2 rejects new opens after source removal and makes poll() report
a hangup and an error on existing file descriptors.

Patch 3 clears the source and wakes blocked event readers if
registration fails after the character device becomes visible to
userspace.

Patch 4 cancels the TIO timer before taking the spinlock needed by the
timer callback, avoiding a deadlock when disabling the generator.

Patch 5 leaves the PPS generator core as the sole owner of
pps_gen->enabled. The TIO driver tracks the hardware state separately
under its own spinlock. If the timer callback stops output after a
missed pulse, the next enable request can restart it even if the core
still records the generator as enabled.

Voon Weifeng (5):
  pps: generators: serialize sysfs callbacks with ioctls
  pps: generators: reject opens and report a hangup after removal
  pps: generators: handle character device registration failure
  pps: generators: cancel TIO timer outside spinlock
  pps: generators: stop TIO driver from writing pps_gen->enabled

 drivers/pps/generators/pps_gen.c     | 20 ++++++++++++++++++--
 drivers/pps/generators/pps_gen_tio.c | 23 +++++++++++++++--------
 drivers/pps/generators/sysfs.c       | 13 +++++++++++--
 3 files changed, 44 insertions(+), 12 deletions(-)

-- 
2.43.0

