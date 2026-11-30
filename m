Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022319;
	b=QJ1nquTlMJRZV7z4CifJXIiVQppadqZCcOj5nrMNlGAQYa4jF3YKtz2u06pBgexdAwUK
	 OwFo4KP2cbqVE2vP6Q8VWcxirOkLBBmrbmB2r2HV87rDxsJO35cAQkWTo+0pGNV+xRFOb
	 pzxjXnxnTZiZpUyzR48XQKwc+vtyIQeOlTC8jyty7+1YSyO2HxgkaznOskmoIaCLObQV3
	 gkp5nN2/lfCNegtTorcNIbKocRcVkfe24FNsTRpr0I0NpW5BCQMEwaIXoIrK2clRTQ2TY
	 zCG2B+8aThrV+pM4CKvcvDIa50TP4WwIv1HSN/0ojqvneoLGO3xi+iB7ftV9oY2AxXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vu4HgyVMgeszvwh9Z0iXAIFhSig6tpIHUclrPYSojLA=;
	b=SopDdvpgt2lw8IlC9Kuncj584MeqT3XBsxKUD5dsCsp7Mt34Ohud4B5VHpiC4lcoKWD0
	 cdz6PwJkoK8nrYPoo1PWYGIpdxdr4nBrE3J2I/YDUkGrDjpPNv3l94ISj80BJJ9WAlOUv
	 EuxiEoXlKmoAPWGuwTD9znJZc7Ymqw0E5cZ6fSgMFSCnhaL61HQtSCtDHo6PWUNMUugR1
	 xJzHjbCtRaz0GHqGFRE5c6P5JhuueMQlrSarnAMD39dFt8z91K5R/WbW+MJzDWb9YMZDE
	 OEWUKWDkKpnk/akwz3M+YqWEFr3sJYeOKNBbJ6Muv3sOWLSMVQplbzNxeLLugzFlt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7RYZduG;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A26606A32E
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A26606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7RYZduG
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso5884690a91.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 23:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796022319; x=1796627119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu4HgyVMgeszvwh9Z0iXAIFhSig6tpIHUclrPYSojLA=;
        b=y7RYZduGC3/Ig3Lhk4DF3MOwj8P50Gqxv6h+BVRYB/xlDHXD5VetlC6yBSUSRn7Bj3
         3+aridDV0OHn5VZSl2lKBQsgPloKJAYkA0Z5fcOUhuEnpCucrw6mXlQK8NyL+Is+smb5
         EpNzr0A7P4gRzVTWs6Ox9rj4CM2qZ/mS2BM61HQTv9FzmaTl1/41vw+tP95/AVHC0syq
         MHbniWlq03vu+elLmOT438pJksg4CzXEgYJX3IZq6VRlq5UrDKTCa4t2HKNiPI7IcO+g
         w3W4VfNA0XocHAaqSQZcMnojBi5UFNMgqxisArrdUt4IOOHChtQ5QU5y6iAgvjuQz46z
         rDbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022319; x=1796627119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu4HgyVMgeszvwh9Z0iXAIFhSig6tpIHUclrPYSojLA=;
        b=NtDQEH2Qm/Yd+yBl+6atUHpD2sBy7lTvlg8RS9dgIxtuSWTnXr/P7baXj/VXU9tPs0
         tCuPhCHaS7TN94UDo6HUo90UWC2dku5XPghyYtPDzm/Z852JxL2xPtIjGuKD8nL3V7vQ
         XKLYyBQfJs9owkcxv9vpnUIyHmLe/rDCliKwNEklZLICP7W9XZ5wXgzk2jNCV0DzLKHk
         vhP/Di48w1ADWISKr67PVr5xcxKry1+FOzRcHQu+RbB9nabOKY3sgOkWmW2UgXoFEKz5
         8VUiC/yOISvC+0iGGuWvCZs2LML+5aJ8G8zOciyWJtoDmHEo4QlYxP1PP3liZMs415AT
         +AjA==
X-Forwarded-Encrypted: i=1; AL+hErHfpxKa0gsZVW9K0F85e+8S1do2Z+jQFDs8sZrXFV8dDshdFF6ovQXaoruRHq7RsldcPGpQ/cY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s36iKO4vl42YVYvHgydjRB5ShJ7GZSUXN8z7h1QwCDQ8DpgYK
	uTa88B8rnraXo9LZQspG/26DlXddivpm+DeHYbwyOSUURztBJakofzJH
X-Gm-Gg: AZFdTZcI7ERX8RVya5c0tXLuumZx5llStHSuSUZI1N2KG476FXm+lzUvOXGQJSrDoVS
	e3xe9uChlbgxgNbCID1dMT4uFq+TNiTukYKCjrSf2WoBMUGmtDnpIWkuFftsfS/zE8F14EXJl+Y
	aNbfjYW4PXzSws9uprWroAQYUI6HvwKCLILuuf4DiQtwRU9dS+KCP9ihBL3UaGU4mgd44zzE4Fm
	cCCxKSKMRiPkqaa06LuGxPWyaqcXXU3WFu9/TBNkUt5DQy6384Jd+uHB5BvgbyxOmzI39yB0Uah
	SlNhWk5OHkLsr2rujvn5yK7h1Ki6ATC1Ecr0kw4qCpK3HvIEgZrR3TnRU8t6p6NqAT3vQD2Ym79
	P5BR8dpScNajJoLg6c8MWNqbkgJCgUi+d0dr35Pf4iYashzAeFtwniI2hpVyZw+l5V25k3iAQCm
	d0WF3AZdL2jTQe2mBjxU+XrfQhitKxlDVXHloYl+VgiUlSQmjsoMrjWwCFI/+soaz0gA20VFWHy
	DMefK+NlayqwaDs1NbWECzIsOkiWBuKF6EBn7/kIn2PI1zKHaGDSHTMrQAZfocQDsL/EirvqfM4
	1SF6HUDxK+LfRrOZHZ60LpXsYSEMetVKqofJSBsE1gRn1kxGWa+2Zw==
X-Received: by 2002:a17:90b:4d0a:b0:3b3:b562:899c with SMTP id 98e67ed59e1d1-3b41c8dc9f1mr20758586a91.9.1796022318636;
        Sun, 29 Nov 2026 23:05:18 -0800 (PST)
Received: from localhost.localdomain ([112.158.7.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm50310443a91.7.2026.11.29.23.05.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:05:18 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH] nfsd: reject LAYOUTGET on non-regular files
Date: Mon, 30 Nov 2026 16:05:11 +0900
Message-ID: <20261130070511.65684-1-dwdnlzj@gmail.com>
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

LAYOUTGET expects the current filehandle to identify a file, but
nfsd4_layoutget() passes a zero type to fh_verify(). An authenticated
NFSv4.1 client can therefore request an RW block layout for a directory.

With a nonzero minimum length, the block layout provider asks the
filesystem to allocate the requested range. On XFS this can create
noncontiguous directory data blocks. A later CREATE can then index beyond
the leaf directory bests table and cause a two-byte heap out-of-bounds
write.

Check the dentry type after fh_verify() so its security and access checks
retain their existing order. Return NFS4ERR_WRONG_TYPE for non-regular
files before any layout provider or filesystem callback is invoked.

Validation used an arm64 kernel with 64 KiB pages, Generic KASAN, and
lockdep. The full kernel built with GCC 13.3 and CONFIG_WERROR=y; the
changed object also built with W=1.
The unpatched three-block directory layout trigger reproduced the
out-of-bounds write twice. With this change, directory and symlink
LAYOUTGET requests returned NFS4ERR_WRONG_TYPE, while a regular-file
LAYOUTGET succeeded. The CREATE following the directory request and
NFSv4.1 mount, write/readback, and unmount tests completed without a
KASAN, Oops, or panic report.

The patched behavior was confirmed on the nfsd-testing base shown below.

Fixes: 9cf514ccfacb ("nfsd: implement pNFS operations")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index bb149a3e9a..92a92b3e6d 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -3082,6 +3082,10 @@ nfsd4_layoutget(struct svc_rqst *rqstp,
 	nfserr = fh_verify(rqstp, current_fh, 0, accmode);
 	if (nfserr)
 		goto out;
+	if (!d_is_reg(current_fh->fh_dentry)) {
+		nfserr = nfserr_wrong_type;
+		goto out;
+	}
 
 	nfserr = nfserr_layoutunavailable;
 	ops = nfsd4_layout_verify(current_fh->fh_export, lgp->lg_layout_type);

base-commit: 36fd4049e3c2bb901118e11be63bf7a7922bea8c
-- 
2.50.1 (Apple Git-155)

