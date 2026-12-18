Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596758;
	b=nJxh0TDaaKI7whSeMyXURgVBp/jfmjK30V9IHMFBFUiuzpWo9BIK2qYvHu1XTBLDXy7c
	 g/GntgaOK8U6QQtm2bo8PVwziCPd/0HOIoDGrdKnyan8VasojbO0225iWhk515oGD42ys
	 VqG4bL34aEuq7jI81cMB5X/8X5yjxxYpkLfJH+p89As2Rp+IO7LMyFfRCex1q+D53oJac
	 FbC+ZkqwIWbKb28gOPffd3NtvPtG04FoeBU0PLnBtg2JCHyuOQnFKGaOWcMh/r86ZY356
	 JeBU6kBJll9h5SIC/Fp/+TSYB2Jo8IIy//QTojgQ6qVhjz8R/0dIDohhy2xW96kq/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
	b=IF8VwdzPtv6sB9ZIvQetUIGQ/X3jJruxeg8u1MOaD3yfqNJILDrEgat40mMLf1roOPxO
	 gsPjBZKXpFAGzN6z0gSUMy5EHf5RD0eParj/ZVeVNKtkkTMDSU7Mo72kN0lrYqhh0tSy3
	 wybtj8uQToky6iX1/0vVFKFAAf1OQ7YP7Uv9ye7inTpf3sdtkWiDTnTILqls81aIug7JN
	 hhM0MKGCXM7HZFyMV+OIA2QMtuqfD9J8qQAZ8/6LpE3TF//n6F+azsIhroBkTM+rQIBoL
	 yhVdJo+oMDViHMLhOgwuCED9vUu0CVMuh+ru9r2BL/uYjwfeFWJIi/qHuSNCd91BV+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UcrnomH5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E90606EF00
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E90606EF00
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UcrnomH5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12806505e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596757; x=1798201557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
        b=UcrnomH55SAlhBp/QKfJQ8HNHW6vj05d5OadzEh610fho96akoDclnTrUtvg14G2Dg
         sH0os1DM3DfYNny6GHogC1QDSFmZsrHGgYhw2/46QV54mzeEn5/yFhjSqJd88+IlyFS3
         j0RBQAYd13zq5Z6X8af7ku0IpZxX0k9Wv5+TPRtWbhYBPqFT874o6kWD0XsO5+5yeqFm
         4ujqXWjNQD64iu/vv94Dq7L7y0EcAsXHOqGXqKsz8UYcl9xJZxFpTOapxWZ3so2y1jSs
         0TxM/YqVeNuw4806O0gHNJ17XWsX9VFF0kthk3NRfkhhHzbvPR7eJEnziYgXA1u5bUcW
         GiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596757; x=1798201557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
        b=FUDrMYSqvvX1j2GTX4s7au0QbJwuJF97+2ln/KbUftivBZ8A6imEjqyBCIGu5w4ahk
         r7whLHOEHDinPRkaPq9GO3dLgbChXp0fwsgTlUxOTSXtlReDgwexPjeMq/bSB/eR7nvm
         +R0+Vps1hPnFRSuXKRbeyg6h/d7x7CA09fXHaw7unjvWaWb6GzFTnYJ1+03wPss/R/SG
         fDrYwYmjATxfdTNg0PGn5lBGBIySCR8DVsgGt3WdoZq35a7zk/4LTAj7nQ0wfXRSmVKd
         ATzCbGWKbGeXZg34S9QdruAW/NoE3oj+t22FzsjX9+YsedAn81z/D5/JKXdkT4pbUneS
         VngA==
X-Forwarded-Encrypted: i=1; AL+hErFF9+rFHwpOMWZIKiddUJUXrBNLgOBpApbK9R+WolS8CoFNtBSb7cAywbdgQVj1LtkYeQC6FL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4R99q514rIywhnPHormwSZPenDn2iW5rSZFLRosFQEucsnUZV
	uihxuC0adlzLHXAfBW/rHWzkr3uFLPMDq+LvjF8ZAni3vguvD82479X9wwFyf+lHyFA=
X-Gm-Gg: AZFdTZfkjjuhLh2hOe+CbBUQ5mFsHmeTQCFVhjuF/Bo7pBisf521PyiH1ZHnHaJSXLC
	InDbvK8DjiPD0M0YuD/yHp8ur7U8e6OXN0szLAdSxZ7jiqhfzMrSCLy8Fk1SC91r8k8QG+eHdUV
	uCNFD+Q9siKtLcSVgcM6kr2MzDoLgbbODAxTyFD+p2gE13oeTcv/hLjYR6tBj2485JBMMzqQcWv
	SnPI4oXcELg+Hwfv2NvzEDtCz16EO1fBytO+FL+X8dF9Zm7eioEQRTqIFipRSkv39esB+i05/Dq
	svQrzn44FY/RnaVwocZDrBlGa2Mg88y++SmOH97+3ul0d6w5dcp87SlpWImsxXHvmZZMbIK3gA8
	fs91sgTmCKZtFZESMNILbVjFy3++WPp6h/3bOeJHUJM9lDKMeyTdwnUVAKbP27y0ULbEK++hdvz
	hmcX3ZJsDzmT+4M1/g7dTeTuEaTpPFs8gPJemAFnCiedKS0JDGKazBmxdMbqVdO3KwVvlH19SYX
	l3yLBnJsgqVe5BGp/XYnhMOwEzdf3D/LwPRRF2kgWEbAOsJHOT9drVKs+0jDXmq95C7LSMPiuW9
	kkHLNaAbGKnhKTzqa+MNtYDIY2z0K8ETW1C7BZLBNMZJfW/+4tXdSQpof8DcLOGTk/6dUPmql7n
	9BniKd1to9WNiJQX+AA+zBfo7fR6WwqZJmAtGQjGIiM7jzAPmR+np5G2PH7SQAkiuiHHUpneW
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr84106145e9.15.1797596757014;
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 33/51] ceph: fail async creates whose session was torn down
Date: Fri, 18 Dec 2026 13:25:07 +0100
Message-ID: <20261218122526.3429257-34-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index a02f97f8f66c..6de8c5db1fe3 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

