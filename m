Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888633;
	b=0Kg5DCUtdzfkT3Ov8Aa0X6L9bEu4vs/Gl+r3KfMpy8+XZG3IsDSf+Pro1OQbl/M1wlpt
	 hTizQfUjqA7g7d+fomzbmsH6jU6ytb4Z0cfe6ujA8oo7PDFhPcHvnT21Owb8Ae+GGbCiY
	 2LLfmjxU7l+M/Hh4K65RKw4YchDKUxAtfiGhclCNhw3IcDId3RgIEWXAOHInDokiPV6zv
	 dxtynt3o+JRvP7KIrm+1/ROcKrD6TSfl//TAf2zDyMN45yOUJvNbci9Cej/XEC+DXqlU2
	 koEZ88SzSVmzaoi9LvNN+T4SUwo2+rd6XADgdMoPMPExNURt+AjHpNAka5tgvTEhtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888633;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7wzIjh4DscaF0D5IJHDQCgGr0IV6uY7Mb4P/fBNMAFQ=;
	b=jmBa9sIhvh57JcxDSEbB4ZBmOrCJArfFrdnkVkTv6tQBlZf0lVhCWiOcpu57yDxqadJf
	 qKoKT1zeV07x8D/TKENeBE4CXl7qtbzYN64KnYnjlahUcldo1NLqhudOY8hLroWn+HpMX
	 R6qQNY6HvWDZnm93BADO7Mq2211vVlGmcubTjQvN8LAQWO5WHf7MMvvWWjRBx//t5qXgH
	 73bQf4JLtLj7QzMFXLHOltKap4K9vnY0FDOMLGBJpZjHjsovd8NgUUCLSY1oeup+7Fah7
	 Dl39OM16CZsbqwy2W+DCzpG+yAV4RPswqw7QUW1JswzaAdGOXuHi6XsAivHTC9Dabmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=DwG6dQLe;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA290606A688
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA290606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=DwG6dQLe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796888629; x=1797147829;
	bh=7wzIjh4DscaF0D5IJHDQCgGr0IV6uY7Mb4P/fBNMAFQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DwG6dQLeahalX7JeiB+FU0ObFvi0oQv0f+IC5LuL+Ich+FFfD14GYaSt0RHKhYMnT
	 1iVoixJmxqQsXreD8geYm6hjHSRBI847VvIeLZCLdoLLsIP8PNtrUs4q7mbfMgaBfm
	 TZpM2beVaLMkUlGK+gBCz3iXskOVKT2SHvb9ZgGhgLMLgMgDjW1Q0igiYZHYvV/Dea
	 j3k0Q0vhSPQvz+gCPotbkHut1Z+12QhHODbW/WmrAqXBoNZBwJQ0oQ7syNF73ez1W9
	 5h/yK2KCNM29F1Eu2Qm+enk2AL0OsrebgRpaaWrn0Dw6Pe7LdzqQ3Qfj4n9LtDt9My
	 jZ6icH1cVrFag==
Date: Thu, 10 Dec 2026 07:43:44 +0000
To: stable@vger.kernel.org
From: uugzozefng@proton.me
Cc: Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org
Subject: Stable backport request (XSA-544): d03e35d8317a and 9a4a429a9682 (xen/events & xen/blkback)
Message-ID: <179688860738.736059.16294977363918112958@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 34b79bb4c5a3cfb0660a45463f5114506d0e4603
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello stable team,

Please queue the following two mainline commits (Xen Security Advisory
XSA-544, merged into mainline via a05103f55401 on 9 December 2026
without Cc: stable tags) for the active supported stable trees:

1. Commit ID: d03e35d8317a1bf2d8c0878472c37fb0aa181307
   Subject:   xen/events: take xenbus device reference for events
   Fixes:     06f45fe96fcd ("xen/events: add per-xenbus device event statis=
tics and settings")
   Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y

2. Commit ID: 9a4a429a9682a019397fe138615ea4aa99c6203b
   Subject:   xen/blkback: avoid freeing xenbus-device before end of use
   Fixes:     814d04e7dfc4 ("xen-blkback: defer freeing blkif to avoid bloc=
king xenwatch")
   Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y

Why they should be applied:
Both commits fix guest-triggerable struct xenbus_device use-after-free
bugs in Linux Xen PV event handling and xen-blkback when a peer resets
its XenBus connection state to "0" while delayed events or block I/O
teardown are still in flight (https://xenbits.xenproject.org/xsa/advisory-5=
44.html).
Both commits are small (< 35 lines each) and self-contained.

Thank you,
faycalbaklouti

