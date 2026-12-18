Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594661;
	b=lBmkh7QuhobW/YkNtoDdGuxj/VqHsYbOy/m68ehzCsatbG/x3LYnxKe0SekPrrnch824
	 3FCVUpHKSLEIMATtrm7lWAAFAq6IhIPKmmMKE1Id1dvDRxBX4fhGhD146vYd9Guw0y2ST
	 JFWtOOwtONz0bohdP2euKJlz/sb9w2iQy2HHZIXC35tberLYM9+78IG4+Iz+pNABPZWDa
	 co3zW+AO5WqlqeCKZwNAcz86WJEFoJbar1H6O2EVlRUr0uVp+ZV7WrlVBJDZJ/BeMSDIF
	 IbHQO9uMy+dQRvSYEvH0HH6ZQ7wx4Gx1XzLfJFf0fXH12Ogm8TlYYVaC85PqKKPbX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594661;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T3Mc8iae3qurSKMwjobpWxcmk1MarQlYJ1UU8QRvUYs=;
	b=oIIENTD6P4DkQcolGBtwwXEvoFGUWfBpCJb+NzwgkmC7aaUcvsG8bOeLzXFHwMy3zMMJ
	 tvkUfpMtqsiHlnF58qAUL3atg7AxltfQ+PuPivY+GFARbqXLry5g2kyCk9lkd0FtaWygY
	 5AGdHxz3pEN07kvRNbRkv8ITz8fTYxhKIKiPEksduyj5y5Deas0P3yzGDpK5dLWAfeQze
	 3C41IGsPo7u24RitwLX/HaS/O1dIGd58t07Lnr8tnVhPtXOxm7uvBOjS/SJiTlwcNoFRd
	 vhEY544fJtER8HKQy8KNPGyY2Q4X5qnvU59R1F+IEd46FlEBo2XKTZSI2iwy6gLkybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j3rsssV9;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288A3606A32D;
	Fri, 18 Dec 2026 11:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j3rsssV9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797594655; bh=T3Mc8iae3qurSKMwjobpWxcmk1MarQlYJ1UU8QRvUYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j3rsssV9nRUKsrbdE7xYROCqpRR4vYDvHflIRMNwZgl/GBq53A4hB77DyPlUS2379
	 8AD0HH5ttGLtPmP3pONsazi3R5nvTYCx3ELv1LMCjeVveXD/Q7HV3LqAWItNZFxvu5
	 oWnydcU9o4Jmdo7SlByEmQDGVdKQSwtpKBMRnEKo=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id CA19BE8E; Fri, 18 Dec 2026 19:50:33 +0800
X-QQ-mid: xmsmtpt1797594633tvrkljb15
Message-ID: <tencent_4185ECE0DFD0085A8C4F8FDDF574A32B5009@qq.com>
X-QQ-XMAILINFO: Oc2e0q0Op0JgmoCVPKpVule0XYsXkzFvVhWXbXHuSBloi0uzUi5FcJ30fGIg2j
	 tlFjdQmgT4CeYs8KT0AF3CjMXIkKit9ypgrMSWu2tzNO2bZXJc8YCDDKdHeXs/ktN3Zr17TzhDml
	 pOTojURH8NjeF1cOQp7mNqHn7H7p5s+gF8ZZhvrZfREgvTn4zmK5Kaggr7prR4n9n2JyM+x1tTAS
	 GD2blfVkcY4v6OnWC1lFCcsFkhmRMXURCkI5ICJa1P7TRaeXKSTBbNlGyg8SVNnbtTlkvghYcPtg
	 Dg5nRxRaXroe81RNip0YHKDGiWNn1j8B+ZOf2H7/Sc2n34OURu0S18P7fXGOey8Rv67E/lFlnX8G
	 FfAwLt1nGon003YBdWPMSkotTqZ0QFgA4dUSr1pPTQ7VjhZ4lF+CJsl8B8gVWQkxsz6Qx8BhbTa3
	 LK4t65nvYvmw1OiW58O48aVbZ2rUEOQfkrBWLfd7eQKOvjgqERkW1DH+IdzXzKn2se5JpQa0g+hZ
	 MKifxYLjnVdh/ybtpoJFZkj6azX2i6PVVSMcHl0Ch1k/68WfjhZnVnVqxBxzBq0PVK7kn+8qMGVC
	 m1BQxFv3F6zCB45ZxMNzvyeEkAVRSkMLxa3ys1xYcKLoef9iZ3b/PVGF99G6fkdYEl7G4LZTw6eu
	 ukDqVcxp85JkCh4ZsiEUdaLeTtaFz/dzA1gHMYWMgU/8Ebq3AYKrUGVuQ/adCz3U4XoV4GaCPw6b
	 nh8Y8kKWOeaFotupdD9hlropbKz5O7lU44iyFCuv3BpOZc6u5TqF4cmeqWM73ZRZAOR0RqBJzfM7
	 xufvHrpSdMTgHvzbYulhaen36l0dF4jDbZZYzZKrn+XfkT7iMR973Pb8aWAk+Oj6w9i1RILyPdqi
	 4G2lE+FO90qus+MZHnj5IZy/tNko0UsvJp/rt7fzpOTU+a4eVFLO+Z6hj7STJqMJ0bh5UinvhY9j
	 3wlek6LcLRafPC3TfjriEMqs5AQz6JtQMlvlAZUC/r+4JMeMs4dzCM0Oh+xpyoxsSwQgUQOEMLUw
	 cX4GZXBulnmY8QBOIsPiEQxGURvESzOJj5Ntz6CArZNiBETxg2
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>,
	op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] optee: avoid phys_addr_t truncation in dynamic protected memory pool
Date: Fri, 18 Dec 2026 19:50:26 +0800
X-OQ-MSGID: <20261218115026.1143-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113813.9768-3-1045704958@qq.com>
References: <20261206113813.9768-3-1045704958@qq.com>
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

Hi Sumit,

Thank you for the feedback!

1. Fixes tag: You are completely right that FF-A depends on ARM64 and
   32-bit only became reachable with SMC ABI support. I will update the
   tag to:
   Fixes: dbc2868b7b57 ("optee: smc abi: dynamic protected memory allocation")

2. Platform / lowmem question: To be completely transparent, this was
   found by static code inspection rather than observed on a specific
   production board.

   On 32-bit ARM with CONFIG_ARM_LPAE, "lowmem" refers to the linearly
   mapped window starting at PHYS_OFFSET rather than strictly physical
   addresses below 4 GiB. On platforms where DRAM starts at or above
   4 GiB (for example TI Keystone 2 with KEYSTONE_HIGH_PHYS_START at
   0x800000000 in arch/arm/mach-keystone/keystone.c, or LPAE systems /
   AArch32 guests whose PHYS_OFFSET places lowmem at or across the
   4 GiB boundary), lowmem pages returned by dma_alloc_pages(...,
   GFP_KERNEL) still have page_to_phys(page) >= 4 GiB.

   That said, if no real 32-bit OP-TEE deployment currently runs with
   lowmem >= 4 GiB, I am happy to drop Cc: stable (or follow whichever
   direction you prefer) when sending v2.

Best regards,
Jingyi

