Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910664;
	b=HWltkBpyQEQhEfzSOGCqmAc/T+FaDawIXPklENhijN+tXUwUc1ut2mgB7ttADYveaG9u
	 5Zd/I4Bgvnp1pFNwyQqUuSwDJtMjjOc/hOXQp16QqpAdDVVK//kYwOpkZvkYpR5FJrDIz
	 8wLaM4opND3sM8/Z7P0dzlr8e12rMHnYf8YxJb2P8KeOamLBrQqiH8sNGvs752uOLlTOy
	 vneaNVCdN46+kY9CoqhdL5Om+aZdudGsumvr+Z9JBRlZrFchRB97KRH5GCuTKymbST1FF
	 3Ysg8Aak/iXI/jTe08IVc02hbTowGo/7Sz85KBZgWq0baEDVNrGH1EEf8ET+RPP9CGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910664;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DuZdosa0CoadiRfezbu498xhqmMpAFZ71x8N2k5noMA=;
	b=pDA37oc0YqRYXg1sp4ArBlQiIeDoQWM0THujbbQG9qUHi3XHGTsGYv2cQwQ8+dJ9prYk
	 aqI9SAaTfcrJzRBX7rwq8brslpf0X1D6FPwFUyRCMhZHGFwi2+zbDlJ9drX4a43gIbsra
	 PWwwc3lEUF0P2HHlRNHt4sGxngkSC6aiL+qydIQUsD9Rp7WT8xNFlID/Ga00Ol9BR0WEM
	 yZ0rYrVZ3n1KXw1XuCKsw6PK81prrOg+8ud+MKdCSrYJ7qKAUVsvuR5IpYd4piSTcj692
	 ke9GTxDE6gLEmILawbrWeV25XKHkSujEKj7d+TfrTn6oV/OwIR8lA4uquOrUt9pcXNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T+rbBy7Z;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2485606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2485606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T+rbBy7Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796910663; x=1828446663;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=DuZdosa0CoadiRfezbu498xhqmMpAFZ71x8N2k5noMA=;
  b=T+rbBy7ZyPmSjNOyFwq/WwSHrpqxY9P0hnqXNfqZSiVFdjWajaG8iF8v
   wwag7zwcp3bsYqlYtG2QahvN8eth7bPw+UmEwGGnIw/aPG7Hq1L0HsXoL
   N8HJ4P4T+YocpjsWDapfQDxVUXQP8VVHxDg0BEDPCJhKzOKS3XePJSGMU
   nI8VKU1rltqRm4xW83akvHInzwRIgfwlKzGTRgPjSoFA+xZlBdEbA4ZU4
   rQBJxTQo+mlt2/SL/ngZj3dbJiPeYo7Fmq6pTqwC+6gn+4gKrjr26ui/d
   1kyVzzlObeHfHmxuLZR5DsEZGFGCP455IFRm6P/E+dmsmrTUNWEXJhFMf
   w==;
X-CSE-ConnectionGUID: t2d7Z635Rn+GWd7zXDRd9g==
X-CSE-MsgGUID: IIdomlvXS5egs9zuXt+Ukg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5781292"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5781292"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:51:02 -0800
X-CSE-ConnectionGUID: euL2b8pSReydJj6/RSKbsw==
X-CSE-MsgGUID: zkgsSJKLTbuTBiTCNn9lDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16115040"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 05:51:00 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>,
	Ramesh Babu B <ramesh.babu.b@intel.com>,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	anshuman.gupta@intel.com,
	badal.nilawar@intel.com,
	stable@vger.kernel.org
Subject: [PATCH v1 0/2] drm/xe/i2c: Fix teardown race
Date: Thu, 10 Dec 2026 14:50:56 +0100
Message-ID: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

Reported by sashiko.

Heikki Krogerus (2):
  drm/xe: Add xe_irq_synchronize_irq() helper
  drm/xe/i2c: Fix teardown race condition in xe_i2c_remove

 drivers/gpu/drm/xe/xe_i2c.c |  2 ++
 drivers/gpu/drm/xe/xe_irq.c | 12 ++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 3 files changed, 11 insertions(+), 4 deletions(-)

-- 
2.50.1

