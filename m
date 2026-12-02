Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202944;
	b=bvhe6P5DFl41Fr8dNTxlUgPcQlDhupPiL6g/BaS9BTgqOiKFjLK8dHbo/Z0z3GgMhHBb
	 z14UzUMw7QJryBvLKQi2FxCOvLfWp/LWy9R/iymyf8hkfObISsBlIseKFqOvUnCKZNgjC
	 Fm8yTcNUO09+fmiS0KLHQrinw0J7GlbHi8Xlg6SfHffEKLhTPUxh7O6PV+XdIIb3anGDR
	 YNYSzIfxbLdigdadQRNuUcXfXogt0RAb3IcYUcr5EWVDx+Rv2pap5amHNVZI4etDGyaot
	 t7BXP7woKD/SytCfujdFN58pkcm6A64K8440EwnKGKTYNXJ9LfeDawHCxPml6Y4CStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SjN96jSAsNxXE4cky/LMMl9Y0qpP3nBym5qITsfRQ9M=;
	b=T+fGtTE8ehZEcHRLD6tllYBOM+QR6UuuIRnc6U9jlaVr0Xk8dFXBGg0k+5tOQYbs7kSJ
	 SbqPH8js9F62vMzRyvMFk7oPKx8UqkmyIG66HOxAO/B64T1gPg2V14mXhNS6rFM6fYxqr
	 Ll7aWugw1WUrhnjTGmGRbCL3MkA7e56ANkoNK4BMRxqovxGtcQA9KpBUkQkfRhRzYF5k8
	 fVmMPJF6D/KHBD9ltI7NAnzwYrgVU023Pjw2QhkyE9Pbg+X15Lv00uDakTxzbVj8/MJuq
	 ZcfkbFBDOwb3+WNDxbHcuuIRIoT4WnXbju38sbIySIqfkbjxK3YX3DEzGVMX5FCOR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gj7YOQ27;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZW6+ZDJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1497606A336
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 09:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1497606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gj7YOQ27;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZW6+ZDJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8F43576314
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 09:15:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SjN96jSAsNxXE4cky/LMMl9Y0qpP3nBym5qITsfRQ9M=; b=Gj7YOQ27zAojpVUE
	W5F1ijcqk0LhQEULyS7bt+dJTj+D/VQAlxxJb2KeiHP9oXbOLxqyLnoAMLhp/WTa
	DoJ7sy02gDxkDvBvTJOdvvYCWs44QMt/qnfivdB11nrjj4INSWlSKrFSKYUSIyeO
	q6p8Jnuje7tVgBdpJx3+rwFVPbIq23B9IAs0QQJOX0yXjtpkaUGAuvgDBkGHMLoZ
	A31aBfbY/pTGEtqWK0BaJyoaoswl3CGcIoclTbNbIeo5KyVTQOR9A9R/yF5jv1mc
	Rwjc7391Ljhji2dZJEM8gUIWI2eQTejIjhDws0aQd7glN0KhVtJwmJOvJfuK+3Mf
	2qYMzA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj34vx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 09:15:43 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b592e9841bso12921379c88.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 01:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202943; x=1796807743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SjN96jSAsNxXE4cky/LMMl9Y0qpP3nBym5qITsfRQ9M=;
        b=TZW6+ZDJoVo0fs0ofNHd9v+8CevHKMkbYK0zMnD1xLaaEHb86d2bgk1tJkxL2hPG3s
         dykO7CzGA4HA1u4s5Na/Ttt8pJAZeZNqX1HHZSksKf4q7RQugX2V6TeBPyhGmRH4iFN3
         W8UW1YzlSA2jMUAvpNzPfdRwuEaYZGOfHyV33s3ERPhHuQKjcwhHfKzKIXlbqf8Gq9R8
         JCzpNn80NsFJ2Oao0qwFyC5NncEGuSSg0H0a0JXNkyNSA9nnkzU2ntgIxryL9OsxuNn/
         CN72p70+8ytHXr2V2l+mHLjLEomJGt02DizhZflz1fZ3oYoVu/SqXx6A2TLE24IO2dDa
         KyUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202943; x=1796807743;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SjN96jSAsNxXE4cky/LMMl9Y0qpP3nBym5qITsfRQ9M=;
        b=qdWhtVfAf1A+Sh/nZR3IhhV/5UZ6+EPJesSlWjW6xm31Ae0fUpXQ+s2Chjf1YulwtP
         qlsmHnZE+hGf65RjAAK556+f5RvVsXZAk4P3/DhlsPyKwrf3CX7bqwF85G4/0jKPhJ9k
         eTvUCfm2WiBHPRuOR7NwKChUqm4PtWDWKdOdq/uAyf6ESTY1Vsqi2W2QM8NyDS9VkS9E
         oMryAd5Uy4HM67n9+xbT/9gKmM7xTq10EPeppqlY2Al7KmUB0rUbibi5PEyYBVk/z4Gc
         tkJrzuymjGWbk0Hk88Kuzysk4/G2AOr2sUF3M+4qOzk7dXgcyWBxxeUKC8BSS4d7Vwdd
         qebw==
X-Forwarded-Encrypted: i=1; AL+hErFXyBIHyaj59PNY/F4zQFkqBkJb0LCBBczxFjaPKqtQo8Yz8WUy1z3koXqr/mf8qgXMIzZdTlk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lu97chz4V59iQlub6ekt0cojG2VytX66mB5XP5C/3qMHlSaZB
	NWWMHacssfptZVYIRG7fmgoBnHTlqAZQjnwxGGWHQcQv4FUS+1EfhLOJNPiDaqApvn5c7z1Be2Q
	jIj1viBREVryFW4hB3JZD5gxWXK5N9Muq+KGsDJjX7GNh3xVyM9liR9flHz8=
X-Gm-Gg: AZFdTZdQntXFiX9UCQyfLXJo3t0hk4r/NkhxPoyKg5DBXzuCZb19029qLFBK0e8sDPw
	dPOTE5CIdNNHBDwKMVC7J3dn76ksEMBgPkjCI0XJjuhj6sh3Sw5wjGIa0x0Us9BQagU9WJG+zRV
	UjZF8sFPs24W6oBngOfLVivZaQLbLH66b+509Dycx94R7TftCYeS6ramIG5IsgcliAMDFrikEW4
	PhLFP5NK4SZkb8qMqusnw9nIs7yM72HPiS3Q+OQa9V5gy9JaBj2YD+EkEPXr0eYXZ0c+6DMDVP+
	o6FwY4WaUp4UauNMiHBdB/S/rwoHsy1Wm9JOuuwU1MIwrXG9KmWWr8QtB5ChTSw8/1P+4G5BTX4
	THcwivmeYbL5ainE6jl/iML85DROCO17isOO0gghvlsLcQG1lgRIyIOSNuS9ujSfNG8BZaeL4GA
	uw4dg=
X-Received: by 2002:a05:7022:4181:b0:1b0:4272:4282 with SMTP id a92af1059eb24-1b5568ba440mr58406921c88.17.1796202942429;
        Wed, 02 Dec 2026 01:15:42 -0800 (PST)
X-Received: by 2002:a05:7022:4181:b0:1b0:4272:4282 with SMTP id a92af1059eb24-1b5568ba440mr58406879c88.17.1796202941721;
        Wed, 02 Dec 2026 01:15:41 -0800 (PST)
Received: from [10.204.100.41] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm90377426c88.1.2026.12.02.01.15.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:15:41 -0800 (PST)
Message-ID: <b68de99f-59ac-7658-e9da-393feba3db4b@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:45:35 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: Re: [PATCH v3 4/4] media: iris: Wake up blocked clients when the
 driver is removed
To: bod@kernel.org
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261119-iris-handle-unbind-v3-0-52d467a13907@oss.qualcomm.com>
 <20261119-iris-handle-unbind-v3-4-52d467a13907@oss.qualcomm.com>
 <179604884531.1329975.8372974849481692297.b4-reply@b4>
Content-Language: en-US
In-Reply-To: <179604884531.1329975.8372974849481692297.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fe1bf cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LHJlEBQUgFoFxDsw9BsA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: UfLuS8mtB2e24foumLB6uI9XqjaNXgts
X-Proofpoint-ORIG-GUID: UfLuS8mtB2e24foumLB6uI9XqjaNXgts
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX9D1v43R0AQXg
 c6WKitL6jhoVVqrkC/Kmo3BGpEMYRBoS93rlIqeEJpjP4kTe9xO3xTSZuWy5O7VK7ClyRuBbVt1
 15k3Qnejp7R/FDU2Mr6o0yyCgOulRkI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfXyXNa3MG0ck2B
 lWBObEoyGjucuzt04PGLL4Xtrsuq+m9CKeCBcl7KCA5anKalGQnbsCo6jdcmlA5qNZ+HI/GFnSC
 3IkcBsFzPOJpKWOTnxmLTexjcZM6CFd+QCIqOk1a+wsyAWYrE4tDtHSKGqRiNKxc8d29v94smj5
 eQik3/h27+jAqMcRFohA95WIKWkM8bCRXf+nsWLoEGRZaX018l3SHWpg3C5vkg4I+ULA0RGbt9v
 PyqRZapxBXnOA3rlnqM4E3twPIlGIG5Ge7Nl9z2TtVV5rqYzgTbLxtr2I3oLuydwud3t+tKfKEb
 W1gAEHPOddIPg4lMhleZR2zwBbCQXjDJamaMsGG507BrnQw7N+Nwvl23MQ65wop336ifTu1mvYP
 ISsb//njfqZx4RnHElQIBuPdnUXcvAEv89dCa9RM3TO6B0MUcweaRFVTI+GuNjqulOaGJ3OMjYl
 0f4Qh9DoZx2YY775rRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020036


On 11/30/2026 7:57 PM, bod@kernel.org wrote:
> On 2026-11-19 17:15 +0530, Vishnu Reddy wrote:
>> iris_remove() does not wake up a client that is blocked in
>> VIDIOC_DQBUF or poll() on an open session. The client stays blocked and
>> keeps its file descriptor open.
>>
>> Flag the vb2 queues of all open instances as errored after the core is
>> shut down. This wakes up the blocked clients, which fail with an error
>> and can close the file descriptor. Skip the instances that are already
>> closing, as iris_close() releases their queues.
>>
>> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>  drivers/media/platform/qcom/iris/iris_instance.h |  2 ++
>>  drivers/media/platform/qcom/iris/iris_probe.c    | 16 ++++++++++++++++
>>  drivers/media/platform/qcom/iris/iris_vidc.c     |  5 +++++
>>  3 files changed, 23 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
>> index 771269e705d9..cb84753e4f91 100644
>> --- a/drivers/media/platform/qcom/iris/iris_instance.h
>> +++ b/drivers/media/platform/qcom/iris/iris_instance.h
>> @@ -50,6 +50,7 @@ struct iris_hfi_session_ops;
>>   * @icc_data: structure of interconnect data
>>   * @m2m_dev:	a reference to m2m device structure
>>   * @m2m_ctx:	a reference to m2m context structure
>> + * @closing: set on close, skips the queue error during removal
>>   * @sequence_cap: a sequence counter for capture queue
>>   * @sequence_out: a sequence counter for output queue
>>   * @tss: timestamp metadata
>> @@ -98,6 +99,7 @@ struct iris_inst {
>>  	struct icc_vote_data		icc_data;
>>  	struct v4l2_m2m_dev		*m2m_dev;
>>  	struct v4l2_m2m_ctx		*m2m_ctx;
>> +	bool				closing;
> There's already a state variable, why do we need another flag ?

inst->state can't be used here. It only moves to IRIS_INST_DEINIT after
iris_session_close(), and by then v4l2_m2m_ctx_release() has already freed
the m2m_ctx. If removal calls iris_vb2_queue_error() in that window, it
races with the release and touches freed memory. DEINIT can't be set earlier,
because iris_session_close() skips the firmware close on DEINIT. closing is
set under core->lock before the release, so removal skips
iris_vb2_queue_error() for that instance.

> ---
> bod
>
>
