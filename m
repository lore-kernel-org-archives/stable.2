Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798629865;
	b=sF5w0XOaPHq3nK9x8tATuUkwT78tsd+dMGCoNnxsP3H3Mt3itca7ZMJYmHgRiyWtJeC+
	 r9EUraAhnAG1qWWsE1gyeTpqm8tPspk9QwjDEl8grtBBpb64DhCuFcD2BYtCQiqK681qS
	 d4LMwjouVkDQcpMqu5YqBs5kYq/DhA0Exp9co0AumGOLygmxnO05+5qqFctvmehWmUTLb
	 /aJ2ATrfRKWVE//HWWINFyMvVeYcjyXFjARPm/DogdkjN4RcMnEO1NNXTYjPAZ4XkwUba
	 TQh37Qn40OB51JyQY4ui5friwfAfwEOAQBRsyXYgtXQAoUx7Tqb4P/pPJ+8R17jE00w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629865;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wUO9laZZid3oHmcHGfUNxd2TPXZGniH8f/4EZO//d9Y=;
	b=Iazrj0O0x959WTcZ9m9q1QnMZc1GCIvgpd1ANNRnL+dTj2r/KF2ORXAGy55WEH/drxdJ
	 EjEPsXaetlj6jD6QKdihjN0sJ7gtJy27LhUxKUphDiu8LQ2A8lrhw6BJPCmiy8iWQpifC
	 i6jgvzcgPAXGJatI28N4oJnsG7TXNSY1fZyRLigXVgK9WzXkhdFBwfFbJVIFjDLHjqF/q
	 uoHKCETFAaeZeU4lP+nJXOuDzmAMFIIFDeG6Ysa7LV6DHphDvpH/De2j97QrP+5p77n1w
	 A98zweDAhwKH9FJMJl+SGftNSkfPJVl9TH/10vro6QdPW/RO/ce3igZfZAHOHtE702Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRREvK3L;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE98606A68B;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRREvK3L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798629864;
	b=3IsSkEzIak+4KespBCGeqCUa3D5GQEhKA7tnfpKyKjS4UEV+ZWbAcKRdJmb7SxBeJuQZ
	 jDQV4EgtP8UAsCT8NJTMJyKR0Sj43pvs2OQORudhVDO4Bu2IwZ/5jtsiYgJXFQY4U9u0d
	 5sF3Y9f14owi4QaNeTE8BSX5u5AGu7nJXZjqJG9zADiXih2nKfdXxEbGuIOxMFIlYY3f1
	 5Z+MFivw7HeOCUsqIhP8+tvw6m4beB9lLVMGGKuVuhP66ioATiHnSBK/Ri1eXEU9W2sIW
	 lLXdBNCxzwDiNSv0NofoZxz12ghGlLsHqa6P7kW473Q7dL5UtvunwYwPOPmPN1MEDjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629864;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wUO9laZZid3oHmcHGfUNxd2TPXZGniH8f/4EZO//d9Y=;
	b=lrX8hTnrQyLTuw3vchOSpotMqA97IKH4QS4ZHHjy2umsjYexGZsYxBAlNPqL/Ca2FJwd
	 Aq3CRWO1TSGggPy7J9Qml1odjmWFSMDpjj9NfM1pkF/xESsFU02WRe46SbX1dMlNxMwN9
	 PsVzSlWTfs7eCkCMFKmsMa0+eF4eACIUBPwTQVuF9uuYeqbTbuPdCtmlkUncUdA9bjpFP
	 m0cYL5GbuK5gS3jAEwZ5GPfOAXq7FKcKbAvWpNvxoCLGE+1/ThMRd9Gwpgt1inI6sFRXF
	 9eCAe6Sdh+vW1BMqIfyrxBymcQNpLwAn8tnziN7jlTt38W2srLobn6Mx5vG/D6eBkpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C39191F000DA;
	Wed, 30 Dec 2026 11:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629864;
	bh=wUO9laZZid3oHmcHGfUNxd2TPXZGniH8f/4EZO//d9Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BRREvK3LKa6FadjsDDYuWBcp1C+enO7OQyGBHibCGF/EkCtUgIMYoC+VWfdymt1F1
	 Ifv62JltF/GWU0myviNTrPNKSADnidX4tqK880pRvpki+zTFy/kHxXmN+K8YU1M6nn
	 SDHoPn/LuqV7ZscZ7ySv9rSw8wEZk2oPk1/wci4iQ6rWfRXY9HRzGj9gRJkWyimGu9
	 KGMb6sKIABKO+MbFGx88OCmxRsNYjZ5MBQsrzZsIiS01u+ENcz6VSPHT8tqYCRlHrU
	 1YhfI+hhjCdt3SdWUF1ZkqjNiwoCkaaEO5vF1CDh18Z+2ndgDXRSZdWH8GgUhKHRcD
	 yQqIZReurW9AA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C40158ABA;
	Wed, 30 Dec 2026 11:24:23 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Wed, 30 Dec 2026 12:24:22 +0100
Subject: [PATCH v3 1/5] media: iris: return a LAST buffer for every decoder
 drain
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
Message-Id: <20261230-iris-gen1-seq-unchanged-v3-1-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Alexandre Rapaille <alexandre@rapaille.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798629862; l=1221;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=33JKx3BnboREpMYDPBUWyFv1QOCmUXrxPDIDvriolnI=;
 b=60jqHxUTNcTSbUitdXpEzb7D9/cX/rj5RdsXzXI/23GCBHoR+v63Jv4E3I7xGUfFzAg9fY0cg
 7/dOftRD42aC4TOh5iEwAA5mpSqhx2AJXUbtfF/QXvJ/y2zXssRzTya
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

When a client resumes with V4L2_DEC_CMD_START and drains again, the Gen1
firmware reports that it is done, but the driver doesn't set
V4L2_BUF_FLAG_LAST on any buffer. The client never gets a LAST buffer
and waits for one forever.

The driver still remembers the LAST buffer of the first drain in
last_buffer_dequeued. Clear it in iris_vdec_start_cmd(), as the encoder
already does.

Gen2 shares this function. There the firmware marks the LAST buffer
itself, and drains keep working.

Fixes: f15cb8652b4f ("media: iris: Improve last flag handling")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb..cd8ed15dc3ca 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -534,6 +534,8 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 		return -EBUSY;
 	}
 
+	inst->last_buffer_dequeued = false;
+
 	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
 }
 

-- 
2.43.0


