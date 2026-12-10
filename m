Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918372;
	b=VTgyILr90HpSTGmyvIiM6MiutnsbCmXTqRZygO7zZF0tioyQPJYD5s7C5NzPJsBj951/
	 GvtJuTQO1uD9q+mz6I6PHRsmL/1ltSWvgci+gUCQTusg6k4eGxC8ucNRE4rjtAhFe/9OM
	 h7r9K/Y7RgOM7ygMmYeoFJFIu/9AWNUQb4Urxnb6a6QPy38XxMw4BibU2HtXqP1JvEXzf
	 G28+P3rWwCSO92gENsTx7vYfdmlZcHsHhvyeQ5IiNFTlbCQMDYbWISqwdlijKtMWznaNI
	 Oyhdc448+hYGU+hQHjMeGUXRh4ZljWprTl3OzXdp1mQ/3lNqtoSdgyNrBfH/NRLq2xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BKAO8U6quV+qQkc03LB4pcQTxYBTeXVXM5NIJJIipXg=;
	b=Xg6fUg5DpsFl+rmgTGhjEGrBnwJh9hM9339NMqEwAhhTubz+bNSe/4KnZrR7jzoSG8/3
	 3PMxymmoBtUGzYaiRQZ/xQhRDyjIWtW5jl6m40RzVCNxg4+MrUB1m7y3mdCHEXZLV5dlg
	 BvlO10yDxKOJrayisIcplDgTtQGrQV1ucE+7L5w2tlTffnabhX6PdIzwg/s+L/Xwz2XI4
	 v+8A326SLioTCxNbzCRMaqF80OCgHm0oCx78St2HAXzp0Y2rmleEpY2BR/93EdeWv/qC8
	 +hARATNz1WGtU3W0QLRt6av71bJql5nk98UPaMYTrdXPRmFuBPpBu+7pXr5P7BMyQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A78nN4o9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FU6FaJ9Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E0A606A334
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E0A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A78nN4o9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FU6FaJ9Z
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFwekk2667640
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:59:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BKAO8U6quV+qQkc03LB4pc
	QTxYBTeXVXM5NIJJIipXg=; b=A78nN4o9+8C4kAsQW+TGeGHlnBoU1Dpaqq8Q2R
	Mu3+/u4nW7EkFaphOXf/C49aJSqKjnNRXZLFi+4CRXAzMISQ7xuDnAG9yG4ybmI3
	+pzABX69g7NAlsfPhNIjaE1WDveiIl4jyhjgLw/BLWugQqNGBDAmzr5Fypk/yMSB
	olZPPcoggk6rHgKLaJeXJardgWtGks5uz14WCXA5cEKk2iwIEJa5BWr56sVWFRbT
	K+reUcmvER91M5m4zL5HYNNC9Mlba2eN1OvC+Bbmbw0MIvlEdR5a4rf7omj8Tzt9
	U/2Dk5E/X1Z6tIch68yICyJGEk+QeA7dIfDLG1dawhPrxdVg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s1asd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:59:30 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso2706137.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796918369; x=1797523169; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BKAO8U6quV+qQkc03LB4pcQTxYBTeXVXM5NIJJIipXg=;
        b=FU6FaJ9ZpgP9zQEzj3auX3fe9/Kp+p0RHhru9aNU0i1txVnnHk7QyPe5jkUopjS08x
         mp5jD73BLWx9I/pP1yDCvlI0FmhcWzjapIJ4VlWNdRwXZ3rU1nAi5BJL8YNbEB45r1MT
         U+UjgmVEbCSvRewnJaE09tVWBdpdiaD9WSxDf3hoRIjZyheWe9IMxLd15eDz/VJ9QPP1
         rCZkncaBhlEtmKmaAfWEJ8NiwL9RdNREOFfc2bPL++M9UkfnKtITucLkdbSN2GnZqcB/
         ZXYhuTuz7Aqcm5CWHdGF8MaZv946htCMfGcIHGMIRB3R+VrJkMLQxk1bSUfvSulVLMK7
         zcwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918369; x=1797523169;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BKAO8U6quV+qQkc03LB4pcQTxYBTeXVXM5NIJJIipXg=;
        b=bIOMFPQgRcKzrNPCvU7jvcejNNYHaB8bPBhvCW2383yqhfvJpAwfE/Ddrd7zxWrWSY
         dHtJ3nK27TES/6c3K1kENEY1rt+WgclF9eiUDNkzH8zzY27sPjAzjZjsZvHu5jgmLST5
         M6E8YMTcl0uXt35V+0mek0fBaIaXmva0xLfVf5BXAudufZ4D1d2DYF5Nj3hRdup7/LY8
         6NIhC+72EkyTDmkoNc/i7HooP/pQxgx02Zzr6tMZctI17vQawgCyS4Af9wW6unV/eJaq
         dFx4IWO72NHN+DYI9Le7/5EpJHaLr7syFBoye390LzDrRfMxz99IbfW10On2Zk6fq2Hv
         sbdg==
X-Forwarded-Encrypted: i=1; AL+hErHRzaaoDJJo3N9ZZ4DtLxwMVtTMvL+A4Rn30rVkzGoXs+0fD5abGbOWptRf+tachIhT3YTPcM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg6beR+t8eLf80TknyUpUWxzMEgfgeUUhIFDSsky7rkqusD4IT
	tRQ8Fz72MsQ/UL5Cj/luGCdxXl7pT/ancZdad63pSt404WM3wnb49PLD0DCSKiMXDO8G1d9y6Yf
	3Y7p4ZVgCodAHCuGppJA0ccnI/EszfXQx8rm9tFfYq9s/5kTbDr7k5F+H+N0=
X-Gm-Gg: AZFdTZekKlEyDXnqa6IzP/X0yDAJlrrn/C8F+4caU9q+qoXN3WRRKWjxvqbUueCwdmw
	0H77dQOoxhJyOhIe6T7zpNjuM5v4ue4wygqUtCd/qrAAEw2VevDm9OWxWhicIgWre1B7nDFLq9k
	cXgVxOMNd25gDv/cZLrxGxIvTFgbFW3DbqpMONE5pm+MgPeVhC6fgB8yekKSBWHPWssGORojABJ
	3fPAVmvkC+zlEYruThsQoiZJKXvoO7frjOnaHv6j3Sm33TmSDqsArbLWKB2S99/mIhu4EaZhbvD
	i7opxyZXO1TQwXbMJlaiLZ5YCZ1anBFMgwnjVwbD3P2TfDUzohBnqfkZ/tgU/Ws0JPXciK8vnKi
	knRrjBXW2lEG0aP17hnmf5/qJg55N7bDyWFDjBXVdxvD0EYS0LbMd7tucxqlcAHcxBYdMfibZQw
	7ZkFYtxSKMYfLjQP9FjxAwm+53oLnkLSrE6oX1MNWkUVsbDbVSDLHOWfOr5uMlerjTv2tv3akyD
	tM=
X-Received: by 2002:a05:6102:50a6:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db48ee08dcmr3793446137.18.1796918368799;
        Thu, 10 Dec 2026 07:59:28 -0800 (PST)
X-Received: by 2002:a05:6102:50a6:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db48ee08dcmr3793403137.18.1796918368146;
        Thu, 10 Dec 2026 07:59:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm13860478f8f.49.2026.12.10.07.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:59:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:59:19 +0100
Subject: [PATCH v3] net: wwan: core: don't expose ports before their driver
 is ready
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
Message-Id: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNQQ6CMBAF0KuQri1piwi48h7GRRkGqRGKLRQJ4
 e62uDFRN5P85M/7C7FoFFpyjBZi0CmrdOdDsosINLK7IlWVz0QwceCCZXSaZEd7bQZqUFYzRUh
 LnhQsTQog/qs3WKvnJp4v72zH8oYwBCY0GmUHbeZt0vHQ+687TjkFwcocgPFc1CdtbfwY5R102
 8b+kDDixCdTfDPCM7kAlLxOWbrPfjDrur4A7LdtjQ4BAAA=
X-Change-ID: 20261207-wwan-port-ready-ec5b1390539c
To: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Stephan Gerhold <stephan@gerhold.net>,
        Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: netdev@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-usb@vger.kernel.org, stable@vger.kernel.org,
        Sashiko AI <sashiko-bot@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX7BZ0DhlGwJ26
 HOUEXePlBak33tHWjYthSHHc8WHieq05r+GB0r90yP2iu94bahka4+vNP0oGm3T4dlV32fJpi96
 M5WEDm/OeJo0OaohoTJmicfg90rrgsiVRl0Ma9h6H1WDMx/KSCvR9m3qQktQIOETdVSOZrdNB/v
 3IbfN23aZiFMBvKSgab+P9O/vV25rpKEm8FJYXAjuLQiJaQmOHdYKushwQFnO6+09jc2q8Vy7PV
 MisrMibDnQOmNwMcT0pw6CyGlqyjOh3gFbJcxm0VQStrTVPDsaEcp+yqEvwrlUwdnPUJNExdGsa
 Umickd92ap1HuwPdpMVh+1fjObtZvC4i+ZAq6jdVsVOAEi//dX4kYmmf90oly3l/c3Be8LyrUZn
 FZ+se9jm2ePYQ1P3oNKEt6Dk1SM/O+QivUg06GNdLRbtKiM86W0EVZi67juT8pBh0PyPAgJqDBA
 Wff/umKWKy3VdQCx7Ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX4irHcOLCE/eB
 jbZgqwzWpNTlQUtQANc8vmg/nvsjos71kGwxOzhjOK7x0IJCPYau/7Ium94EjciwkNMsNK2b5S0
 GWkGAETpl54P2GvFB+S3IEy+AFmT27Q=
X-Proofpoint-ORIG-GUID: 1b0OawOTRlEVqGoHvYfMouskLUCF1M41
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1acc62 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=c92rfblmAAAA:8
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=stkexhm8AAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8 a=j8Cu_9a8AAAA:8
 a=QyXUC8HyAAAA:8 a=mpaa-ttXAAAA:8 a=ag1SF4gXAAAA:8 a=QX4gbG5DAAAA:8
 a=JfrnYn6hAAAA:8 a=ebHFLVwqAknS1pEt190A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=pIW3pCRaVxJDc-hWtpF8:22 a=y1Q9-5lHfBjTkpIzbSAN:22 a=A2jcf3dkIZPIRbEE90CI:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=AbAUZ8qAyYyZVLSsDulk:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: 1b0OawOTRlEVqGoHvYfMouskLUCF1M41
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

Since it was added, wwan_create_port() registers the port device, so the
port can be opened and started before the function returns. Port drivers
only store the returned port pointer after that, and their RX and TX
completion paths read it from that field. A port opened in this window
can complete a transfer while the field is still NULL, e.g. in
mhi_wwan_ctrl:

CPU 0                               CPU 1
=====                               =====
mhi_wwan_ctrl_probe()
  port = wwan_create_port();
                                    open()
                                    write() -> mhi_wwan_ctrl_tx()
                                    mhi_ul_xfer_cb()
                                      port = mhiwwan->wwan_port;
                                      wwan_port_txon(port); // NULL deref
  mhiwwan->wwan_port = port;

All in-tree callers follow the same pattern: mhi_wwan_ctrl and cdc-wdm in
their TX completion and RX paths, rpmsg_wwan_ctrl, iosm and t7xx in their
RX paths, and wwan_hwsim in its NMEA emulator.

Split port creation into wwan_alloc_port() and wwan_register_port(), with
wwan_release_port() to release a port that failed to register, so that
drivers can store the port pointer before the port can be opened.
Convert all port drivers.

wwan_create_port() is kept as a wrapper around wwan_alloc_port() and
wwan_register_port() to ease stable backporting.

t7xx RX is gated only by usage_cnt, so also pair the usage_cnt update in
the port start with an acquire in the RX path, for the RX path to see
the stored port pointer.

Fixes: 9a44c1cc6388 ("net: Add a WWAN subsystem")
Cc: stable@vger.kernel.org
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v3:
- Split port creation into alloc and register steps instead of adding
  wwan_port_set_ready() (Sashiko)
- iosm: register the port only once it is stored in ipc_imem->ipc_port[]
- t7xx: order the usage_cnt update against the port pointer in the RX
  path (Sashiko)
- Link to v2: https://patch.msgid.link/20261209-wwan-port-ready-v2-1-82cea1f50547@oss.qualcomm.com

Changes in v2:
- iosm: mark the port ready only once it is stored in
  ipc_imem->ipc_port[], which the RX path reads it from (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com

To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Sergey Ryazanov <ryazanov.s.a@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Stephan Gerhold <stephan@gerhold.net>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
To: Liu Haijun <haijun.liu@mediatek.com>
To: Ricardo Martinez <ricardo.martinez@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: netdev@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
---
 drivers/net/wwan/iosm/iosm_ipc_imem.c  |  8 +++-
 drivers/net/wwan/iosm/iosm_ipc_port.c  | 23 +++++++++--
 drivers/net/wwan/iosm/iosm_ipc_port.h  | 17 +++++++--
 drivers/net/wwan/mhi_wwan_ctrl.c       | 12 +++++-
 drivers/net/wwan/rpmsg_wwan_ctrl.c     | 11 +++++-
 drivers/net/wwan/t7xx/t7xx_port_wwan.c | 36 ++++++++++++-----
 drivers/net/wwan/wwan_core.c           | 70 ++++++++++++++++++++++------------
 drivers/net/wwan/wwan_hwsim.c          |  8 +++-
 drivers/usb/class/cdc-wdm.c            | 23 +++++++----
 include/linux/wwan.h                   | 47 +++++++++++++++++++++++
 10 files changed, 201 insertions(+), 54 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_imem.c b/drivers/net/wwan/iosm/iosm_ipc_imem.c
index 998493b730b0..af36f4b4a054 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_imem.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_imem.c
@@ -608,11 +608,15 @@ static void ipc_imem_run_state_worker(struct work_struct *instance)
 				continue;
 			}
 			if (chnl_cfg_port.wwan_port_type != WWAN_PORT_UNKNOWN) {
+				struct iosm_cdev *port;
+
 				ipc_imem_channel_init(ipc_imem, IPC_CTYPE_CTRL,
 						      chnl_cfg_port,
 						      IRQ_MOD_OFF);
-				ipc_imem->ipc_port[ctrl_chl_idx] =
-					ipc_port_init(ipc_imem, chnl_cfg_port);
+				port = ipc_port_init(ipc_imem, chnl_cfg_port);
+				ipc_imem->ipc_port[ctrl_chl_idx] = port;
+				if (port && ipc_port_register(port))
+					ipc_imem->ipc_port[ctrl_chl_idx] = NULL;
 			}
 		}
 		ctrl_chl_idx++;
diff --git a/drivers/net/wwan/iosm/iosm_ipc_port.c b/drivers/net/wwan/iosm/iosm_ipc_port.c
index 021349a78884..43016a72d84c 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_port.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_port.c
@@ -62,13 +62,30 @@ struct iosm_cdev *ipc_port_init(struct iosm_imem *ipc_imem,
 	ipc_port->chl_id = chl_id;
 	ipc_port->ipc_imem = ipc_imem;
 
-	ipc_port->iosm_port = wwan_create_port(ipc_port->dev, port_type,
-					       &ipc_wwan_ctrl_ops, NULL,
-					       ipc_port);
+	ipc_port->iosm_port = wwan_alloc_port(ipc_port->dev, port_type,
+					      &ipc_wwan_ctrl_ops, NULL,
+					      ipc_port);
+	if (IS_ERR(ipc_port->iosm_port)) {
+		kfree(ipc_port);
+		return NULL;
+	}
 
 	return ipc_port;
 }
 
+int ipc_port_register(struct iosm_cdev *ipc_port)
+{
+	int ret;
+
+	ret = wwan_register_port(ipc_port->iosm_port);
+	if (ret) {
+		wwan_release_port(ipc_port->iosm_port);
+		kfree(ipc_port);
+	}
+
+	return ret;
+}
+
 /* Port deinit func */
 void ipc_port_deinit(struct iosm_cdev *port[])
 {
diff --git a/drivers/net/wwan/iosm/iosm_ipc_port.h b/drivers/net/wwan/iosm/iosm_ipc_port.h
index d33c52aebf66..4ade8a662c8a 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_port.h
+++ b/drivers/net/wwan/iosm/iosm_ipc_port.h
@@ -31,16 +31,27 @@ struct iosm_cdev {
 };
 
 /**
- * ipc_port_init - Allocate IPC port & register to wwan subsystem for AT/MBIM
- *		   communication.
+ * ipc_port_init - Allocate IPC port for AT/MBIM communication.
  * @ipc_imem:		Pointer to iosm_imem structure
  * @ipc_port_cfg:	IPC Port Config
  *
- * Returns: 0 on success & NULL on failure
+ * The port must then be registered with ipc_port_register().
+ *
+ * Returns: Pointer to the IPC port on success & NULL on failure
  */
 struct iosm_cdev *ipc_port_init(struct iosm_imem *ipc_imem,
 				struct ipc_chnl_cfg ipc_port_cfg);
 
+/**
+ * ipc_port_register - Register IPC port to wwan subsystem.
+ * @ipc_port:	Pointer to the IPC port allocated with ipc_port_init()
+ *
+ * The IPC port is freed on failure.
+ *
+ * Returns: 0 on success & negative error code on failure
+ */
+int ipc_port_register(struct iosm_cdev *ipc_port);
+
 /**
  * ipc_port_deinit - Free IPC port & unregister port with wwan subsystem.
  * @ipc_port:	Array of pointer to the ipc port data-struct
diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index 387ab1bb0c41..f7d7404a3c0c 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -345,6 +345,7 @@ static int mhi_wwan_ctrl_probe(struct mhi_device *mhi_dev,
 	struct mhi_controller *cntrl = mhi_dev->mhi_cntrl;
 	struct mhi_wwan_dev *mhiwwan;
 	struct wwan_port *port;
+	int ret;
 
 	mhiwwan = kzalloc_obj(*mhiwwan);
 	if (!mhiwwan)
@@ -365,8 +366,8 @@ static int mhi_wwan_ctrl_probe(struct mhi_device *mhi_dev,
 	dev_set_drvdata(&mhi_dev->dev, mhiwwan);
 
 	/* Register as a wwan port, id->driver_data contains wwan port type */
-	port = wwan_create_port(&cntrl->mhi_dev->dev, id->driver_data,
-				&wwan_pops, NULL, mhiwwan);
+	port = wwan_alloc_port(&cntrl->mhi_dev->dev, id->driver_data,
+			       &wwan_pops, NULL, mhiwwan);
 	if (IS_ERR(port)) {
 		kfree(mhiwwan);
 		return PTR_ERR(port);
@@ -374,6 +375,13 @@ static int mhi_wwan_ctrl_probe(struct mhi_device *mhi_dev,
 
 	mhiwwan->wwan_port = port;
 
+	ret = wwan_register_port(port);
+	if (ret) {
+		wwan_release_port(port);
+		kfree(mhiwwan);
+		return ret;
+	}
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/rpmsg_wwan_ctrl.c b/drivers/net/wwan/rpmsg_wwan_ctrl.c
index cadc02fd13a4..e4f0e2c01d93 100644
--- a/drivers/net/wwan/rpmsg_wwan_ctrl.c
+++ b/drivers/net/wwan/rpmsg_wwan_ctrl.c
@@ -114,6 +114,7 @@ static int rpmsg_wwan_ctrl_probe(struct rpmsg_device *rpdev)
 	struct rpmsg_wwan_dev *rpwwan;
 	struct wwan_port *port;
 	struct device *parent;
+	int ret;
 
 	parent = rpmsg_wwan_find_parent(&rpdev->dev);
 	if (!parent)
@@ -127,13 +128,19 @@ static int rpmsg_wwan_ctrl_probe(struct rpmsg_device *rpdev)
 	dev_set_drvdata(&rpdev->dev, rpwwan);
 
 	/* Register as a wwan port, id.driver_data contains wwan port type */
-	port = wwan_create_port(parent, rpdev->id.driver_data,
-				&rpmsg_wwan_pops, NULL, rpwwan);
+	port = wwan_alloc_port(parent, rpdev->id.driver_data,
+			       &rpmsg_wwan_pops, NULL, rpwwan);
 	if (IS_ERR(port))
 		return PTR_ERR(port);
 
 	rpwwan->wwan_port = port;
 
+	ret = wwan_register_port(port);
+	if (ret) {
+		wwan_release_port(port);
+		return ret;
+	}
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/t7xx/t7xx_port_wwan.c b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
index d2529df7592a..9cb84c58acf8 100644
--- a/drivers/net/wwan/t7xx/t7xx_port_wwan.c
+++ b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
@@ -42,7 +42,8 @@ static int t7xx_port_wwan_start(struct wwan_port *port)
 	if (atomic_read(&port_mtk->usage_cnt))
 		return -EBUSY;
 
-	atomic_inc(&port_mtk->usage_cnt);
+	/* Pairs with the acquire in t7xx_port_wwan_recv_skb() */
+	atomic_set_release(&port_mtk->usage_cnt, 1);
 	return 0;
 }
 
@@ -155,16 +156,31 @@ static void t7xx_port_wwan_create(struct t7xx_port *port)
 	const struct t7xx_port_conf *port_conf = port->port_conf;
 	unsigned int header_len = sizeof(struct ccci_header), mtu;
 	struct wwan_port_caps caps;
+	struct wwan_port *wwan_port;
 
-	if (!port->wwan.wwan_port) {
-		mtu = t7xx_get_port_mtu(port);
-		caps.frag_len = mtu - header_len;
-		caps.headroom_len = header_len;
-		port->wwan.wwan_port = wwan_create_port(port->dev, port_conf->port_type,
-							&wwan_ops, &caps, port);
-		if (IS_ERR(port->wwan.wwan_port))
-			dev_err(port->dev, "Unable to create WWAN port %s", port_conf->name);
+	if (port->wwan.wwan_port)
+		return;
+
+	mtu = t7xx_get_port_mtu(port);
+	caps.frag_len = mtu - header_len;
+	caps.headroom_len = header_len;
+	wwan_port = wwan_alloc_port(port->dev, port_conf->port_type,
+				    &wwan_ops, &caps, port);
+	if (IS_ERR(wwan_port))
+		goto err;
+
+	port->wwan.wwan_port = wwan_port;
+
+	if (wwan_register_port(wwan_port)) {
+		port->wwan.wwan_port = NULL;
+		wwan_release_port(wwan_port);
+		goto err;
 	}
+
+	return;
+
+err:
+	dev_err(port->dev, "Unable to create WWAN port %s", port_conf->name);
 }
 
 static int t7xx_port_wwan_init(struct t7xx_port *port)
@@ -192,7 +208,7 @@ static void t7xx_port_wwan_uninit(struct t7xx_port *port)
 
 static int t7xx_port_wwan_recv_skb(struct t7xx_port *port, struct sk_buff *skb)
 {
-	if (!atomic_read(&port->usage_cnt) || !port->chan_enable) {
+	if (!atomic_read_acquire(&port->usage_cnt) || !port->chan_enable) {
 		const struct t7xx_port_conf *port_conf = port->port_conf;
 
 		dev_kfree_skb_any(skb);
diff --git a/drivers/net/wwan/wwan_core.c b/drivers/net/wwan/wwan_core.c
index 7097b58dafde..75efa2ac5478 100644
--- a/drivers/net/wwan/wwan_core.c
+++ b/drivers/net/wwan/wwan_core.c
@@ -227,7 +227,7 @@ EXPORT_SYMBOL_GPL(wwan_put_debugfs_dir);
 /* This function allocates and registers a new WWAN device OR if a WWAN device
  * already exist for the given parent, it gets a reference and return it.
  * This function is not exported (for now), it is called indirectly via
- * wwan_create_port().
+ * wwan_alloc_port().
  */
 static struct wwan_device *wwan_create_dev(struct device *parent)
 {
@@ -621,15 +621,14 @@ static void wwan_port_unregister_gnss(struct wwan_port *port)
 }
 #endif
 
-struct wwan_port *wwan_create_port(struct device *parent,
-				   enum wwan_port_type type,
-				   const struct wwan_port_ops *ops,
-				   struct wwan_port_caps *caps,
-				   void *drvdata)
+struct wwan_port *wwan_alloc_port(struct device *parent,
+				  enum wwan_port_type type,
+				  const struct wwan_port_ops *ops,
+				  struct wwan_port_caps *caps,
+				  void *drvdata)
 {
 	struct wwan_device *wwandev;
 	struct wwan_port *port;
-	int err;
 
 	if (type > WWAN_PORT_MAX || !ops)
 		return ERR_PTR(-EINVAL);
@@ -643,8 +642,8 @@ struct wwan_port *wwan_create_port(struct device *parent,
 
 	port = kzalloc_obj(*port);
 	if (!port) {
-		err = -ENOMEM;
-		goto error_wwandev_remove;
+		wwan_remove_dev(wwandev);
+		return ERR_PTR(-ENOMEM);
 	}
 
 	port->type = type;
@@ -664,22 +663,50 @@ struct wwan_port *wwan_create_port(struct device *parent,
 	dev_set_drvdata(&port->dev, drvdata);
 	device_initialize(&port->dev);
 
+	return port;
+}
+EXPORT_SYMBOL_GPL(wwan_alloc_port);
+
+int wwan_register_port(struct wwan_port *port)
+{
 	if (port->type == WWAN_PORT_NMEA)
-		err = wwan_port_register_gnss(port);
-	else
-		err = wwan_port_register_wwan(port);
+		return wwan_port_register_gnss(port);
 
-	if (err)
-		goto error_put_device;
+	return wwan_port_register_wwan(port);
+}
+EXPORT_SYMBOL_GPL(wwan_register_port);
 
-	return port;
+void wwan_release_port(struct wwan_port *port)
+{
+	struct wwan_device *wwandev = to_wwan_dev(port->dev.parent);
 
-error_put_device:
 	put_device(&port->dev);
-error_wwandev_remove:
+
+	/* Release related wwan device */
 	wwan_remove_dev(wwandev);
+}
+EXPORT_SYMBOL_GPL(wwan_release_port);
 
-	return ERR_PTR(err);
+struct wwan_port *wwan_create_port(struct device *parent,
+				   enum wwan_port_type type,
+				   const struct wwan_port_ops *ops,
+				   struct wwan_port_caps *caps,
+				   void *drvdata)
+{
+	struct wwan_port *port;
+	int err;
+
+	port = wwan_alloc_port(parent, type, ops, caps, drvdata);
+	if (IS_ERR(port))
+		return port;
+
+	err = wwan_register_port(port);
+	if (err) {
+		wwan_release_port(port);
+		return ERR_PTR(err);
+	}
+
+	return port;
 }
 EXPORT_SYMBOL_GPL(wwan_create_port);
 
@@ -716,8 +743,6 @@ static void wwan_port_drop_dtr_rts(struct wwan_port *port, bool hupcl_only)
 
 void wwan_remove_port(struct wwan_port *port)
 {
-	struct wwan_device *wwandev = to_wwan_dev(port->dev.parent);
-
 	mutex_lock(&port->ops_lock);
 	if (port->start_count) {
 		wwan_port_drop_dtr_rts(port, false);
@@ -735,10 +760,7 @@ void wwan_remove_port(struct wwan_port *port)
 	else
 		wwan_port_unregister_wwan(port);
 
-	put_device(&port->dev);
-
-	/* Release related wwan device */
-	wwan_remove_dev(wwandev);
+	wwan_release_port(port);
 }
 EXPORT_SYMBOL_GPL(wwan_remove_port);
 
diff --git a/drivers/net/wwan/wwan_hwsim.c b/drivers/net/wwan/wwan_hwsim.c
index 34eea3edc824..af24795cf0b9 100644
--- a/drivers/net/wwan/wwan_hwsim.c
+++ b/drivers/net/wwan/wwan_hwsim.c
@@ -327,12 +327,16 @@ static struct wwan_hwsim_port *wwan_hwsim_port_new(struct wwan_hwsim_dev *dev,
 	port->id = dev->port_idx++;
 	spin_unlock(&dev->ports_lock);
 
-	port->wwan = wwan_create_port(&dev->dev, type, ops, NULL, port);
+	port->wwan = wwan_alloc_port(&dev->dev, type, ops, NULL, port);
 	if (IS_ERR(port->wwan)) {
 		err = PTR_ERR(port->wwan);
 		goto err_free_port;
 	}
 
+	err = wwan_register_port(port->wwan);
+	if (err)
+		goto err_free_wwan_port;
+
 	INIT_WORK(&port->del_work, wwan_hwsim_port_del_work);
 
 	snprintf(name, sizeof(name), "port%u", port->id);
@@ -342,6 +346,8 @@ static struct wwan_hwsim_port *wwan_hwsim_port_new(struct wwan_hwsim_dev *dev,
 
 	return port;
 
+err_free_wwan_port:
+	wwan_release_port(port->wwan);
 err_free_port:
 	kfree(port);
 
diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 1745d9f51a1c..be40d0884d2d 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -937,15 +937,24 @@ static void wdm_wwan_init(struct wdm_device *desc)
 		return;
 	}
 
-	port = wwan_create_port(&intf->dev, desc->wwanp_type, &wdm_wwan_port_ops,
-				NULL, desc);
-	if (IS_ERR(port)) {
-		dev_err(&intf->dev, "%s: Unable to create WWAN port\n",
-			dev_name(intf->usb_dev));
-		return;
-	}
+	port = wwan_alloc_port(&intf->dev, desc->wwanp_type, &wdm_wwan_port_ops,
+			       NULL, desc);
+	if (IS_ERR(port))
+		goto err;
 
 	desc->wwanp = port;
+
+	if (wwan_register_port(port)) {
+		desc->wwanp = NULL;
+		wwan_release_port(port);
+		goto err;
+	}
+
+	return;
+
+err:
+	dev_err(&intf->dev, "%s: Unable to create WWAN port\n",
+		dev_name(intf->usb_dev));
 }
 
 static void wdm_wwan_deinit(struct wdm_device *desc)
diff --git a/include/linux/wwan.h b/include/linux/wwan.h
index 23a8a8ee473d..60ba6f6c4081 100644
--- a/include/linux/wwan.h
+++ b/include/linux/wwan.h
@@ -116,6 +116,53 @@ struct wwan_port *wwan_create_port(struct device *parent,
 				   struct wwan_port_caps *caps,
 				   void *drvdata);
 
+/**
+ * wwan_alloc_port - Allocate a new WWAN port
+ * @parent: Device to use as parent and shared by all WWAN ports
+ * @type: WWAN port type
+ * @ops: WWAN port operations
+ * @caps: WWAN port capabilities
+ * @drvdata: Pointer to caller driver data
+ *
+ * Allocate a new WWAN port and attach it to the right virtual WWAN device,
+ * based on the parent pointer. The port is not exposed to user until it is
+ * registered with wwan_register_port().
+ *
+ * drvdata will be placed in the WWAN port device driver data and can be
+ * retrieved with wwan_port_get_drvdata().
+ *
+ * This function must be balanced with a call to wwan_release_port(), or to
+ * wwan_remove_port() once the port is registered.
+ *
+ * Returns: a valid pointer to wwan_port on success or PTR_ERR on failure
+ */
+struct wwan_port *wwan_alloc_port(struct device *parent,
+				  enum wwan_port_type type,
+				  const struct wwan_port_ops *ops,
+				  struct wwan_port_caps *caps,
+				  void *drvdata);
+
+/**
+ * wwan_register_port - Register a WWAN port
+ * @port: WWAN port allocated with wwan_alloc_port()
+ *
+ * Register the port and expose it to user as a character device, or as a
+ * GNSS device for NMEA ports.
+ *
+ * On failure, the port must be released with wwan_release_port().
+ *
+ * Returns: 0 on success or a negative error code on failure
+ */
+int wwan_register_port(struct wwan_port *port);
+
+/**
+ * wwan_release_port - Release a WWAN port
+ * @port: WWAN port allocated with wwan_alloc_port()
+ *
+ * Release a port that is not registered.
+ */
+void wwan_release_port(struct wwan_port *port);
+
 /**
  * wwan_remove_port - Remove a WWAN port
  * @port: WWAN port to remove

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-wwan-port-ready-ec5b1390539c

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

