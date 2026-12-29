Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524542;
	b=Hz475WwXAh0L6Mb9xJjwdlFNrdjIlst/PJ/3xqlrygAeb4a1E7+yDxRQHvuSNmkdSJVj
	 5eXCRoJLe+i8Az5mNPuMwXM09l0Wo/Ga642RNPSBjYPSUwyGYcjYg4zhezG0b1D8uBwQs
	 o55gAU27BbPVw4ESCoM0kAZioVU5azxVtRP/5vSdB2iAG911Nw/28uIEIToK2VKe8hHJN
	 kCf863LamF5rgeOmcuVJdadxYWqfg6EvP/3PYP7T+BeRNGC0R0FEDLq6vTg6EpHE6W8Cn
	 unfc5rrXyKdAvIMA7sXRD2PVZ1zd8YsGFdWFkN+C7Hh/tMTg4a5M9fyyYj8+RrvUiGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524542;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=B4pxIqi1w6Qj0zZ+A8WcRq7Qqab2dZtwwPqnkKq4Bsk=;
	b=u4gnPhl0HSR7OsjiyVylDpUpXEONcOZwAwx6T4GZagMniPb+Pdo6LA8sq+563zxNFyvg
	 b3ciGAmafqoOW347j42TYTGjSRkxIoCRwjlr4qr8sUTVKqSiY4O9FgZGGnDFwrvu7BZYH
	 Oi4nVkklA+nJUotMdwtKRPDUsfDsK8WTeAW7HgEcEwmdUGWGczwcEnV2/QQV16bJrESZs
	 3xp0Xpu9O14k599HNJaCu+tJgAqFwGRJ1mxveqQQpi2cFBKptzKVbMT8yN0r3NTLTHO40
	 9PbjNA38YWSIDfqtueGBPSbxe7J4DjWYCz9+TlpW6v5bUC9sy2ByLB6xdzTZ+zQY0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cp1ObEMb;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FB6606A31F;
	Tue, 29 Dec 2026 06:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cp1ObEMb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=B4
	pxIqi1w6Qj0zZ+A8WcRq7Qqab2dZtwwPqnkKq4Bsk=; b=cp1ObEMbfCLpCJNz5k
	AMggSkl1n256J+d8lqJt62un/9IWZ2SU1Mxm3SffgLSur8G4Em2heFmuP1zyLwDw
	eT57nKiAdliEVOknxY4PK5nw1AZX1E089bBKKR6tG811c0GH6ggXvEvYWj2uhRvc
	qbTqQtGZhHALk7pFWzejkHmZs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD336RaTjNrFCsqRw--.1260S2;
	Tue, 29 Dec 2026 14:08:27 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Zhihao Cheng <chengzhihao1@huawei.com>
Cc: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Tue, 29 Dec 2026 14:08:25 +0800
Message-ID: <20261229060825.2194665-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
References: <20261227144504.2042860-1-zihengw03@163.com> <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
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
X-CM-TRANSID:_____wD336RaTjNrFCsqRw--.1260S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7GFyfWr1UtF15ZrWDGw15Arb_yoW8JF15p3
	yktFyFyr48J3yfA3srta12kF10qwnrt3Z8AFs8AF17AF43Ww1S9a45KFy5trWkGan3A3yj
	qa90g3yfCFWUZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRuc_hUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RtRoWszTlsMbAAA3r

On Mon, 28 Dec 2026 12:47:08 +0800, Zhihao Cheng wrote:
> On 2026/12/27 22:45, Ziheng Wei wrote:
> > vol_cdev_read() treats only *offp == vol->used_bytes as EOF, and
> > vol_cdev_direct_write() does not check *offp >= vol->used_bytes at all.
> > vol_cdev_llseek() uses fixed_size_llseek(), but pread64()/pwrite64()
> > can pass *offp > vol->used_bytes. The following clamp then underflows
> > count because count is size_t:
> >
> > 	if (*offp + count > vol->used_bytes)
> > 		count = vol->used_bytes - *offp;
> Hi Ziheng,
> How does the underflow happen if '*offp >= vol->used_bytes' has been
> checked pass?

Hi Zhihao,

Thank you for pointing this out. You are right, once
'*offp >= vol->used_bytes' is checked, the subtraction can no longer
underflow. I did not word that sentence carefully in the commit message.

I had changed '*offp + count > vol->used_bytes' to
'count > vol->used_bytes - *offp' mainly to avoid possible addition
overflow, though looking again, rw_verify_area() already checks
'(loff_t)(pos + count) < 0' on the VFS path, so that change may not
even be necessary.

If you think keeping the diff minimal is better, I can drop those two
lines and update the commit message in v3. Please let me know what you
think.

Best regards,
Ziheng

