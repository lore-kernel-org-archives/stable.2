Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596747;
	b=k0tdyxe8Z/cxMOdwmQhgAv6dvvTjoLjjBVt/EepXKZ5UBWPmt0/Tjp6mkqpTCMNKohdJ
	 N0q7PhZYeerese2xJCJXeS79XJghjJTAH2kAl8RRp+dnpqxxI3ecF8/Tui/JYsAcI3pg7
	 Jc4FG7donsiDPkcTG7KU9UYoBOcqXQSlPUGAlJMyL5JVL86jVALy8OMaBB8ay2UBfnjvc
	 WWWWWbg2N7RZw+804HcVFtzMxbyxfpfqBBiaHzxRahwXa/Fj6oHOlxjSjdQ48jO/6zEjL
	 LLWvTuoWFsgdq9PvUONxAB3htS5ybaEsilQ4ftP+M+Y45IEW1hKoUMD2/nrCHAzPtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
	b=lEfCGoAPOO0jmawto9dbG2Gm3iE5eRp4jqGpiFvsGb0PdZxOOvXNdGhAgbzbYTvtpZYZ
	 udYf7gOzVrdhwoEUDgFBOCB6FAQmzoFT+vE6UXHC4h4QMnjWeic0E6HZxdwYHXZE13ign
	 A8wj8dIi/gZjoX3inEQojq3Tbch4duV9xR9vFCTiK25HLs8QuWsOknOQS+oJEBjUfjkkY
	 k+gM7LqTDGiGOpdQUtLu0Am9peAo5QCC0J00PdD7tLi7tBDcBDtU2w9S9z+jufiefXZX3
	 81R2urbQ6OSWVG6EP17ftcL7krtp/H9bGSFvHSAjAm/DezTav2zIhgYX44vMh/dPiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FKiUsq0k;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9163360A2614
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9163360A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FKiUsq0k
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so1106292f8f.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596746; x=1798201546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
        b=FKiUsq0kk8bMBu4s36DKd2QyN3pk9REJ9VIdLX0lrYPN3E/xTyrLh0ZsFlgRRVNwFt
         FN6XmGFv9A97GRb1ijha7PRjpHa4QGUrzv/vsss4ubv9pFEyBQDXyiKiLglcdSCBiRy4
         CG/I+9ggznXMY72xrlqw/yx0AnUtiNUBUG7z3kWBMJuTnr+ympC6pgU4ZXNS163G0Gq2
         GnCxQWGJWJdxBq1fb25LLprNTO6yIEEMJ5FIEzukTsUG3ao9/L8BBaTGBvwnBHLStwA6
         /VceYHG4alXwTAu0RWh6XlJvsHg83Eb9/PovXBx8Tk7Z21PY5jnvqTubr1jwDntDNJG+
         5zDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596746; x=1798201546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
        b=R7UM3zEyy4wjrI6JD6/FMvE1J1ScJK72/+kDrh2Senx8TbFBkI6CFBUO8r49+Zcfor
         xi+TngUX8iq5iKnq0RCvcUxSf4f149UqSk67VcUBN+kYYq4Rr23nWY2LrB+udCnOFFHQ
         PVwYOSuwHl+xz3dKhSm9INB+y4b0OSsEKp3gM/Ereid3l8medhPZQ6uMndgzUyFgK+Sz
         pmsUrk7YCzikTQ1+U8oG0AcxUodsrPNr/OEKWq37AHsHpBz4z50e53voVO15R2gmb2Ae
         K2iSVdgTdDRgeqo69cgY3ssdvFSM4yfP3Qk8NrSdLnnMa8dG0ta5KWhB1lXbVVq+IT8h
         f5Yg==
X-Forwarded-Encrypted: i=1; AL+hErF9hTmtwU8dA25Wft65u4Bfmd0UmggU9/lLZPvPcGsyT85IiXiHvvCKEf8YWgRjJkni7oNDcNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTRwUafMRocoBsyrHC/YIk4bmnylaClrm5tEpB+H7jX/aSkExN
	P9OLqQpCSEzqGX60DlmIdqwGxn1TJw8qOz/j5PE1PbqipqRpNDBl9AOAVxDHR6+Fb5g=
X-Gm-Gg: AZFdTZez9tIRxX2ynN52HogREFkE2zEa41k2n5W4WuweXGP+kJHWq3SqCqBre948g0g
	J2E8/Nlmlq2+XaWvpdgoiwljHQDugRiuhuevu+CtX0ccLoI/DKzTcmVsSg8zbx8wfy6kPid8mln
	o6BBL4yj3nQZStl1qWXDY6eUXmtYzoIMa8blz9YnQ8woyerzfWzyNLbs105XV7QgAQiI3uN3I2b
	ZlDInMteVg8tWhjinKWeq5QxfmqEmgXOR6SYxy3pgfIiXApdAjUz9+CAjN640HKqPMN4OxygvnK
	BQQQK4iM4cAChrizBz1C0Cs99dhbJJ9d6Pawav8FVlov0f3H8S5+TWiN3rp4UteWtRYWSf9leN+
	Y0QOCJqIFvJ+kEVYXW0WQTk0H271oIT1GEAZdXYHoVb7U9dufN1lXdAPAuRlOnPevwCuUPDIeP9
	g6IymQ5yYbpdi3SojObAtbKoDaWwZwBuohs8kLW9zJajtCjUA5IU0YaixnsO5kif7x+31nybZE/
	yD9kBrlaq7ACV3yOJFSHSqOnrXGZA8nnsr9s3FHNX1xPy+IcO91OyerZ3MjwQvEzohpFF0Mfb7H
	GsHBjyThZcKGW6Umz7/TZAEKY/IA585GaScUb9I5xm2fNUEQ2ZnldTQxrnTOvlyHmSAGvMFkH9g
	++GIR4tlMTp8XW9Nxk1y6ve6yoqGTsJAjkuEHrGhzdiS6T92P8C4=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id 5b1f17b1804b1-4bd9e0dd1a2mr94076515e9.26.1797596745995;
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 17/51] ceph: don't replay aborted requests
Date: Fri, 18 Dec 2026 13:24:51 +0100
Message-ID: <20261218122526.3429257-18-max.kellermann@ionos.com>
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

When an MDS reconnects, replay_unsafe_requests() also resends the
requests that were sent but got no reply, and rebuilds their messages.
An aborted request may be among them, whose caller has already
returned and released the parent directory lock.  With
CEPH_MDS_R_PARENT_LOCKED still set, build_dentry_path() and
ceph_encode_dentry_release() then use the dentry name without that
lock, and a concurrent rename may change or free it.

Unregister aborted requests instead, as __do_request() does.

Fixes: 3de22be67713 ("ceph: re-send requests when MDS enters reconnecting stage")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e8d8a8c7afb..a8cc14dd1033 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4919,6 +4919,11 @@ static void replay_unsafe_requests(struct ceph_mds_client *mdsc,
 			continue;
 		if (req->r_session->s_mds != session->s_mds)
 			continue;
+		/* its caller may no longer lock the names in the message */
+		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
+			__unregister_request(mdsc, req);
+			continue;
+		}
 
 		ceph_mdsc_release_dir_caps_async(req);
 
-- 
2.53.0

