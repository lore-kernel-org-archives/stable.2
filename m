Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822750;
	b=i5fjukLeo0iztV/TmwzFBM7vURWlBp1HzfdPbrTS1w1O4ibAPdvtdoT+mJX9wGdYAKBP
	 y3U+D6AnkRmxE5dhMCgeO1YdwB6Z6V13YW+KoqIiTb3GH0Tg/wrlHV9ms9w07G1fk1Kke
	 5swhjtvy33sS461+2d1ITmbMHfoUcgPko5ookMEPxg/TfPZqHqebUujAQlrxVnXF8EYdQ
	 zaku8EE2Gy53Jy9TuyzQW3MwL2Rx20YBhKxVQo6zwf1zwUdnCN8mR8UgbOZtUs3gGQLlU
	 colR7y7RJRPTMD7/CRiHOrsplk8scNtoXZfoswiiIDKeWB4mcTV00dbxnDJrIsOtN0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
	b=BtR9b37EIHQzLn5NAumhm8Ystfzm+7NfmgH3W45fxjuGuBZPzVk2JhtsvQJyRlrDDyrP
	 GU7zAH9rFN0qq0zmqDnW/jXlIH5l0Xi5fgvT2ffE1AfgB3tUL7w56AVeORoWLFk+s28A0
	 OGjzMifjxJ7b1VeqHNtUfRdgpAFhVeGHzUitxWVRSsvirSEgaYQYuUu9rmbxed/moGoQJ
	 BjPZxH+ZmbUqSfOOHMpiO5Mci1n0d+INIjRooUxMeUcuR91iKumBuIvIw0OVOuxZIF5JE
	 LtGB1/ryfeDch4Sy99svSas+tjLcDN3Tc5rMHB+0cV0VUXVQiIZm8SWHUUx/Zz9gRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kswtgyvh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C5E606A686
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C5E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kswtgyvh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWke3721500
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 13:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kIP7DEniR5W
	jq9kCrROZzcsFI75UsQqtFu3RlMmPYew=; b=IqrRjzrPHAoqggljv8EARyyaBoX
	J/sT0SebgHHrKJry+yRbbMuMOdux+dAUNbUfJon1JtUpzoKW0C1imjZOcB9DC50m
	gV5XJURFMzAbihG5YTTDaMHUV2IK8JxOEgchC5wwp0F+L/1HmSbYms1jPvJLPIo5
	QLhqX3ia+3M0Xt/ZpUVlD0e4mAwBryc6LXveP9C3StkT4mygKOCl2Khlvps1zlKl
	p0/Y6Tpjy3ybccv5WjA2EzHM4WMiGmtiJauecJ06X/p1PWZARECKZaN8rH+AqxJr
	FamFfhQ8bxSxMnnx48QOJaBj4ViLaeJhtSW3dzjL1KRtWTfqmioelnQDE2A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23hrg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:25:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3e7ba879so18994541cf.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822748; x=1797427548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=kswtgyvhbeF3YvAAgVuDMHuAhyn/m0nAYO5aVLMqe6X7Zpkm7F1wHvR1efnPss6+cq
         23rqv5Lrrc2MdcWB5VwKfTKPKfuCNJ99OcmrKpaKy/iCEzQNEF/o0hHMs6oW8cHdRH2U
         ipVvdatPro04nmnR9qpYY1nXoA+DSaH3NOC5kHoctTapdk3js2dAUNbB+U0FtNqMHfOw
         hnhPdGoSrwYA+NabXny4/FCDcJ7mP4HVEE0S1o85iwNh/wWEbVnk3+sUkv9bIGfgoAh6
         21C0+NbT2/zpVqoNCAqilwuB+/3AMvSQB3JClkxdZ7kCSx+5xc0K0D3IvmL+RSI8JBjX
         +vSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822748; x=1797427548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=tw7phc+WcGbvKYe6J4uVGZBfLNR1bY/USUyR5Wx91aDGO4d5jXEvY6qcfe4J7IzuMC
         gyZ6z0LBSOE0xKkUTyclZWnFDSHhCmhQqHMkVRRm3tkUR2p/ZJBnZBkGhq3+DAIVDI97
         D05XzvWud/6WAMkzhLb26XyNJ5sbxZkM8Q6chbRDwZ6hGnGV4c0VmMOFGFGFQe3f1MPc
         hoiccioWauGfbdlA9JQeoNjzEHW2I/JjSBFX/YGXkoHox4FVJznX4yUE1GEqYAByzXo0
         sosuvDPpPSkC0+yGIuEcBXJa3YHyS1HpHyqTwi879K1b3P1lfHdJFqfRRselkzesCU1v
         Ljmw==
X-Forwarded-Encrypted: i=1; AL+hErGPE44FqhXdt2AzhiO1upUqHZcLPOFHyz0er31tWvtU9pkIR79s5WwhTltgc760RIo045o84jo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K93qQYudrXdCOAqCKY629UJn/zho7bT+s65ZHRT04Ep4qma+q
	kQRaFvJMwjfjgc/w1kFzqMfuqmiQ0FHvlKJ0eDr9Be9BFShjOjg2OLnVizO7uX2QhkhyY5XnKsm
	NnnFOcA6WUcnyuqgEPC9YyQEKQNU/npSfAqI3uyOEcVqRxEwibjAI2NnlN6w=
X-Gm-Gg: AZFdTZfeiyIcIyETk+9qmmQo9fgpf8Gb4kijxse4jtA6Vq2eTw1+Op1ygB+0tm/Mt32
	ckj9uSiSVGgT85eonjswcDrGoRPSSlVMvcupURmYgJEiV2icVanJXn1LOzlXR3PDkC9fbLiOxie
	jMig+ALhX5cUBjDMtNC51wyBTo+l8kOHmzp6kJRjdKZUrgWt0dqiMV/pF5Qe8biVkIPkunZaoJr
	7OLa6RM9JCPRhxHrh34fOpWiLwK/rJsG90CWnLmuYaAz2ilpcQ8UBpvMZKX+LyJPeW2gK61BcZo
	RFvpTdCVufs5nvqHRLPFEWzylOReuboKoLQbzkPhoKdJDhdo4o/xuF4sFYQhywwpm1Fm9O6ECwN
	E5cMu4lYNfF3jEc+xc3RUBX7BwZHSc/PqyZz82pBnevqEwTN3S1ipshjoUASRHWkuQjDtKK515d
	BSf70cIic5Z2oAPlSLrpn3a2W2EKMDdCQ=
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31133991cf.76.1796822747517;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31133611cf.76.1796822747004;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:46 -0800 (PST)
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
Subject: [PATCH 2/2] driver core: Fix use-after-free for devs in the deferred_sync list
Date: Wed,  9 Dec 2026 14:25:25 +0100
Message-ID: <20261209132530.168320-3-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-GUID: fQD0n7lNQtpMWkAcUikoAzhgo3MUyVyP
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1956dc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NmvYfOb7eQr4MIvXuioA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: fQD0n7lNQtpMWkAcUikoAzhgo3MUyVyP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX2CFMdl20x4wz
 yFDcKo1zhazyyAACVvMXDSFNellNcNOVoQAld8+5RRGegV2AICOzAu3AC4DDDq+aYgvFyqoRF8K
 sYrCTqSGA8LYGE8PPbURkbuoT1N8dF3bn/MIJUZjv9qnJN3K/MutKley6/exT0zDWDG4WIaLlxx
 oVLrm99IwbPEoZXScMI4KHMx1LhyIC3aNcRdVK08SaNjN8xs+LLU1oohi53aEdrL4z7t9MwWrhX
 mWKJD8lXJQN64x7dOqU1TTOr2JPaqFhNHmtidR4iXMI4KgR117dm+TzlXApfrA4qvrKO5sVhHh8
 cA5XTT6p7ECI5bOs29Do/LvbOePuWvqc22CLD0ipr7Ci3fvgRfX4mvQkayPQbwOWnVI0CoueOf1
 9qHblxlOg3A502W1s/6l84m6niWqiup/OMoeclm67e+lFLpq07cI8TdktpYNyiBxuMx/VkgefWu
 OEScRgIN+qf57nDZbvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX477J66TJb6pF
 dusTZiyMJ3iET+O9gZQ7IFfSMsWi/4bKQvAGNvGtV9cV2/FnEKV96vkdwbik74AvNuUMZwcaJax
 3sPEvgI+rV6lGNn1UyfKCz3ec2jxnWc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

When sync_state is temporarily paused, a supplier device may be put on the
deferred_sync list to be handled later on when sync_state is resumed.
Before that happens the device could be removed and released, which would
leave a dangling pointer on the list and lead to a use-after-free.

Fix this by removing the device from the deferred_sync list in
device_links_purge(), which is before the device can be released.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Suggested-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index ff64fa20b693..b8ab198accba 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1304,6 +1304,18 @@ static void __device_links_supplier_defer_sync(struct device *sup)
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
 }
 
+static void device_links_remove_deferred_sync(struct device *dev)
+{
+	struct device *pos;
+
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+}
+
 static void device_link_drop_managed(struct device_link *link)
 {
 	link->flags &= ~DL_FLAG_MANAGED;
@@ -1565,7 +1577,6 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
-	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1588,17 +1599,7 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	/*
-	 * If the device is on a transient sync_list leave it there to be
-	 * processed later on, but delete it from the deferred_sync list.
-	 */
-	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
-		if (pos == dev) {
-			list_del_init(&dev->links.defer_sync);
-			break;
-		}
-	}
-
+	device_links_remove_deferred_sync(dev);
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1714,6 +1715,8 @@ static void device_links_purge(struct device *dev)
 	 */
 	device_links_write_lock();
 
+	device_links_remove_deferred_sync(dev);
+
 	list_for_each_entry_safe_reverse(link, ln, &dev->links.suppliers, c_node) {
 		WARN_ON(link->status == DL_STATE_ACTIVE);
 		__device_link_del(&link->kref);
-- 
2.43.0

