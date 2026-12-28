Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454564;
	b=cudokfGuK72eYezW2Ia0yWxGwH112xpUM2raBXc1JhXfy7YoseuI/J/P/PHziZculaWJ
	 4B0E0JOIuFGQQIARoAx4aw5Ytxb3fHEYQaMDjgpEduJQvQ09ewbsvAGMGjPpCjqoPX0nt
	 pCi33w0yjhVByynTbinc0bSQni5HGUv++5t1eICDbzOQBaGh+AOFpi1hItVzn9aeQ3rs+
	 aLoYbbn0ljVNEFgPDnw7vZAlyEdn9WwAE30wpmIEm0CcmOxFA2tCoLNbzwhXku1FoLpVw
	 XxRwbinWSmx/gDLxnnLKj14h9YxlJQF6xMziQTvjXFMqXpWL3EzKZENGkTvoKLYNi0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9uRx4OOALb8vOxITskJjZyBXtj2AEjP9c/0GwH5JFvw=;
	b=WvW1w44PZE/MhPRhBhMObuiqdTYeTkd0qagFiVmJspqP3qBtVET98rxg2srEOYXv3dJK
	 VxO9r9jT4O8caXCutqpk2ujW5XlXcFdUrxiJbW7cpXbwFqCp0YKlChhDvvu6Lfq+Dpwwm
	 Q+gfo0JWOXSkaqkFqzfVQ2oR2vqPycCUnaWxWyLYE0UjR5dRC+EaIamCG1PzZMfWA0Xmz
	 tV2DwhbT0Z95bJxi4uRDX38gwehtCJl9t3uiOcFSyhKgSYfOtYFimXGAdeQMLUlCzIdQ2
	 s1Sy4j+RiRqxZV/HZYBev26bmdzEkFdd9PJx5Lw4kQkEkpI+XOhIBtS+PZAUmuuG1hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohSVXaUL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9yaMGt5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839B8606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohSVXaUL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9yaMGt5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pO863597112
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:42:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9uRx4OOALb8vOxITskJjZy
	BXtj2AEjP9c/0GwH5JFvw=; b=ohSVXaUL7PQ6eMP5cD/qJuHCbuEpe8X3o13fGo
	rprckNcvujUdvbw1XNh9V1DDRt2gejPpVP2MqBqTG5U9o9buv60Wi943aGuh8QZ4
	qzOpSYp8oEVi8rBL/8JN0ExhGFGt5Ro8DyWWdQXQH6BrZOufotbFeW02xQq8e+uO
	y2PtGpOmXcYbzfxnoMWgunWAS1uWEPBdIhLNI42hYmxNpM7TqUhff3OnY2vqdJVe
	c9137wXWi1aEy7Gl99AYNo3GS5j9eguG8VcS8bw33ABp2TrHXfAemXR+h09TxefX
	Cz+xALVxiN2NvhY4h2IY0rsMSpeoIPv+tdS6WL+5KxzcqnNg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6d0nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:42:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95446817e16so983028385a.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798454562; x=1799059362; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9uRx4OOALb8vOxITskJjZyBXtj2AEjP9c/0GwH5JFvw=;
        b=Q9yaMGt5uT8aQGiy8kG/KbZoOaj5W50+Sn9G50yAN2KxPtYKDXLiANdgQA8GYSSE0p
         eQQRsMtf6QkMTirYLh7mOUNCzsJmm+LLyEEL0w3rL5LvW5DbwgjX8qmybFfZaZI19LaM
         onbEBxkP9y3852TjoxXcf3QiDXOI8BOpiUIds91ekbYKMlrhrfLDAYShp9nP/b+YY1N/
         F+Dw2xGPMTwq34RqvXSIOzCkXF1GuJQqieEKrNMAwvuOGUCBvI33bRVXvzRIuYOT2PBP
         TU+1p1CGLoUruGqQgjySk2I8/uS7nFT8JS1nUZNPTCMFUwtxkWhZCa0Qb2H8tmwIfhbU
         aw4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454562; x=1799059362;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9uRx4OOALb8vOxITskJjZyBXtj2AEjP9c/0GwH5JFvw=;
        b=amCe3bASSmj3Wfsh5oMi8kJj0vq9I01nc6aw+qX2an4J48hPguZMsq8D7JXXasrUPI
         WnLVzeyBNLB2h/k5Eo+O1/wWW/4o8Akec/1HE8LXnqoL+nFfHCBtsda451pPjSsPKtfV
         eAMomEzRSK0KNpc//stNW49EFjuZzL/k+o2WkCyCf9NpJMNJCnT64E3ftzBRl7+lP+Q1
         Hm547upf9aDie28C1/ClQSR6PcJ2OqAdupGWsJSkTHqLEHxamY9FQDd8NuEnQqjqipVZ
         N/4Zcl8izgddQq53YFG8rkqeVYpb8gD6mVM/KiZtrHQYMWn9aUSAuMm+xIwzvzDtxNn2
         7nSQ==
X-Forwarded-Encrypted: i=1; AL+hErGwkUPr9sripBnLiUfDeA/RePPI9d6JcqjHmybiE62KosFnAf5HfRFKKH2BQDvzKWe2UxGxlUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfJUNYLgEEJqBzyyWpxQGcWWH2SD3Hb1samGLnxLv9peOUT+Aa
	GG/V31TtScAXDVEuzKFJA9H6c4CMCwf+/RzbAJoSdp5izP6Qat5OUmTaGUzF5McIyHWwbFWpSIW
	9Ttqvbfs8Nn3iK3vLLDYGQ7FNM6Y4lecw69h3hLVUP4KXzcu4lPxCmhtm4Ss=
X-Gm-Gg: AZFdTZfIGTZM9z3R58u6M+WMqDa/C6mHJrSPQoObpCE+b6KGRSChcx8Fdlee0s8+b+q
	x2lm4iX1Pe50pojrFSRz6Wrnf5LY/AF9pIQaJqecPowLJhAsDrhUFlD/EKBtDzO+8c0yh4BzVD3
	EMsv5XKnxv0/YsCEa04MCFB9hSYck35d0GeK9xqzSuNrvTcDugyoLPXA3D7DNKAi0vy0sAIffEl
	6+zsNwq+b1BDDIpK0wCTwJ/HucYhBTs6vx9dMB95jfpf/LfSZEi+i+5krRJeiHNCDcoUylowXF1
	V+0jXDlUtyTXwR4aCVL85G0fRuN415ZLm02PhsLY1Kv05abbZ6cKVjTcTdFt0K8KacYvTK9rlsb
	m1NhlXPF0vVDM7y60ow8zplsaRo0v+ZFLoJrOUmyzgbwFokq2uADN9jjDrUGW+oufIgKZH1QSHv
	yO9L0yv6syPqclmucpYaQjKq22MU5QVjSQQhvta/gm0STQxxyY4azRjUqlXz1HsAHiDUhBjqI/
X-Received: by 2002:a05:620a:4453:b0:94e:31fc:28d9 with SMTP id af79cd13be357-9562c002a3cmr3381976285a.53.1798454561713;
        Mon, 28 Dec 2026 02:42:41 -0800 (PST)
X-Received: by 2002:a05:620a:4453:b0:94e:31fc:28d9 with SMTP id af79cd13be357-9562c002a3cmr3381973985a.53.1798454561216;
        Mon, 28 Dec 2026 02:42:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5c67080e2sm3096603e87.1.2026.12.28.02.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:42:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 12:38:13 +0200
Subject: [PATCH] usb: typec: ucsi: fix use-after-free when registering
 again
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
Message-Id: <20261228-ucsi-unregister-uaf-v1-1-42e75ef806e2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABQ8MmsC/yXMQQrCMBBG4auUWTtgRlDxKuIiTf/UcRFlpilC6
 d2b6vJbvLeQwxROt24hw6yu79IQDh2lZywjWIdmkqOcg8iVa3LlWgyj+gTjGjPLKYbLkJFjL9T
 KjyHr93e9P/722r+Qpn1F67oBKHvI33cAAAA=
X-Change-ID: 20261228-ucsi-unregister-uaf-23a17dfefab2
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1889;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=n6sBkf8FQfoBqG4YyBhkHna+LTuaRCuBEQVVgMT3BGA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMj0c/OMQKpOr4ixU71KelePUGU4sI6JUZY7jZ
 qYbgTiiLrCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazI9HAAKCRCLPIo+Aiko
 1SzEB/9hY/IAxJ95d6IaI//VW4Cns1zot/V+wD1haeY2aecjmALNh3ocEotCAdX48C3v0r8LXdQ
 XAnRNNl9+63b50Yg5lMhtk2g2gz+i96prdqhiERXzJOTZk53cTRaKH7/ozp2O7WTbcqUvNGX0GK
 B1HLjKWGKbMTslkAoxQfZlo6zAApzxkDCNiM5BqFYWzd75xqQuRv7fjEGbbAE3n+wWIalcwLqgZ
 4ISeCCWu4kv+syY4rolDpK3qYl8YY9VzwWVQCBcrNM/Kjrzi4sAhd0jzbsQvLGBu6HY1pF/ZLad
 y4RFcbiVUrbIPWloXTibTKtTeHYilesYgOGe30R4sckpiVH6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: r4-umz164VC_MfosNUle6i5hCZxSwT2A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX20jbAmsnzvQg
 Zo4C8OaQZehkVYEs8MjhI3B0IKgYdHDfq40vH3tQZVx2OgpRQgFyiBEeQttLYPDdKyoB5UE8NvU
 ipY6rAjkmQNa3tsEDd0Y3YY5AisPPlE=
X-Proofpoint-GUID: r4-umz164VC_MfosNUle6i5hCZxSwT2A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfXyVL6b1GqPFpU
 t9PtCDWW3s0fVBx59B+UOKpF3YBs/DSxbc2aa7nDOPfYETvwao6FvX9sbgv75uwXgDMiVEsG2Gw
 7AqRfDaq3C3YtmsCM2Iv8KnAJ+mP9p5YifpZtlLQLPy1KBrO6CPldxTKii97Sq285/G359v+5Te
 9Jy3tJ3Y4E52rAHVieznfiHPAU+8GWkqx5Ob8Ujuv3QyGu6FjKXuMFggRxfbcz6liUL+1AZNT8l
 WM64dZa13htTR0kh9BYOO5qStO/nIa4UAgzNaOsOag7SGYw6FjpuowW/aseXE1X387lW7XjLEH8
 LCFxuZikqr8rho9lQH/84IqSwr1v3IrdIYL1dqVylk3Cpf8EMGHFCKk3YaTCncLurwNz3O1c5Cp
 ckCq3ra24X0qNBJF+mURLoeiuZmMld5oppENc0W3U0Z9TvGY2UHwHu3mmEkrMeaIG1lmMKsq7dA
 MBS8yLmpNv2upQ0xvfw==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b323d22 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=F0MPXdpvmRGWSiH366kA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280041

ucsi_unregister() frees the connectors, but leaves ucsi->connector and
ucsi->ntfy set. That's harmless if the instance is destroyed next, but
ucsi_glink and ucsi_ccg register the same instance again, the former
each time the ADSP restarts.

Until ucsi_init() has set up the new connectors, a connector change
queues the work of a freed one, and ucsi_unregister() cancels the works
and unregisters the ports of the freed ones. The latter happens on the
Qualcomm RB3 Gen 2 if the ADSP stops again before ucsi_init() is done:

  ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: error -EIO: PPM init failed
  Unable to handle kernel paging request at virtual address 00636f7270657400
  Workqueue: events pmic_glink_ucsi_register [ucsi_glink]
  Call trace:
   try_to_grab_pending
   __cancel_work
   cancel_work_sync
   ucsi_unregister
   pmic_glink_ucsi_register

Clear both when unregistering.

Fixes: bdc62f2bae8f ("usb: typec: ucsi: Simplified registration and I/O API")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..7f69bc3dee89 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2476,6 +2476,7 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	/* Disable notifications */
 	ucsi->ops->async_control(ucsi, cmd);
+	ucsi->ntfy = 0;
 
 	if (!ucsi->connector)
 		return;
@@ -2487,6 +2488,7 @@ void ucsi_unregister(struct ucsi *ucsi)
 	}
 
 	kfree(ucsi->connector);
+	ucsi->connector = NULL;
 }
 EXPORT_SYMBOL_GPL(ucsi_unregister);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-ucsi-unregister-uaf-23a17dfefab2

Best regards,
--  
With best wishes
Dmitry

