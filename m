Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474400;
	b=W78LRfg1HymdAqiEGBii0ujLmROqxNAkVaQIC9ox3H0jiTWx6Rl8seYW4sLNummaMZ2F
	 vqdpI6EHhlE7m7J/lKhDlJWZZSpRchm6Vz8YLv94JYKrrVxOZdUDiZ4U9/3Vq2oHRQyyw
	 eJyuxWdbJdUssSf10uWxYibYXn/w1MZpix42+FlU3yrNIoqxRo2+/IMKvWC4dkvGH2Ijf
	 fgoCJYm7T19YtiBPIxtsd5RY3vd3SeL9Zy+UvIKvpuWZaV7blJYXVV+fKbdaPSd55YuzO
	 lSJi5ILTPbhn1hHIyrsnJi74vPVTrcGvgczfY3/k64v6a2cpvTX1Sk7L0ApuTU/iFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bZEN//FG6w5vdLwH9kPOtd/GEFKuF+QNVoFeBTUDnpM=;
	b=qNa+5wGG8go/1XeJ1M0QuSZVammkrb/ancp7gFGr+fzFPEmxymmg8zk8AmfN6x1sDtJL
	 cPDFPoGHB52/J42WONrSHcWl4J36ciWywEPdVvbXvTZu6Cm4EzlGzfvbcmbm+oSqrCxc4
	 fukECoxkWmfI1mFIp7A+FGFif17nmKWHh5pgFwP9ZCEUvMC6upNjowXPxTVgrBgNxr6kL
	 GKqHroAdzrD955DOMvpo90y+pzhO3wdA/Cz10jg57y587t8Wo1dwp0P/EkE9dFa9v+c85
	 kl3Zlqx22UPRxW1sHOeTQklL6xpac7oFe5sfecgprn5bm84uA8y8WNBgxnSXW56/K3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JllhnVQM;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD12606A335;
	Mon, 28 Dec 2026 16:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD12606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JllhnVQM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=bZEN//FG6w5vdLwH9kPOtd/GEFKuF+QNVoFeBTUDnpM=;
	b=JllhnVQMqKoCXLR8hkM2GDPTXiJBxgEyj4kF3m+CyhqOwl500CZyS8FavaknTO
	Mxv9ob8SXahy38LaQvMy8fGRcPmKE9rT03Hv89kSG9EmrbMiNXri+DJPoGtp8+lC
	c5DysT0WjAHFbcWEa/1CzP9E+OEAFS7dyJjGyKhkuM5s8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDn77t2ijJrTfO7Rg--.61159S2;
	Tue, 29 Dec 2026 00:12:39 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/1] drm/panel: Novatek NT36523 support for Lenovo Y700
Date: Tue, 29 Dec 2026 00:12:37 +0800
Message-ID: <river-v2-02-drm-panel-cover-20261228@163.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDn77t2ijJrTfO7Rg--.61159S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU29NVUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BcnK2syindJtgAA3s

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

drm/panel: Novatek NT36523 support for Lenovo Y700

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

