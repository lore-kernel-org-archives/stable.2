Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587899;
	b=1RKSxLp/BkdduWiwGYp8QhHxvbhj0jBfGFgqr/MoGm5KFhG7aNzHy15YZYv2sYK093q9
	 Yoc0L9x2qa4rUiM5j6priw3DquIRHjjMBt26fkezyANyxJlRuMaq/zaFdT6PR8w1OKzrN
	 TlTy5cuDTGi/jbD20uCEtzKvWNM3WMOGmZfslZYP931nVV67j1rr6andQds2rUv78kz0P
	 PLvvMyx2ZACnfpmaoRbuQkqvFWi6w8Gk3VwEEgUs0snjghfpCkb7BpN5YMseWFEe3soFm
	 yxkyT6jS/V8UWpIM6EKpplyA3mMf7m06ASbPKUkkCVlvFRRiQp/7abra4MCfbYv3p9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a25C9e6egg5rURQcQCb2t0ovmrfJ9wonAKgvjsVf544=;
	b=tDFIjlmoANXOrNgfT6rOF3AJkkI/6tSzig61hfEijkLGDjvnRJZH4S4Ci4fSIcQOy5NE
	 yL28lzH2XWXfYV3yCJvcOV50L8wczF3Xj0RWN7wxX5QfuEoAAFy6SUtOK8SBjYEbp6Wv6
	 pHoO7TLNbycT1OCG/TKoq5rMnuZxBfEI8Vz6lnoR2fbvjuLw99HPYewJOG6kPvm3Uqo/8
	 wqC4smtQ9p1LSLwJDHXoIb/4RL2+IeIwhi4FVkPMWFX3IlMOnt1M7xLgv2iGKo3GqcTam
	 HapV8jk5KONhbJnghuOPJLXHgUD21/qQtkQLxUFMwXZi21gzfPLS9FsDNU9xrfhLr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agGIRsIU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AyH/ohCz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94530606A33F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94530606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agGIRsIU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AyH/ohCz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q68X479389
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a25C9e6egg5rURQcQCb2t0ovmrfJ9wonAKgvjsVf544=; b=agGIRsIUrbfqs48E
	X9qe8k+C7rmYEgymw0ycnXXYZt7JjkjFZW5JQfH7j2sA097IBGFiwRNZnPu8/oW7
	6LsggPFYJEgEv1oFYimLuZDHcQb4Op0d3fXXWBXpzkATTWyw36pgztj9nOpvpoOE
	cg8QDiwDPE24jq7lRbp21PZyGCl4gUpJE1AwfvL8i4DNH9/m0CBiwv3fneIOBUWB
	8aUCgzB4vqkQFikrJtDFwD8ZG9oTpnqZfgeLBn2q3brkwZRuGwvegXoDRFMIQfDh
	wzscyhYuYvYdFeMUxtxLVIrkpSK+bOR3E3Sp8eJLZDhnkokRLDKnR4/82a5u7ryP
	Fjuzmw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb35b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso276539385a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587897; x=1798192697; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a25C9e6egg5rURQcQCb2t0ovmrfJ9wonAKgvjsVf544=;
        b=AyH/ohCz7cRUwzNM6O78lWFngX8jbnH9bITPokLIXCyqKYl5+pz6F0CbXndGZ+r2Q4
         lLIEGUh220SasideF6fZnGRzAFZgTzRYprNndxVdP4bWLUTBWNO1Ap1nOLE5ujy8pj0R
         7J7JLDnQBBpE9hzAL2aSzY5Ke0naGVVbktMlA5PYq/N1aszvA43VsWZQF4ReD2wDLqgn
         sv73QL3jRizI2tLIJi7MHEyl8OrrrCSI6h5uth77uQXP7IK5z1MH1dCggeH59iMfX+8j
         eN2ugu8jmJMTB85InhA1Jf8d5NwJGXLfksqgdl1xbCGbwY+iN4Cpnxpdv+ddyLmdRP52
         8eAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587897; x=1798192697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a25C9e6egg5rURQcQCb2t0ovmrfJ9wonAKgvjsVf544=;
        b=twS/efX5Rgpr0m8zZzgxK/OjCYQj2utWBMJ4+L01kqcXylE/yZ9QN2/KJMY9zbQlHb
         6ie9Bg8Xo4mgljqKYDgN5QYh9VvpGhqJfoFmj25cHebrU7Zo6rfG4f9U4AsrZEIMyj20
         wH6I4ck8Pxetg8LEWuc122bhUJix/OmlSc7DIZVrdmNsV4jhIQA6FHWTWTSM9RxyAiAD
         a/P9Huu1OipKqMHSwKWqHVv2GSjdScRnF+yo/SXdIuCFSl5P1+bjOvlWvAk5x+PL+D4d
         /pR2aXVxbWylQgNSJh6x98/io1W2yNNqcchPWQg8x4Jlb1Tptu0/M4WutrwxlSwPNq2D
         1gTQ==
X-Forwarded-Encrypted: i=1; AL+hErE/X2iwVnrvhEmWu+41vdGFUbBlNmNzVOhipWsFacnwEXHiPWcgj4BhSS3lfpdnp7kuLI/BfEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYu0ny+bh3wiyu0qVgFoiNw4lRJ7tdONoR7H7w9WLBWj7suB7N
	XokQYuaLkQye7kyRN8LkKdyWoOLPSNi+yCFEpGFFW+3hYI6Mp7L+8YouTpQklHKWc0pWMrRCCNU
	oTqVKQIrwUkeeYT6O6dD9ADb6rikJvgL6CtzxDKsmSccXM6yoGTn7KxK912TZ8w0yQWM=
X-Gm-Gg: AZFdTZd7xEKw8lAO8TE4L60GE7+Jv7+yXx73H2dOEp80m4EJIzrdZq6vr39kiHr8oxK
	/5pW2sLxXDNmmBZHXppE7XuZAZV2ZE5NMfJyUPzf2BtLrv0xwW37nzx/uj1E0nB7UQBHsnObLkZ
	cKj2+qhCVbt6XBBJ6kAG9/7iX6h2H1UiLA6WpzFQH8LoXwyyGNBOzryxkL0870iqSuLCbgcZw5b
	JI2qF5nbEIKl/mwaTxR71qnGSfFD0b65pkDE7fm/QCFZTieG2IQ1QLgmLRwcERygG97rm9IDXyM
	z9U/gMN9R6DlC8ZkJzDlhhw+dC1B5eZSs0RFuKb8KWDPKdkObXu0tIWH/DI/PnEP/vGzHwkNO/J
	8p+OesaOQNFtZj8d3EbrVw0HnN+jnFEYv1BvAQkRth6jMugak8sMZ6dVjb2TwrZ9NOQ8MtoPw2m
	MJDzaHM2I35n1J
X-Received: by 2002:a05:620a:a194:20b0:93f:3e45:a419 with SMTP id af79cd13be357-9504dec55f8mr238794385a.38.1797587896619;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:93f:3e45:a419 with SMTP id af79cd13be357-9504dec55f8mr238790885a.38.1797587896073;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm7349222f8f.12.2026.12.18.01.58.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:09 +0100
Subject: [PATCH v3 2/2] misc: fastrpc: pin the module while a device file
 is open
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
Message-Id: <20261218-fastrpc-uaf-v3-2-9715b602b5fd@oss.qualcomm.com>
References: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
In-Reply-To: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1091;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ci56gh00dIcxLZFQvJldnebvV+pKcXknVbu41RzY4/Y=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQOyuwOXvqfgwW6KFHcE/16D7cU4IiXlSgSR8
 oaPtis0zkiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUDsgAKCRAFnS7L/zaE
 w7ZeEACtzrLjmR+lN/ZV0mD6B+9Frzujf9E0ccUfsntNbmoPyyxvqF5xdYR5qp6kWYLEOT+5QBf
 y1ExmxTF6hhZBPo0g4K2xlIEjswI6lPZERe9rT2s9Q70epaH/NF/UUVHUEjT6akXY30ZKvBYOtp
 jfgg9GmEY/v5YJAhPShEl1eBmwCnhKdKj6eP4WdgOMVvqGLEmMMYSgBsiM17bXgA9clk1eR9+Lj
 kpVh6nTC5aNQbGyULSCcPx66y2SWzBQTss6BpslW912xU8U6Cy+Z5G63O9IE094VcYNfLuPmG+5
 F2I+2imNXwKYHwNfCPrSwbi15vHMd4ZBO68jmVwymsif/+yJJcFRJrf4Gch1i5U5NZ8EmaeSaR5
 6RgNXa2OX9PuQG8fk2bNBZ0R4Q1Mvd4kTJgmsuZYT5R8zdhwqYj0OgCEFVmPC9S2ciJJjPew0YB
 czTT6yOKCjIsSpmNCNG//x076XNuqYakdAs70CKq9kU7IF0ilU9O1XBk2K5EvowBamvtsDCX8yf
 BjW/jOEUOVnDo3mNn4U5jvG63dszRPZUSL157hGO3Z8aIm5Ylea/vnlacqxLY6lKmiYDHpot9pw
 UEjdj3hKK/axBnIkmy7KnX/MSjEMY0NDbqQMg/VU+C7D+nkBAAJ4fJ+Ybra6XhcACtJ/l7sESMp
 n/+FK4tnqM7g38w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX0QiiLrUGjJVM
 bfkl7yP8lSzX/C8D04XLLe5W1ahp+GYrS7CCjaXsE/o37EOzDrC/UZ7Pfll3WyxI7rOoTsDJHN8
 29IayxvvdzYg2lVeE351vXlz6gNScmwY4K40RDvXP2Reta8fT52QGlTVB2oJ88OE4rClveaSlWV
 A+9rY7mkcgI2eyVqjiQhCx6HAkPEZQC7IwQ3BYIhQY3AamPWpwALnxOcRazNQoFFVQ0IUi5SWn7
 Nkw+Z8r4DixC8CseWz5vP1NFG5eBr8GAmBYJFb6FEyUzr9TPMDGsbcFgABanVAnQqt4xcWu6v/H
 USYsJJuzEHY3p/t9WWlnpdZDyg2D3SIqg9due6tPGcHvfsFp1jJRZx9lIZ1uf+UxvAD8fTA5nFa
 SCP85mwZF0dw3EU6IAbumVT48KSoShyJ7N7ISjBLXmYZQRXcbAmptu2JulMyFpus3aESrOzi6f8
 XJXTohVmAWDqW9VxJ2A==
X-Proofpoint-ORIG-GUID: 8EbcFue3axuDdLCskXH1mgfmLUqq_9NV
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2503b9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=w2FnJ8ulBEEaZohKi74A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/WyZfzMNvv2k
 I+kOy3KyduSANaO9VSMNqn7H80DDrYDaiwfwlWPdS9Fj8emGEaPryQZrW5hIzkyYLPMJ7sHvBol
 XVK5HuVl8zufneNjUGNH+hjmO5R6WNw=
X-Proofpoint-GUID: 8EbcFue3axuDdLCskXH1mgfmLUqq_9NV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

fastrpc_fops doesn't set .owner, so misc_open() doesn't take a module
reference for an open fastrpc file. The module can then be unloaded
while a user still holds the file and its buffers, and the final close
runs fastrpc_device_release() from freed module text.

Set the owner of the file operations.

Cc: stable@vger.kernel.org
Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 8b3529ca7b023bb89069e065b7db45c273fae7cd..da13f7b7721a9a9a672e0d06a7d1b0290643a8e4 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2449,6 +2449,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

-- 
2.47.3

