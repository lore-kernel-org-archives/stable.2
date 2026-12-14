Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237310;
	b=akfkfI7GVjApZizRnoz5RHn1MYHygt3CuvCd2pJvM7RNneky6HV6jy9A2hVZqUQ6F0PV
	 PQppg+6Fhz1apHcCxh8oRbYL4O/1TFg01ZTm2kXrJ5gSopEIdap3hBlM9lvtOzpc+McOh
	 0tyq5O491yXdVp0yLuNxxU4fvxBFkVlKwoZ/i3vuH3RpiHy0pbhqCE33jIMAZoUYOHc8E
	 WUK+bRn44va+pddm52i7M0cDqvJygllI07gmwPmxFAyQr0NwpHg4VuVU3K5pVjYiw2l4v
	 6vYeIJ+2DxT8eANB+4KNM3HicbKgAaY0l7tU/Sf12Lt1J07fg/aDgHVtvvV5iiF4Nkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0JSYFizek9aso2XFZGB2DwZTWf8jJemt17XQdlKmybo=;
	b=gyS7Owp6+ah3DOkzGRHkW7D6vVo09REk8qDwGWmTI6Z8WKG9NIninaaZbntVehzegn0R
	 pbgjmmfyflfrUcFKzUraORSpxopJoRi0C7nKNN7DXKJfr7K8oi2oqzU4T8bGscTUe0DNM
	 UeVFOWE/+EZJ9geHmYICimZt6QP06dwK4nvzPvedYQV4JrebGQatm/lEV5WCWAhc4auzf
	 /GmVfApI5InSRr+hYH2sgFb/fydfgeanSBodu9IDjx2JvO9U1lPkAKXM1Xz2Y4BB4rphG
	 tfdGkjYH9pzGv3hzoQ7jwyJbukBz7XwGEv+enWBRhgVSsmxREAsfw86QR3fN/cEA6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nD+Zs9Qw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtXJoNjW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEB8606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nD+Zs9Qw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtXJoNjW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V9kC3408982
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:35:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0JSYFizek9aso2XFZGB2Dw
	ZTWf8jJemt17XQdlKmybo=; b=nD+Zs9Qwhyz3Gf0x6p5b9RjPKNETIIKfkqexRR
	Yuss+8XRa9D6znLshcC34Mu4hPFqcIsBn9TNQHKeeQ1dA+XAc4pNL5bYaNab+N0x
	vLJflivcX/HW6vr5RVgS7vcjmkCh8f5HDMEav9uLaN4TOnITOWezeUQ+Q8bf518l
	m3Aiug/BSWKamgScnFYWe2O+A7ayYUCShkfytQL2qc2/7elF6AdUQ/T+Cxjd/gEn
	FSGrtueSdNgnBbdaVGFxFSXcnxqvGB10Nw6DBWqk7BnJfZqLTwp6jxyYMKgzddad
	s8Zrd5LptBqhyuaU0g6sHaJ0iyUuntJ3IyloLgmoKNmNsrJw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqw36m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:35:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so15481375ad.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797237307; x=1797842107; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0JSYFizek9aso2XFZGB2DwZTWf8jJemt17XQdlKmybo=;
        b=MtXJoNjW+efloRsU6CaaRoAuunopYr2HaEu94jc4D+JJjiinFio5DoyEepkSeJGqot
         g+Q3dp/hPXhVqVXB/JrgnuUyb8Z5cuc7uqLFSzEJKgYH9wjRw2Xoe6YLj37SPm9yEijh
         u9+T4S2WNyhWVtblP3gNhkTs02So4tjORl/IjfNI10WfzRgqLwStpkVXkwKQnSjCUitj
         +12mghLkl5mOmy4KyQWRxibpBuIePuJWlgEMpqYZ6n4eO3cCz9eUKfaHVa6gNR/9ayRn
         HR2IAZ5czoQCIDze0HhBCHakpOmF2KUfn0B9g4p8qB67CeuIyrxf3qiqb3UphITuKhAc
         3elw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237307; x=1797842107;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0JSYFizek9aso2XFZGB2DwZTWf8jJemt17XQdlKmybo=;
        b=XvXBnMKz8nniezmA65vj5Ayk/DXBzjIlMoPztNSt0n+nZF2MnN5PUPe0JJLYjVSeLl
         xurrM4BUFtf4U4+KNXj9eNjcA4affDE6yPXRfSb9gguSIAX9afvGxxAu4ad/p9IaxRRY
         xuA4PXbYgiy4Sw6czbMng8+PlT0YNWoijoJxIPbMlx8/lu2f8SvhI8csHlCkXom9oecB
         37BTG9zrDr/tVjIn3R42Cg9bvfkQ7GGzoueuXqDvGP27QztTAPqi/gpM2eB5fXUZ/JFu
         yJ0eZ31IcIGL2wGV4Nuq61Q2jyXSzEMFWE9Ru4GH6SNMDoPouiSCk6EPczGSZQGVCgVO
         m+9w==
X-Forwarded-Encrypted: i=1; AL+hErFd7vGFZzLuPKPDjWRBOz8+kB0bwuVmCyMSoLYS459+9jWD5l5nrc3jP51bjlOG6/e7x70ChFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY6PKYKFgF9oB6SoIEXssJARLkYUzjQVX7WWZMTUs0IkIo2XCW
	jMG0PzOUZ3QHasTSd/B4neKzrCNcHneAU0T+6k9ZvcQr3nHtmSN+qKxE8R2Vs/jXmqSawk0BaBv
	5ZJx4ARihYdoBAh6hnwT8HDecmfozQv+cCGZ1yveFBEfFUwV22AebT/SLCcA=
X-Gm-Gg: AZFdTZe7ruLQgZasHFbQDzJtNrSe/DLvtfvH+5NjKkBChDKXIEJBuUFCFa3JbCmnTOL
	ZmPrJKfLI6s3+fYh9P9eYGL9EJk9dT04NsXjrJX/0e0Ktg3ooJhNDK99RKU7KRf+ei3VWKo7OyA
	kS7q6fx02FcwXtDZjq2CHWu6LO8i5Zylg0ZGnUhTdr1A23acCG/VTJNhXBvTOfj8JV4y3qmUPSc
	VRMeGp4rOQBDt25a6abCpq0Z93TL1UoQmSpTmjHvgjYlVwAhwhkqa6lk2FMD0iI1iWj9M3dxoJj
	52bJRe0MnNwnp8vcoy//Y2q1RnOkwBqKhBQzybvV+1iKEmVgDmyWpbmhxETqkVgDM4ih+eYkiGb
	B/wZbVsJslItYoUyEHTptnLaIELDSuQHgOa7gBaG6AnMqPo9nWRMfMx/mgqSDB6FWBAPfyvE9GW
	ZlKKFgGpOYBUUGygU84BnrJXt5eM+c0fr8+Ban3nuO6BzeFdScUw==
X-Received: by 2002:a17:903:1b6d:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f4a92cf031mr45012875ad.22.1797237307483;
        Mon, 14 Dec 2026 00:35:07 -0800 (PST)
X-Received: by 2002:a17:903:1b6d:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f4a92cf031mr45012565ad.22.1797237306914;
        Mon, 14 Dec 2026 00:35:06 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e23sm35494405ad.42.2026.12.14.00.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:35:06 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:34:47 +0800
Subject: [PATCH] stm class: Fix use-after-free of source output on unlink
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-stm-uaf-issue-v1-1-d48393884479@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACeqH2sC/x2MQQqAMAzAviI9W7BjiPoV8TBm1R6csjoRZH93e
 AwkeUE5CisM1QuRb1E5QgGqK/CbCyujzIXBNKYlQxYXeVCvHZNbUFQTY2up64nJNbOH0p2Ri/Q
 /xynnD2cb5/NjAAAA
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797237303; l=6682;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=yzP9cAhQmIcZghrH4MAlMDFMX2dYIX2pxX1TCKyv1ks=;
 b=+CwCPFi0D3uuwyWIvkrW6+4rDweEFCgnURD6Qy926EdscM8ubu9gMkkovXdjpuEloCE0tHnGf
 1YC2cFz1ObgCb9fji1XN/KVUwdiXswELBkxoq541FbixxvO9a+f+3S8
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: tt2DRIrp_fznsKwVcKzxrGiT2FoCKfUw
X-Proofpoint-ORIG-GUID: tt2DRIrp_fznsKwVcKzxrGiT2FoCKfUw
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1faa3c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r_4rOH1_koa7cGXtaOMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX/MHdZXnYAFQ5
 j9c+sd8HXoLBDSSvG3nPJapiyyzfFZYMEZJhuW1oiZW71eAa932zSR8RdrBP/mg2yarRLE9U7M+
 tuzUwH1I7GwHh/JEH/CFXqzp+tAtmYY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX73KdWe7ZsgJu
 uk5ghrOPeC9zWz/P11Kl8H9qL3pYAI8ygPkaSrPe4IHyNQadXN2mtpy8xSU08D378UUk8ipfQy+
 IqRjtguoc3Oq6zTKW+Zsk0rz80raN7c8QC2L2l0XWoE+db6oTuRQk2Qirw5eUpEEkWIOBsb66cU
 dyGv4tYznpsTS/uM/kf8V8r4Q+K2Xxm9xz0y5KPw/AuJUYR4KNJlPjeC3icyOmhWWehfKVWcSHv
 5JqzViRAW5CAHnyTebPuLR9nqC1ZVohwCbWV8Bqav99CkQbD/jQjpmSAtQcpJ48IH895h0yJzHO
 PepNfNqbKeff2JNexPBetOApwFUKeIcrWHzZm4QEev6CqoDt2bGS7J6pbBoyucKbJvth7T+YNvb
 ygRgQSkCuts1gFuVPHoP4riJH3KH7qlsrxY+jiAOLR6SFv6xpnsKJdo/r9XPsBLZz0ohxI2nlRA
 NR9mvJL8IW5eAe++pvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140033

__stm_source_link_drop() frees the source's output, including the
protocol driver's private data, before it clears src::link and before
the source's unlink callback stops it from producing data. Nothing
waits for writers already inside stm_source_write() either.

For the ftrace source the export stays registered until the unlink
callback runs, so a trace event fired in that window, including from a
softirq on the same CPU since the spinlocks do not disable BHs, ends up
in the protocol driver's write callback with freed private data. This
was hit with the MIPI OST protocol driver, which is not upstream yet;
p_sys-t frees and dereferences its private data in the same way:

  Internal error: Oops: 0000000096000005 [#1]  SMP
  pc : ost_write+0x64/0x188
  lr : stm_source_write+0x88/0xe0
  Call trace:
   ost_write+0x64/0x188 (P)
   stm_source_write+0x88/0xe0
   stm_ftrace_write+0x28/0x40
   ftrace_exports+0x7c/0xc0
   trace_event_buffer_commit+0x160/0x310

Clear src::link and call the source's unlink callback first, then wait
for any writer that may still be using the output before freeing it:
an RCU grace period for ftrace_exports() callers, which run with
preemption disabled and may have picked up the export before it was
unregistered without having entered the stm_source_srcu read section
yet, and an stm_source_srcu grace period for writers already inside
stm_source_write().

As this now waits for an SRCU grace period, stm_source_link_drop() pins
the stm device with a reference and leaves its SRCU read section before
calling __stm_source_link_drop().

Fixes: 7bd1d4093c2f ("stm class: Introduce an abstraction for System Trace Module devices")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
This fixes a use-after-free in the stm class core when an stm_source is
unlinked while it is still producing data.

The issue was observed while testing the MIPI OST protocol driver for
STM [1], which has not been applied upstream yet. With the ftrace
source linked to an STM device using the p_ost protocol and the rwmmio
trace events enabled, re-linking the ftrace source led to a kernel
panic in ost_write(), which read the protocol's private data after
__stm_source_link_drop() had freed it.

The problem is not specific to p_ost: __stm_source_link_drop() frees
the output before the source is unlinked and without waiting for the
writers in flight, so any protocol driver with per-output private data,
such as p_sys-t, is exposed in the same way.

[1] https://lore.kernel.org/all/20251024-p_ost-v4-1-3652a06fd055@oss.qualcomm.com/
---
 drivers/hwtracing/stm/core.c | 70 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 29 deletions(-)

diff --git a/drivers/hwtracing/stm/core.c b/drivers/hwtracing/stm/core.c
index f48c6a8a0654..937eef3208f7 100644
--- a/drivers/hwtracing/stm/core.c
+++ b/drivers/hwtracing/stm/core.c
@@ -1066,13 +1066,13 @@ static int stm_source_link_add(struct stm_source_device *src,
  * If @stm is @src::link, disconnect them from one another and put the
  * reference on the @stm device.
  *
- * Caller must hold stm::link_mutex.
+ * Caller must hold stm::link_mutex and must not be inside a stm_source_srcu
+ * read-side critical section, as this waits for stm_source_srcu readers.
  */
 static int __stm_source_link_drop(struct stm_source_device *src,
 				  struct stm_device *stm)
 {
 	struct stm_device *link;
-	int ret = 0;
 
 	lockdep_assert_held(&stm->link_mutex);
 
@@ -1087,36 +1087,44 @@ static int __stm_source_link_drop(struct stm_source_device *src,
 	 * case, tell the caller to retry.
 	 */
 	if (link != stm) {
-		ret = -EAGAIN;
-		goto unlock;
+		spin_unlock(&src->link_lock);
+		spin_unlock(&stm->link_lock);
+		return -EAGAIN;
 	}
 
-	stm_output_free(link, &src->output);
 	list_del_init(&src->link_entry);
+	rcu_assign_pointer(src->link, NULL);
+
+	spin_unlock(&src->link_lock);
+	spin_unlock(&stm->link_lock);
+
+	/* stop the source from generating any new writes */
+	if (src->data->unlink)
+		src->data->unlink(src->data);
+
+	/*
+	 * Writers may still be using src::output and its protocol private
+	 * data; wait for them before freeing the output. This covers callers
+	 * that picked up the source before it was unlinked but have not yet
+	 * entered the stm_source_srcu read section, such as ftrace_exports()
+	 * which runs with preemption disabled, as well as writers that got
+	 * to stm_source_write() before the link was cleared.
+	 */
+	synchronize_rcu();
+	synchronize_srcu(&stm_source_srcu);
+
+	stm_output_free(link, &src->output);
+
+	if (stm->data->unlink)
+		stm->data->unlink(stm->data, src->output.master,
+				  src->output.channel);
+
 	pm_runtime_mark_last_busy(&link->dev);
 	pm_runtime_put_autosuspend(&link->dev);
 	/* matches stm_find_device() from stm_source_link_store() */
 	stm_put_device(link);
-	rcu_assign_pointer(src->link, NULL);
 
-unlock:
-	spin_unlock(&src->link_lock);
-	spin_unlock(&stm->link_lock);
-
-	/*
-	 * Call the unlink callbacks for both source and stm, when we know
-	 * that we have actually performed the unlinking.
-	 */
-	if (!ret) {
-		if (src->data->unlink)
-			src->data->unlink(src->data);
-
-		if (stm->data->unlink)
-			stm->data->unlink(stm->data, src->output.master,
-					  src->output.channel);
-	}
-
-	return ret;
+	return 0;
 }
 
 /**
@@ -1137,21 +1145,25 @@ static void stm_source_link_drop(struct stm_source_device *src)
 retry:
 	idx = srcu_read_lock(&stm_source_srcu);
 	/*
-	 * The stm device will be valid for the duration of this
-	 * read section, but the link may change before we grab
-	 * the src::link_lock in __stm_source_link_drop().
+	 * The stm device is valid for the duration of this read section;
+	 * pin it so that we can leave the read section before
+	 * __stm_source_link_drop(), which waits for stm_source_srcu readers.
+	 * The link may still change before we grab the src::link_lock.
 	 */
 	stm = srcu_dereference(src->link, &stm_source_srcu);
+	if (stm)
+		get_device(&stm->dev);
+
+	srcu_read_unlock(&stm_source_srcu, idx);
 
 	ret = 0;
 	if (stm) {
 		mutex_lock(&stm->link_mutex);
 		ret = __stm_source_link_drop(src, stm);
 		mutex_unlock(&stm->link_mutex);
+		put_device(&stm->dev);
 	}
 
-	srcu_read_unlock(&stm_source_srcu, idx);
-
 	/* if it did change, retry */
 	if (ret == -EAGAIN)
 		goto retry;

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-fix-stm-uaf-issue-641891e1a0dc

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

