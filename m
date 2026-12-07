Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660198;
	b=oseac0KE6wqQ0B2sthplZIrss5fy9fwCdQuZSbwKo1jIt0MwC/DOOlf2mSBrZrtJy2D3
	 RxxAdZrEJVaCH6raPdZoZtZXvcdwbswKw3PB8FyKUiQfhJdFNHYrhKp22NGyafRT207Ei
	 cSxLzEOjSAtCufsHs0ZS9qGLzKHpV4AyYnXXFjVUGv4tSo20Zym1MQmj7Uf4WfU/oKF8e
	 HDPagSfLHAMmJTlB0tsfVWWrmyOdNJ7GIUAtLZbuFdRK0b4zeftlck3YQpZKBSQra4DPC
	 HNpJnWCeKf0+/xrNLaO2e6tgDRSdTBHUs0PLEOtIB48M13Zl8oweRr3Kz28carUMRng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
	b=Ec0thOYzpl9Y2nEWrFPMKVd/K3z82mfpn+YqzW6kvQsf9tAVvd9m4AXnNP8Jn0XHs49C
	 sUuITRqtS7sJ6KSj2S6ZnEOAHXz+lQP1SL2sDO6MY3G0Srniq06JYgEAfLKzyrS+vglTR
	 P14pdVGM4/ZK2/4ifXjPRRax7T1hLCS7qBSTOX9GjLUSh1kxlSWqLqpxwds13XLsxpC9S
	 jJ6KnxekVGv+tOc/RWYl7UcVrKQXc4k5i9LJrOTNX8jOyMtzyead3vm9c9n8BXCxfpKOn
	 TEaEn9CxMIbcMfwhNJzYilcB14DkpuAk7pB3bqn3WJVpQLf/J4GPkBXehbL4IYHzKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDBdX369;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T00MmION;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C081606A330
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C081606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDBdX369;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T00MmION
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVJgN4029326
	for <stable@vger.kernel.org>; Mon, 7 Dec 2026 16:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SsAqMywkzmMfB7AQzRW1C5
	yZM7+fJIJB2ipFFujHG/g=; b=kDBdX369XGBlUqAMAY5bKmEvZMw9SzBY9cjeIm
	MVsXFgnWk4+lxnpMxQCXuAtrEujqAzcqJiynH4kJeaVl48bu0/t4szfdUUE3b6Lx
	MqIwAWqDzJn7MzMJ7YjpCK5BxqPviNnVHm8cBehiVGkOmuCuh58YPnsfPyQGTsHD
	5GJmjFGZ62F26w6Hs2tATCVc90yd1osjFdRXZw+mMCquqqWWKuSlIc2jr0/9OQdu
	uC2inWOmZrmkB1ewjdEMOUYVR/6qw0Ry7/6aROY5oVecEkTOcJt8xlM2lGVPszBA
	knbgyJg9piCJP1bYSqGM7ngmmhgZAYvOokDQDHTKVSha13tQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8v9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 07 Dec 2026 16:16:37 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e171e35d7so495960241.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660196; x=1797264996; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
        b=T00MmIONHSa6WFtRE7ea2YqwEF8IUdCo/JVFi6Ipgbp0L2aPIUKpNWk2OeZhg7ceab
         sZoQVoqeh4yb3xjDi9St83eiTPUE+7CFwyY8Z9qLTz5ISiTJFAkthkKf8nYnuzWLOqj2
         H1EfClIo6UW4W1lksOrkdErCQm/iN+87hWL1TkrHDn1tAGcRwzhAWEwqkWfvFdnz7saE
         +20pFreDfhfTgHgvIAezLwAx7ExMzE9Pidkh8fciqKH7DuV+b0ULxjo8N/g5XMyxP1F4
         QhCC3/L4cfCzzjDTgvdVpmF5aIwAcgDBrN7zXjCI8xVGSEq1KUgefp/kBniHl1MXj2zH
         JuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660196; x=1797264996;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
        b=lQRpICKUKvV5HFWOT0Ipvk+DC+Qxyh4jgTVLr3mojYyIXbpYIr1subZXczuE4wBS+i
         i6gv2xT5WeIMerzMC7Pkj287386rDG6dGizpjmpYq5IQE+8l+TdBGJP6DRXBxCio+g8u
         Bl+H1rGzulgxN9PAXBYTLSCyAkppm9HR+aF+Z07sriTQwS3zupig7TvM6dmiukB2lnQ3
         cUpAaR3C04ssxYAAeYoNv98F7E9nqABq+BFQjkugvHk8TX4jZ+4a/Kwx5Dck7pNH2Jwc
         D8+0qA68uI8//u3fHVDRH7h+bjOmQK5/DmAL2mjWns1HYNcpndE7GLJhAhuFtwGfxsMp
         F4AA==
X-Forwarded-Encrypted: i=1; AL+hErEXm1QN8FzqVaf12af/7OK06TNsvJEH0XrOhBmZ3HQ6cAMRholFEGpcTjM/u+2PbQaUp5zVNDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN4y4n2rOclhE6JGgJDClzbW0FbJx2muQe+uH4gJz1HAkeVdOG
	kKUF2ZI2I0yFHN2zKn0Opp/zjna2NJCL4UWT7Yp3wRQFJWPFHjl4+0GnvDVgM3KxDTXdpVz9b3T
	gjok9Fl4WizayhdNR5+W8lkcj6qQ2d8y602KXJFKRPl3pUsayI758FZMm4Q0=
X-Gm-Gg: AZFdTZdQfr7lspOQfX7Sw1WVQ0uuobyvyA332YPpFzWTOn6jK8Cpfy/iJ94jhJS4BYa
	8b341G1ha0ax0sLnVhvwqT9Xn9quxsBZqSLf0eBMkR2UV3FEx+7+CmylwjW4kZqmuD7ALRRedaQ
	wsXYe8KczhG/OjgGfKWSz0L1El2pV/uS7fRGySPVxfbT7EvOnRZ8/l4aPFx7OzilEvNUtBNZwzb
	BK9eA8h+3t1HmZe5Kx7NyFEWlNg62FdE66fbNvEMQNU3/wk2BEUK+hnKwIRg1Mh9AWtGEx8xNJz
	NNGm+b7cqqByDmwrswkTGTzDDmxHBB7L/m4bvGT45CFks1V5FqajYVe7/Pf+Zb5LEZT745cBvnR
	cwIFYWG8MMXYTUmHZ9uL56fHrVZ7lAPMA9x2omCco+4h+qPJ20vCUG5qS4C/OZIoZx9720DLffy
	u/6nCjzRRu/rQZ3S4+iGp4uGA3fMM8CLr2uxoAC3HPmWOIonu57TjTlV2M+WNCObBj1fdHcjWaa
	AY=
X-Received: by 2002:a05:6102:32d0:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7db1fa8ebc5mr3155980137.0.1796660195888;
        Mon, 07 Dec 2026 08:16:35 -0800 (PST)
X-Received: by 2002:a05:6102:32d0:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7db1fa8ebc5mr3155938137.0.1796660195330;
        Mon, 07 Dec 2026 08:16:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm23718451f8f.13.2026.12.07.08.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:34 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 17:16:33 +0100
Subject: [PATCH] net: wwan: core: don't expose ports before their driver is
 ready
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
Message-Id: <20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7WUBFEEV0EMIXHBDAE5tLRCu
 TuBjm/4/4BIwhShLQ4Q+nDkJWToRwFusmEkZJ8NRpmnNqrGfbcB10U2FLL+h+SqQZeNqsrGQa5
 WoRd/72PX/x3fw0xuuzaQ0gnOE9OOcwAAAA==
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
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: d03J9LAijST7M4HBvptM6AQr_L7S1U67
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16dbe5 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DP2uQqxwuCeM8S3-8aQA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX6Oc2mVusA04t
 h6gtlxMdLVeSrKQFZD6DOPVkMIjGGzjy0oEqdbi2t1Gwy0I9I3cJ3nT6Zv2daAACZuCOB5CrN6D
 Gp2IXmuV8ww9i0W9wSutkUidt/2f/l0tMdBL+SJeBljxsFiRHnfEhdpSGjI4nM984HZl7u6Lg3F
 G+fR0JKj8Z+hsWq1qTb3mFwtaAqQn0wRHsESssY1uXFl1SojoWhA2w0aS0+V2g13AwmLrHqtcKH
 ekluyrudB2Z76rV3+D7R5kpGOHJi7Ze2AZilVLa0M5RuOqT7c6kb9NihEL9JR3kLO6b6eQAQLYx
 wwwcoizXVIT69Z3cAmmHMk64RBziLpopDWCQMsq79EDNoraESl6W3MqFhXSsa7uuzpZENS+MsRL
 +uos52xk2+vhLSocNB7Jr4xt2UvWwL6hCm11SRGZF9qrCWtQPwiLlB/ITP+C3vkaTeLoSQN+QQ+
 yeKkirj7ffQK5jvb3lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX6rx1iU/XcVMv
 IworkZuAgi8CblYl/zqXwH3OUoUI0SAcxQWQ/CPmy7/24+ok+WUNuhTRfyjMCVH9Ps01sOP0sZi
 HBM9q+wYc263+GaQ4CgLtwuwdUJ0L9c=
X-Proofpoint-GUID: d03J9LAijST7M4HBvptM6AQr_L7S1U67
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070054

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

Add wwan_port_set_ready(), which the driver calls once it has finished
setting up the port. Until then, opening the port fails with -EAGAIN and
its ADD uevent is held back, so userspace waiting for the uevent never
sees a port that is not ready.

Call wwan_port_set_ready() from all port drivers once the port driver is
ready (e.g the port pointer is stored).

Fixes: 9a44c1cc6388 ("net: Add a WWAN subsystem")
Cc: stable@vger.kernel.org
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wwan/iosm/iosm_ipc_port.c  |  3 +++
 drivers/net/wwan/mhi_wwan_ctrl.c       |  2 ++
 drivers/net/wwan/rpmsg_wwan_ctrl.c     |  2 ++
 drivers/net/wwan/t7xx/t7xx_port_wwan.c |  2 ++
 drivers/net/wwan/wwan_core.c           | 32 ++++++++++++++++++++++++++++++++
 drivers/net/wwan/wwan_hwsim.c          |  2 ++
 drivers/usb/class/cdc-wdm.c            |  2 ++
 include/linux/wwan.h                   | 14 ++++++++++++++
 8 files changed, 59 insertions(+)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_port.c b/drivers/net/wwan/iosm/iosm_ipc_port.c
index 021349a78884..e8e3fe813138 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_port.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_port.c
@@ -66,6 +66,9 @@ struct iosm_cdev *ipc_port_init(struct iosm_imem *ipc_imem,
 					       &ipc_wwan_ctrl_ops, NULL,
 					       ipc_port);
 
+	if (!IS_ERR(ipc_port->iosm_port))
+		wwan_port_set_ready(ipc_port->iosm_port);
+
 	return ipc_port;
 }
 
diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index 387ab1bb0c41..af294c9554cc 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -374,6 +374,8 @@ static int mhi_wwan_ctrl_probe(struct mhi_device *mhi_dev,
 
 	mhiwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/rpmsg_wwan_ctrl.c b/drivers/net/wwan/rpmsg_wwan_ctrl.c
index cadc02fd13a4..170baeb30759 100644
--- a/drivers/net/wwan/rpmsg_wwan_ctrl.c
+++ b/drivers/net/wwan/rpmsg_wwan_ctrl.c
@@ -134,6 +134,8 @@ static int rpmsg_wwan_ctrl_probe(struct rpmsg_device *rpdev)
 
 	rpwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/t7xx/t7xx_port_wwan.c b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
index d2529df7592a..73b894fdd537 100644
--- a/drivers/net/wwan/t7xx/t7xx_port_wwan.c
+++ b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
@@ -164,6 +164,8 @@ static void t7xx_port_wwan_create(struct t7xx_port *port)
 							&wwan_ops, &caps, port);
 		if (IS_ERR(port->wwan.wwan_port))
 			dev_err(port->dev, "Unable to create WWAN port %s", port_conf->name);
+		else
+			wwan_port_set_ready(port->wwan.wwan_port);
 	}
 }
 
diff --git a/drivers/net/wwan/wwan_core.c b/drivers/net/wwan/wwan_core.c
index 7097b58dafde..0efe4b122597 100644
--- a/drivers/net/wwan/wwan_core.c
+++ b/drivers/net/wwan/wwan_core.c
@@ -47,6 +47,7 @@ static struct dentry *wwan_debugfs_dir;
 /* WWAN port flags */
 #define WWAN_PORT_TX_OFF	0
 #define WWAN_PORT_EXCLUSIVE	1
+#define WWAN_PORT_READY		2
 
 /**
  * struct wwan_device - The structure that defines a WWAN device
@@ -476,6 +477,9 @@ static int wwan_port_register_wwan(struct wwan_port *port)
 	mutex_lock(&wwan_register_lock);
 
 	__wwan_port_dev_assign_name(port, namefmt);
+
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&port->dev, true);
 	err = device_add(&port->dev);
 
 	mutex_unlock(&wwan_register_lock);
@@ -587,6 +591,9 @@ static int wwan_port_register_gnss(struct wwan_port *port)
 
 	port->gnss = gdev;
 
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&gdev->dev, true);
+
 	err = gnss_register_device(gdev);
 	if (err) {
 		gnss_put_device(gdev);
@@ -683,6 +690,26 @@ struct wwan_port *wwan_create_port(struct device *parent,
 }
 EXPORT_SYMBOL_GPL(wwan_create_port);
 
+void wwan_port_set_ready(struct wwan_port *port)
+{
+	struct device *dev;
+
+	scoped_guard(mutex, &port->ops_lock) {
+		if (test_and_set_bit(WWAN_PORT_READY, &port->flags))
+			return;
+	}
+
+	if (port->type == WWAN_PORT_NMEA)
+		dev = &port->gnss->dev;
+	else
+		dev = &port->dev;
+
+	/* announce port device availability */
+	dev_set_uevent_suppress(dev, false);
+	kobject_uevent(&dev->kobj, KOBJ_ADD);
+}
+EXPORT_SYMBOL_GPL(wwan_port_set_ready);
+
 /* Raise DTR/RTS when an AT port is first opened, as a TTY does on open.
  * Unlike a TTY the termios baud rate is not used. Called with ops_lock held.
  */
@@ -785,6 +812,11 @@ static int wwan_port_op_start(struct wwan_port *port)
 		goto out_unlock;
 	}
 
+	if (!test_bit(WWAN_PORT_READY, &port->flags)) {
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
+
 	if (test_bit(WWAN_PORT_EXCLUSIVE, &port->flags) &&
 	    !capable(CAP_SYS_ADMIN)) {
 		ret = -EBUSY;
diff --git a/drivers/net/wwan/wwan_hwsim.c b/drivers/net/wwan/wwan_hwsim.c
index 34eea3edc824..92743964d8df 100644
--- a/drivers/net/wwan/wwan_hwsim.c
+++ b/drivers/net/wwan/wwan_hwsim.c
@@ -340,6 +340,8 @@ static struct wwan_hwsim_port *wwan_hwsim_port_new(struct wwan_hwsim_dev *dev,
 	debugfs_create_file("destroy", 0200, port->debugfs_topdir, port,
 			    &wwan_hwsim_debugfs_portdestroy_fops);
 
+	wwan_port_set_ready(port->wwan);
+
 	return port;
 
 err_free_port:
diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 1745d9f51a1c..0a0241c43a5f 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -946,6 +946,8 @@ static void wdm_wwan_init(struct wdm_device *desc)
 	}
 
 	desc->wwanp = port;
+
+	wwan_port_set_ready(port);
 }
 
 static void wdm_wwan_deinit(struct wdm_device *desc)
diff --git a/include/linux/wwan.h b/include/linux/wwan.h
index 23a8a8ee473d..02a5d00d034a 100644
--- a/include/linux/wwan.h
+++ b/include/linux/wwan.h
@@ -106,6 +106,9 @@ struct wwan_port_caps {
  * drvdata will be placed in the WWAN port device driver data and can be
  * retrieved with wwan_port_get_drvdata().
  *
+ * The port is not announced to user, and cannot be opened, until the caller
+ * marks it ready with wwan_port_set_ready().
+ *
  * This function must be balanced with a call to wwan_remove_port().
  *
  * Returns: a valid pointer to wwan_port on success or PTR_ERR on failure
@@ -116,6 +119,17 @@ struct wwan_port *wwan_create_port(struct device *parent,
 				   struct wwan_port_caps *caps,
 				   void *drvdata);
 
+/**
+ * wwan_port_set_ready - Allow user to use a WWAN port
+ * @port: WWAN port created with wwan_create_port()
+ *
+ * Announce the port to user and allow it to be opened. Before this call,
+ * opening the port fails with -EAGAIN. The port ops can be called as soon as
+ * this function is called, so the caller must be done setting up anything
+ * they use.
+ */
+void wwan_port_set_ready(struct wwan_port *port);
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

