Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861007;
	b=dB+LTOLFvaK+V5ioWKitDJD/gCBcxZIsoZS56QZCp4nZpahWubLplYka1SYlOaR9jMQc
	 n/lLhPRZSrUTJgp7gD0JdIe6IccXfXuixHOATUk2pgNJ4l2GI9awEhbWIkxPVQ+1dw8l2
	 sVsipHU1BUTUILSFh68NELQYNKN6WdnSuIBfKDtXqYjHQSYUqAe0Be2lLmjoqe670EINK
	 O40eieHPMsb72+6ii8RigXIQdVfzhfuXwnarvjolA8f5K9CzRmql3b/gHX6aIo9nj1Hy4
	 JtqLYlJl7OeBK1UKjtOGoeVPWVzoBb+vQ+Nr47rLpr7glsq4OjR4U5C/9uceQplvbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
	b=Wc1BpM35sF7OTlysDD0THqDs1j0ySdppeMHDMfVGuHARl6RmKTlCtCi8HG7uZyrryQbA
	 jd7an63jGzjKO7I7yfirKplV9eISq6RrBrPvqWl4uM8BVwJ73lxMNps/OTKmx/u9TV98r
	 iFgfH7WUqoMI5fPkJtfaQTBNO+aIb/ksSzd7vm33kKYophUJ5C7wPAUGY80/ZB/KDrkuY
	 u6QD01sOGyoKiFHY17JZl3X1mu9B0eD6zo8OnjJZ1x0lTzkSz8TEM75OsIi9/luipVvBl
	 BzvekMfSIpI+Y5BRMqk3xiMPQEcs6+BEgupC+2qJSnQwNK4QoLJhKfKXrc2EGZCyF9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MIikGjrn;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE155606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE155606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MIikGjrn
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so34000655e9.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861005; x=1798465805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
        b=MIikGjrn+5b5odYmbDPgz0z3pfAmd8eCwnuDESn6tRUv5prnI7UiIurm0dL03tR49y
         A5Qde/SB0kGdfbP5HxhpKgFvYQuXzfv0DtCRaLjk7fjhrAAl8/OKQFrnh7F/qQUmv4wa
         GvmxoT6UXMWza52XSwhA034F2W4UVOdywNAMigt1HXABNLR6pGUuZfucDzKn2QEfd4QQ
         o+1QFsK7EMTqJrCeaooO/nnpqI0lIP4smCLCAtdvcm0ukR5LmZHidNfSn2aSo/IlkSCH
         Q1i2p3DmMJVxr2TmyjqDJDyGp/0hPxXIWejM8p4s31HpIUpF3LI6OSIOq+feoBsNlv5k
         hJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861005; x=1798465805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
        b=V6c1MgWdhz1Kg4D7+k+CdFHIJ5mnNnr/545qIQWzQoNz47Qkt+Bl4dd2Wbsbrg91rk
         4tIbAFTEVS9/dVYwkskMmBGHD60MNQvT+Ib4Z3lp1zFdfx8qK2d1+LdH5YsdNdueN7PN
         IIwJjW5yNR7f2yaZ9OodQ8z9J8CFSKqEMvazdwA8bx1rStxFKd2oE4CcUiJl7m3HA3Yl
         2XlxBRBzHI04b355kc18ij4Tji9EDr5bm7UltFWl8XMixO0oDZ/9aKB5fSvdYoYK4GZy
         RMDRchf4wgi0q+pEGORmTB+wjAs/mZ+dw0Dos4VjiV11Kg8IZ6n5in5PJY3UG4gRoK3o
         FO9w==
X-Forwarded-Encrypted: i=1; AL+hErGNUqLOP/pF/YUAxWKNmfbpS8eBY0uJtssaj7GxZjUgOCnB0zNp/J0HdA/EdHjHxbRTdbRhs1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYlNgg1vUP4nQxtRgtu/bbI5f4Z4nxRJNXq7wrE/XQe0Qx3RuC
	sCo//0ybbu84KuZeIXHm5o0mQCoxwQ4z44lVkV2yjf33Pb+p3WYMffG2KjWq5eIPOuM=
X-Gm-Gg: AZFdTZcxa3GI6YCKbXrRleolu0q7GWJ/52TmlX0qiRLsoN9/jYkZ2lD3/UhokcPKhlg
	ySKSDjsOxdkMz4WclbZzz6OyF1Wlz+onq7lrecge9SQ1FO9i3uKXfpugzVKSYjJvRZhWuWoN9ug
	FCFEf9dcl3Yq+nvmTWKnh82OCq31KZUBBabRslW0ZdZWwVw/5Cp60+qLyGTIhGNgQiR4/xxqAc8
	7/3tKwa2d+sjpmkK3BYBg9FC+faYKME+BKLJLLAl375ZKde/RK7q9sqMKM9m1vHcwcLKkdMzxXl
	TZ7IwKZ4m2FAsTCvKAPBX9PalAqr26MyXTds1jDRoWc0czmJ9e38hXgS+n/VmAOKwIW3RueSMgM
	cnSGfZkfPU4spt2OKsHx3iGzsApK3oV/fQBerOHp8sI/C4DOFaCKRebw+tZsYDlSAmJHUWNeHhs
	v+AFM7T1NUpTmjP9ud9Q1OzmhgAlj6lfF10eaczLIDSnopgni6KITiRQmGnvkcmGvtYqwLPrXZH
	enf2nojYhbUFlHIGG/7zuGsXUOkYHwutn+KDi75wU2Xxgcfk1RnVLFHnDwxlwmWTJNTfyBbqq0y
	q0hVBdJlIDircbpul6cpcBOVx8nbGHiDlSsTC2qgxtY/8vl0VAmt7fSN+qik9HKeiQv7WfHjyJh
	dTnWKfsmxzCGDOygXxL8R409Jxbw106swJ7c1NB8hLoDUPDt7xPo=
X-Received: by 2002:a05:600c:3b01:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdb256f2a8mr128817065e9.26.1797861005220;
        Mon, 21 Dec 2026 05:50:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ceph: move the MDS reply result clamp to a helper
Date: Mon, 21 Dec 2026 14:49:56 +0100
Message-ID: <20261221134958.810317-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

Since commit ec8d583469ed ("ceph: clamp MDS reply result code to the
errno range"), ceph_mdsc_wait_request() turns a reply result outside
the errno range into -EIO.  The async create and unlink callbacks read
head->result as well and need the same check.  Move it to
ceph_mdsc_reply_result().

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 10 +---------
 fs/ceph/mds_client.h | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..0325c2a32245 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4065,15 +4065,7 @@ int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 
 	/* only abort if we didn't race with a real reply */
 	if (test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
-		err = le32_to_cpu(req->r_reply_info.head->result);
-		if (err > 0 || err < -MAX_ERRNO) {
-			/*
-			 * The result is server-controlled.  Values outside
-			 * the errno range are turned into bogus pointers by
-			 * the ERR_PTR() users among the callers.
-			 */
-			err = -EIO;
-		}
+		err = ceph_mdsc_reply_result(req);
 	} else if (err < 0) {
 		doutc(cl, "aborted request %lld with %d\n", req->r_tid, err);
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..af261a4b4a3e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -654,6 +654,20 @@ extern int ceph_mdsc_do_request(struct ceph_mds_client *mdsc,
 				struct ceph_mds_request *req);
 extern void ceph_mdsc_release_dir_caps(struct ceph_mds_request *req);
 extern void ceph_mdsc_release_dir_caps_async(struct ceph_mds_request *req);
+
+/*
+ * The reply's result code.  It is server-controlled; values outside the
+ * errno range would become bogus pointers in ERR_PTR() users.
+ */
+static inline int ceph_mdsc_reply_result(const struct ceph_mds_request *req)
+{
+	int err = le32_to_cpu(req->r_reply_info.head->result);
+
+	if (err > 0 || err < -MAX_ERRNO)
+		return -EIO;
+	return err;
+}
+
 static inline void ceph_mdsc_get_request(struct ceph_mds_request *req)
 {
 	kref_get(&req->r_kref);
-- 
2.53.0

