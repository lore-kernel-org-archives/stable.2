Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596747;
	b=NE0hy2wxrMpPPB5QkkJ+lkrJPc3H3TkquKBZhJ03cBfCwZ96pDAgFgpOgU5HpDW55BV/
	 DCCETxM4PytttR8jpGSmH735SWR2/AxDLVObyWO01MguS819mveCfULbJ94EvSbHxnCPw
	 +pJ0EKyxo8yWsVSgVj95bqsDnLA6VgDtau0GzcsXc38r4xxVw81nZ9xA86XMNSG8DhivJ
	 MTDDXPhIBVPo0nAiYWoQTcHSAMXYFwiY3sTHt13D+fXpENGg04gXuGaWgNFhGsMC8XQ3r
	 cmiWyxQXRpUKYTgbg8BMMUA/Co2Z3HDMIwNMMFKzbTLdy36bMt2bxg09a7nAahJpmdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
	b=Z447o6CE0RLTjXrTxKwURdb+fpmAKPIRkkROM6YfTm4Rr/JB8EPIu87agzk1mZoaZaDc
	 4rvM6g9eH9Sxr12OPcFCM6LXTgLCqbF0CVqTlouPD5mi+81u/ZxUse3jj/S/G8NInzjcp
	 uCgcpBfF9fHTK+ou2DhDTgQ5MshnO+uFGd1NxnDRwkrzkD3I7FqSkzdWke6YMs0mlLr0J
	 wQkx2xzQtGg2Q8BNKasbSW/5QbyD8sYHZKuGwvjKfBa4pITRTqyIw7Ywir8piG6MxOQwR
	 8k/eBolpDas80fKzH9QneY+OQSB7+WuEtQvcU6N5YJCOg9urBcSe3XFexQ+chtC9b1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b4ddZPl+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC0460A6F53
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC0460A6F53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b4ddZPl+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14940695e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596745; x=1798201545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
        b=b4ddZPl+AIsJdTOUDNnunscwFGDnoVYbEQGkMaWLdfejWjIVLpx6dEPqXxh1RcNuAG
         ohKVesx1DL53puLdp9NjhOQPq88iyLJD2G5RgzND+SC6IczUyy+PmNTUFFW8zghk38nE
         aJRSpN7FiUTQUBMzIQvgHCNS24puTOfRFn/xCZlOMlCYFzjHUVwZuua4ZIjIknrfFZba
         R5+b6nNG9a47I+k4whsBduIdxd9CLd1wMEOxHDwiggxDP9YsSFVotQvyiGw5QMot8/RC
         vaEqH+YZEc8auqqRfJI7ueqRqknKoa7SfxAppcUWIykkctZamL1TElWysPHzyX+x+aad
         Z+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596745; x=1798201545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
        b=eMQNRx0+PjQA+UrwH7B1aFaN32I8Ez/SxXsTukPePvy/1d88PJctBh8kGl9hijeRCG
         fH9PXnv2zLvWhN92kISjaR2GaJ+B4pcO/R79yz2KICZunAarzwaNhln7fCvOqkApzYxr
         S/tSHn/dP+MvA9dCo0ihAC/AvzXH7t+JGdKdLePQ2nVSmegh2ozo51q4kOaP5mGwNRXE
         3o9gv7yTUGaM7h8XFUKeU7pudDGZUm9DtbsZZ6P2lnS2YNg980Pz6OB8lUVO9uOyHfkz
         zYG3+wXDXWO7fmT456AWsuufBfS1zfPbkRFv5oX4C2aRx8l6gheEtIjrsl5gx4Uiskyj
         fjRA==
X-Forwarded-Encrypted: i=1; AL+hErF7kG4EHWIcDtx/hO9pnoFV4QSQtPNVaDYOmWGqQSVu1QU0yMdjsj/tQtNuiLrkGhMO/MhAro8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEksCALhXofzlqTNK9Ni9L+oU9itSIANYkq9plbF4qGuhbcb/xZ
	3KKUHGjPMZ7Tshj/0ITpwQOybhHcFX4nHQebfKvAHxcdJWJOmjyKOMj7tKNpgv0ktsk=
X-Gm-Gg: AZFdTZcqBMSFim9TqsG+Ws+lwlq92lxIud19q/9GezMyJIoBsjPJSsGBNgVmQHR03co
	YTq5IH+08SoTwTq2S7TTpHsdayxSQEQeF8AYLJ/POY4MGx8p16t2GX9Ax5ZpWSEpUDcZSqmWXY0
	4bUfHUgG5y1irADpsvaZGihowqIHmYnmzW9cpJxOLOydrymCTLSdOGB6LfwDevay3YQXzlXPJ9L
	o+bb+jCD6rlGLZ8si9UspXJ3rFCjmryf01WJrn3FnUmRT49wCQRbk0HME1Re2UtO/qDlvlFPLbF
	7VBAFZUFuLCmIQyADmQf2ocl128wW/B5yMdSg5PzceNzfDIxBldwm8gSzFUMXEJGGiPUxL2OM94
	ZmvqWoOECZbnJhWw7weqGyozK//iXYVOT6u3W1mXtlvDGiD/iMnmTFcWtrkhGO576FM0VLQLVW4
	4/tJxqQES6jxkFA8AiwS/gXpdPqi79RsU0DM9uKM/zXlyntg15d2ZGOwH8giMQAiVXLMpjHlP9E
	eD6zO5MAhdvRu1LABlNkII3rsEbkXSbylq3qWlWhClJayOLgZLLPeeG9Ll2Pb2jS8pXsrCEYqOU
	oWeJaMPAAGQ+5npTgu9Tgan8dErBgh+ECHb3TxQ7L5S2eE1PKbomsyUejXoh76/Q2oZciT+KzIu
	mdIy/JPhGZKDdOX+T8CNU3EGlPr/QzfVHqEm0JuHXP+Q1ANrT1pk=
X-Received: by 2002:a05:600c:4f46:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd9e069d07mr83667295e9.3.1797596744552;
        Fri, 18 Dec 2026 04:25:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 15/51] ceph: release the new inode if ceph_get_inode() rejects the number
Date: Fri, 18 Dec 2026 13:24:49 +0100
Message-ID: <20261218122526.3429257-16-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_get_inode() consumes the reference to the preallocated new inode,
but returns -EREMOTEIO for a reserved inode number before it does.
handle_reply() and ceph_atomic_open() then drop the pointer, so an MDS
that replies with or delegates a reserved inode number leaks one inode
per create.

Release the new inode on that path, too.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index f995d17f1c08..cca3d8bfd865 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -285,8 +285,10 @@ struct inode *ceph_get_inode(struct super_block *sb, struct ceph_vino vino,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct inode *inode;
 
-	if (ceph_vino_is_reserved(vino))
+	if (ceph_vino_is_reserved(vino)) {
+		iput(newino);
 		return ERR_PTR(-EREMOTEIO);
+	}
 
 	if (newino) {
 		inode = inode_insert5(newino, (unsigned long)vino.ino,
-- 
2.53.0

