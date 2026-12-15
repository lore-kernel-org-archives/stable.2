Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322884;
	b=1JBL01zFAlBbX3cNAFdE3I62rsBY3f/3xREcWHALz5adx85rtDzPXB6DcT8Z7OBQ/Sug
	 SqAchQDVRGk25BO2DAtTM21eNc/8BiJhkAkAHuWy50Fq4+UcoW+eUtaEDuzr9mVvuIJ/3
	 W70t4cRymPpqV1KvXTd2vwaGZzA3VxT3fCmX8eZSBhe2hSDJWFoqqcbaSIhpRWkNWJDtk
	 SEKjBayBgju9iyx7CEMf9VxWwwkke+9Q3PMYhpXs5AwE+chzHmeuGMuSROQQ7uDvao7Id
	 +oauZO4yiB5pnkKe/arekpcXZDueKcisQMAuhbYEE60Qs0AiOj+/SuHvI8jcShbf6fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
	b=AkT9Ct+LF5MBOkMBbpnoUtrzfBd32cmHlQ+5dVBbksyxn9IT7eANQTYctsOjdlBXG/8a
	 Onh2qZ4Eeis48kcPYdw55ezSbZVJjq0aAoBA0EKGwdw2yv3l5syg1mH7lI66rd/7v32Ot
	 panNAgYgP/QtcgM8iJVx89Ed5jmhQ5yIIwOc1q8p2ghh9Fr3kztz5Ojg86vyx5ujAkvdY
	 +S6gzCmj7bTsfIsel2NnCaputAgXX5jN2yAtD1l5YGPYJCQZkbDjQWN6na9XSg5otam8u
	 vLIP7dP6v3jFHVMqhFSqWPWt3Ccei81p5MoGR8adsANQwtSqUXOdfIHwhGhAiMVxyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZZFx2DF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx43fB6K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7346606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7346606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZZFx2DF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx43fB6K
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2Ox2433872
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=; b=UZZFx2DFEYjlYBCt
	onEeWcpdXCN1ojqSxKuwcq/ynhfLaycBX9SYLp9wHoyHClcgI11rG5gybf5b/Q52
	fKYw6xgufBxN03mjnQ2XlfFx/jnoEnyQC4FpGKb77OFtwbSbI+dQa9fj/QyPrszx
	dzSqBklH2OURB41u5URZRRoeg0APRt7IverYEpUmM3vLZ9BgIXahasiFaPnuiKJu
	m1Nzs0axlLtEQm7qwt2YRbgyuxs+I8Nugri0+pTLg5rA7J4poZlFv3NfYVd58fJI
	JsPs+N+qSbibFbgP1oz+wr2KbL+BAF23dT+8CEYj2wM3z2/11igsScxDgikSdkX1
	LgeCuQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e06jd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:22 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so445773c88.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322882; x=1797927682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
        b=Dx43fB6KT+B9tWJW8CP3nfwZA86jizDbg2W0hb8NYOlCwT7N63d0BPpJKdlrliwLfs
         ZHiFw4+30+CrHPWFwQv7d5m9QYGqPP7ZWGpMInZ90C76CVm1bHOXJVDYKRK4he0JJr0a
         HC1VZ6jZbbAtMv4AZEexb+caL8oDD4GWQcrO8Hcvx/1i9/lRw4xWFlkRLeE9rG2YKuzg
         3VV2YQj+jHoR5GBcnfn7i/6MCSPsLHeN5KiISVRsTVpoJSettt25QoJ9Ptc/nxLqZ+/u
         zmwhR8zg6f6xabKsfHdKTsdS9VApRqFRVD+N1w2WKy4OF6MZg5xt2gr6jsFD6Ip4Sq4/
         g6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322882; x=1797927682;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
        b=Aer4hzYCTCi9iBUbxOF3fL5TtG1TZxYi5Se4oQb3oMpsHeFeNWSEqYrgyKukt4bpXC
         x6Nf2RRJVb3wOA+9L/qaX2UE2PMFC62t5Cjqwi+icnBc8u/tj9d9c1ceqkQ++5OOw7Xf
         BDJo2tQ+q6DGRHWoRa4RbIIYenXjcpgaCWJpIHpLGcODXR9uHgFaY+h8Pl5qDa0MRiL7
         48+N0PIjicl5Fl3dnE5MqZTJ+Nl27/rJQpfn+i1zCPJwwDVUGBZLVFaSj9UoK8YnmTgd
         zZWX0Hf1SJrseLXcLOh87hBu4MA8hcABG+VPHFkuf8qHrjvud9N+XU+LapMR+u3fpFUg
         JhLQ==
X-Forwarded-Encrypted: i=1; AL+hErGFjQIj8R52lDhkCB6/8TzW9cnAHGdzVOrWQOnP3tq8355DcrZUl2q9jJclW8XObQEOGcR+jo8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zF5nEsvmsaQ9eLUuS0SOK2ytyddkMZcftU6L0nPjCij5JZzST
	b6LRK/rghXdSOkTlBCR39bssV3kIzRfdgT9l9B+oi9kbb9wH6uP1cqYQOpHcqtDpZPN5Hdfps2B
	gOc+LmUEAExQrSZA+m1fg62HMsvtXkGY2OltYPvAJIuqVp/Rf159JYnOtNS8=
X-Gm-Gg: AZFdTZcgGdcP6eTEZfYxAMGrd8+NOuGzamBMyQzETwUH+x+ViGWAqVADpXAqI1KWzKA
	8LsfnyB9a7vextUOcFRI97a7TZfTEI6Em4GxE9Bb2h5h0ghEWqv+enOkjZV5V+SkFb1SfbTfsmW
	45+hzEAmeMsBws4ZfTywACD16a9qMtmhRQ+LoCqExgTh/oHTCrAXBF5YWx3aYTmZvswFF5TjeZF
	eDbjpZ7sD4S9WEl/0yZ8x/IcrbU/SvZ8Ckyr+JHwGMvM6GjQQwpeUdHG570iE6ZgtlNwL45u2S8
	LOW/qte7MB1SgHNcHc972YNjM5iJdVU31k2nXTolF8/nK+IpfCDL3AfaoRQ8X+n+oQM5nWymzlS
	jTymjO58n3SoduD2uzDzxlmiXdkMNDNIe5b7TfV9w3zu8i0GJoTkJyY6NF5rB0Xsu4Z9g7/Z8V2
	Ol1hyuXZ4tnzOv0qrp0olq577HOwaEHW5r5SBx
X-Received: by 2002:a05:7022:281:10b0:1b7:78c9:68c5 with SMTP id a92af1059eb24-1b778c97087mr3457198c88.0.1797322881968;
        Tue, 15 Dec 2026 00:21:21 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b7:78c9:68c5 with SMTP id a92af1059eb24-1b778c97087mr3457150c88.0.1797322881284;
        Tue, 15 Dec 2026 00:21:21 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:21 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
Date: Tue, 15 Dec 2026 16:19:11 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX8dX+u9FAH3FR
 nGO9soOA1qbBYB0+5IP+GkhRjYUcU0+h813jZny/t25eD9FRT4hz4Ya0V/EFKC5RD0YH6q3DCHC
 nz+YhE1+M1vMkyI54A3sUph0xuF70yI=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20f882 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qF_439s5jCgYxsSbRsYA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: x5dq4uB36AWwrLEyrSLZzw0WYsK9v_ek
X-Proofpoint-GUID: x5dq4uB36AWwrLEyrSLZzw0WYsK9v_ek
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXw8HNrwcykH8i
 LiVY/YmlD/9W6/+QN6QHbtGC+S0csACZB90uaO644OTsE1bqbH0+7UXFW3dxXD1S+sjISrji3vL
 tdSSiAJw4WP8cveVeORwiEPRYVt9QlJeBBAuRJs3qceUd/5C9Mril6RQWjdexeL7mD8BQipMK5h
 x12TOaczMhj6QJCIJIyTioofOpC0wS+TbdpKnK0MiVmuua3KIq0KK3WMXO2iAoK+uVtXOoK+3qQ
 dn1BU1lygIIxCkwWz+51LOKru60TQrQzzwDsUR7UaX+y94lCnKv67wFnoE8CmsdP9IVuZM7Z3hH
 IsOM6ZTAzUSkV6ZjUITOeotBztcy1E09hN8yQqiSYN+VIY+OS45U+WXZHPw+B8d3wmEb6Xlgl9u
 OIt8fPhlMi82WDZ253t+5ijkb8u1F4jGt68KIsq2JcTEm7dcSYB39xQujYq0/yftHMj5nOKFWM7
 PfrtZxpvqfzePn1lUUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. This frees the panel while dp->next_bridge keeps
pointing at it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action registered at probe
time.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..bcbcb1aa013f 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;

-- 
2.43.0
