Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711560;
	b=mthPf1QdaVhaQtnG68FCkyzJNkZKlKrO3ynTbg8YT70C1+iAxIRmi2Y0M1Nn0foBhGdQ
	 2xRwlAKGLUHQN78JQ2AjROdlErAasnI31hQey8U6Ot1jK91AcETFepaEu6ufEYpvVlslC
	 Lgp1e1BJUbpQmWskXNis8UYWKzT93tdEfhcKpBVHPG8mimxBIdS+QTiwv8zis4CDeWhYN
	 oliWrxHiqOZvlFO+2TlEYsQoypYeJA72ztpaZHFxA9vmxHkrSyQpEcK8YJM7D4V2R3dyD
	 bkaPZHVa6GIloiHdS1sgXq55p2GW9jho9qy9QaV5miMSeTJoytOPORQxLhbsuCDqDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711560;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GI2EWm3ZE1ofzD1CPnOUhp0SRaCwEbpZid64SPt7Vxk=;
	b=nFZuLAzy4e4PzNPJuUPT5C7pTK4dmk+rJCJ9PKYWSFWetdPcnOqL48lwo7xIsaIxIaV6
	 304NBD9LpKNsEnbqZPgXZMmwWByIwjhoJL5NCYWoAgr2vOMSiG4xQBWOSu1EFSyPi0ESF
	 LvnM1chhK51B8Q1sbA0+FaKk/NE7Lft7UuXQyliZfjiR0nSptHGCR3yjdnecYkzm56J9h
	 ZGdm28CYZzaADNyhTZdkVa3dI1H1+Gdm2/lvisPEzVfaLRz5rb8mxwYfSCOK+nqkaaF33
	 NfZ9iATDZiTZ8o/waKt8V82DnrEExPk0vAa8zvSMFH8dDZuCYArIxyaDUhv36fLuw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DYteVNsH;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B05D606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B05D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DYteVNsH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=GI
	2EWm3ZE1ofzD1CPnOUhp0SRaCwEbpZid64SPt7Vxk=; b=DYteVNsHgpeeTNQilF
	sIW6enC3e7S+oMX8rYO4PseNzstjUmpBCeTszCu+BzHI8L84rOiUTFVtjpwWb1aX
	+1TGXwDtBCv06jnzKC6ULTthgIvEjKwiwSCeGgw3VmD7vDoUri5zfseivgm17ISW
	CqtXgdyQaFzCEcklLDyv8zEdo=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXD+tRpBdralKkNQ--.1519S4;
	Tue, 08 Dec 2026 14:31:54 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: liviu.dudau@arm.com,
	sudeep.holla@kernel.org,
	lpieralisi@kernel.org,
	linusw@kernel.org,
	linux@armlinux.org.uk
Cc: linux-arm-kernel@lists.infradead.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: versatile: Fix device_node reference leak in intcp_init_of()
Date: Tue,  8 Dec 2026 14:31:44 +0800
Message-ID: <20261208063144.4106824-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDXD+tRpBdralKkNQ--.1519S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw1fAF15GryrXw15ZFyfCrg_yoWDCFgEqF
	s293srJrs5XaySvws3ur4akrZrCw17GFs5KryDAr17CrWSqr1fCr4kZF93C34rJrsFgrn8
	Wa9rWr1ak3W3WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRCdgAUUUUUU==
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC1Brf6msXpFp51AAA3U

cpcon is obtained from of_find_matching_node(), which returns the node
with its refcount incremented. It is needed only for the of_iomap()
call, but is not released, and the early return taken when of_iomap()
fails leaks it as well.

Release the reference once of_iomap() has been called, which covers
both paths.

Found by code review.

Fixes: df36680f1a71 ("ARM: integrator: core module registers from compatible strings")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 arch/arm/mach-versatile/integrator_cp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-versatile/integrator_cp.c b/arch/arm/mach-versatile/integrator_cp.c
index 03dfb5f720b7..962d956331f9 100644
--- a/arch/arm/mach-versatile/integrator_cp.c
+++ b/arch/arm/mach-versatile/integrator_cp.c
@@ -120,6 +120,7 @@ static void __init intcp_init_of(void)
 		return;
 
 	intcp_con_base = of_iomap(cpcon, 0);
+	of_node_put(cpcon);
 	if (!intcp_con_base)
 		return;
 
-- 
2.43.0

