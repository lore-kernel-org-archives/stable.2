Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261439;
	b=FLmllJXOlGhd8ve6QIoBx2KzvhWPbcKtjnBl0ZGdQEP2fuCgC7eRz8Ao6dcyg95syWWY
	 CSK+zJ1eNIdMREAzjAkV5EdRJ3GoguA5xs17gSVQT5dAp4mQ1KqDHQ8dByv1id+tm23TD
	 RTwlYc7JFnoUdqP5py8Md79KHwMWRPBAUuEUSdRFWunpeGpK0e8TsyNmiEEPrVzskgA1r
	 PtGDffENLU7sr6qWYsKOIwzRv5S6a6hfERPZ7MvWUoSb/XtTI2SpVIYZEO6jgg1xoaHdC
	 yM1XlHyfXDN8OLm1dXyLD/e/j9bcYuLzEEPQ9L4KQaypyyEqecszGIHVam9O1XG3aRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261439;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RTkADrQWZKBa0WQOgwOpfUuANITEJQPBo87Rd4LSbbw=;
	b=smbpBmn4LkAzVbDU+tUHGJr5Mo4lxSWGcCPAgiCkakrENF5HZJXLsS93zN+BEqVuW77u
	 pNAR4Mj4YM/Yxmy9DcIHkfJA+Bgj4sCmhskFV1jETtO/TwqvZKpZCrJLpUOvmN3/G9/i5
	 alA8XBx/uXkaY2bVrQApoQ6ZQGs4r1/XiLohkRYlLrPSNURdDlQnoq26WXfC181A/UOx/
	 APOTEEDfxinzLYAluzZTNjYaN+xjgkZefkjxZsgUJHx88pK28A9dugPlea2iy8Eg6aTaG
	 DTWTGp3fh41g0o7c09drfIOz4s9SictBoE6K91fchHdb2u+QDju4IbEnhLVdwslDqWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K1H1Axvd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9786A606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9786A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K1H1Axvd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=RTkADrQWZKBa0WQOgwOpfUuANITEJQPBo87Rd4LSbbw=; b=K1H1Axvd3+DDIxBNuolTy6lrl0
	kWlmHP8Au4Duan3mB6ghViz/UaQRI8WMzwsT4Hd9ySBhKzI3frda0CIBw8Yg9Qpa64Mgv4Smc1cHB
	hldyxMM2qCUlaaF/fzAI3WU1HI+weSUeNB/PWmXz2o/d3p51DeCgaEoJFhiQKod0J8sBA6k26q02n
	yHlAQ4QNQojp9hoooLaga57g26C7Rq07MszSdIlGoQMF9cqQtmkcsiw4WIXFM8TFjiRfvxfn6A1oL
	+dFDcb5fOT74OjgBz9YyHnfHnbb7FaOo5uxV2WtRtrgaPgVhElrelm2pw70RuziDNB87ywkeU2o8U
	7wANlulg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7nh-000000080dn-3dC9;
	Mon, 14 Dec 2026 15:17:18 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: stable@vger.kernel.org
Cc: maple-tree@lists.infradead.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 6.1.y 0/3] maple_tree: backport of the rcu reader fix for 7.3
Date: Mon, 14 Dec 2026 10:17:07 -0500
Message-ID: <20261214151710.1765458-1-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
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

This is a backport of the rcu reader fix and its test from the maple
tree fixes for 7.3 [1].

Patch 1 is a revert and has no upstream commit.  The test change it
reverts depends on ca80f610045d ("maple_tree: try harder to keep active
node after mas_next()"), which is not in 6.1, so the userspace tests
have failed since 6.1.43.

mas_next_slot() and mas_prev_slot() do not exist here, so patch 2 makes
the same change in mas_next_entry(), mas_prev_nentry() and
mas_prev_entry().

The warning and bug_on update is not included, since the debug macros it
fixes are not in 6.1.

Tested with the userspace maple tree tests.

[1] https://lore.kernel.org/20261103020724.2614498-1-liam@infradead.org

Liam R. Howlett (Google) (3):
  Revert "maple_tree: fix 32 bit mas_next testing"
  maple_tree: fix rcu reader NULL dereference after the tree is emptied
  maple_tree: test emptying tree while RCU reading

 lib/maple_tree.c      | 132 +++++++++++++++++++++++++++++-------
 lib/test_maple_tree.c | 154 ++++++++++++++++++++++++++++++++++++++++--
 2 files changed, 257 insertions(+), 29 deletions(-)

-- 
2.47.3

