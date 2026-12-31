Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749118;
	b=LE5zp8sjRRGWCAs3fOxLv4/k1DYWiB7SF/6DU1vW1MSlySj+on9rGfSCAd7XEgTVGL2k
	 Pk2MAFLl9PJ5FDQdl6hjSNi5onsy3ZJgG6lFHBjUSKwT5mB+DijQnA6JrVFVdwrHDbBKn
	 NA7b9z3wPMAcZRWKgqv/fATcpyj+QN++L4iabfOdsyRqxQXCr/khHkVgZ2KdZ1zXGaNF3
	 mOCXeEO8SsAgmeEuk9CovngWkzgdZmCZvfGi9Yr9qQDyPRdI7yAdcWiZdu2P8K4i88iWy
	 Pzgg3Kh00srguuPhW8hdsMRifeGi/cbVHBWgYRbThxvqY/r4uQnwHTKwLMCzPu+xRpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vNTLYssXCnzrK39V16sUQdM+sdxpJ2jRsvNuf7WZI/Q=;
	b=IU8lgFKS/BLIqsTJs+rgLQzsIcuIMlrmEyf1LEpdZEysY0r6DvzXI81o7/NAX1PAqfH7
	 iTntbsccDbWMMekPRod0hJOzrnVlquJAN27WoOLcKaU/IukO+c6WqBov8lgoMwadrd/Va
	 A9IC6lL7omEP8+6uMACMszCgHYW0vH+s0d5Dogu+tYGIbkMc5606U9j77YaENiecOwFRp
	 zRSjzKQx1cKhhuWl50oGkCyoW0t6ned6bmk2J5sdohQz5BIPQEciq5RjH+4RZ26JZKgxV
	 4TmPF1LkAO5s7UIau2ewFbxkWF/ODBNNyStFRtiou8XtkVz9Z0Sd9leXzhkDWcAT7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFWVTpwB;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DBF606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DBF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFWVTpwB
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso3361304a91.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749117; x=1799353917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vNTLYssXCnzrK39V16sUQdM+sdxpJ2jRsvNuf7WZI/Q=;
        b=PFWVTpwBt4FI0KDWB5v0O4KuOUihuidvRlbJbwBQ1RLiQ/SLYLLWCsMdOOynu2fP1t
         6RpOP8ci7W24SHpq5StViib1junBRnIR9CRCDxiLFAm1eAiU6+S3uS19fRm2HdUKHHCe
         JHLKPHU+zXTyNhV2O2nw8wQnltWaovcF4kMdhGh+BC/bmPfoypGL3cfrUKmfoZ60XcBa
         XGC7SKmiDfRgGlwpSTAOYKzcR/vETObSFPZ9q5Sxj8JdB+kmRkog1j9HC9wzIGRGq9MY
         zXSkGg+7Psfy+gWrJpJh98aEND6n3GlTD7UW3yfqYs6CrNVepS4/FOBy3BXjLTZbK6/M
         4gKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749117; x=1799353917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNTLYssXCnzrK39V16sUQdM+sdxpJ2jRsvNuf7WZI/Q=;
        b=axovha2cH2GQxO0fcjvnUHs0je3qtiMHfLBBlasVIPbcRAG2MwS175NIms3hwJpqEA
         qhFmJX/puxlir78MyOjs9wsQtZv4pea/DB7pqfxZuJK6MNrRELhO/l5xeGn8JBnw7KeI
         erD5zq5RkpKM6FCDFgkITG+SSle8L7L4GiFjdTwKaEN+KzShA0FSBDIqclIHhATPITff
         nZb1UNCyfMdqEqybVaGv8Y4B3SO9/V5QbQ5PovwwUDqGbDJh6AhyVpnCA8cPGd4O0jqz
         MwelYvSyJikuJeWbaKK4tkn0PIJzqi51Tdtm1XQN1/5imoVAOg5O3m1zwQsgVukoA3Ao
         Okwg==
X-Forwarded-Encrypted: i=1; AL+hErGu+YhcpbwGQdeNh2dTEJ2XXYI0PpIlU6NljjqTUWwXahcyhSHFHhdxBtb6zLLlfmcb/SnD2es=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF61wKqvoNTSktJaloZglJqA9mFBYpgNeocY82o+B4y08t51OX
	83nzrHIyDC7ccDs13gVJIw9HhDFhqvOEva2hK2UyDmW+2m3wwBVMbhUL
X-Gm-Gg: AZFdTZeZjiQghEvmvPHtDVmnw/iBjS7q44Owv910VOhIIOmuU7Lyue7cx+KROCH/7aA
	4KmcR/MarWNn8/nTvN672JeAuhmQdk0b8yraUSYJ5r80zjd9lHfMA5IJXEeMJ8zCPNkXTz2lX8E
	eN9RW0Gtc4gUQn50kQP09yyL+Xak5xh6mglrulUbfFKNHNIv165bB2gkSepsWErSIc93TQ1Beju
	I/5MQdyv/+bsSJw9Jl28ijPYqvcj2vR0UCfrfr7aK7OtQC9A/6wjmZtu1LVHI9t5QI/eUspqKbP
	ftFrQutG4/AO6Nsmmxar+YkibHM0nNeH0wXBSKiNLFFHg8KWiqsn23UjP8U5NyemvWmQXEpiaHt
	AlRAY/xd7fnlVb3crAdkQPY0GavHoHDicfKwzHJR1eulGnHWfDoDRiCduU/XnLUIiM9Y+/qJeNk
	PY+X9X5+UdnsRuJxO81yMGF9cfsP8uJvsxA8GpZ2RQYlyO2rBtqxGvH2VCchFFSwabssdOIPDQi
	7MQk5geozx9+BWxvyFEE+/p+kJfPdz9dPBrlMP59DwVb1wYVzl0DrCv7uQLVdGZHknZZRsjAdrd
	Sld+NhAXpjdZ9WGW4Op2SqOLQoRZ1wPq8Y4=
X-Received: by 2002:a17:90a:ec84:b0:3bc:348:4c98 with SMTP id 98e67ed59e1d1-3bc03484e52mr21449855a91.55.1798749117428;
        Thu, 31 Dec 2026 12:31:57 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm62032709a91.17.2026.12.31.12.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvmet-fcloop: flush RSCN work before freeing remote port
Date: Fri,  1 Jan 2027 04:31:52 +0800
Message-ID: <20261231203152.3229042-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

fcloop_tgt_rscn_work() reads tport->remoteport without holding a reference
and calls nvme_fc_rescan_remoteport().  fcloop_delete_remote_port() clears
tport->remoteport and unregisters the remote port, which can free it while
the RSCN work is still using the pointer.

Flush nvmet_wq after unlinking the remote port and before unregistering it,
so an in-flight RSCN work finishes before the remote port is freed.  Also
flush nvmet_wq before destroying lsreq_cache in fcloop_exit().

Fixes: 4cf7c363b415 ("nvme-fcloop: add support for nvmet discovery_event op")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/nvme/target/fcloop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index e0ce7c5..ede4e59 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1535,6 +1535,7 @@ fcloop_delete_remote_port(struct device *dev, struct device_attribute *attr,
 		goto out_nport_put;
 	}
 
+	flush_workqueue(nvmet_wq);
 	ret = __remoteport_unreg(nport, rport);
 
 out_nport_put:
@@ -1807,6 +1808,7 @@ static void __exit fcloop_exit(void)
 
 	device_destroy(&fcloop_class, MKDEV(0, 0));
 	class_unregister(&fcloop_class);
+	flush_workqueue(nvmet_wq);
 	kmem_cache_destroy(lsreq_cache);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

