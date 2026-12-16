Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462908;
	b=2kw1ZKQssSNMkGJWUDFqO003Nj4jK2nvKyzyGPe+c0QG3B0rsZaYf60/UDGyS7nl9Wte
	 QS8T4cDY+gI6GHUpJ24ESFzRDzAA94plrSifUzgcSc3miKErd+8YWsd7ktDXEwcia3vIV
	 VP8rLIqPb44sl9Y12vqMNzcGGtfpN4GI+C4KhqQYHVEQQdnE6q7+mKXf0jVGZ3okc2AXI
	 aKuaJL1t5sr0TMmC7y1gMmwFahAa3nXiITUTM7qDJKRo6piqVlf6RIHBjZYdrecA/qRSr
	 +e4YuMzf4EPSaNh1dA5xTQVZcrec9IpnHtCU2C6U99JOgfTzutCjekoQs6J9y3yYpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=txxri7Sk2AuXkPTzAcRJCy6ifTBYcU2ydMzpXywvcgE=;
	b=yrcR9CeTsB5E4fJAVE9EXskHKEH/+QVxjzq6IfJiQ460+TyXbUsDedoyQSpmKUfA/Sbj
	 JWA/7Qugn7dgyA6rgZQ+C6wnNa/Bf6wpkeas4aPmTbzMqk2vP14ZeJq1gI25CgzXRrhXT
	 EUOKokTULwlcLP4b+NQbUeJpSU8DoeBjwALOA3xoPA6npHtOxLbG8boo/Og3TMHU08HJt
	 FbPhj6jGZ6rmuDryc4Ur0SNPSfinl2h7LuHUPMqUJVo7jwdneMBEj1js4/x22mvwQWGy8
	 U7hLQmVNcfLkYeC0Y2szz02MhicFdcFnCEcVaYMij0oFPASwR+e0kqe+wwLh7OIs/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hcSm/vQA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXCorW9z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1B6606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcSm/vQA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXCorW9z
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6dc0325204
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=txxri7Sk2AuXkPTzAcRJCy
	6ifTBYcU2ydMzpXywvcgE=; b=hcSm/vQAtg/4yznUM0bbdOpsMjTrPtBJH4x4vP
	2xxI4YXVB8KOo3xhuKN6ago8rIGYnFwOgavLVdAb6I4PVYc0D3QXhfpn6ZWILMKo
	qb8YRNKwrxDxIn+AvCCc22/o0uMGgcHYiQNSQZBZsOQdqjh1zZRrIqeANHCWVKMA
	BMq4N4+hfPrydivmlOtlLNZrUUiTN/vQnGamECrvrYU5UZxPRPm8coL8je5nqJi0
	Dj+3ky9loRXs+U1rWkfgdBumLk9wJoqKmN0hJ58WzoTH+d39UfeMYP/xQEfW6aU6
	ZXQjgvUIQ1GY+yo5q1QX1pi5LmQpyN/K6tiKB4Tlnoac4mhw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmuy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso48320485a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462906; x=1798067706; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=txxri7Sk2AuXkPTzAcRJCy6ifTBYcU2ydMzpXywvcgE=;
        b=QXCorW9zpLn7dD9swuE2nTf7MGU04HcsHFhdj8QFYhwSGKqfNrrQNdbAVC5hLKmMib
         OJKbWkH++W5MYEYGrwfZt2Y2hQM19i7dQgW02olA2rj6KYp3byCqFMEPtB5ZKJpGNm4Z
         EtI38X6cRKLnv6OxrtNdRk0M8dWKUXLWs6slYeEJIaeHq6TOYIuZVUgLYA/4K1ojuytO
         0slna1OqxX879S1soFULldzeGeiOP2EkCoZPPRqm74QpOljtu/xb8l2vwGE8Jynpgu/K
         L2vnbt4SWtZZS4nj4SE2KxrmvIF7IAoBgh+cgXqABJaOr4O7hwpxLbPhucGJmxnlbn2P
         M36A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462906; x=1798067706;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=txxri7Sk2AuXkPTzAcRJCy6ifTBYcU2ydMzpXywvcgE=;
        b=xEda/2YBKVRR1FbxwdxQifGJk9vzANe8+Wi4uKTUv/9U47KK4yRhvlmsEB7G7kvOOs
         iJfq3xnRYXh+eRPdVXHjl2LZgUgjtvqC1mrQv/nrgJcLSyCGiBolZWOJkq6CTV/afMMH
         pmMr7ikcEPU36Mp8xg9aLJnyQNQxyXSa4X8JLWZ974qlqI0cz41rwGZAaDXSvKaOiQ6g
         8G51LSKy/+ee3bSAlhpsH1250Cf+TL2H7jlzm4h+JUaDENZSXdQ9L1gEgMj/htk/iN0K
         rOUkw1bxibco5Nv17C5XOpACEI/zFynnQq3Mq5N9TeYUtbWwBZYJTwSVLR7zAuQpSFJ0
         IuRg==
X-Forwarded-Encrypted: i=1; AL+hErEMi0Dgi1/vbGvc4smCjCdx7d1W/xk41tAdGFDDm4Kc/ObsknYbFPg9cBBer5K35vGyqblo2qE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMfoWAQ3yXX7vK19yhp2eiKtZkvHw8QhruZLdnJ2Uc5SVaSG0D
	IskX71f9UJ4y3hq6HJ+w3jqcwo2JjuRokTjgVv6JYEvUgopXrM8m9AQ4PlggMnYKHiWrroqz0vu
	XRTMX7iARCX9fIVDPFwy3O+oP4YdtMSlKU//N3N5b58696tmVrKplcs1gSZ0=
X-Gm-Gg: AZFdTZd1Dp9qLiKUFLAIhzx/hSrlaTnyZ2U2+RorJcpnNypURlgfw2ijoaQ4nqXSl3x
	8WobWaYIQ6kEM5Ub5Qbv1ERWK/4fZlMQX/1NPCDFj2W1cTVL3jUJZcJo08+eP5aS0Ea3vjZqLjP
	4IMwkqZq1t6Is+2TtGcIECOlknZfo5QxSHWUFpr5U7jFWaTxjMjORKXsIHSOgtMmnZCBp7sjf8E
	420NswG2Pri35lXQ/Uo1zqlD1ZSqVhsgYfw/GCYWt0k7QtV+ZrtxN9aYDvlTRcLyPKrsj7vSeTT
	1yLOBsFms1imP/x9uKSu3PDbKbLAeMVm5qLCmR4m6on/aMD5In2/Ojhxr2aWNruE0m/ao4v34fq
	cgw0yaJ1BICbxiCg7YuwTpxkiyBn6lE3E/xd+0xLdBk4zFzCzGuddgqDubW5TO26BhufLS/XZLg
	SxNSbEEBSVA1d0vugcDQhoIktw3MbZyaUC6TXGzvBEGzJlAAgDxfWmUyfQYgGhFCXj4g1Oyrkp
X-Received: by 2002:a05:620a:2590:b0:94c:b110:81cf with SMTP id af79cd13be357-94d4715d0d2mr844921685a.58.1797462905327;
        Wed, 16 Dec 2026 15:15:05 -0800 (PST)
X-Received: by 2002:a05:620a:2590:b0:94c:b110:81cf with SMTP id af79cd13be357-94d4715d0d2mr844915885a.58.1797462904661;
        Wed, 16 Dec 2026 15:15:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 00/27] media: iris: fix decoder firmware crashes and stalls
Date: Thu, 17 Dec 2026 01:14:31 +0200
Message-Id: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFcbI2sC/y2N2Q6CMBBFf4XMs03KSMvyK4aHLlMcE0BaMCaEf
 7eKTzcnd9shUWRK0BU7RHpx4nnKUF4KcHczDSTYZwaUqEuUSnDkJAaaShH4TUnUEmvtA7lWNpB
 bz0g/I5du/clpsw9y63fmn4i0bPlqPWNgTSLh5nHktStQ0bVBHbwkVFl1ZUNjta4MeqPItLV0S
 EFCfxwfUvPmbb8AAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=18840;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QTh5+oJZWJRPYiTkglZtmjsE5A/hBgcsZskD9Bzb71U=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydHSynuyjZB25N79Pr2Usrnaxtyl6eUR++aWTW3/+/
 aNa9TCvk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATybrM/r/2d/UUiZjDkc37
 ju4qPRR3z0O+Tc8gWDqu4mNGbC1fiu0ztiq/H1PF41sSuTOE0o9MEFTjCf/tbFvOtS8n4fL+Dy2
 fIrYYnF1XVCDL1uJbpdVWWhGratd16ZDHuar4/jSeGSVhvyYtXCG09HGtzff8jaqrFc8dubdULI
 CZOW9q94vELvPKK/d+evo8sLbafLHy7sEE/VdcBnEmpn833JbqvP/yefhOG5drSV/duo/Mce44N
 unbvQd2u1wkI3qnLXzROH/iyofK7I8rbS685naVlZur1O/4qqjc691Gyxy2gJ3zTdsq21wfWT+b
 5LayvdXtaH+po/7sSgWmJxkrWPbOOZSywu43f8bq37ujAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b7a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=WgTWtR8FrnJim1d3pz0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: dSPEzTg0cUcpScgHNb_lvHmHwiEjjQzU
X-Proofpoint-GUID: dSPEzTg0cUcpScgHNb_lvHmHwiEjjQzU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3/iR1FtKu8f7
 zl6OBcYKxzJ0wPQcdnAq+wRTDBlYZQ83MRw5s8XQ3kXXsaPauUKbQjrY5UEFKCQT8t1rM2raZS2
 lD4IpaN5mDgiXxR38jRjB6C3bZa5U1s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1PN0C48Iz5sS
 VHf4oyzLdtF20891kjlAkyy/FB98vGtt704LeMOV2Kh2i8WWTbVSK3+2IHEZMj31s4BnWjvxh3R
 B7G0DHtjuwmjGDenZzdu1O6aSqr1hOAhx+a7EGJsGx07tz6WaUPBH+Hoq9h06GRk2YilzNgq6Im
 Y2SnMRSoVewHTwgg4MZSxHRd80OxalYGKUN5+SdDmrhRO46XhhYYUzd02oBeGrDlbmt7+SWsp5f
 qQoBe4rJi9HQ05DZCN90NS392cN0MTnrr+79Dx5aHTt/kDAmebAVs+DCqxckn59/Nw/GUYBXrJ0
 +u28tNBnHJz+Ww7XL/2kq2sI+d4mjRZNc5U5QikyZceRCyaMZaUNX1yu5gI+asEEiMbs3oYge6+
 TwSpFnmGg0KcCuGlOZRqBB6ZYF1wbuImGG9YWEw/yNQIFw25bHI4L+dNpy53a7cl3cOEZRiTFaN
 2cLE7gf6ZbjDklzzCMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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

On QCM2290 the Gen1 firmware doesn't report a VP9 inter-frame resize
that fits the current buffers at all, and starts streams with a sequence
a few lines taller than the picture, so clients show the wrong visible
area. iris now picks these changes up from the frame sizes and goes
through the resolution change sequence without the firmware, which can't
be flushed while it keeps decoding. iris also refused streams smaller
than 128x128 there, although the decoder handles them down to 96x96.

Fluster, next-20261215 without and with this series, one run of each
suite:

                             H.264       HEVC        VP9
  RB3 Gen2  Gen1  FFmpeg     29 -> 77    87 -> 130   145 -> 176
                  GStreamer  78          133         232 -> 233
            Gen2  FFmpeg     11 -> 76    83 -> 130   87 -> 175
                  GStreamer  77          140 -> 142  232
  RB1       Gen1  FFmpeg     77          109 -> 123  156 -> 173
                  GStreamer  78          111 -> 124  111 -> 200
            Gen2  FFmpeg     74 -> 76    116 -> 123  157 -> 173
                  GStreamer  77          109 -> 113  204 -> 207
  RB5       Gen1  FFmpeg     77          128 -> 130  159 -> 176
                  GStreamer  78          133         232 -> 233

out of 135 H.264, 147 HEVC and 305 VP9 vectors. Without the series, each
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
without the series it hit all three on both boards. On RB3 Gen2 with
Gen2 firmware, FFmpeg now gets far enough into the HEVC Main10 vectors
for the firmware to fault on them, and they time out instead of failing
early.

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

RB1, Gen1, GStreamer VP9:
  vp90-2-02-size-* (6), vp90-2-03-size-* (55), vp90-2-21-resize_inter-*
  (18), vp90-2-05-resize, vp90-2-09-subpixel-00, vp90-2-11-size-351x287,
  vp90-2-11-size-351x288, vp90-2-11-size-352x287,
  vp90-2-14-resize-10frames-fp-tiles-1-4,
  vp90-2-14-resize-10frames-fp-tiles-2-4, vp90-2-15-segkey_adpq,
  vp90-2-16-intra-only, vp90-2-18-resize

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
Dmitry Baryshkov (27):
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
      media: iris: report VP9 visible-size changes on AR50LT firmware

 drivers/media/platform/qcom/iris/iris_buffer.c     |  43 ++-
 drivers/media/platform/qcom/iris/iris_buffer.h     |   2 +
 drivers/media/platform/qcom/iris/iris_core.c       |   1 +
 drivers/media/platform/qcom/iris/iris_core.h       |   4 +
 drivers/media/platform/qcom/iris/iris_hfi_common.c |   8 +-
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  96 +++++--
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 115 +++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |  10 +-
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |   7 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  56 ++--
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |  82 +++++-
 drivers/media/platform/qcom/iris/iris_hfi_queue.c  |   9 +-
 drivers/media/platform/qcom/iris/iris_hfi_queue.h  |   3 +-
 drivers/media/platform/qcom/iris/iris_instance.h   |  32 +++
 .../platform/qcom/iris/iris_platform_common.h      |   2 +
 .../platform/qcom/iris/iris_platform_vpu_ar50lt.c  |   2 +
 drivers/media/platform/qcom/iris/iris_state.c      |   6 +
 drivers/media/platform/qcom/iris/iris_utils.c      |  20 ++
 drivers/media/platform/qcom/iris/iris_utils.h      |   1 +
 drivers/media/platform/qcom/iris/iris_vb2.c        |  32 ++-
 drivers/media/platform/qcom/iris/iris_vdec.c       | 294 ++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_vdec.h       |   8 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |  14 +-
 drivers/media/platform/qcom/iris/iris_vpu_common.c |   4 +-
 24 files changed, 768 insertions(+), 83 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261205-iris-gen1-fixes-70276dfec908

Best regards,
--  
With best wishes
Dmitry

