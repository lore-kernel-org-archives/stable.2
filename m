Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490688;
	b=qRs7glgPU+p7eP/g6FUmUX334sMx6Tjfy44w3vX2Hbyx6bNTITgeK5WeW9G4guxZ6H7g
	 rXJf9CF6ScoDKqvuxlkq41SysbK3iDGGiBsB3urhm5b4gHm8AsjKLgYWXxcDb6vz3NBex
	 g8J23ycAtHQNU030hLffhMDNXiyCvxCNJx4otm0tbk+8vjZcP22fbdS6ZuDpt5HEjx32a
	 ixkkmzVzOsRnxMSElJlv79Y+s339q2HYBwPIgDmOkf8+EKHs3wBGPVeo2u4BtUH0jnhWV
	 fl8a0D67xoB9XwouK5XpFGOXp85YvlkO/BRdGk5lG+8Wyub3QISGsuuZFktvu7PrK5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jUg9AhxAokoMOHTOAkufpS671lrZvbG1vqmnIdo06HY=;
	b=5U3ndSauxuVRNkIbu483MD0vRob+i/+JA0gjJaX2hvH1k5ORfyEAr9SHQXbEaJgZmPPT
	 2aGA4fqPwu3XJCyDaIU/BDUzadMnVXyOLMpIhhjcxxfBX12uoyxQutKCo0dEwdww8qMxa
	 wFLokTo0hd8h4JpHdv+YzMjrhcb/VfaqJJZKhDVSuZFU1YmhAwA8GJcpvP8HyBwa7VP4Z
	 u87gUAKrFAX2RphVsjZYK7XBobN8lrwueu7IeYybW/ExJBAPr6e/qM7x0/pNp4mA5n7gV
	 buYrW0W/eEHcL4pMsvXmxPAYWQOF5Mb3cpS6jw/35For1LoKztxinzZX4KxOitf4tkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EsFreyCD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Dx/yCHSd";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728A4606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EsFreyCD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx/yCHSd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bRH92402192
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jUg9AhxAokoMOHTOAkufpS
	671lrZvbG1vqmnIdo06HY=; b=EsFreyCDw3hbPjnyCnm1y/pl+U9mNgKiDEhcRL
	ZTvfTbiMB5roX2B96sHSZY5/mtUO14IRfaXmazpFs6F6kQwXtUoikRpHTtxeE0Ij
	+pb0p9pEd8xi7YUq+WAqotQGB1VX5nrKYfqYe5xqoUvTXnry+fu6iN/C6bF+nbtY
	XZ9uwtXyw0hCVwLcseytUd6FlG2/e7uLFdFnmYp4J2f9gtReCcVba5t4F0B/f0Vx
	IgR4Z6B8sn+whRo9kLp+99IzVSvnQbxjjmJbvpizShej19z3hakFhjmAiUILgm8O
	l0er8tnCTWQgmDuSC3GtRnfk2xwHs81UpzMDGhi/TByn3z+g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hggtts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:06 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso416656a91.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490685; x=1798095485; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jUg9AhxAokoMOHTOAkufpS671lrZvbG1vqmnIdo06HY=;
        b=Dx/yCHSd/YSAX5NNTMflhJloFJ7333CPzAHasHU4hFjgAaVizZLL3KB7dm0VDPp/KW
         vpmp92DzxTms7bd1fc1qmXLT0CEfi25+MOAbnDFvaco1u3I+KTNHE8x4jzA54ajvSGm8
         88bSmpOp0OWpe4SbBDeV6WtTE2BtKXE7m3AkBLkBaUy5R4wJJjb60ibealRTYaoCRQYQ
         V1MXKbSk3Dp+cFTJIpeYVy7EreoAOhwHy0OwUkIPddgzT227nKD1+q0oVNaOD52zJ0C8
         oZY0+Sosp+IRwi+5GRaS3WCOyDomxMlHcuIJfxYaCF/AGziyPwN7DLMyyt3fU+mzz8u2
         JgBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490685; x=1798095485;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jUg9AhxAokoMOHTOAkufpS671lrZvbG1vqmnIdo06HY=;
        b=pgYrhYI1HV4qTdTOHJ93gv/O0dy7/cBc6/u204EFvxrsQlK4uP7TdbN8qKICy5rSDV
         PIGVwd04vbCR8yzb+3HmA3I4Wjcf1QLLpRj1rHtHm8NbHWbz3vjVvJ113ny9MpHYGchi
         28oRZl1ae46I6Ceq535iEukeW2IxdG2HYrkMMJXEADV1o8tOjSfg7EZx/+n6QBKHLsXR
         QGjpe140/ieYDqDWliqVE2ojAgyUq61hGCVklBwgAvMqNz/hkR4ckomGsn1nMjDKAh8U
         e7Fxzw8K/tcbEyuDyC+zQgj+/oTUgmFaIJSTte/rtydVNkBrrZU8VzHcf4fx6nCEC+wq
         CHfg==
X-Forwarded-Encrypted: i=1; AL+hErHA10kMbCyS9ZUluLwl5wWqhw6innuWC54W3wx7Wx6aDiql6KLN0RXhVI4KhNqEY7a4U7LJXCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLveBM+xMXP8MsFhcRNC91I4yB/imIkWYbo5Ec3k1eNIMg4pTJ
	5HZSZr6tAF7y4wt/Rxd72YRePRVI1ck2qZtZ2kcMvS7CFRIWTE/+2cTKqEg2VsI8C+qCNPpxdbO
	Z2s3brCOQgikCQMO/96BuFNpR2xPRHHX6YqI2RPynWBhDFhNYznuUAnJGh7I=
X-Gm-Gg: AZFdTZfgYUKLGIk4PFHxlgBmMc1C0T1le+EGfwiU+pId4lTKq9i7c3xQO9l/4cF9Jes
	bM30UvgFzuBQfI/Y1tfATWfGcnkbAJOvhLxVIDQMz6IR2LFk0rEYvawsUo+BqHKMC2uArK0+de7
	4sQd/m2yIdkoRfoKn9B8aM92csM0WEvtVswvNMb9jdbaIM1CJE/qtiZshHVoFfkIeNwNo09iICw
	M2fkBGNzE7NuMNq4tR7dfShRQUjUeXEFeVEhgwbtBvs9SbWl7wH8PM3Y4XJZyspR8UDB+kQ0vB7
	Q2YNLX3AFpORUo3t8SyHUYE57ZMgzA2xv25auorT74nlyqtynNXdtiuayTLrDHYkjvokEfJsct3
	NU+Ec6snDS2hyLTdRQygfaGLbpCvI8BhOrCRiE9ooEIg9l/vscAyWziIQIfMYViyobNb2hwo1vM
	w4AEWy1Tpfl3TQ5a92B42zLzo2/qB+zV/iU6oGI4UvsZAnzR6evA==
X-Received: by 2002:a17:90b:1d0b:b0:3b5:dd3e:91cd with SMTP id 98e67ed59e1d1-3b9701a5bdemr648126a91.41.1797490684782;
        Wed, 16 Dec 2026 22:58:04 -0800 (PST)
X-Received: by 2002:a17:90b:1d0b:b0:3b5:dd3e:91cd with SMTP id 98e67ed59e1d1-3b9701a5bdemr648104a91.41.1797490684209;
        Wed, 16 Dec 2026 22:58:04 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951dad0aesm4247988a91.2.2026.12.16.22.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:58:03 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH 0/2] coresight: tmc: Disable the sink when a sysfs read is
 in progress
Date: Thu, 17 Dec 2026 14:57:50 +0800
Message-Id: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAO+HI2sC/x3MQQqDQAxA0atI1gaaKVXqVcTFNJPWLBwlUSmId
 3dw+eDzD3AxFYeuOsBkV9c5F1BdAY8x/wQ1FUN4hIYCtfjVP64To8Wc5gnZoo+o7psg06d5t0I
 vTk8og8Wk1Pe8H87zAgE3tCtsAAAA
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490680; l=2903;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=S1IRqFYi8bkb0Jk4aitUuWDDiiuXmlJeO2uxebTh04o=;
 b=tU49279NIWAEFi0KfxQNWfAHNtRFkffsIfWg2++FZy5DRXMomfG4GSgl0bA+RxjzEo7i3niA+
 O+Mx8LzcCGMAVqNK9ZDQwWrec34EMXJQHfVPtu2euxF9OtRBxllNdlZ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: mjxY1wuPQUDi49oQJEgJe75fg3HaZxIH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX09EBRXi8qceZ
 kWxUqdsWGm+48zYd1egT5PG3hM+nFkinr3Pij7oRzixtdxUf/THmDSFCOB1+/lZOlziO16yOvJ+
 B3MHJjqVjOm9dni3amJ7rlKi4chVEmutxiCsLkahJje5W6f+DzmlXMB8YjTeNnBdchJoZguhQsy
 2PmExOo+VXaWkdIgtWxutgeBrMiw7Vtj88+gjudEX7Pg8NVe0aCN/fLFHk+RbTOIAPOm+eAbX+h
 crU7wd4HXllUF6xyJ9WSjFdMXCIG191g36AK5T0AJbGHsx7m/re/P2dESog0P7LDh5E5YK2ykdI
 HdAhKjk/tsqoGhXp9z547VOqaZXZ6yTf7MQfxY7iSVJqKhgo12rVLP3UURIu9kfu3rvPmIdZJi3
 ouenUtEnkooO3KUWabk+7Uo8t58tXXnH/LsER+NNzBO99hGCHGTKZNhRY+79d9yHS3atK9KFgB3
 /PW+jBvcsl2LC89OUww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX6r8NYMAzkjTj
 hRgPrwDl0nelFagpOnz/uv5AbmvzADOHIiy+iegGILbGYO690B0cWNndgGhwOBxAf2BidM+GbA8
 7QWGDJRoX8ZgSVBm/WW1DXafVvoWLtk=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b2387fe cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=PowdoLhcjn69gdlJ:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=aV_NvrZm8lc4IsFbhfcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: mjxY1wuPQUDi49oQJEgJe75fg3HaZxIH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

The system reset while a stress test of the CTCU byte-cntr series [1]
read /dev/tmc_etr0 and started and stopped the trace in parallel. The
dump of the reset showed a synchronous external abort on the TMC_STS
read of tmc_wait_for_tmcready(), taken with the TMC spinlock held and
interrupts disabled, on the close() of a sysfs read of the ETR:

  coresight_timeout_action+0x58
  coresight_timeout+0x14
  tmc_wait_for_tmcready
  __tmc_etr_enable_hw
  tmc_read_unprepare_etr
  tmc_release
  __fput
  __arm64_sys_close

The ETR was left in sysfs mode with a refcount of 1, although its trace
path had been disabled. It doesn't depend on the byte-cntr series, the
read was a generic sysfs read.

A sysfs read of a running trace stops the TMC when the read file is
opened, and restarts it when the file is closed if the sink is still
enabled in sysfs mode. When the trace path is disabled while the read
file is open, the TMC sink disable returns -EBUSY and leaves the sink
enabled in sysfs mode, but coresight_disable_path() ignores the error
and the path drops its runtime PM reference on the TMC anyway. Closing
the read file then accesses the registers of a TMC whose clocks may be
off. The sequence is:

  echo 1 > /sys/bus/coresight/devices/tmc_etr0/enable_sink
  echo 1 > /sys/bus/coresight/devices/etm3/enable_source
  sleep 30 < /dev/tmc_etr0 &
  echo 0 > /sys/bus/coresight/devices/etm3/enable_source
  sleep 2
  kill %1

The early return also skips the refcount decrement of the ETR sink, so
a perf session disabling the sink while a sysfs read file is open
leaves the ETR in perf mode, and it can't be enabled in sysfs mode
anymore.

The patches disable the sink while a read is in progress as well. In
sysfs mode the read has already stopped the TMC and synced or copied
its trace data, so only the claim (and the etr_buf of the ETR) is
released, and the trace data is left to the read. When the read file
is closed, the sink is seen as disabled and the buffer is freed instead
of the TMC being restarted.

Patch 1 fixes the ETR, where the reset was observed. Patch 2 fixes the
same defect in the ETB/ETF, found by code inspection.

[1] https://lore.kernel.org/r/20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Jie Gan (2):
      coresight: tmc-etr: Disable the sink when a sysfs read is in progress
      coresight: tmc-etf: Disable the sink when a sysfs read is in progress

 drivers/hwtracing/coresight/coresight-tmc-etf.c | 18 ++++++++++++------
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 21 +++++++++++++++------
 2 files changed, 27 insertions(+), 12 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-fix-tmc-random-crash-issue-c1b697e15cd3

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

