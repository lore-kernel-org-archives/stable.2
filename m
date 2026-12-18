Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594948;
	b=p/q5ANJF24TPZkguAsJdtzF7fntg2qSKgxAcEGjEdwTCnLMmtIDAFTTOup/Px4nO/7oq
	 hj+0CYCvp2m+xA6NePvlIAKfPs3bmJvFW6nZ+iyOo+p926lCw+rBCwv70HFF0N1JXmfYl
	 icMRRvcdXRMQvcuUuHJTfZjUjBr8ihqtIS+WxUnOVzc+zl5KaU1sdLWlYTS6AsxMEZrSA
	 aVsJNIfuapMEcNeyEXln+p8a5M2zCGzFWG89P0dvwh5gc926t+EVnOO0CCkFTVGECCBch
	 jCV4Uhn8G9AfUPVH/YMATX6cdGg8X2oXnm/AsVZm3ugvzlsajdaTNY0pxD0sAUBwSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHb9eEE0vB/XAh3mDZeEMOPXBJid04lUGldY+oAF92Q=;
	b=wTKVjE8HUwW+JnRWmzUc85zkIra7zcWtNfl5v9EmA28I/quO/Gh4JgspjsLkeHLmd0Yj
	 tMd07nOFAk6LtUKWWPq9G67havEgemJ4heE1NxJJLjya/VlosIE9MKaWBwQejlE4NKziv
	 vlVgsevbhKaQripEfhGZNa9KmynPO0ex4PPb5dtslD1sjL0Gs6v5wtNRuNVJrI4gmpc8A
	 B6WbvwvxrNwq8TYM5/4pg/FESCAzkPVzr/FJ/6Thd0xTM0NcvZZfBipwEjJOiEJFqRP6w
	 qEVR3qP17NvRuJhrGyDvGA704+A5tjI9lScnga/X+1EnNW+Hr1iL9YEnXmxa5X78mFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4lyA2L1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=He8wVaL2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F421606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F421606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4lyA2L1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=He8wVaL2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftEg3727653
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LHb9eEE0vB/XAh3mDZeEMO
	PXBJid04lUGldY+oAF92Q=; b=e4lyA2L1TCxlNVRB8NYuB79b2uDJIU55s+31RB
	+raXN4278lWlo63weJ/Yghd46OsUrdDXRbycWtXHp3zwsPHaW+j5AA/u99XWap1o
	OKfWiF+D10pAWwoq9ee0wQm6Qc6TOQToMaSZgCAWAg4nn4u9YKj9brI1P6bNL84v
	lAuUDYVGVFDbAq8BXNA0jsLObaiRz/7mHSzunwpdngA6LIRH0NffOxeKpSDfUcMO
	3V+07wqcC4HzZesUkST55zqZTyi+jKvBx+7ENTi7bSVT6Ey09YCsHMMwoZSYx6Cx
	W95FKBgl32WiCCkRk5fUnj58MqFPIQhVJoBZCH59YRmgsfqw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea99yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95041ca2e02so177932385a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594946; x=1798199746; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LHb9eEE0vB/XAh3mDZeEMOPXBJid04lUGldY+oAF92Q=;
        b=He8wVaL2xPWV+7y19oXlCxdZyRwN4Hlf6GF9opIEP5ybsrOXq7kLqr+5ug3BI6ZXkp
         BmkRXJlwTI2eaQOrNxfbeeK7oB0ZRoom5CtiovUXwkhRWhqmiCdNFTxoJS6ym7zJS9wA
         zCrHIMdU0VE6/MN3O9UemH+gZWhy5KXoaBh8CASQRCdKcQqatQ26KwnTeucPfqwRzfNZ
         joplsuUobRkS9MSd0Z2ruqhQsnntklzOwezdeopK5IfKh5aWvSwzw5iRanCoATaRejTG
         Nx03Ycih6dYqmVSfCi6x2OVrn5yK1aK/dX4sEWQ6kLAa1aeS2nQfBLpWewZeUDdcrwdF
         cbGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594946; x=1798199746;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LHb9eEE0vB/XAh3mDZeEMOPXBJid04lUGldY+oAF92Q=;
        b=a5EH9eeU+Hf6LI4U1P1msNRqivewVXAkO3kqfr2UCq9EpVGaUEYJgT3wBaBzzpTPGA
         +FDUb0EinUh6J8RkZt48QqA5hteu/Euv3O68J4dCXF4/xkRXK+HK7d59XZUkRMsaKMQk
         8/AJveWNclYHI7fBH8+2tTChwIDSEn/MCuRaAr45+smXpkEpH0HRk59O8GMHV2CPJp50
         fqe+LMHU+A6gZGXXwspK4cy+0K7+s+SnAa8hoGxM1BbZiLFtfiYiIaCqXPgMgdQMqqh3
         O/EpA2I1tIDinG23N/Qe4b7QTbRvGwnsUjm29Qip8fRB2Y8Gf0yQN+e5Y8c/LKmqQedt
         aLNg==
X-Forwarded-Encrypted: i=1; AL+hErFr8LNeTR3UneQ0V+w+X1kzV6/tTBojEG7G7vot58XZiLbuWGK1C0xRmUcjjiT3+gOvsjniu10=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5xzoYXIxk6a6hslFseVRysUg8RQHV0s9tf8ROc1bHVoIT/cyf
	BcWiGx+qWhGizn6is+UVALvwNy11BpZ6nMx1TCt2eyQQNhELdxwy2DaVythfL4FXBiH46az1FvK
	lhdNDgwBV+fRLnCETn6B4b08yXsmoiucyP4CY4n1VCk/fOqJEHih98HKRSzw=
X-Gm-Gg: AZFdTZcUgqKrVh6eTs6Dak9nTLY+ok9rMtLCs5TcMYrUWt37QqM6qdTauA7a54rVUue
	/QGz6cG7GbDw6wGcU5TSl7Jo20REZw9Ocwy8Bw6PM0uXlRVidSJt0BVD5ZENgn54COMAgqA5yWL
	t5OSIAU7y+uHVcW2a3CcQhYYGd5kC6hi8ztlgk7OBjW6CwDRfRWo8xpWNzp7+H9zaZwb4pdBws2
	vYbNLaBsOa1d0JbXlQgzlRK4szjQAfgUhmbL3/PuiR1Lnz4Lzc1ghWANueJ4zrRf0R0xbiCcsyf
	In6NxSSenTHS6mOz+yPl/Tc+ZTsM7PxUOaKynZNXUiKu25BAiV6x+e/qWddVwldy2pe7zxLLJV9
	+Un+zGkHqOiZ0BTz0aW9x/QUHxzNSL9J9XLBwS+cowAJzWoW1FiSbCVhJ7X+G8lvTGGHMjDipae
	KY0Vi0wVHMn+UIpCVI1olvD6fJkTZsh0q66qg14bniinLXTOr16B0JZ2UqHQTmi27KO7h2zH4X
X-Received: by 2002:a05:620a:a8d0:10b0:94c:99b8:1d56 with SMTP id af79cd13be357-94f0f3281b0mr719957885a.8.1797594945208;
        Fri, 18 Dec 2026 03:55:45 -0800 (PST)
X-Received: by 2002:a05:620a:a8d0:10b0:94c:99b8:1d56 with SMTP id af79cd13be357-94f0f3281b0mr719955485a.8.1797594944615;
        Fri, 18 Dec 2026 03:55:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 00/26] media: iris: fix decoder firmware crashes and
 stalls
Date: Fri, 18 Dec 2026 13:55:23 +0200
Message-Id: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACsfJWsC/2VOS27CMBC9Cpp1jewp/sCq96hYOM4YpipJ8SQRC
 OXudZLuupnR0/u+QKgwCZx2Lyg0sXDfVYBvO0jX2F1IcVsxoEZnUFvFhUVdqDMq84NEeY3etZn
 SUQeorp9CK1FNn+cNy9h8URqWmD9FoftYq4ZNBk0UUqm/3Xio1ZbeA7rcakJbvzs0OTTOHSK20
 VI8ep2QsoYl/coy9OW5zp/MGrYtNf7f0skorQKRs8F4l2z+6EX29zF+L9X7euA8z/MvuGv0LxM
 BAAA=
X-Change-ID: 20261205-iris-gen1-fixes-70276dfec908
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=20417;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fD5lQo7E0QdLdidRCL0jIQI/kPf0KlNJtq9l4ZTeNUQ=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aqvJ6Bq9HihYsc7nw+P1Xq/YGtbxV6o2YHsj2fmJ+9R
 1d5V3xXJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmwj2Lg2HJIZGUqUmOPFMl
 5/rb5p5ZN6t0RaeRoNn8MI+06b4TWC8ahLKyBFbn6C+45G+98KzFu21tS6YWX89k07MXfRZzZkb
 EC++Xu6M/X1nmd6mtQVlVcHpbeuDJZUbzX184e6XBrPPeVN9Qz2kOa4tN+xh/Hg+Jn79mY/gK8a
 c+XWdT4rXMpv3YqbskUadx+cGvp1RYX2xmzxIJ0u2tOKK8Obe04VSYfvKesLzA6cYzWiXnugVNd
 uVqm+/mrs3qIGAw99tjsUt8Pw8d0vETUEo+fNAtqLrPNatXtEj3eXRG/5HZeUWtqkZCl76knnY9
 d1eTqZuvXshm7itt6bVVMRq9fnYv5EMqMw42/3a/nusLAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+kAX2jLsoufA
 bAmva8xhxtbgpDw/iKNiWev0n9XEECXmOykKuzpZcdlgRDdkQ4w76H59gYWKUB7q1YHv5j/AAR6
 zdv21rufY+KSh9SrLirtOv2LkaDyE2o6FalhZu2RaLRIxId0oHCYBVtTnJ/GpbsFgU2iQzK6llF
 7lZFwPgfRxKKJfRO0d3OyL8m3SB1x5DkLEppe8n2iorPxrDp70PUJ5ecsZnBo6zs2xtnRWJqqtP
 7mlyCOfg6v977knIe6TQxZ4eeE6kiSAOuDKrqWMrMFfYxo8deCzsONoZED0PRoGGPF+yEZylhSR
 TobFET2CWYlfWHP8S47nI+U4RoSQoBcKv67vyBNsAch9XcyjRXfcPAWaf2T0/O5G7IUxagBeCOP
 jk7FssaSqJJ5uojsLahYD8nKNrHBaXIlQb5t5KBqUWTmo9UiGCNTY7D1Sz9JQTXmnr7pcEUP5p8
 XCsmdcjCoVAlWRV0w1g==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f42 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=Q3Ck0QQ2RlCVH4V9Qw0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=Vxmtnl_E_bksehYqCbjh:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: ew8Rjz9dKDcF_HmJnDB2WWnbJbvHe3gu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzvGt3nZ1wkAL
 Vv2b6rK4FUR+F/s4D6HDWo4XRzArdPk0Ha1uyGZ0xA6BP09Ff03Xudr7MisVM+YVmgtjTCFSn36
 PyptzrAL/AFbFviMAcGqvc3LrQyONW8=
X-Proofpoint-GUID: ew8Rjz9dKDcF_HmJnDB2WWnbJbvHe3gu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

The Gen1 firmware misbehaves under iris in ways it doesn't under the
venus driver on the same firmware, and in each case iris talks to it
differently from venus.

On SC7280 the firmware crashes when a client starts the capture queue
before the first sequence change, which FFmpeg does: iris programs the
output port and queues output buffers before the stream headers have
been parsed, venus waits for the event. It also crashes when the output
queue is stopped after the capture queue: iris then stops the session
with input buffers still in the firmware, venus flushes them first. On
RB3 Gen2 most FFmpeg H.264 decodes and every VP9 stream with a
resolution change end in one of these crashes.

What happens after a crash made things worse. iris restarts the firmware
right away, and the sessions that were open keep sending commands to the
new firmware, which crashes it again; venus keeps them away from it. A
firmware error arriving while the device is being closed could also hit
vb2 queues that close() had already freed. Restarting the firmware could
deadlock: powering off waits for the interrupt thread while holding the
lock that thread needs, and a crash reported only through the watchdog
interrupt was never recovered from at all on Gen1.

On QCM2290 the firmware occasionally stops answering commands during
long decoding runs. iris never releases its internal buffers at session
end and reprograms the codec power collapse on every resume; venus does
neither. Fixing both makes the stall rarer. Some streams still deadlock
the firmware: HEVC TILES_A_Cisco_2 hangs its VPP block on every frame,
and the firmware then sits idle without a watchdog or a system error.
iris only failed the waiting session, so the decoder stayed unusable
until a reboot; a command timeout now restarts the firmware.

Resolution changes go wrong on QCM2290 as well. A client that
acknowledges one with V4L2_DEC_CMD_START, as FFmpeg does when the format
stays the same, gets the session resumed twice and without any DPBs,
since the flush on the event returned them all; the firmware stops and
then crashes when the client tears down. A client that restarts the
capture queue instead, as GStreamer does, gets the DPBs replaced even
when the firmware said they still fit, and VP9 inter-frame resizes crash
the firmware. The downstream driver requeues the DPBs it has in both
cases. When a resolution change needs bigger DPBs, the firmware keeps
some of the old ones as references; iris looks returned DPBs up by an
index that the new DPBs reuse, so it frees old DPBs the firmware is
still reading from and queues them again although they are too small.

A decoder stop command that arrives after a session was killed builds
its packet in the freed Gen2 command buffer.

Streams the decoder can't handle are never reported to the client
either. When the firmware flags one at the sequence change, as it does
for interlaced H.264 and for some HEVC range extension streams, iris
only marks the instance as failed, so the client waits until it times
out. Buffers queued before streaming starts are then completed with an
error, which trips a vb2 warning. The vb2 change depends on the one
making the queues fail and should go to stable together with it.

The Gen2 firmware has the same trouble with FFmpeg starting the capture
queue before the first sequence change: it either fails the session or
pauses both ports, which iris turns into a resolution change and FFmpeg
into the end of the stream, so iris now waits for the sequence change on
Gen2 too. The Gen2 firmware also returns an empty capture buffer for
every picture it doesn't output; iris hands these to the client flagged
as errors, and FFmpeg outputs them as extra frames, so they now go back
to the firmware. The Gen1 firmware does the same with VP9 hidden frames
and HEVC pictures not meant for output, flagged as dropped, and those go
back as well. At a VP9 resize it returns all DPBs but keeps reading
the old ones as references, while iris frees them right away; on QCM2290
that ends in an SMMU fault and a firmware watchdog. Those DPBs are now
kept until the next keyframe. Last, iris limits H.264 and HEVC on the
AR50LT Gen2 firmware to levels 4.2 and 4.1, below the 5.0 the firmware
decodes, which makes GStreamer refuse three HEVC conformance vectors.

FFmpeg also stops or hangs at a mid-stream resolution change. iris
reports the LAST buffer of the change as the end of the stream, and
completes a buffer queued while FFmpeg restarts the capture queue as
another LAST buffer. On Gen2, iris sends the event while the firmware is
still returning the old frames; FFmpeg restarts the capture queue before
the firmware ends the old sequence, and the decoder never resumes. The
event now comes with the LAST buffer.

On QCM2290 iris also refused streams smaller than 128x128, although the
decoder handles them down to 96x96.

Fluster, next-20261215 without and with this series, one run of each
suite:

                             H.264       HEVC        VP9
  RB3 Gen2  Gen1  FFmpeg     29 -> 77    87 -> 130   145 -> 176
                  GStreamer  78          133         232 -> 233
            Gen2  FFmpeg     11 -> 76    83 -> 130   87 -> 175
                  GStreamer  77          140 -> 142  232
  RB1       Gen1  FFmpeg     77          109 -> 123  156 -> 173
                  GStreamer  78          111 -> 124  111 -> 120
            Gen2  FFmpeg     74 -> 76    116 -> 123  157 -> 173
                  GStreamer  77          109 -> 113  204 -> 207
  RB5       Gen1  FFmpeg     77          128 -> 130  159 -> 176
                  GStreamer  78          133         232 -> 233

out of 135 H.264, 147 HEVC and 305 VP9 vectors. The numbers were
measured with v1. For v2, the suites most likely to change were rerun:
FFmpeg HEVC with both firmware versions and FFmpeg and GStreamer VP9
with Gen2 firmware on RB3 Gen2, and FFmpeg HEVC on RB5. They gave the
same results vector for vector. RB1 Gen1 GStreamer VP9 depended on a
patch dropped in v2; its figure is from the media CI run of v2,
https://gitlab.freedesktop.org/lumag/media-kernel/-/pipelines/1825055,
which allows retries. Without the series, each
RB1 Gen1 HEVC and VP9 suite needed its own boot, as TILES_A_Cisco_2 left
the firmware dead for the rest of the run; with the series all suites
ran in one boot. VPSSPSPPS_A_MainConcept_1 fails intermittently with
GStreamer, with and without the series: GStreamer before 1.28.9 cancels
the resolution change of the last frame when the stream ends right after
it. Some counts also move by vectors that pass intermittently with and
without the series, such as MR1_MW_A, MR2_MW_A and MR4_TANDBERG_C; the
lists below leave those out.

Firmware crashes on RB3 Gen2 with Gen1 firmware go from 132 to none over
the three suites, with no kernel oops. vp90-2-22-svc_1280x720_3, which
crashed the firmware on every board, no longer does on RB3 Gen2 and RB1.
On RB1, the VP9 suite goes from 7 firmware crashes to none with FFmpeg,
and from 10 to 1 with GStreamer. Interlaced H.264 now fails straight
away with FFmpeg on RB3 Gen2 instead of timing out. With Gen2 firmware,
the FFmpeg VP9 suite no longer causes SMMU faults, firmware watchdogs or
the NULL pointer dereference in the stop command on RB1 and RB3 Gen2;
without the series it hit all three on both boards.

Vectors that now pass:

RB3 Gen2, Gen1, FFmpeg H.264:
  BA2_Sony_F, BA3_SVA_C, BAMQ1_JVC_C, BAMQ2_JVC_C, BASQP1_Sony_C,
  BA_MW_D, CABA1_Sony_D, CABA2_Sony_E, CABA3_SVA_B, CABA3_TOSHIBA_E,
  CABACI3_Sony_B, CANL1_TOSHIBA_G, CANL2_SVA_B, CANL2_Sony_E,
  CANL3_SVA_B, CANL3_Sony_C, CAPCM1_Sand_E, CAPCMNL1_Sand_E,
  CAPM3_Sony_D, CAQP1_Sony_B, CI1_FT_B, CI_MW_D, CVBS3_Sony_C,
  CVSE3_Sony_H, HCBP1_HHI_A, HCMP1_HHI_A, LS_SVA_D, MIDR_MW_D, MPS_MW_A,
  MR2_TANDBERG_E, MR4_TANDBERG_C, MR5_TANDBERG_C, NL1_Sony_D,
  NL2_Sony_H, NLMQ1_JVC_C, NLMQ2_JVC_C, NRF_MW_E, SVA_BA1_B, SVA_BA2_D,
  SVA_Base_B, SVA_CL1_E, SVA_FM1_E, SVA_NL1_B, SVA_NL2_E

RB3 Gen2, Gen1, FFmpeg HEVC:
  AMVP_A_MTK_4, CIP_C_Panasonic_2, EXT_A_ericsson_4, FILLER_A_Sony_1,
  HRD_A_Fujitsu_3, LTRPSPS_A_Qualcomm_1, MERGE_A_TI_3, MERGE_B_TI_3,
  MERGE_C_TI_3, MERGE_D_TI_3, MERGE_E_TI_3, MERGE_F_MTK_4,
  NUT_A_ericsson_5, OPFLAG_A_Qualcomm_1, OPFLAG_B_Qualcomm_1,
  OPFLAG_C_Qualcomm_1, PMERGE_A_TI_3, PMERGE_B_TI_3, PMERGE_C_TI_3,
  PMERGE_E_TI_3, PPS_A_qualcomm_7, PS_B_VIDYO_3, RAP_A_docomo_6,
  RPLM_B_qualcomm_4, RPS_A_docomo_5, RPS_C_ericsson_5, RPS_E_qualcomm_5,
  SAO_A_MediaTek_4, SAO_E_Canon_4, SAO_F_Canon_3, SAO_G_Canon_3,
  SLPPLP_A_VIDYO_2, TMVP_A_MS_3, TSCL_B_VIDYO_4, VPSID_A_VIDYO_2,
  WPP_A_ericsson_MAIN_2, WPP_C_ericsson_MAIN_2, WPP_F_ericsson_MAIN_2,
  WP_B_Toshiba_3, cip_B_NEC_3, ipcm_A_NEC_3, ipcm_D_NEC_3

RB3 Gen2, Gen1, FFmpeg VP9:
  vp90-2-03-size-* (10), vp90-2-02-size-130x132, vp90-2-02-size-132x130,
  vp90-2-02-size-178x180, vp90-2-02-size-180x178,
  vp90-2-02-size-lf-1920x1080, vp90-2-07-frame_parallel,
  vp90-2-08-tile_1x2, vp90-2-08-tile_1x2_frame_parallel,
  vp90-2-08-tile_1x4, vp90-2-08-tile_1x4_frame_parallel, vp90-2-09-aq2,
  vp90-2-09-lf_deltas, vp90-2-10-show-existing-frame,
  vp90-2-10-show-existing-frame2, vp90-2-11-size-351x287,
  vp90-2-11-size-351x288, vp90-2-11-size-352x287, vp90-2-15-segkey_adpq,
  vp90-2-16-intra-only, vp90-2-20-big_superframe-01,
  vp90-2-20-big_superframe-02

RB3 Gen2, Gen1, GStreamer VP9:
  vp90-2-16-intra-only

RB3 Gen2, Gen2, FFmpeg H.264:
  AUD_MW_E, BA1_FT_C, BA1_Sony_D, BA2_Sony_F, BAMQ1_JVC_C, BAMQ2_JVC_C,
  BANM_MW_D, BASQP1_Sony_C, BA_MW_D, CABA1_SVA_B, CABA1_Sony_D,
  CABA2_SVA_B, CABA2_Sony_E, CABA3_SVA_B, CABA3_Sony_C, CABA3_TOSHIBA_E,
  CABACI3_Sony_B, CABAST3_Sony_E, CABASTBR3_Sony_B, CANL1_SVA_B,
  CANL1_Sony_E, CANL1_TOSHIBA_G, CANL2_SVA_B, CANL2_Sony_E, CANL3_SVA_B,
  CANL3_Sony_C, CANL4_SVA_B, CAPCM1_Sand_E, CAPCMNL1_Sand_E,
  CAPM3_Sony_D, CAQP1_Sony_B, CI1_FT_B, CI_MW_D, CVBS3_Sony_C,
  CVSE3_Sony_H, CVSEFDFT3_Sony_E, CVWP1_TOSHIBA_E, CVWP2_TOSHIBA_E,
  CVWP3_TOSHIBA_E, HCBP1_HHI_A, HCMP1_HHI_A, LS_SVA_D, MIDR_MW_D,
  MPS_MW_A, MR1_BT_A, MR2_TANDBERG_E, MR3_TANDBERG_B, MR4_TANDBERG_C,
  MR5_TANDBERG_C, NL1_Sony_D, NL2_Sony_H, NL3_SVA_E, NLMQ1_JVC_C,
  NLMQ2_JVC_C, NRF_MW_E, SL1_SVA_B, SVA_BA2_D, SVA_Base_B, SVA_CL1_E,
  SVA_FM1_E, SVA_NL1_B, SVA_NL2_E

RB3 Gen2, Gen2, FFmpeg HEVC:
  AMVP_A_MTK_4, AMVP_B_MTK_4, BUMPING_A_ericsson_1, CIP_A_Panasonic_3,
  CIP_C_Panasonic_2, EXT_A_ericsson_4, FILLER_A_Sony_1,
  LTRPSPS_A_Qualcomm_1, MERGE_A_TI_3, MERGE_B_TI_3, MVCLIP_A_qualcomm_3,
  NUT_A_ericsson_5, NoOutPrior_A_Qualcomm_1, NoOutPrior_B_Qualcomm_1,
  OPFLAG_B_Qualcomm_1, OPFLAG_C_Qualcomm_1, PMERGE_A_TI_3,
  PMERGE_B_TI_3, PMERGE_C_TI_3, PMERGE_D_TI_3, PMERGE_E_TI_3,
  POC_A_Bossen_3, PS_B_VIDYO_3, RAP_A_docomo_6, RPLM_A_qualcomm_4,
  RPLM_B_qualcomm_4, RPS_A_docomo_5, RPS_C_ericsson_5, RPS_F_docomo_2,
  SAO_A_MediaTek_4, SAO_E_Canon_4, SAO_F_Canon_3, SAO_G_Canon_3,
  SLPPLP_A_VIDYO_2, TMVP_A_MS_3, TSCL_A_VIDYO_5, TSCL_B_VIDYO_4,
  VPSID_A_VIDYO_2, WPP_A_ericsson_MAIN_2, WPP_F_ericsson_MAIN_2,
  WP_A_Toshiba_3, WP_B_Toshiba_3, ipcm_A_NEC_3, ipcm_C_NEC_3,
  ipcm_D_NEC_3, ipcm_E_NEC_2

RB3 Gen2, Gen2, GStreamer HEVC:
  RAP_A_docomo_6

RB3 Gen2, Gen2, FFmpeg VP9:
  vp90-2-02-size-* (7), vp90-2-03-size-* (59), vp90-2-00-quantizer-09,
  vp90-2-00-quantizer-52, vp90-2-00-quantizer-53, vp90-2-03-deltaq,
  vp90-2-07-frame_parallel, vp90-2-08-tile_1x2,
  vp90-2-08-tile_1x2_frame_parallel, vp90-2-08-tile_1x4,
  vp90-2-08-tile_1x4_frame_parallel, vp90-2-09-aq2, vp90-2-09-lf_deltas,
  vp90-2-10-show-existing-frame, vp90-2-10-show-existing-frame2,
  vp90-2-11-size-351x287, vp90-2-11-size-351x288,
  vp90-2-11-size-352x287, vp90-2-15-segkey_adpq, vp90-2-19-skip,
  vp90-2-19-skip-01, vp90-2-19-skip-02, vp90-2-20-big_superframe-01,
  vp90-2-20-big_superframe-02

RB1, Gen1, FFmpeg HEVC:
  OPFLAG_B_Qualcomm_1, OPFLAG_C_Qualcomm_1, TMVP_A_MS_3, TSCL_A_VIDYO_5,
  TSCL_B_VIDYO_4, TSKIP_A_MS_3, VPSID_A_VIDYO_2, WPP_A_ericsson_MAIN_2,
  WPP_B_ericsson_MAIN_2, WPP_C_ericsson_MAIN_2, WPP_F_ericsson_MAIN_2,
  WP_A_Toshiba_3, WP_B_Toshiba_3

RB1, Gen1, GStreamer HEVC:
  TMVP_A_MS_3, TSCL_A_VIDYO_5, TSCL_B_VIDYO_4, TSKIP_A_MS_3,
  VPSID_A_VIDYO_2, WPP_A_ericsson_MAIN_2, WPP_B_ericsson_MAIN_2,
  WPP_C_ericsson_MAIN_2, WPP_F_ericsson_MAIN_2, WP_A_Toshiba_3,
  WP_B_Toshiba_3

RB1, Gen1, FFmpeg VP9:
  vp90-2-02-size-lf-1920x1080, vp90-2-07-frame_parallel,
  vp90-2-08-tile_1x2, vp90-2-08-tile_1x2_frame_parallel,
  vp90-2-08-tile_1x4, vp90-2-08-tile_1x4_frame_parallel, vp90-2-09-aq2,
  vp90-2-09-lf_deltas, vp90-2-10-show-existing-frame,
  vp90-2-10-show-existing-frame2, vp90-2-11-size-351x287,
  vp90-2-11-size-351x288, vp90-2-11-size-352x287, vp90-2-15-segkey_adpq,
  vp90-2-16-intra-only, vp90-2-20-big_superframe-01,
  vp90-2-20-big_superframe-02

RB1, Gen1, GStreamer VP9 (from the media CI):
  vp90-2-03-size-* (10), vp90-2-21-resize_inter-* (2),
  vp90-2-14-resize-10frames-fp-tiles-1-4,
  vp90-2-14-resize-10frames-fp-tiles-2-4, vp90-2-16-intra-only

RB1, Gen2, FFmpeg HEVC:
  BUMPING_A_ericsson_1, NUT_A_ericsson_5, NoOutPrior_A_Qualcomm_1,
  NoOutPrior_B_Qualcomm_1, OPFLAG_B_Qualcomm_1, OPFLAG_C_Qualcomm_1,
  RAP_A_docomo_6

RB1, Gen2, GStreamer HEVC:
  DELTAQP_A_BRCM_4, LS_A_Orange_2, LS_B_Orange_4, RAP_A_docomo_6

RB1, Gen2, FFmpeg VP9:
  vp90-2-02-size-lf-1920x1080, vp90-2-07-frame_parallel,
  vp90-2-08-tile_1x2, vp90-2-08-tile_1x2_frame_parallel,
  vp90-2-08-tile_1x4, vp90-2-08-tile_1x4_frame_parallel, vp90-2-09-aq2,
  vp90-2-09-lf_deltas, vp90-2-10-show-existing-frame,
  vp90-2-10-show-existing-frame2, vp90-2-11-size-351x287,
  vp90-2-11-size-351x288, vp90-2-11-size-352x287, vp90-2-15-segkey_adpq,
  vp90-2-20-big_superframe-01, vp90-2-20-big_superframe-02

RB1, Gen2, GStreamer VP9:
  vp90-2-18-resize, vp90-2-21-resize_inter_320x240_5_1-2,
  vp90-2-21-resize_inter_320x240_7_1-2

RB5, Gen1, FFmpeg HEVC:
  OPFLAG_B_Qualcomm_1, OPFLAG_C_Qualcomm_1

RB5, Gen1, FFmpeg VP9:
  vp90-2-02-size-lf-1920x1080, vp90-2-07-frame_parallel,
  vp90-2-08-tile_1x2, vp90-2-08-tile_1x2_frame_parallel,
  vp90-2-08-tile_1x4, vp90-2-08-tile_1x4_frame_parallel, vp90-2-09-aq2,
  vp90-2-09-lf_deltas, vp90-2-10-show-existing-frame,
  vp90-2-10-show-existing-frame2, vp90-2-11-size-351x287,
  vp90-2-11-size-351x288, vp90-2-11-size-352x287, vp90-2-15-segkey_adpq,
  vp90-2-16-intra-only, vp90-2-20-big_superframe-01,
  vp90-2-20-big_superframe-02

RB5, Gen1, GStreamer VP9:
  vp90-2-16-intra-only

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Defer capture set-up: refuse held buffers too small for the stream
  (Sashiko)
- Defer capture set-up: check session limits, don't wait for the firmware
  in the interrupt thread (Sashiko)
- Defer capture set-up: check the state under the lock in stop_streaming
  (Sashiko)
- m2m context: fix use-after-free of control event subscriptions (Sashiko)
- Firmware restart: take the core lock, fail all sessions, ignore sessions
  that already got an error (Sashiko)
- Returned Gen2 DPBs: limit how many are kept, free them when the session
  closes or the queue stops (Sashiko)
- Sessions lost in a crash: wait for the close of a failed session, handle
  a failed session open (Sashiko)
- Core lock deadlock: cover Gen2, stop the interrupt and the delayed work
  on removal (Sashiko)
- DEC_CMD_START: fix races with the flush, recheck the state after the wait
  (Sashiko)
- Keep the DPBs: replace them when there are too few or they are too small
  (Sashiko)
- Gen2 resolution change: don't lose a held-back event when a queue stops
  (Sashiko)
- Internal buffers: don't walk the list while the lock is dropped, keep
  buffers the firmware failed to release (Sashiko)
- Drop "report VP9 visible-size changes on AR50LT firmware", to be reworked
  and posted separately
- Rerun the RB3 Gen2 and RB5 suites likely to change: same results, and
  FFmpeg HEVC Main10 no longer crashes the Gen2 firmware as with v1
- RB1 Gen1 GStreamer VP9 results from the media CI, without the dropped
  patch
- Link to v1: https://patch.msgid.link/20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com

---
Dmitry Baryshkov (26):
      media: iris: defer Gen1 decoder capture set-up until the first sequence change
      media: iris: defer Gen2 decoder capture set-up until the first sequence change
      media: iris: keep returned Gen2 DPBs until the next keyframe
      media: iris: don't free the m2m context while the session is still live
      media: iris: don't send commands for sessions lost in a firmware crash
      media: iris: don't wait for the interrupt thread with the core lock held
      media: iris: recover from a watchdog interrupt on Gen1 firmware
      media: iris: restart firmware that stops answering session commands
      media: iris: flush the Gen1 decoder before stopping the session
      media: iris: send a single CONTINUE when resuming a Gen1 decoder
      media: iris: requeue the DPBs when V4L2_DEC_CMD_START ends a resolution change
      media: iris: keep the DPBs over a resolution change that fits them
      media: iris: refuse decoder and encoder commands after a session error
      media: iris: free the DPBs the Gen1 firmware returns after a resolution change
      media: iris: fail the queues on content the decoder can't handle
      media: iris: don't complete buffers queued before streaming starts
      media: iris: don't signal end of stream on a resolution change LAST buffer
      media: iris: don't return a LAST buffer while the capture queue starts
      media: iris: hold back a Gen2 resolution change until the old sequence ends
      media: iris: return empty Gen2 capture buffers to the firmware
      media: iris: return dropped Gen1 capture buffers to the firmware
      media: iris: allow level 5.0 H.264 and HEVC streams on Agatti with Gen2 firmware
      media: iris: release internal buffers before ending a Gen1 session
      media: iris: don't reprogram codec power collapse on resume
      media: iris: ignore Gen1 flush returns that carry no buffer
      media: iris: decode streams down to 96x96 on AR50LT

 drivers/media/platform/qcom/iris/iris_buffer.c     |  83 +++++++++--
 drivers/media/platform/qcom/iris/iris_buffer.h     |   6 +
 drivers/media/platform/qcom/iris/iris_common.c     |  22 ++-
 drivers/media/platform/qcom/iris/iris_common.h     |   1 +
 drivers/media/platform/qcom/iris/iris_core.c       |  19 +++
 drivers/media/platform/qcom/iris/iris_core.h       |   5 +
 drivers/media/platform/qcom/iris/iris_hfi_common.c |   8 +-
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  66 ++++++---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  62 +++++---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |  10 +-
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |   4 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  49 +++++--
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |  94 ++++++++++--
 drivers/media/platform/qcom/iris/iris_hfi_queue.c  |   9 +-
 drivers/media/platform/qcom/iris/iris_hfi_queue.h  |   3 +-
 drivers/media/platform/qcom/iris/iris_instance.h   |  12 ++
 .../platform/qcom/iris/iris_platform_common.h      |   2 +
 .../platform/qcom/iris/iris_platform_vpu_ar50lt.c  |   2 +
 drivers/media/platform/qcom/iris/iris_probe.c      |   2 +-
 drivers/media/platform/qcom/iris/iris_state.c      |   6 +
 drivers/media/platform/qcom/iris/iris_utils.c      |  31 ++++
 drivers/media/platform/qcom/iris/iris_utils.h      |   1 +
 drivers/media/platform/qcom/iris/iris_vb2.c        |  42 ++++--
 drivers/media/platform/qcom/iris/iris_vb2.h        |   1 +
 drivers/media/platform/qcom/iris/iris_vdec.c       | 160 +++++++++++++++++++--
 drivers/media/platform/qcom/iris/iris_vdec.h       |   1 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |  36 ++---
 drivers/media/platform/qcom/iris/iris_vpu_common.c |   7 +-
 28 files changed, 603 insertions(+), 141 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261205-iris-gen1-fixes-70276dfec908

Best regards,
--  
With best wishes
Dmitry

