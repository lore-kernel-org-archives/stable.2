Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756372;
	b=HqIgDZLQJ7RbuvI+TQDp7swdpA/kk7G1GrPLDVkfV7NdnBH8doMZ2HY/wUwDfCgEoVtv
	 MLbWQlOLA/BpLM8yxnRLK4E9D46L1aecEcp92/B8i486H7onLxF/Gogh69ygY4EuV7Q8y
	 HeVSfo86K4YjsLtPdh9ZgRvWKq7LmisUVcNbCNfuT4nEU191ajmVCRjDKI1MZ2DmH0G9V
	 VFft2NsHz1nVeoPHiZMmeJktxi9mlRgmPDSEsI884u/IqmeqUWFXE64EdQQhXNiq6mYbf
	 mDrBDkRwIqaC14ID2M0NoDTh6fUGqweqCM6umsT0Z3MjKsKFreQg28VaUyz90h5I9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756372;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=oJcAjpmmuMdIr74LlCCS8tdMqSxvs5mqk1TjT/1UGZs=;
	b=RbK3V/yDCezmNaAg0KFEzMGGEtJFhiu/KfkoCPMHS6iDNMbddvCM4RIaIEj/jdo3rsIh
	 jgnOQiJUI/HDsvBmdGxoRFythiIrH1F9FaWQ+ECBdbwyrgEr41AVE6sVuZdns06GewkT3
	 z2/Mjb1inx3hAoLmvmTjzdGv4tKLAhvYgT+PO99m4Hhd6mmXaqiUqZsAAvfyiFFdJMTOW
	 EW+o1xfuv6dBswT+l3dwErL2Myt6WiLGdGKh12S9YF2kJuw3RHd3ED9ZyxUOgN0JMowFh
	 Qb2sQ0P+O4HxppZokVveVxkmsOUPXqq7KYBnr7tKijoL6oL34XVjWQTP4hMbljHvndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h9ATxvd4;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C76606A31A;
	Sun, 20 Dec 2026 08:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h9ATxvd4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oJ
	cAjpmmuMdIr74LlCCS8tdMqSxvs5mqk1TjT/1UGZs=; b=h9ATxvd4IsrkWF6KrV
	KKbhq0e4CmM2gegVOCUUl4SZKlw64j48EPn5utpCMP1n+v0mXYIWAIVIpmHvblBY
	EuVE33+CTF4aWzW+566JZh1jBL74GXd5pBz9qO8K+0+waFkMCVpJU0XWUHUDjcwq
	S5h6QgTHbWJP9TAn4i06JG4xE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3X1WilSdrJvvoPg--.31267S2;
	Sun, 20 Dec 2026 16:45:23 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: sgoutham@marvell.com,
	rkannoth@marvell.com,
	gakula@marvell.com,
	sbhatta@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] octeontx2-af: mcs: validate ctrlpktrule index, type, and ownership
Date: Sun, 20 Dec 2026 16:45:20 +0800
Message-ID: <20261220084520.82993-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179715750780.3136.4916792940106043374@kernel.org>
References: <20261209100339.2310082-1-zihengw03@163.com> <179715750780.3136.4916792940106043374@kernel.org>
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
X-CM-TRANSID:_____wD3X1WilSdrJvvoPg--.31267S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw1fZF4fKr1fuF48Xw4rAFb_yoW5Ww13p3
	y0gayUKF43Jw4I9rn7AF4jqFyUurs7KFy7uw1Fqr9ru3W3ZryFqFW7KayjgrWDGr1ktrya
	gFs2g34xXa1DZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRzHqsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gMygmsnlaNIeQAA3W

On Sun, Dec 13, 2026, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Do the new ownership and range checks stop one function from writing
> another rule's registers here? In mcs_reg.h the DA_RANGE macros step 8
> bytes per rule, but the MAX base is only 8 bytes after the MIN base:
[...]
> This makes DA_RANGE_MINX(1) the same address as DA_RANGE_MAXX(0).
>
> The COMBO macros (MIN 0x4080, MAX 0x4088, ET 0x4090) overlap in the same
> way:
[...]
> The commit message says the old code allowed "overwriting another rule's
> registers". For that to be fixed, does the per-rule stride also need to
> change (for example 0x10 for DA_RANGE and 0x18 for COMBO, checked against
> the hardware manual)?

Thanks for the detailed catch.  The 8-byte stride in the mcs_reg.h macros
for DA_RANGE_MINX/DA_RANGE_MAXX (0x4040/0x4048 + a * 0x8 and 0x5d8/0x5e0
when mcs_blks > 1, plus TX 0x4be0/0x4be8 and 0x858/0x860) and
COMBO_{MIN,MAX,ET}X (0x4080/0x4088/0x4090 + a * 0x8 and 0x648/0x650/0x658,
plus TX 0x4c20/0x4c28/0x4c30 and 0x8c8/0x8d0/0x8d8) is indeed a
pre-existing macro overlap.

v2 intentionally leaves mcs_reg.h untouched for two reasons:

1. This patch specifically targets the software validation and mailbox
   race bugs in mcs.c and mcs_rvu_if.c: uninitialized offset on unknown
   rule_type, allocation spillover across rule types, out-of-bounds
   ctrlpktrule2pf_map[] accesses, ignored mcs_free_rsrc() errors,
   rule_idx underflow and BIT_ULL(rule_idx) shift UB, cross-PF ownership
   bypass, shared BAR4 double-fetch / in-place writes, and missing
   rvu->rsrc_lock serialization on writes.  With v2 applied, out-of-bounds
   and underflowed MMIO accesses are blocked across all five rule types,
   and per-function isolation holds for ETH (ETYPE_CFGX), DA (DAX), and
   MAC rules.

2. Fixing the DA_RANGE and COMBO register strides in mcs_reg.h requires
   verifying the exact CN10K-B and CNF10K-B register map against Marvell
   hardware documentation and testing on real hardware.  Guessing a
   0x10/0x18 stride without hardware confirmation risks breaking valid
   register offsets in a -net / stable bugfix, so that should be
   handled in a separate patch by the Marvell maintainers or with
   hardware verification.

> [Severity: High]
> This isn't a bug introduced by this patch, but the pattern fixed here
> still exists in rvu_mbox_handler_mcs_free_resources() in mcs_rvu_if.c:
[...]
> Since this patch is tagged for stable as MCS mailbox hardening, should
> these paths be covered too?

Those issues in rvu_mbox_handler_mcs_free_resources() and the other
general MCS resource handlers (flow_ids, secy, sc, sa) are separate
pre-existing bugs that were intentionally left out of scope to keep this
stable fix focused on the ctrlpktrule alloc/free/write path.  They can
be addressed in a separate follow-up patch.

Thanks,
Ziheng Wei

