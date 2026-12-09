Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822747;
	b=uABOkmU3cNyVVlg9C44GT7NjG38B+e/cV8tbSTXDOX5GzYZ2neBzZlb7VmCfgNhZQF/Q
	 wouMgvbpudp50xSD+YLh2PmZzvYYh9N7AT1asZQxNR+pnUmXhYbhYbNDyF/Jui2+kWhGX
	 sTAS/jC/hsSnRhQrQgoV5JSh+bcZ8J7xLgI4J0yih0htNNo294jaVozBnMx8DKnflN/Mr
	 QcGgW+AmXRuZXWLTdsNqNpN/lYZwD+fvB2ravyJzB/5eECvCyLq1N0IEcT0UAs+0wBYgk
	 0Go2tzEGSHGhUnHN3isFYW3CA0jJIG7QkvTcw8EwWMoIMQL8XxZICllfns2BrssD7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
	b=JTyhHKweWkbozbYjjeZzf/RLGxVMoQ12YSMSBiHkI5MZl4O99Y+/arEJqw3yiUoSTyYm
	 4mYEM/kE5gIoIEoGOcnVDDMzOP0tgfLQrYmTwG1S+933AeySrvyDegOly+1etqYmhRlqx
	 5G+TSK1aS7quySk4VPKo+fm1vRQGWuxUrJK0+YWp7AvGlKmjByUOjfe1JX1eHbbLcIXfT
	 9Acbe8jA0Va6JdLleDIRKCnl5/Gz4o0OqNT9miAdJraRMUpRhD/NrSvo7b7SXWtTT361K
	 18L8nRWLqTqm0qocYCUy0nX/1SdtL3E8PRzwcRJORALBIUGhw2dstiIv2tv5QRt/OHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCDrHt4J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D824606A681
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D824606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCDrHt4J
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhtf1062889
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 13:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=caFirnzwvm0
	UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=; b=h4Mp5HZH9YpTxez3bVz4AT6OUkX
	N6O1ZhbxxH58oztRZSvw2MPTAq9GVkbXqZ0532R+y5R7t3H8sZk4WrxPci4DEyKq
	svVwCEzk0ZX1WRqxYf7R15KgNR08Qi24z5gKEYodZBYFeo5HOfPqwN3yol0g80sF
	29jSjm6t6vhWvlMj8P7G0980xZjUWAt1usC1kfdeuRaKqMihonpNJTRjBbNnm0jo
	swYQOb/CAdQt0Uz5U4+epaao1XPlPbaDqfRfj6MDMOBjrwSZyn9oKOq2ktQbc1f7
	XVjZtwNThASQufGAzU3b3ShYqg2ptCIlO/NLomwCfcS99VLzjsJd/+z4HmQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrev9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:25:45 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so18904611cf.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822745; x=1797427545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=SCDrHt4Jn8C5+bH80hfFndZNvFMJwIuBs1wYRZBQL99m//4M8+x/FhivNbkcej7vGc
         skV3lu/yU+gSbPP8JtUBRVVzaFAkpmHlwVf7T0WiTjXwM9Fkkxci+jKMgtgQD5LO01PA
         mefxqKesz9mps3uCzPalA2KNIRBeduO43doxF2Ahfg8kmuMLZEUQTTSL+xQjbwrp/1Uv
         VZyGxWinXeTf9NT6HJ+fKX+6VnXI4/2owj+ZwARLSguOa+8gKn9RiDtZrdml8nATo8uX
         i3hLzKUm0R+X1QzDliIChxU8Rp25/QssWX+52bzLDW0rA930sYnRcHDLmjM7uFlzHClC
         LlEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822745; x=1797427545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=vAmYde1wM0fSqmQj7O6s0EZGnNWVIhlO0Fpq//fch2fMkpE3hAtcik3amiJyMPV+OI
         dShQ16PAh/PpmwqEUjHMw8ilfv6mwPJTrXZ49l9Ro2TuUNPZEp4VceFR2FJ/DTaiR2mK
         mg2aAd7PmuJdXFC21rcK70f+NovDJ/64+P7cxXvWM+7LhjpN71sL3kYQHUYs8op2DQrQ
         mjvedWkZKOm+hpvw6SelKfAnyFJRVDFTNBOuoBkXxBIP3t6xy7+XFeySDBbxM0lWOzlM
         ewmJCOuLh6WaMCgX6s2LIEWdjSQkJFiPJc/EQGdsrrCMVs+oiToAJ4JLuyEAzB7RSJAu
         Nr4g==
X-Forwarded-Encrypted: i=1; AL+hErE2Fdco3Yj/zPjhnsvVA8r9FkAZMU8mOLWa3bsjEKQm45RkLFl5X2EEzhsixc2DIBLMy1J/HNw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KAyU+8TGwwFmGpR6aDvEQiUbTk4foq7TN/AOZXGtQQwBa9oHS
	8GicEiecWPQjELMwVbjsvUI9ol9xECBLYTWApCbzf3tLeHZ6lK1IWi4T7HYo/LBNHcA1Ti50Stc
	tRZaccYBAg6z6yKbh6oERUMs7KHjcELsf5a9T4Z0snEuk27RclK0LB8BH/vg=
X-Gm-Gg: AZFdTZeE4X9NQT5g4hXqhgCK88DYw9I5YwfYpVodhyjE5yof6t0nfw/Hbyb1YusheP+
	lMmB8LYoLy7Um6hmHlWRwZUbyzRKHYTiT6SiD8QuZ8Ub8ZLqg1m9S3v3eQj5OhG6j97T6DR9322
	90YC1W2C1RFlpKrY8PO4JEpP5mWBlqSSG28a1G3yt4SqN/4ECIOLnOhqTcxe5rr4CBMnAU/zr2d
	zAULOoDajxt4bdbCCYEDmt6mWWyFk5KMUJYeMa9XPd7gbSciFHcaiOCS6z0wWVXax3P1Lz07oXD
	GAoXCdh/eCjOtFZHaIAy54OWsNRYZ1+elr3ij7MgH7S/KrUM0bCWZAKoqNEeOgDruJzooNV20eC
	MQOKmzn/YeWa/WCJLBQuNcB5eVR89I1pzgYfN+V648JJ+ZxZVXdT8XgTPMEH0FYuQQUrYPb7DOl
	Wz3lMWGfgQsrdtwceGeHr6TyC2SAUunN0=
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799831cf.26.1796822744435;
        Wed, 09 Dec 2026 05:25:44 -0800 (PST)
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799481cf.26.1796822743851;
        Wed, 09 Dec 2026 05:25:43 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup
Date: Wed,  9 Dec 2026 14:25:24 +0100
Message-ID: <20261209132530.168320-2-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1956d9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=a0YK67629HgDkHqZEj8A:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXw7yheGWgbYPQ
 ZF+yMcL6s5C/Zcxqc9Zz04Un9afktKY+f0JINuqpUHmd7/nGE0i6P0kQA1jXmaXL3d3Tqats2bd
 d4T3XbEPf/pV9ZsA/oMUvRnlm1FqSM0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX6tUjFEnROmjs
 8HyTMa0+wYOxR+cbi/yS2UphjtmGMFK7dOKSkD1pEPqK0NGdCIa3y/EgIss+/TOmtck3p2mQWAF
 Wgecu3eKOc97bX0/t6RrNlwFln+gEBAKohDL58mJskNYkxumNVTJ0irmMWntY/AeVRxMByHhGLd
 cRm6C56jNSWH++srSib0ka4c6WBkvUeGTsT4xZU37BtdPtHmYTBM8BJhMLp/6eZs9clXVVbU0EO
 HC3TCNI7cSyRSal4xlw5l9hYwcTyJ93gzZ3UTegTdvOZsQsDASRwykqeIjCbDz+mZfhwCknwgKd
 mnqgoH/lfci0o22SvGnqmCcAzM+8OY+O6Fp0UIBpBkkmXScBJqv48QjFAVCzU+tNUyLA7NrBb/N
 duYO2aUJclgQjXYvbzX1hCTUSga/+nyeuiRqMOV8CcSDMW5CZ4sjsZCyiUii1uUAMMxTCneGJO3
 0ibiGF6eP/dzFqtQUvw==
X-Proofpoint-ORIG-GUID: g4Z0PMhMgHIGcnUDpIFSR_bp3oEJqUi_
X-Proofpoint-GUID: g4Z0PMhMgHIGcnUDpIFSR_bp3oEJqUi_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

The device_links_flush_sync_list() operates on the transient sync_list and
without holding the device_links_lock. In parallel, it's perfectly possible
that device_links_driver_cleanup() unlinks a device from the transient
sync_list, while the flusher may be iterating over it, because the
dev->links.defer_sync node is being used for both the deferred_sync list
and the transient sync_list.

In this scenario, the flusher would typically fail to drop the reference to
the device that was bumped earlier by __device_links_queue_sync_state().
More importantly, if the unlinked device happens to be the entry that the
flusher has already cached as the next one, the transient list would become
corrupted, leading to even worse problems.

Let's fix this by removing a device only if it's on the deferred_sync list
in device_links_driver_cleanup().

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..ff64fa20b693 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1565,6 +1565,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1587,7 +1588,17 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	/*
+	 * If the device is on a transient sync_list leave it there to be
+	 * processed later on, but delete it from the deferred_sync list.
+	 */
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
-- 
2.43.0

