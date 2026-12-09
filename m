Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833451;
	b=N3Gd6h7whXlbYq7VkyJ7UOwmJvToqYC4jf+I461y/cu00Sr83PCYigXIaSLskWcGNUSS
	 5bspeUuSJOu1pSF7SPDKqranYyMOGFl0S39PTLcKjY0ADuBOMwotFB6QpKuSvudBOTIHQ
	 f+sAC77SU5nrQc4hN7PKVvRpEnP0ZG5qT45pGMAKnoOBx9A5h5EaVea2YwT8WLm+ioBv5
	 YyQuFGOPzImFmiKHOzgrVbbodA/LEinkBV8XdOTR6QZ8eZx/+Ggzmk2oPkatIhwxh7UGZ
	 Ai16n6cYTVMeUffMMHXdWvFiFabVedfOhBGAitXUtbUQCpmRz8glvItqm1VAN7NowOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
	b=2MqGp4fXViJMkknUMh6LJLFBsFV3S8t83qPrB7wEWSeQtIQcy04EMpaa/8TxeqSysa1u
	 l+PvahcvBAYgxYn0IqXod28jHRR4amEJNmTVFpL5cgbVTzeNd8zTmEdcKhw86dYmOwwE/
	 IDcrZ5XJ5ygsfm/IX1q/IDhd682LTGs/S7Yo9F6YbSnkZJUR7dE87ZNzErVQ2SjjyKy1h
	 a1haKNy0cQV8s+ynMjwX2Qyo/x7q8qvZoz7umFpcvCR8Qyu/kZ9N7LdkykrCr32bZFkk0
	 FhZg1LPnEbCpjMmMiT4xH47S5fLC49jPNvDYiEn4AhCyApXtPaksDnK0M11zWXWcoow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T2Eiv/fY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXnmO6ma;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB67606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2Eiv/fY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXnmO6ma
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EIBG9931598
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 16:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MDIGrUfdBHv+iOi4+S7/l6
	exkGFBuFJxG4Ri8BxXBQk=; b=T2Eiv/fYw7ynYAFjkXjWj6yt0TRag0uLnmjnPz
	dWDzP2VpqY9RTXZ3pNGIILubSY/GKGAN9BNc5AGvABq4S9u7u0XZcOUbXHua1rmb
	ScZByRfdFK+d3IU1ANBvfN4p1Qd+ygDrK6yXjPTf/f+fwHbAo6NzKwbjQnINQ3mh
	LYIlsNHdqWiNTXj1qstNuYWd34fRYfApFA8Mea8qvB20xF9GycNvvSjsBw2m1Z5k
	WwLF6MMTBB8VVcZw1JnBE5wBVArvq6F2Zdv74oN272RK06081o+/rfYrmT+T1L66
	gCEPThdNtq0/R31sJ5NfdPDZmPZFQ4iSOeTHCf198tiJAUeA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr8g5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:24:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1081474a91.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833449; x=1797438249; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
        b=XXnmO6maCC1b+F9BNW9/SvjagkvKmPnTLpqY7PSBX3LTPm+ZwPl6rdzqVLaPRlwcPv
         WvAimx4adRSJ/qM7/tcOehVSW21O/aBrG8NKnHWug2cj54T7DBB6DPQqxDacrXZQF+yk
         xdV1yq2SCpEO+33w0/OVald/pFFzC9F5iF2NQ5uBsxSW/7mo4jY2QqT537rrWT4jRZN+
         QxRtfX+1E+WBbVtfkA8xq44eFev3n6CTUmUZzN6dhV09syBPXXa74/QaHILIjksYF4R2
         Uymh9S5vUaBG7Hn1A1OuvWVahcaYzTVlpyI/qrUbEVis48sFYIWGhmxiwI1t1jLCA+Am
         t18Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833449; x=1797438249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
        b=cLz5nR/0L5eXkQLN/2aXELJum6jnyjN/rfb7+LnaXeUWgLizgGwf0v+1YJ3Tuwqdzg
         oJ8TZwgiM+o+UTwua0ZoriBNV4Oil9gGD/QfU1mj3UHHwpRXSq2cbanXWUmIy9rgcV97
         8/AprE3v0pKNBejuRcmK3Q9zf0zYDx/A438SSJCeG3fmYd89DLnLXQ/YBJ1ijSSDXlzo
         JvsuQp4PMz8Pom7Rx3z1DnT12q1uByrNdTNLiNuaiBJJilpic7IPrtdjuvcv3of4u5IG
         4lm3okx9Q9pDH4sfJEPNAqiq415Db8BOc150xk/BByXqK0/y6KlaOjLNkhI9A0++rhQZ
         eSRA==
X-Forwarded-Encrypted: i=1; AL+hErFTzGCZe4/3pslT8Sh8MnvJYbPs8IjWCm3MrDu3JTFo6Qb6sDfp74Ma9Twjr5QxZujN15aeLu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpzxJZbwhR0NBFx1uyLbqwkUGbpDcIge/g8fE65nJY6ofov0sq
	31glQN7oYNgA/lC3gEvSSEofoa6QgZGyGNr8EVnI/bmQOEqq+KEZ0R78ronOFJp8lX4eZTU+cWn
	tdFrLNkCX98uGx0SKQmf6NDcoaI2UWaiYAGcx02HJ44E/FbDinAK/WdM9Nxw=
X-Gm-Gg: AZFdTZf0N3Ps8bzApab3ImfbIeAXV8isZc2nPBvgKlcoXLxDwtTvefsphCAp9K24eAo
	drUsmqiH0CmxomA3Lc0bJMWziaxbiCAo7tLSpSLnQci0CLpXXzPxnrsVkU723n3xpvLJZyUzX0M
	7EjVMJwmWLefifbTUXM3x5DxX7NDQ7WKM7iDG4O2JqOB74D0hoU26ocAD9qOPwDy77nv4aXqTOO
	ertXB9Y2RtJpquRotDqaG9IFhOECDX5omCBKcEUuoTFzSrWU/sk1Fv87iTkrhOCILwbEHeSV6AC
	Rhn/NVvC7sbHIvuGfWs1ozTYL+NjAcluHJyVvwpm0w9ZLfP1Ldazo8ypjlJWC3CHjzOACkbupTw
	gUGKD3ln520wgrX7HJOpEes3x7zgStub/ZehQy/yc61mtaXc8pcGsN0BRUkBGF1l6P5UOXPTZ3p
	VR32gazrh8IR0U9xY3ZK939TFb1jKtw+mZSRJof/3SVLAAuA==
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr3892602a91.66.1796833449264;
        Wed, 09 Dec 2026 08:24:09 -0800 (PST)
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr3892571a91.66.1796833448656;
        Wed, 09 Dec 2026 08:24:08 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884c7a8efsm2707882a91.10.2026.12.09.08.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:24:08 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 00:23:39 +0800
Subject: [PATCH] crypto: qce: Preserve negative destination SG errors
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
Message-Id: <20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIuAGWsC/zXOQQqDMBCF4atI1h0aQ2tpr1JcxORVs2iiMyqCe
 PdGscsf3nzMqgQcIOpVrIoxBwkp5igvhXKdjS0o+NzKaFOVRj9pcCBpCcwxEW7O6+puHmicyic
 94xOWg3vXuRsroIZtdN2OuOSxXHdh6mVk2C8di9nQ3z8VxjDlX8aT2rYf1Hu6cakAAAA=
X-Change-ID: 20261209-qce-sg-errno-e4cd06527ebc
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
        LABBE Corentin <clabbe.montjoie@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796833445; l=2898;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=x1V5Cplgk6oM54584rAoHfzRqOxdGuU7nXYJ1b/zeUY=;
 b=Ep2x8s3RloSsn/UCyKPs+Vvm7+ry4NwRzCzthfHj1r4h3xiymQixaC2Djqw4sgBrlL3g5tp3M
 jphQNUr9RjUCBFtH/+kgFOj2vubd9VVhqRWRUifyrXrTEFn7FawYBjp
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: umXxIaDyAocxv4RGiPMqiLXSkXmBfjPx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX8o068QJ3P5Zt
 ZH41/1bZkgl4m5X3+qpgDfJHm4K8fg/q2dcE81kHKhCOcjzdBR+tPMG3LdJ++XcKsoaYCK0XtYa
 4fUtGfJlod81d5QHrnMKq7TU3V2naZI=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1980a9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JFnM3iXa2wOsvS8eYykA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: umXxIaDyAocxv4RGiPMqiLXSkXmBfjPx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX4HYmjutibb4A
 J/gp/oytKThuxivjW3ft6FkhIYglv3vnGQQBXm0DQZNov68pwrFbQezohrAa9oO8yIyM+AQjzSN
 2E9ztFcS3YL9sOP95MxK/3hGsFgnzhgeEsBQOF6yVOx/iV+UFFuR4JT7viitcY7utAMgBI2pYWz
 GBiZIOb0neBBL4mIYPzH3ij7AqjvH4+mLV3YoSfEBwYYCq5nZeCkgTOFSE2d0+U2J3AUGO/sBnb
 eAQxKDYrQee1bYbosQ7FIU6VLjY28KvXx7npD8oIFiAnGTFj/J8/4ha4omD0zLjVRXRYbvMUSqk
 wju1mjMeP8vUTZg+BgONE9N+GBrogSCPv8vUzvYLlSpUBvOAgQOtlQv/yqhkXbU0RI6oRedQgHR
 fRm5RGttCl2YPCrortlTUBcJzYI1WAUD+OLpnIPC/L1g+WcjNwBhazituMhe8RIX2mDEAlN25H+
 kImuW+6dl0RPCOldRWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1011 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090061

sg_nents_for_len() returns -EINVAL when the destination scatterlist
cannot cover req->cryptlen. The skcipher request handler negates this
negative value and returns +EINVAL to its asynchronous caller instead
of reporting a failed request.

Return the negative error unchanged, as the source-list check already
does. This fixes the internal completion status for a short destination;
normal selftest vectors do not exercise this error path.

Prepared with assistance from OpenAI Codex.

Fixes: 4fa9948ca5bf ("crypto: qce - check return value of sg_nents_for_len")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/
Cc: stable@vger.kernel.org # v4.5+
Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
This fixes a pre-existing error path noticed by Sashiko while reviewing
the QCE skcipher DMA-bound patch. When the destination scatterlist does
not cover req->cryptlen, sg_nents_for_len() returns -EINVAL. Negating
that value in the request handler changes the failure into +EINVAL.
Return the error unchanged, as the source coverage check already does.

The error was introduced by 4fa9948ca5bf, first released in v4.5. The
patch includes the corresponding Fixes tag and a stable Cc. It applies
directly to next-20261208, 9506959bd8b3.

Testing:
- Tested on Kaanapali MTP (SM8850 revision 2.0). Probe observed internal
  completion statuses of -22 with the fix and +22 without it. The public
  entry returned -22 in both experiments.
- The standalone patch builds with W=1 on next-20261208 without
  compiler warnings or errors. Checkpatch --strict passes.
- The normal full-selftest vectors passed with and without this error
  path correction, so it is submitted independently of those fixes.

Review report:
https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

OpenAI Codex assisted with the history check, source/error-path review
and message preparation. The prompts requested a standalone correction
of the reviewed errno defect with accurate provenance and testing
claims. Hardware testing was performed by the submitter.
---
 drivers/crypto/qce/skcipher.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 79f764429edc469a4f06319b0113afefc96a5ae1..7e09ef011c1b73d4acf8dfa1affa1b9e55d8263d 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -94,7 +94,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 	if (rctx->dst_nents < 0) {
 		dev_err(qce->dev, "Invalid numbers of dst SG.\n");
-		return -rctx->dst_nents;
+		return rctx->dst_nents;
 	}
 
 	rctx->dst_nents += 1;

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-qce-sg-errno-e4cd06527ebc

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

