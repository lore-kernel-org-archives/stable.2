Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442257;
	b=2rMCpRBps3xhn5YuTNzddCG8bHOD/+VAS2I7rO4/pNQcBIdgQxjZhmkAqHfMYjAVa1yf
	 NNw64IQsCb04TERasRGzgUwuWC68UdWB+0nFEuRXNceUgzbRWG3TkIB6LNhiJx1uyjR4t
	 jvT8x2kQB7pS5XBISKM19RWHWDf95Dc1wL/PiLVF3Usc6mbH9HDiJYMUNE+NFQVs3sbCO
	 S3vt1ZCOcOcs06x3CBg2rwUwjSEN/4CyVgOgwYlK93onz6Ar1Lr68UJhhe/oVPXR5YUZM
	 K2sKxemSXDRkHDCd0yY0DfjzdzvCJ0cNuovubirLyD9kAqalIALqc2VDocDDTa9eh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJDbOaXzxXc=;
	b=OVA9fqrSalIT+0YEYmNbLpSOTq8rG5HLA/NQDSXWXuGZDWvh6y0skKOYs6ryUB1yFLyd
	 gtqeVwfoKy8TCyXsYaxvFtGRnRUGB/w2ElJDd4NJI73Op9oB1IuS1t/4cH5n3Hmgp1rSf
	 c9AL5pp4ryYf4F5VGpz8plROGZthqV7IBEAxLdnKTjGK2pwJpNutd1UzusRfIFqbGjzB1
	 /K53cpvN0AYB2slGqFoTLSgQUikxbkTj29zEAujBLTBKt963Jvj43ylPPLEv5zi1IiIP3
	 FRqm+xvR7Wyg6AmVIYw5SjW4cl3e5jZKpWg3FLGw5JY3t/WbXfRlt/KnpKRGrg1nO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYQjhe6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EgpuREWb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4032606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4032606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYQjhe6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EgpuREWb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3oxmc106261
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:17:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJD
	bOaXzxXc=; b=ZYQjhe6lTBGVZtKygEiA3J78WMTywFtIQ/5EMyruOk7jtNYetVb
	ZJL0oQrzctnhHnp1lAOYOJB0WpjKZpnFnSryOJELW2i1Kfwt3kmJ8Tbw7AW2iiqX
	ueS+gVp8a7IiiYSuX3Zmw12NrCwYANf5V9MiXtL6vBak6mfSOhWgnaxS9lYfsWMW
	2TObRmwREOaeg9cATTfNcWtkzf2sXC/4QZfARrVU80L4L84e2+aC1xXFQJeg6Rk2
	GNIUIhiJAJpE0gl3LgwI+atmvHZyk2fufy+oNfvRDSTaQ5K7259hWSQDBhlQxizs
	bXYD2SaQ4VrZFeMxnaykzDEekwufN3nICbA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp4jq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:17:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso2511812a91.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798442254; x=1799047054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJDbOaXzxXc=;
        b=EgpuREWb02TziWKgWT3ZMMVh2pukd+4N1FcYFt/orQ9vhI6ItfathKySQO9gmuG6ij
         fYjPfzza5LARCWskv+5ItmKMvE4TQAVi4iCAulH54OBuc+wNU8brytgVpksTYl03Lbmt
         65CceYuc7ltMoUVZ+Sq0f5I1OLnepU077m3jbroEPb0Yy5p0++kkE+dRiwyXd1XDhk2M
         aPNe4F1AObjbqZOXV/2HZayz7M52/J1x0Gy4x0xpEvSRA1jPzm888ASPa8H3kTRFwCqC
         71VSx9i99rg7UEBY+IDdP+86Gzo9BaDKyEPro/kppWYnvzY54iUB8D4eby9Yeykq20Vj
         JW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442254; x=1799047054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJDbOaXzxXc=;
        b=Ho64St2N95J9zTYPYC1YSfiLk0oUnCvs5NgZm0yrQ4RpF22bwTjWnUEw/ktQTNzF1o
         Lp5UWFPp4rmG8yTzKvpkn4C3zNND6rtmOVp8WwngmiKVEEv/1StIJ5otFCuczXVJXaKq
         yfqWUiLwAe4PEa9vrSH4d6JOpc69AI+XoJGuUcYnzPCd9gQqCWBkAbVxOKhvFkUsI3I4
         JA1G3Y8GOcB2rlaFV4Awr613wxRH2U1h2cnZtif09YqscRkT2tgmAj0hYphR8BWWgc3W
         XOEPIvQqT9YKLb8Wvsb+jRFkcBbKMediDlbdhmH+/YKt/mMWgxVefcEhEcqISt3/2qCG
         aqXQ==
X-Forwarded-Encrypted: i=1; AL+hErH1E5KTcOXLINJhBC4ct3pFVmKvwy+Uik/HO2zclyBh+5tCNgjpymcDXYSHiW4LG6AHxyC+q7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXjQhMt/yJbxh0DWz8VydHZ4VR0ijBpBy4+vcg3l0vO17ij8SB
	gN8ecSxIW6Iih5NK92MJj71Q7sSVm3cRvswT+YPAxzXX514TJi98m5BIRhj0Vt2oaUZU5PUYrAV
	qv0UsZS7V+Cs8wvfgIMXbxJwIgNlbYjD2K2z162k9p/3MpiG/sxbLICzNHxo=
X-Gm-Gg: AZFdTZf3p5sxSxtNy6Too0w82Z5KTO6SAqWjY26K4cZ3mtdHccdlGpAlZ5Ppnoqoytj
	cQhHFcs4BWBMrv/QpF3CzU0kHA8PPQVlPRqP/qG+pVq8+tK62eWgIRdOVn5HcdOY8jnyV/GVvrM
	9c7PjhMqtQeQ3xWtYqhxgPcziZQypDYr5T1xomYqBqX0vOlfC7cLRskwFbAPwYKVPlj/KWlngSd
	CEh6rJSc5+FKBZ2dSloEEdUxvT6FG84ey/tMyKaNaiqidpD2n/vLHl+FSz3gxWjExJX43WrAoAV
	FisBIVly1VNd6+WudXx6W2nvT6B2Q+4zWS5XZTUBqP1ZnDnG9wFrZDwhsLjAlPnQx6FaWVV80o8
	LFsvIm+mhkTjvrr6diDAuWa5cKFxym9ukvPHCqJjIVmbw8Lgx7bbk2IYQ8dPyi6KpEP++i6Sy
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr152650105ad.5.1798442254484;
        Sun, 27 Dec 2026 23:17:34 -0800 (PST)
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr152649925ad.5.1798442254003;
        Sun, 27 Dec 2026 23:17:34 -0800 (PST)
Received: from perf-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm147778495ad.76.2026.12.27.23.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:17:33 -0800 (PST)
From: Yingjie Bai <yingjie.bai@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] pmdomain: qcom: rpmhpd: don't clamp NSP domains before sync_state
Date: Mon, 28 Dec 2026 15:17:00 +0800
Message-ID: <20261228071700.669791-1-yingjie.bai@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: 5AhE9T8HRFM9xe2xqkW1iYfvmpn4CmTe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfX8jG9vkpbSVK0
 p5bCwdFKn+FwjQj1UGLXF5STMlQU6eIvN24CpXj3MOjlNKiFxnOfEn5ZBSY1NSG0Kw9d3WtnKD0
 eJUQ4K9Db2f+1paaPU5bBi8BgSN5ty7mtE2lkINOgFMV497kQr/kuYoeynh4yjYyrcat9Cz6vrJ
 i4iFeSDY+WOzbtgCZ8oY5yYmEfnj7vTrzYN3yrq1A0y9lW1Jkf3pWCnlNgZnz2UVEqu7E0f58iM
 bqhN4qvFmufJQL25iOh3SJfxrJpIyeqY10HvgRDZRXyOGIKWBUCaBpwjnQn+plaBNfMvtXiugzI
 76GVT1jwgQo2T0MSJhVOZemLvG89ZXHEsUwRFhltrbL8Z9cQdW5XSABVdo/z4pBI69e93+VV275
 KVy44SwV+qG1VvNm5/uATHJZoKjtItExcjJZ7AdjNDm9NZ0mCpHHqN+Se5P3slS2QdFYS9Y39oA
 x8wobxpbS5A4JWaOJDQ==
X-Proofpoint-GUID: 5AhE9T8HRFM9xe2xqkW1iYfvmpn4CmTe
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b320d0f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hcfyh57a_4aFt2VCkK0A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfX5ebmAQPI4o9a
 LJ3QxeuU9J1ITOcLRwvR3fhONZBqPDWpLYj+aEvWQhL4HYaoSR0nGazWRAEF+Zypj46axf2rih3
 AaeZotQFlCqfb+ct05rgd3ZNeXV9QhE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1011 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280027

Until rpmhpd's sync_state() runs, rpmhpd_aggregate_corner() clamps every
vote to the highest corner so that rails left active by the bootloader
keep their required level until their drivers probe.

Nothing the bootloader leaves behind runs on the NSP power domains (nsp,
nsp0, nsp1, nsp2, nsp3): across all Qualcomm devicetrees they are only
consumed by CDSP remoteproc nodes as temporary boot proxy votes, and
CDSP votes its own NSP rail through its dedicated RSC after handover.

When CDSP boots before all other rpmhpd consumers have probed,
qcom_pas_handover() drops APPS's performance vote and calls
pm_runtime_put(), whose asynchronous rpmhpd_power_off() requests corner
0. Because rpmhpd clamps that request back to the highest corner until
sync_state(), APPS's proxy vote remains held and CDSP stalls in its RSC
power-collapse sequence, stopping responses to both QMI and GLINK.

During boot this can trigger a deadlock: loading fastrpc synchronously
waits up to 5 s per unresponsive CDSP for GLINK OPEN_ACK, while
qcom_sysmon synchronously waits up to 5 s per unresponsive CDSP for QMI
subsystem event responses. When udev holds a soc@0 child during fastrpc
probe, remaining rpmhpd consumers are blocked behind it and cannot
trigger sync_state() until the timeouts expire, after which the delayed
unfreeze causes CDSP to assert in sleep_statsi.c:600.

Replace the open-coded gfx/gmxc pointer check in
rpmhpd_aggregate_corner() with a per-domain skip_sync_state_clamp flag
and set it on gfx, gmxc, and the NSP domains (nsp, nsp0, nsp1, nsp2,
nsp3) so APPS can drop its NSP proxy vote before sync_state().

Tested on SA8775P (Lemans Ride SX, 5x Before vs 5x After alternating
boots, 0 failed systemd units): eliminates all fastrpc endpoint
timeouts, qcom_sysmon timeouts, and CDSP sleep_statsi.c:600 fatals,
reducing sysinit.target median from 6.35 s (5/5 failing, worst 16.33 s)
to 2.38 s (5/5 clean) and multi-user.target median from 16.14 s (worst
26.01 s) to 11.06 s, with all 5 DSPs up in 1.26-1.46 s.

Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_state")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Bai <yingjie.bai@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/rpmhpd.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhpd.c
index 3f50e7d5dd10..4ed926f1c0df 100644
--- a/drivers/pmdomain/qcom/rpmhpd.c
+++ b/drivers/pmdomain/qcom/rpmhpd.c
@@ -41,6 +41,7 @@
  * @addr:		Resource address as looped up using resource name from
  *			cmd-db
  * @state_synced:	Indicator that sync_state has been invoked for the rpmhpd resource
+ * @skip_sync_state_clamp:	Do not clamp to highest corner before sync_state
  */
 struct rpmhpd {
 	struct device	*dev;
@@ -48,6 +49,7 @@ struct rpmhpd {
 	struct generic_pm_domain *parent;
 	struct rpmhpd	*peer;
 	const bool	active_only;
+	const bool	skip_sync_state_clamp;
 	unsigned int	corner;
 	unsigned int	active_corner;
 	unsigned int	enable_corner;
@@ -118,6 +120,7 @@ static struct rpmhpd gbx = {
 static struct rpmhpd gfx = {
 	.pd = { .name = "gfx", },
 	.res_name = "gfx.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd gfx1 = {
@@ -206,26 +209,31 @@ static struct rpmhpd nmxc = {
 static struct rpmhpd nsp = {
 	.pd = { .name = "nsp", },
 	.res_name = "nsp.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp0 = {
 	.pd = { .name = "nsp0", },
 	.res_name = "nsp0.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp1 = {
 	.pd = { .name = "nsp1", },
 	.res_name = "nsp1.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp2 = {
 	.pd = { .name = "nsp2", },
 	.res_name = "nsp2.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp3 = {
 	.pd = { .name = "nsp3", },
 	.res_name = "nsp3.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd qphy = {
@@ -236,6 +244,7 @@ static struct rpmhpd qphy = {
 static struct rpmhpd gmxc = {
 	.pd = { .name = "gmxc", },
 	.res_name = "gmxc.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 /* Eliza RPMH powerdomains */
@@ -1006,7 +1015,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *pd, unsigned int corner)
 	unsigned int peer_active_corner = 0, peer_sleep_corner = 0;
 	unsigned int peer_enabled_corner;
 
-	if (pd->state_synced || pd == &gfx || pd == &gmxc) {
+	if (pd->state_synced || pd->skip_sync_state_clamp) {
 		to_active_sleep(pd, corner, &this_active_corner, &this_sleep_corner);
 	} else {
 		/* Clamp to highest corner if sync_state hasn't happened */
-- 
2.43.0

