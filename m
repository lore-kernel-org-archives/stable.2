Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662378;
	b=dCvG19MR9VgRdDu161+VimK1zWoi3RbFJUdbRaLreCPcFmTrjEtqaZcHgSOAuDV9hQSm
	 Zh2i6F4c0NrGrN/yyoIeMZPWxUTYefzXMqkpOqq04erdnTSnElXsRDoXxO0+RvieWCEeQ
	 YZK1x7jy4/vplUCy251guvMzyMTkOPzdjDNXjMs8pYDqabmHfxUw1vAxgVomqkZ22eaRB
	 bneqEoTWas7BqMpfEEzzpmdbxYxzN3oe4ZXfJOv6QssiWhEUouqkUhrl7RzotFLcJTlvp
	 WUDFpRyp4pN+lN7t9ZNydsFaRwmDcmTEb7BJRNBqy9MHlqj1ucVax2SiBL5DExsCbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
	b=X72Jj2Nzz0tExtnr+7jF+MADxFIqXTJicN+CyzHabTj+qIuPPZyUi2tQSOTxlxcn2R/H
	 7GYKXHLXO1gMLE4qrX4g+RvXxkeJadUcL4pcsqyLQ1ZYqh8BJa5+alZiiLkCnhaM3SC7S
	 Zc5XNOpy04+T7ca8/kQqJP5Ji9TX1xg0nEwDDjT3VPn3YH+68rqzXB1LveTBPAkkhsN6C
	 I5oEtHun2TG8qmm/iQ47GiCPrFTuQxv/jQBBd0RSNXDjxyooDdcPRiiwWMM8i27iFBXh0
	 TUGERkJqKQTAZ1r6epmvMBKttjAFdN0g2ITCKx6MPB7C0Paf9vhdwFdMNkW3hgJmtlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=JEonx8cU;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B5E606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=JEonx8cU
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55fc7e8596fso80636381cf.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798662376; x=1799267176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=JEonx8cUkKiStTmTy//KR4H8IoBvV8a6E0lIObCw2/YpzWsO0jNrBX6RhQISYDmNhv
         cLAw72PdSHxPmvup+bMbWFiXkc79Xa3Aj7Ym16Pkz85HvYy74SOjnxjiz/0ygoWV8lb3
         0nC0F3htFj4CmLu3XnwwcEvDifymPkfhp/cddqqnnsU6O+XGfXgeMtUCG8hTNNvfKusT
         1i8M2Qn+C5YyROB5HtiMAMvHZoqUJlKSJUxTlzDM8kAFOYDeiho2XeSH+L2eW8+/L6qs
         X1uuvkzTcXkUCc2sKH2E1LdBWjm3Bn+POKi4EzFReztcMcZjEF9BgbKWM4oTvYXGtLN2
         4AYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662376; x=1799267176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=HYRib1CWtjkINAlVYHVaEkVcOYqoBGsDqwuhWWpVk2BoBeFUibrDt9gYJNl0Hq07Qi
         um4kOkXOsp+//UjYzkCEi0cvP0tOULOgrhGEKg1TDPmuuXBhktkXL20KWexKF9OCyhge
         a035v0AYx9IKAfGkqnKx8AFoDA6hmVNIRn5DkVwaNMUJD3Ph4ROOvQNzCx+0E58mk005
         sjjvtH7VLVN+YVSIRFhOqQfGrOPmdKYkl/jB87QFFiB0m+a/yA4pT5AGqXHlkATv57F5
         melCvXCJ1Y2yWyZyGhWsjFr2hYJXqXMLymzH3ADnCrgqhywpPRa9FJNK0lV2H/gbzM11
         +otQ==
X-Forwarded-Encrypted: i=1; AL+hErF5QoUvSgrvOL602EgkKFm3dJPUrcf0QfqQHuAZfY1fWVMv9BsGM6Jelal7zTeNnHJsQeQNM1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiqLNvy4t+qzIIbzwwYYb45LmUDZpLyycm9mApy1S+UPU8xQBD
	Zv/+joCzk25NmP60IR/5f8LB00zCTe28Var0LqKtv/kLe1OzPjoVAh/btyATsuqL6w4=
X-Gm-Gg: AZFdTZdKavf3Cr9/yEnBuJhaiukZhzuTFNBzcrRs5s+s13/Oxu7dwbybNBRl1rEPOLa
	cWEZT1rV1pvwQ3MMgoLSO2Nvac20MGoK6FmOS8DVJcnsxcaCjAdT8qD+s1/LxFcWaBENPKJEvJn
	QE+d+cciTEWIkQyi5wagkbexsEZkzM9KiMJOHs98uwGCtrOLR5NShw8VIHIz0znKMaO+Ylfm3X1
	XRz4vVtxMv/jZU/sIOkPaDCsZVdhDJ28el0E/b344U/sQcMt594dY4CutpnJswlHJta62PAoMUj
	r8HFqUir7/8x0qO36+ohENiMyfpj1alwb57q/phSKW54eWkasE0/j/Ps7H3IDJDqNUq1da1Y/+6
	hsOEtcDVu8hbaNmdMQ1fLY3AwH8QrsXe8LMguVoGCwRORlTpA5zaqk+jzLB0Lfp4jY9pCqyIbiF
	i39IcvWM6qn0eiiTPDT0ulclFjE8/1eubL87s9qwQXufV4nQn22VNNBHxiMhvlK0BWmi47t0wEB
	4iWHLkQFvW1B/OZb1A9XYuf2EWRkJ5q2B89xr5PbhlIWF+9XBVa9braEXjQTQZIKHRlS15r5cFN
	Nvj1ohI9kAa9RzpTrKIDXAu+ZGj0xM5PeFLHiFUylIN7XxliikNEjgHTdqqwJt33ZfHpkO7s4cp
	J8noubDKDR2YX
X-Received: by 2002:a05:622a:13c9:b0:562:54bc:3a71 with SMTP id d75a77b69052e-56254bc3ec7mr45849161cf.44.1798662375660;
        Wed, 30 Dec 2026 12:26:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm290157606d6.41.2026.12.30.12.26.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:26:15 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] 9p/xen: grant each ring page by its own frame
Date: Wed, 30 Dec 2026 15:23:54 -0500
Message-ID: <20261230202354.48797-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

xen_9pfs_front_alloc_dataring() looks up the frame of the first data page
and grants the frames that follow it for the other pages. The pages come
from alloc_pages_exact(), so they are contiguous in the guest's physical
address space, but in a PV guest the machine frames behind them can be
anywhere. The backend then maps the wrong frames, or fails to map them.

A PV guest can get into this state by ballooning down and up again. With
xen-9pfsd as the backend, mounting a share then hangs, and the daemon
logs:

  xen-9pfsd: 1.0 specified illegal request length 0

Look up the frame of each page instead. This doesn't change anything for
guests other than PV, where the frames are always contiguous.

This patch and its changelog were prepared and tested with Claude Code.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with a PV domU under Edera's Xen 4.22 tree (in
    QEMU) and xen-9pfsd in dom0. After ballooning the domU from 512 MiB to
    160 MiB and back, the mount hangs without this patch. With it, the mount
    works and a 3 MB file reads back correctly. A domU that was not
    ballooned works with and without the patch. Only compiled on Arm.

 net/9p/trans_xen.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d94123..4dfb60401 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -374,7 +374,8 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 	}
 	for (; i < (1 << order); i++) {
 		ret = gnttab_grant_foreign_access(
-				dev->otherend_id, virt_to_gfn(bytes) + i, 0);
+				dev->otherend_id,
+				virt_to_gfn(bytes + i * XEN_PAGE_SIZE), 0);
 		if (ret < 0)
 			goto out;
 		ring->intf->ref[i] = ret;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

