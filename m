Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433904;
	b=EP3JFosGsPrKow3d+tYQqaQCEL02T8hFcir2DsrWGVh6qja5m1JCqo8dygzQ9M0Ak6nU
	 wSrnhVFb3vBxqdsOGtmHk2dhKyiwVpO2T022svVflCbo1QMl+h+tjT5u8019QeYjSO0Cg
	 5qPDS8dsReJTCsNU/0dXKAI7v9sqfjx+PSEl4dZwCF2ac4j+aZC60DDX5/9F+5N7BD4xa
	 +lbyKFPO1ViQXk3IA2IRSpg7+6tHtuzdKWwIScxOuRWZplHSzW91V5bOdaB9P+W38wKF6
	 CBUhANqA6afyTsmpmV+d6vkzC53LMBi1JdRB/DwmYi7Po/ghf+90Cvj1vzak6q5TdTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433904;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yos2cub1bViWNzj/0jdhwUWCIu9slZP2SGvule166h8=;
	b=FSCEWJyejv10HKFSfCojqgHs1Lck5q2Qq0WqpVyE4B90LgnSFVrFymQYEd+TNBtKwR9m
	 YAEogWQpAWdqIp2d2OVew3Vn8dLLnnRC1VJQVbUOaj4XnAFDu0h/pT50XNR8mQKZQef6N
	 eFrsK7c1xx7vvgKOPV4bc1yHLTfijdQ3RD69UFlhMSTWIgwznwZPO+7AEnM98j9LcbHeO
	 I/uD6kKndw8yYE12Dqc8H9JGbNt7QMgZSUZjNQ7uM1tgB2tEyDltDbQ6o9w9xpt57qJUY
	 kByEJ5mSnoTtxecUJRiMzUhfp+asyu8BxhNY1+3sKvJRkcG230dNNhhZOjBHtmLO5kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X2PJYXha;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D560606A32F;
	Sat,  5 Dec 2026 01:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D560606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X2PJYXha
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yo
	s2cub1bViWNzj/0jdhwUWCIu9slZP2SGvule166h8=; b=X2PJYXhaO0UfHHcZYA
	xA+6M05iPBmbpA5/L72wNX5vx1av5XYJjJ38XT9Std+jzrPjiCk8Qq77e4YMwoS6
	P6e+UAdntmBXaQQykMQ2qI4VOwHQfZIDb1wh2QkPUieyAee9O8FO9SuXFJmLKF00
	lTaTdxIq5BtXXuKJBCX83fQ+U=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXtiPZZxNrJd4IMg--.15719S2;
	Sat, 05 Dec 2026 09:24:42 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Cc: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] media: venus: venc: avoid modulo by zero when computing B-frames
Date: Sat,  5 Dec 2026 09:24:40 +0800
Message-ID: <20261205012440.140-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wDXtiPZZxNrJd4IMg--.15719S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4fuF4UAF4kuFy8AFWkZwb_yoW8AryDpr
	WIkrZavF1rJF4Yqa4kAw1kGF93C3sYqay5Gr9F9w1Sy3sxJa4Sg3Wjq3y5Cr9rJFn3Zw17
	XrWavr9IgF4Yg3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zN4EiUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hqv7WsTZ9rcXgAA3x

venc_calc_bpframes() computes half = (gop_size - 1) >> 1, then starts
b = p = half and runs

	for (; b <= gop_size - 1; b++, p--) {
		if (b % p)
			...

p decreases by one per iteration while b increases.  For small GOP sizes
p reaches 0 before the loop bound is hit, so b % p becomes b % 0 and the
kernel raises a divide error.  This happens for gop_size 1..6 (e.g. gop 3
with conseq_b >= 2: b=1,p=1 passes, then b=2,p=0 -> 2 % 0).  Both
V4L2_CID_MPEG_VIDEO_GOP_SIZE (0..65535) and
V4L2_CID_MPEG_VIDEO_B_FRAMES (0..4) are user controls, so userspace can
trigger it through the V4L2 control API.

Stop the loop once p reaches 0; no valid B/P split can have p == 0, and
the existing !found path then rejects the configuration.

Fixes: 8fc58186bb41 ("media: venus: venc: set correctly GOP size and number of B-frames")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/media/platform/qcom/venus/venc_ctrls.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/venc_ctrls.c b/drivers/media/platform/qcom/venus/venc_ctrls.c
index 4d36c44..49f3d62 100644
--- a/drivers/media/platform/qcom/venus/venc_ctrls.c
+++ b/drivers/media/platform/qcom/venus/venc_ctrls.c
@@ -40,7 +40,13 @@ static int venc_calc_bpframes(u32 gop_size, u32 conseq_b, u32 *bf, u32 *pf)
 
 	b = p = half;
 
-	for (; b <= gop_size - 1; b++, p--) {
+	/*
+	 * p starts at half and decreases by one each iteration.  For small GOP
+	 * sizes it reaches 0 while b <= gop_size - 1, and the modulo below would
+	 * then be b % 0.  Stop the loop before that; a layout that needs p == 0
+	 * cannot be satisfied anyway and is rejected below.
+	 */
+	for (; b <= gop_size - 1 && p; b++, p--) {
 		if (b % p)
 			continue;
 
-- 
2.53.0

