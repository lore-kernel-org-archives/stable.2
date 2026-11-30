Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043717;
	b=XUT/9i1B8A6xwFovE5KCfSEYTqJTjc397Khe/Ua+XYBXj6pFp/matKtYGxDm/OG5ZhEU
	 MJkyxG0t68aoR1weCaVnRBaGutk4IC4NpwwLdRjJQjgVrN4S33KIRVJppZ9GTBdFoQzgP
	 meOqi6VywL8k4eopI99CgxSK8i/aOSAWzCXFNyufvEwlhWeIgDRkhvtbEfiEA39ATjn3I
	 iwYaLU+0rX2kDe/wIKK6SR0izNczPRpfsc81rZL4Bo7IE2/qq2jsKjYigheMppj/GjQYl
	 R1Rk3pJfdZGnqqySt8bKnoaw41bVNvEPtSe5agTl+s+T6WvVMFlHMoRzLPxqHWVwVdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043717;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=eRYD1/RDrjoGJIpxSak4pB3Zd5FjzW65PGmYFIw+HWc=;
	b=BQEXtjP269Rf6+/YsjKXYRlLxHPv/kJHTsqbJdasnjpf8HkkLfhwsUiYZkxy6bjxsj+f
	 5eRTd//dIMegIVHlchEKS7k6nchlF51cy47YbBcHls1FQoK+57vMbb0yTA63Dn424IWOv
	 blSAEGAgMIPCA0ezQARTMNNgdAAcu5vJT9QnCRr4zN8DPRu49dScMXUz0Th8gIlUc4Tk8
	 /eK0fGRqKVTQJ23RboaGB+DNA0SztGgCunIvSW9GNhxpsC+FdSwTmv+uFioHuV1SMdmSY
	 GI4RT6dmmm1NG18nywqtm9tRvf9zfWEmTP6ycWrRowXEW6qntWqaFz/NAFKi+9KJoLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="UnP/uHTE";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AGiqHCNr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DegvV77B;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z5IdvVGV;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAEA606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAEA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UnP/uHTE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AGiqHCNr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DegvV77B;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z5IdvVGV
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EDCAE220BC;
	Mon, 30 Nov 2026 13:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043715; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=eRYD1/RDrjoGJIpxSak4pB3Zd5FjzW65PGmYFIw+HWc=;
	b=UnP/uHTEg7zL0qIXjZcPcvRddmawdVDLeNI7x+CuVK8RN4pLRTwVboY0fVMZ4ZC49nbeSV
	J6UV3zkE76LvIYmSiXrV/YeIb3fsMmxxUS3+0YtmJ9KnH4uIbSNqMJboUnpm6rSzJS0VtU
	Yxi63898KmjIDUiPJsHV50Z2zST7fyg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043715;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=eRYD1/RDrjoGJIpxSak4pB3Zd5FjzW65PGmYFIw+HWc=;
	b=AGiqHCNr/FDj+oX4xbG5n1Bn7Gzta5sELGx/jv8PXPyN/ePIhzswm7N7a9hpImPQmDYial
	7tLo+9NPNIgh46CA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043714; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=eRYD1/RDrjoGJIpxSak4pB3Zd5FjzW65PGmYFIw+HWc=;
	b=DegvV77B6ePTpS5jodjdvCBH+5p8EtH7cBVN9/lz9GpfQDjYjVy9y314C6mAs/Xn5VKqAn
	fxZpb1JQMw+PF0LuKaSxaEDasd75j6na0X1hgXB7OF/eNFR0NafLEuAnUFhilsw0T/0YJi
	VJAgZFVFnVtdscNW9Xdys+qdpXMu3HA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043714;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=eRYD1/RDrjoGJIpxSak4pB3Zd5FjzW65PGmYFIw+HWc=;
	b=z5IdvVGVfS8OX2U3ekgcoB7AGRcHvz5oleTgbdmWpv6FBEnNaw3/ts+0qIxPwYl7wdnh5k
	+hYyD+t886GzoGBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 943F213326;
	Mon, 30 Nov 2026 13:01:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ztBzGMJzDWu0NgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:01:54 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 7.3 0/5] Backport of "mm: limit pagecache folio refcount"
Date: Mon, 30 Nov 2026 13:01:45 +0000
Message-ID: <20261130130150.389514-1-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Hi,

here's the backport of the "mm: limit pagecache folio refcount" (or part of
it) to v7.3. This was completely trivial, all patches Just Apply.
Note that these backports, as well as the following ones for 6.18/6.12, do
not include the net fixes, which haven't hit mainline yet.

Anyway, please consider for stable.

To: stable@vger.kernel.org

David Hildenbrand (Arm) (5):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/mmu_gather: flush pending references early before the folio limit
  iommufd: fix cleanup when adding memfd folio pins fails
  mm/gup: limit pagecache folio refcount when grabbing references

 drivers/iommu/iommufd/pages.c | 15 ++++--
 fs/fuse/dev.c                 |  4 +-
 include/asm-generic/tlb.h     |  4 +-
 include/linux/mm.h            | 89 +++++++++++++++++++++++++++++------
 mm/filemap.c                  | 28 +++++++----
 mm/folio.c                    | 26 ++++++++++
 mm/gup.c                      | 32 ++++++++-----
 mm/huge_memory.c              | 32 ++++++++++++-
 mm/internal.h                 |  4 +-
 mm/memory.c                   | 41 +++++++++++++---
 mm/migrate.c                  | 11 +++++
 mm/mmu_gather.c               | 10 ++--
 mm/shmem.c                    |  7 ++-
 mm/userfaultfd.c              |  4 ++
 14 files changed, 249 insertions(+), 58 deletions(-)

-- 
2.56.0

