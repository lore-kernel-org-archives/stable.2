Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922478;
	b=WavKOEngIe2dtsFRYIg78YV7unM0EGdTSTCbiIi+HqUn56MbNg2e6LMphfD0hUuTtzys
	 ALuqURHbGx7DEusbVeBtr0DxRFLRNNoHGO4gacLNIJoAAC3k/OkaDdM2YReJMCt5TuC8W
	 FknHjwSHyYhYav6iAhS4EEJbR7lmN4HYu2CpMLl+PuamztsXi1GlfPYra4RPm/+78fTjg
	 GAtKJu7bmRFxb8vowiKfPXRnPYMpPkp7VzMfFdxXZpmxcqBMf40rX9yWAifpKNFxk+Hsd
	 n0nF1R35NF4+vjBEBcC6VxZIcscNGo9Cyo8Abrnxy+4c2C2tfBOBPT1womZ2IPm+BMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nGPoEcKbVcmExPRng6Sypkboc4lrXVSFReVBSNriQYU=;
	b=kedj9KiUZ1yaURDtCMv2XUjSxJrYTRmTQICjgR09W94uq7i9R2eAx3wMDUG2/FkoBsly
	 eIt0mrvw/5icPFS0krH9WFkSBons/OSRKWjLpmTPKq+a+v6TXLoaVJFgAPmozFoRRWW1D
	 PWIsDWUdl1CfutV4Vfv9hksz5Y+vffqM2LlV/98rF1HDr8YYPyuc3c8TsWe4/b0nS6YAR
	 hztw2kXVwr78BfkkYVbBVOm0CgmytC4viz2hhvHkg4FlGJODDLEVdC/CRPblifrYPHK86
	 Fe19d9KbqLA/hyOIZcQ1iQ8dIeqS2739uG7XHqUZvceunp9nlML+dGQh2NPz01FdQSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkf1IB3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xo314Avn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDBE606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkf1IB3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xo314Avn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VDYA1519586
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nGPoEcKbVcmExPRng6Sypk
	boc4lrXVSFReVBSNriQYU=; b=jkf1IB3HMg7Es9ZHYqXFhzt8H7sbL/3YSv8WWr
	yLEFGWvO8XbVofaF/5A8f2E5eEj7nk4YxL5d6tMOP3dCxjHpXxVq334oVUcydSZP
	QYZ2Xwi3+2RA1QXl6YpDUujWJ9K1wc316r19zpX7N4OO9uLC8D41laGjnMvw5l6S
	toAg/nRzBu8LgrFuvf8M4dL6+8Q76msG8IWi7N84ynXY++HFGXZiMqgpMsJ4VoYa
	UeU33newP5CQam4zqooAH2EtaXxTazZ5YWDueL+J+FZHUDwbaYKBAHBIZdTLp6H0
	7IyfnvK/TW+YXbIqtZMa4mk39tig8kjX8fXzGd7j2wFUrjQg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvasjap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:36 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71d93650aso6840305ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922476; x=1798527276; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nGPoEcKbVcmExPRng6Sypkboc4lrXVSFReVBSNriQYU=;
        b=Xo314AvnVHKKklXpiQUDLXWv8kb47WU7Ko+J7itzp8Z48WHXWOzwsAPnNLL5kf/4BV
         Mm/AcPuc7V2oxXCbdLae9uNPIOxxSwKwSMe/hGElTeq4wM9R7zEsfOYvbjqoYfIs6Zvv
         01vAl3yLTsfjEwSjb3r6pw2KSDna4nZ5H4tzpqkzp2TtSul7m+RSQWdASsY7SP0SVI8W
         vsVnoqfh8bF9Xb+SYG7Ed08hlGEFovw51M1PZEvZe2CZB0mP5f5UINLQnYublOi5R6op
         i4c1cUZAGZ8YjLadfUFaz7d/nJHPf+7lOo76OXlTYH3aHRNA3ARafKq+5DzBGMcPkzuJ
         NN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922476; x=1798527276;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nGPoEcKbVcmExPRng6Sypkboc4lrXVSFReVBSNriQYU=;
        b=AfeC3OsYak3MNwrtcuS2aefIxR4ntoWx/+Cr5fDIDkZSDjq+A5f8wkFnnxI9/puchh
         v/2SIKSf9kejysBu3OZAVLWlsDdXjiF3xj6X8mGqY3ge9CqOkCGh8vANMFjDwYgZFOg6
         6Umr45/R34jRKO3FOaiRzhn4LubAa9rbTiKlksusnV48GItEcDgbqzZBNqSbv2jY019h
         hvrjofzX7d40fP+/qiCbTA+qdnbfkx1wkm679Up/ZTsU92boHqhQN4woX+ODa/UJjhqU
         f6J3nDOOhvdk+feUKezdoFd6epJsMFAABFRwE7CbWzR16ALEbqKCIEpNzUJJvKe8fpMw
         MNhw==
X-Forwarded-Encrypted: i=1; AL+hErEv5utSSwUiV1iX4iuLsGSP8f5G6GUlYVA30B1C0OTrpT5tBDC0zQTD29GD40SaAaDuxOJi2bo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa33ZZo4KJ4TehlEExsqj+eMVrsTRCpQ/k+bC37uJqlh/tPG/h
	icWwtkZl1bma0u5bNL59uMhynjYWn3VkVDgODWX5HymjEZkvE/NMIzFFFWVby0VgY06Ydz0sgIM
	ermrngpaa9wkgk327QJPbGLkcjt4wcAPMqA1qeJhBAiNwD5zGduxPgwDKhGE=
X-Gm-Gg: AZFdTZfWEDyPexs1H7FVj9ZWRdFpYBZ+E0mFfiIFkC4Dfae2Pn4m00zLgcPgvhxBU0u
	AMoB0KhaUx2i2QVlFdGVBz9xkGppesbt9UuT+zn/mRWrsyQ1oD+J4sDnWNrJblahwLriSunOZYy
	TD5zRwwX5zK/0VQZpo0V6+m2G4SJMJoeYy6dhDKB8lxBTf+BZI1do1s91uXS+03z7brCEWtuPm/
	c7wGSgyI1u9FmqC9p+T1Nlyns/7NmqxHLFMa07HLiloFMMRJVuP4zXD547YwDzyfbNm3EiApzi8
	e3I5qDTCC6lH8wc93U5nfqD511Qx/Cmlck4DHG6v30oiLKlWu2nrk+zOUYULSTdAZY8bB4Lz6DG
	dHGfCRY+dXOsFc4992Bj5O/b9eV37jA0pJDdSxjmJJ5weiRII4qVhE2wKmYWwQZ/QYi7qxdxv4T
	QfKdfglGg+SJXCd3I=
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr8392335ad.16.1797922475685;
        Mon, 21 Dec 2026 22:54:35 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr8392205ad.16.1797922475208;
        Mon, 21 Dec 2026 22:54:35 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:34 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH v2 0/5] media: iris: Fix core init failure recovery and
 iris_open error handling
Date: Tue, 22 Dec 2026 12:24:18 +0530
Message-Id: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJoeKmsC/32NQQ6CMBBFr0K6dkg7TTC48h6GRS2D1AjFGSAaw
 t0tsHczycv8/9+ihDiQqEu2KKY5SIh9AjxlyreufxCEOrFCjYUxVkPgIOAjE8SBeiDmyNCEDwk
 0hbdYl+gcokoDA9P+SP1bdbBM9yf5cVvcEm2QMfJ3t89myx0i1PafaDagwZdJVnuis3XXKJK/J
 /fysevydFS1rusP3CcStt0AAAA=
X-Change-ID: 20261130-iris-core-open-error-fixes-f6c32d92aa22
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=2372;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=aD0T4UEtd9Z4nxrv6s7AhEbIXevtsJU7WStaMQWHEWg=;
 b=g1HhaBvyJ9ZseO5GZBGefvS8kbSb+SkZ26VPHICVcxVl/qYMjOGcVb/s8AbZdPzanXEAGF4Ad
 h7H5exP8BJiBnMEcb3JUNsCOj/1RF+u9JvHU5mQkR+YEZxvEfqxSYR1
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a1eac cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=N9JFaRB_VJjbkEemVxsA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX9iQpME7DlpRC
 pdHe4oO2aEryzR+ciqDOMpUxbA+/l58I+iM1pfZbpqRK6c6n78EoG7WWMGZEEL35UYFlhDtVYKp
 S2RuJbVf34b8HtQanwlPv60x9WALNbruBCPdHLGVwMxnpU8nPJg6RPhNQoDZuc3T1uX3j9WODHv
 hxyAT6cOB5B6gdDa1MfPZ08aNGJkxoifYTpbQqYMEt9kr239azam8N35aJHtpEdVgH6m8HPK234
 ilSgSHdtah3vnD45yPldhfoG//KZ7bwwSC0N3XTzJDdjnv5Lhs6n7KnL7LoN7Xg7rLBce6iuAs5
 Toce0RXzfQPT63IKwQqrMovEPF/dHyLjs6frdEYfugl4xfBsoGjFf9Kx/YHMsx4MK+LKuW9T2I2
 vIvwBr0lxmfRWquSXYBmZEeBhAm4R2fJ61jAeVgjWkb7lXIWTeg+TQNiKBlrIHd5G3WuF8UpYWv
 iDhR/+dDViyMfLhiJSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX1AWVnJ5cE7v9
 W2nsnXAohXkwRN95lk3FOTflr/TWKSYZav8U8EmkVIUGOZAL1smqJaX6m09fMcg/KNc1WiF1u66
 67D/0kaC7+bvJu1d3FzNXtiv6w7Agr4=
X-Proofpoint-GUID: d8MxZnEeKUTlY6vi59NxLSp8acM5PvdL
X-Proofpoint-ORIG-GUID: d8MxZnEeKUTlY6vi59NxLSp8acM5PvdL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

This series fixes a few issues in the iris driver when the core is
brought up and an instance is created in open.

 1. Tear the core down when the firmware does not become ready in time,
    so the next open starts from a clean state.
 2. Fix the leak of the formats on the iris_open error path.
 3. Fix a NULL dereference in the decoder instance init.
 4. Return the real error when the m2m setup in iris_open fails.
 5. Drop duplicate defines.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
Changes in v2:
- Split 2/4 into the formats leak fix and the NULL check (Bryan)
- Drop the control handler free, as the session limit check was reverted in master
- Reword the core teardown commit message (Bryan)
- Collect Reviewed-by tags
- Rebase on linux-next master
- Link to v1: https://patch.msgid.link/20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com

To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
To: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Bryan O'Donoghue <bod@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Hans Verkuil <hverkuil@kernel.org>
To: Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

---
Gourav Kumar (5):
      media: iris: Tear the core down when the firmware does not become ready
      media: iris: Fix leak of the formats in the iris_open error handling
      media: iris: Fix NULL dereference in the decoder instance init
      media: iris: Return the real error when the m2m setup in iris_open fails
      media: iris: Drop duplicate defines

 drivers/media/platform/qcom/iris/iris_buffer.c     |  3 ---
 drivers/media/platform/qcom/iris/iris_core.c       |  6 +++++-
 drivers/media/platform/qcom/iris/iris_vdec.c       |  2 ++
 drivers/media/platform/qcom/iris/iris_venc.c       |  5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c       | 14 ++++++++------
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  6 ------
 6 files changed, 16 insertions(+), 20 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261130-iris-core-open-error-fixes-f6c32d92aa22

Best regards,
--  
Gourav Kumar <gourav.kumar@oss.qualcomm.com>

