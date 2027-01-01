Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769724;
	b=x/EHwxewC6W4j84ZjAGguuk+JF6Alia41lBDBEbTmAomuQGQUGHwIkxKivNWc6EJkrsg
	 sAeFrN/YdwaESCT5cT33FBh29kdby5wL1+d5wUQnIn5BQZkczYE0F4hKT65d0bpu58TMH
	 thoUJFDu05MkA+szTo/edjiAwbLb5Yk4tpW/0BTJJ75Ejrw1J+3+yzeDqIbLZvac2hdHM
	 bxhIUvaom9pruVkeqyKlp61oab+Qp+jM+4WXEW9AJ7u0Kzew1rNTakeCDc99+mBs+zhP4
	 ncx8JkoZvR20PrkYHQPmY3xk7EscKdPALlHOCS/Fzs12auyqmrz0+/oRm5M/uZWL6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769724;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=OdjzK7Tftx9UP1EmLLrEYqWh5j1Vrhl9cwBn9IWEQ2Y=;
	b=dZojfrVxA1Gqn+s2/s5di93TtkK8/jOgTADw9Yf/SDRlOj3hAmEloJuhIYn0AX7RtOyS
	 eF86m5AuWdnuIeFJC5njVaRVKQ1QfJAInqObnqHilvJd86sy53JiUdMoHaRC8ndkGxQC+
	 /DgB6/0TECAxhhsVB7JeagrWvKCwYuF5KuJC4+l2U1VrkiNQdmdnduZWRl5BBdD6xsZjb
	 6NU85eGgRiWxHkPEzBx+rmxfaKQgHaXnSRZL9G4wKnVbPt5hVyugAweMLDBDaM/Z3E0QU
	 1TOjRGfiFrD2JGzOU8UdWAQkBIUAKQFRG5wnSMl3ePFDZWfUECqsifSdRMcoJy3Iaqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.177.127.206
Received: from out-utut-a206.jellyfish.systems (out-utut-a206.jellyfish.systems [198.177.127.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A67A606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 02:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A67A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k0nTC4h26z8sWP;
	Fri, 01 Jan 2027 02:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798769715;
	bh=OdjzK7Tftx9UP1EmLLrEYqWh5j1Vrhl9cwBn9IWEQ2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GZTy/ORwl+2rMDy3LcuMxxs3l32aTOv3R0Crd9G2zEh4WcxH+MfTEHL2fAibB0BU5
	 fgy0OVCA7EEO+WPyLzB7sVVTiNlSaJLVl87zaUyqDkdqxb/ZaXO99PKoBQJybmZ5GN
	 xHtO96iAZueB3dWz7ehVQTMh1dJeeKpkcaNDJWyHyLQCVBbmIrvQNNMrcwiJDOtprh
	 r/tLNQ7+DE2f6Sdi4UDYfSXqPcy13t2dFY59Oenlflch2k8AJ1kpieGFqyj7CHw8Jr
	 ywD1pVbc1MjBo3HDl++vNe5ar8nvsgOoiutZOAt+DopA71Li4l57p4mCCKqoZdExr6
	 RB6YcIbJJ7tdw==
From: eltavine <me@eltavine.com>
To: kernel test robot <lkp@intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Fri,  1 Jan 2027 10:15:08 +0800
Message-ID: <20270101021508.13020-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231194604.DOlHaw5o-lkp@intel.com>
References: <20261231044508.58439-1-me@eltavine.com> <20261231194604.DOlHaw5o-lkp@intel.com>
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
X-Envelope-From: me@eltavine.com

On Thu, Dec 31, 2026 at 07:46:56PM +0100, kernel test robot wrote:
> cocci warnings: (new ones prefixed by >>)
> >> drivers/iommu/iommufd/eventq.c:233:1-26: __iommufd_veventq_abort() asserts &veventq->viommu->veventqs_rwsem is held but lacks __must_hold(&veventq->viommu->veventqs_rwsem)

This warning appears because the existing lockdep_assert_held_write()
was moved from iommufd_veventq_abort() (where the lock was accessed via
a local variable) into the static helper __iommufd_veventq_abort(),
making the lock expression visible to
scripts/coccinelle/locks/must_hold.cocci.

I don't think we should add __must_hold(&veventq->viommu->veventqs_rwsem)
in this fix:

- drivers/iommu/iommufd/ does not enable CONTEXT_ANALYSIS and currently
  has no __must_hold*() annotations (other lockdep_assert_held*()
  helpers in iommufd, such as iommufd_viommu_find_veventq(), trigger
  the same cocci check).
- Adding __must_hold(&veventq->viommu->veventqs_rwsem) on
  __iommufd_veventq_abort() alone would actually trigger Clang
  -Wthread-safety warnings at both call sites: iommufd_veventq_abort()
  is an iommufd_object_ops.abort callback where veventqs_rwsem is held
  by iommufd_veventq_alloc() across iommufd_object_abort_and_destroy(),
  and iommufd_veventq_destroy() locks through the cached viommu pointer.

So I plan to leave v2 as-is and keep this minimal for stable; adding
__must_hold*() annotations across iommufd would be better done as a
separate effort if/when the subsystem opts into CONTEXT_ANALYSIS.
Please let me know if you'd prefer a v3 instead.

Thanks,
eltavine
