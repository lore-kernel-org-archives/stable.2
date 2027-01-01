Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825621;
	b=BYBQrqUCHbBS4CzWTEQejqk8+j/OeB8CkfsvEWlckSUqh/ZBZUKUmQiobjGu/vRhklgm
	 oxDzivNNnIHtNIbeZ7asqYfjI7UGYVjgPZ7iN0oXwtx3VY1JHNc+L3slZXd60MuyPevfK
	 XtUjM63cIkTF6f6kgAzV90zrSc2x+fwOs3PYxbiCHFbjBW5AqFH1oHWoLML4Q7pxbCU0G
	 ogUZ1MJtnbn1Ko67sHQfQmhxxWmg62bUm9qF45ZqEIXmyVom28t3wD0y4dSfkmqOrI3dV
	 WsoUUgY/+OreNjh6KwJ8eQhAem+goncn3i5gyNsgZe6vN3GPYOJNX+YcEUsNhNy+jxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825621;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+czwiT7VJ0yRt3SuFz4oOBHVxyyBkwDRH579B0bGIv8=;
	b=ng0lbQcOwHrcxcy96Ffy+DImO94TpDRjhfIiW+wxiqVaQVAolkWG/f/Fv1H6mVFze37y
	 yMZep8WIEA23znnfB6TOdoMqUMZwYl78+LZ+hYSJPMSWNMjb+XFCUL8L/6xUEcmGxJMXC
	 xUatQDs/qbNrptDaCRARRR1ZfiUCLHPSYIcFybxseztNAN2qHhWnal0bZjkX9Oe5K+PDN
	 TSCE5SnB32mnvHB3gqjFtN/O73bbrXT4NGez8zEw05eRnmngYG6iIjO2H2PePEHee02SY
	 bUnqwnu+0IdVlu1AjKV+GBAG+IFrVAL4OQbiL18/UbTQHiSWhH85GCBD0lcShf4TVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=MqtpLDIo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Er/96vEj";
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179FD606A687
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179FD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=MqtpLDIo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Er/96vEj
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 502F7EC0678
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:46:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 01 Jan 2027 12:46:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825618; x=1798912018; bh=+czwiT7VJ0yRt3SuFz4oO
	BHVxyyBkwDRH579B0bGIv8=; b=MqtpLDIo985jjPNWilNQgwV8ABqtnbLRUoTSf
	3cr4a4zgRUG2kGieLHwh7SbGuZoRDPE54iVyxhgk2QuJHV57zfsT0e55O51/lRpj
	OzPJ3jGGi/lUSG+NYy9icwFGLn8+Gq7Kk8LHY3KhLJGX7xHWSSlHz+xNgoUnNLwK
	GnWNIZviPPIaogit49Ok5srXLKAMoDdiYDvsA6seXImsWNJBPM0tsLmb8XHvJYA7
	rx+dbGhQOhY65IOnrrUoQuxhBtqG0OL3489Mo23YdVsxseKxsTD2wYX6r+zQtlua
	yM3aLcDWkQo4uCdnc08Q8lc4oULxPZYwha1ASXzH2OiyRzw1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825618; x=1798912018; bh=+
	czwiT7VJ0yRt3SuFz4oOBHVxyyBkwDRH579B0bGIv8=; b=Er/96vEj8rMZLumq8
	qDmsme5wIo7fbBMhhK8o1+LImLP8/MuhHpc7IG6nNUGJi17KeNwHalgU+oeO28Ca
	7zd+T1Fo47p/UckEVOApQMW+DRk88r3gvbjoVAtoPFb/fWCHmieqI+GHEz+/9taE
	qRxOkJnte7Ew9UlB0uJGPlyI2EnAxgCbKk+v3Z9dsvoZSKCG929gnLnfv6F6sUfQ
	8DtuzsLbVSHgjlqUaP2HUJOd5lv4MuoPOo8llt2oZNFEYtJ6nMdP3mkaYCXbQsli
	4N+sdf5tzj/gILQxZToq4lee+6jnl83ICgUOddf4EM6KD1L60n84EdefnIsY32DR
	Isxkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825618; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Z3/g8aZZjc1N+7qkLMFqamWTfRgoxrKAeNumuKXnTaz+lL8
	C4dCpccj8Hg6VgrvIU797GtelG/QJ0J8WPj2kdjl/FUm1CBvom+EB0BWwNuIGvpY
	g/M08lEzvJx7VD7p3yd2kYtmXMZKibMPulKKpyPLA9y8mPizX2/qS+wQ/U5Kpkxu
	DiV9qk9uIZImhi9Bgttbk/JTjQeOV5n3oCw1uNKM2DBk/jQtB5y7Pzg6GQ9knURJ
	RL/AqQdrVh0naqNC8LVxk+owxYVPhnific5SffmR3dRyHSegnwBo87sf1MWM41EP
	jwM1ua+rkl3fjSPo0d7B/jhqdGSzmaQHGD+8erA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jiSy3kavS6cMGWmTFYuX96bJ45HdV9ytbbl9eaaQfGo=:LOHQrC+dig4K2LXTX/vonl/zK5YM0kBOrd2mjsaaeWA=;
X-ME-Sender: <xms:kuY3a-QNGEEZfoH1BV8HUeTEEYr4K9GHK9cNf9e9FBM9Rm8ZvdnTsg>
    <xme:kuY3awcOk-dtsbyn9gfDbdGMWGBNaTt4JtaRrxBHFqQHkdqLrzpHGrumBiGestkCH
    y_b0RnEdwMzJ1jHFR2JMWjiyFu9S9ZN_9C5NxZiWhzCspMhUxNd>
X-ME-Received: <xmr:kuY3a_slmTKc9ohMUh4raJjGTNbRuyyprow6quWik8qq7qqGR4MayhsJ7yWg9EC9J-8DwCxy2pVcB8lLIADNVTx3-QKC8g>
X-ME-Proxy-Cause: dmFkZTGD24/jYJ3DGBRGSJTwaMbk+uoSjabn+F/OZxaTFQtIqvu/UOxLC2mKFJwRSR1WB7
    kJ83bTBsKJ1u1xjtWzehKrQ/DKxZoHxG9ccBXqSWM6B9/BJ+6brylDUO7xIY6ASCQ7PLrw
    9zib6egeUNf43xMlUo8IQGYHpAZlEJi4XfUWNp9Iqnr3te+H6zZakOWoWOtuYgaE+riNbM
    SqYW3Wl8dwDEAAVx7dEQwW5Y6/16YVsWBIDThP9aoJ3XpmRXXCUljZduLx2gBcuQrKvxhl
    l0BrdcQQjZDvpMKR155I/r5/m3hzYp7BBu+sLiXuWOdrjj+Qciiy0o69d1mQTzGZtWuijO
    TzbkpeQKErnu6mj2ghK0oJOxcdMmD2k9c32oq7hdNF+pm3qC8RTMm6PpGyKjIkoBbgumyY
    H5F2gDd1pNfsVTEOXqc0bdpb17wLnz+OLxApv1O+rdEm6Dy107E4OIZv57Vd4xLye5Jc1N
    sIOrJbgpv88UKPFZg75efW96MLhciSPrTE3HeXw4LHFwNeD8UjDMFZXc+fjzfooUihliwo
    3RoF1aa5F6hpJKUAMG0E4TmgFkEUzYbwE45cDhh2uUC+LCxxkp5HL2FhEsTjRvIByUDPB6
    kXfjX+Krstn83hX6RXItQmr67czKtoLypKXH8UsM6Ws+LgPLPwbztwHQwMfw
X-ME-Proxy: <xmx:kuY3a0Khfm5_TaNZJRq4n95LIEWNagLzYhDwmvk1ZgymWUwM_eASBQ>
    <xmx:kuY3a7ZCG333xCvvIDVW1390YnzDKw4IrpEdIQkdwSMKeFUFSxuszA>
    <xmx:kuY3a_ky00aCxFOGlEATrrbjLiTDEMqAitgESOrY7S2CwdHRSFgPqw>
    <xmx:kuY3axXyrvKkT7Rji_ew-2z9uFiE2jidDCBAuTlJFcdBIa_6sB6b9A>
    <xmx:kuY3a-Fu5WzM9e-bg1MvINf49_RxxoQo9DDc4De11_WPwSR-jv6uTLid>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:55 -0500 (EST)
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/5] xen/gntdev: do not use GNTMAP_device_map for dmabufs on x86
Date: Fri,  1 Jan 2027 14:45:51 -0300
Message-ID: <20270101174635.42972-5-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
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

In a PVH/HVM domain, Xen rejects this flag due to paging_mode_external()
("No device mapping in HVM domain"). This flag is meaningful for PV, but
gntdev-dmabuf does not support PV at all and refuses to work there.
Effectively, gntdev-dmabuf didn't work on x86-64. Remove the flag to fix.

Fixes: a240d6e42e28 ("xen/gntdev: Implement dma-buf export functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---
 drivers/xen/gntdev-dmabuf.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c
index 312d3a939286..981a0822994b 100644
--- a/drivers/xen/gntdev-dmabuf.c
+++ b/drivers/xen/gntdev-dmabuf.c
@@ -475,9 +475,6 @@ static int dmabuf_exp_from_refs(struct gntdev_priv *priv, int flags,
 	mutex_unlock(&priv->lock);
 
 	map->flags |= GNTMAP_host_map;
-#if defined(CONFIG_X86)
-	map->flags |= GNTMAP_device_map;
-#endif
 
 	ret = gntdev_map_grant_pages(map);
 	if (ret < 0)
-- 
2.56.1

