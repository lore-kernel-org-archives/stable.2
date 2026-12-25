Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206455;
	b=KYc9qhcwszgEWL08DaVaZNTO/1LEvaiowvOckIsJcWK5WTrZ+0iBjEhsNCRcLR34wIPF
	 ZJuns4Gz7G3roIABlWksmbh/OPGFqnv+u5vVvfSeRKnJFUJW5xn8E3Di3AxhMkSti+/du
	 U96X7KG1SYJIIRmxOF6l6I2RQLvzPSCDbi72j5hKdICKwNjM6zUZUnmMESjvqRAYvGSkv
	 V4EPYSd54PZsy5LFwy4MjcWk7QRGIrzboj2SJWkns52FbSBqCg/gWcUxj8r/7r3+r68vI
	 q8O0lN4norybsehnopqpnnuAgdiwFU0f0H2gDGqbXyRg1uGlELHrNmJILukg1GZh8FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f1qizU7nkvqxKIId1elCzSViIrRJ5O/1T7Zkq7sBH5E=;
	b=EnU1vKCi8y7uj0LNTEt55aLjTOz/PxF2r9BkzvbrOeYs48HwEw7KQoMRYb/MwCWrYqYe
	 PuBNX5H30P9o8YOacLPTmpr39/8qZvRsxBUBwv2H+6HqClokKuybVtV4cViydCbKbgV+g
	 Di89zFdnzvPfX6OXCjjvbSlwLUizs2wdllx+g1A8qItHSnjNeRfQ+2Ce3uXE30edCJpzw
	 toHUqzpEIN0+n84yInCpD1xiu4Wm/3iyxcp9hivMRZYkZOn60B/9iJjHmOfWX2SIhudyW
	 +tpoxc9ZaXsXsWRn9TnuvFY75LY8KBDuaJ79PaYdzT1sO8LkUjqwdnfWk8N3jyLcd9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cRkwgYYH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aYV7zvy2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E08606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cRkwgYYH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aYV7zvy2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB4ah3420966
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:47:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f1qizU7nkvqxKIId1elCzSViIrRJ5O/1T7Zkq7sBH5E=; b=cRkwgYYHnl2itKjD
	ZU6ntZpmGXLJlTi+rafOfUmTB0/6c+kxt7mxPScF9ywNaJuwCYVu37CkcCVxHWip
	6CnGol+hPoZ5FKbBVUS/gJUSQSCETl5Nt3qkedoFMPWsvO4wKvHQk7MuTm/cnRHj
	UGkwU/f9Sju0FpCFY518jaBybQs2gNBRZi8Ns1TZ9oT+vvLXhPqPMEUYvVo8Pivs
	/DD1Vl0sOOe+HGpEaR5tG0F31FqvsBOAM9xj+z4sGNXbYTjP9IJtfLjiDy0Aplom
	NLu2yq2jpUYWN/tEXBetC5EyJ3pPdMscMwtwaOe9XU0J3RR58yxzrwj2d42N4TSB
	VYgPng==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46ru6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:47:34 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so2464041b3a.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798206453; x=1798811253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f1qizU7nkvqxKIId1elCzSViIrRJ5O/1T7Zkq7sBH5E=;
        b=aYV7zvy2Qnrin6lBK+XqygeEFsRdpMhZStG1ho72cDKWGKQ0dr8KMoNmdhFZp3xXsx
         4CqmZhgzvH9lpm4RuKjtVbjw59qduQptsqubn5G9E01NizjCg7xD5+ZTo+Um+N2j5zCB
         ni2Do7FmZgJEQx7c/zJrBU8kMvT/ewzJl6md9mKKk7Wwb5q+QVM9IwI3IZB+XBPWRkDd
         cksw4qzV2FSkOxA2a4wRm392kNpm5L+H9mWlN91LLbgtSg/OksEJL4rngVR73185Uerr
         5qcN10bQiOD39cUxorFhtPZkR3DGF2aUNsoB/VwQ6S4ZrpW3aD10hFEvL2neb5bsThKT
         fdgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206453; x=1798811253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1qizU7nkvqxKIId1elCzSViIrRJ5O/1T7Zkq7sBH5E=;
        b=jM31mFDbKKAXm01X6nVYQA38G3GFpH6+s/yo5i76A9aL+LsEeIryCxuMYDOj+fwLDO
         yrvLgDzwiZ/CcxzFIUNGUFhCGQUADJsNlRlasUVtLeLtisdG/PdhRcuoHIYNKzBlwwqE
         41EnMUAx0WAK1wKIuGlltXWk8+l6+tMn92dKzfpvq/BIz3z+8K178/nDrJDIs34leG4S
         nksmpVoAtv2bm8U9+RkC5Py3Nr3yQs4CRQ+nLQFNfpS6ZnCkDyCUPfgPkZizBW+VuK9C
         AVPl96myedSQSX+k9er/eRbSWoYjNEpv+saBuqy9AfuEdcjtvo4SRLtOm313p3t7DgSD
         g4+w==
X-Forwarded-Encrypted: i=1; AL+hErHDNG3q5TAk65aOuI64hXz0F8Ms24K5DePwaDeHxaDbks7nRPiCOKiPsb9Fs2/aFihX0M7JtqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0FjO1kGcnVuTKsyu+BlzaA7YtivV6+o5EGDSYi3i3eEzAC43a
	8y/NPSlOoenf3n7aAUUL4VWCxpyogIAFGy6qj9Qy2CT1nLL0/+5ylkl07mr8TU/9JKPqxiHuQk6
	0XegFPFj7HIkBfvRl+iSm/xK5dwlWcMIebgKI5ilFTmwcTvDgGPAxShv7Q80txdWMerU=
X-Gm-Gg: AZFdTZfTAZjMLefEwwrApcugzZJcVCS6LoRHgQjNOMAEuD0lZ8jR9SHkxbPlF5fT3Gf
	4bqqxJ7sZTrh8EM5kpS2MNZT8q8G3NWzMfnC6Wh5JZaza8D0jV3uJdtrqSwUm0jLWCDCGJpeYFP
	GejzxyJz/glzk/a2hfCKL5WDe3GE9MLepT0W40qrGKsV7sCNNT99p9wDfsZFk4Ayz9oJw/fj0t4
	2m+oe8JRb4E52+2CEa/1hO8l8aNvKxIpvSeMOHAZ8iNsXtHLUV/dNNKlIfjWfCyJu7OmmJYZZnI
	fZHpf7GSO36mI1BhHgfUWHBF5AfkAwRuibfAD6U1LGcKYDC7o2NzdddNk1MTji97sTTjKkXgXNZ
	1QZs8gknE1ZXcYRpwInnVn5BG6TZMqjwLa19Lh1A/MpsN6x8+5Qvb/6MwU3zSP06VPXDSsf5xTP
	VhKdZF89BRvXQVFgko/6Pgi4DdkHv8APlmr4ABMR4RQqlhc0l+J0n+maBV
X-Received: by 2002:a05:6a00:2905:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8f274c06ccdmr6629711b3a.3.1798206453408;
        Fri, 25 Dec 2026 05:47:33 -0800 (PST)
X-Received: by 2002:a05:6a00:2905:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8f274c06ccdmr6629694b3a.3.1798206452864;
        Fri, 25 Dec 2026 05:47:32 -0800 (PST)
Received: from [10.133.33.248] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm14888136b3a.51.2026.12.25.05.47.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 05:47:32 -0800 (PST)
Message-ID: <59edb899-8ea9-479d-87a6-a45b974a5b9d@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:47:27 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq: Fix boost_freq_req not dropping to non-boost max
 on disable
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, rafael@kernel.org,
        viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, christian.loehle@arm.com, pierre.gondois@arm.com,
        ananthu.cv@oss.qualcomm.com, stable@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261225062658.117675-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261225062658.117675-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA1NCBTYWx0ZWRfX6Gwh6y4GN7g4
 P+g48rwHTQVf0e0BnITzrHGEV06H8vDNMiLrftRqYJZYieLRF6kFNRQ7b1s7Xpia1fn0txwwDng
 qVY3YGNhWPZDE0flU2bZq+kIC8q1ijc=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e73f6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=SRrdq9N9AAAA:8 a=ErVK7Npb_xnI3U7i_5sA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: QWEx8aAT5umSuz5xb05r_cPUUs24C2KV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA1NCBTYWx0ZWRfXyETeW2Ltchqj
 CtOI6gu+6KKvpxrfsw7fVhl5isjdBW4tTwlPckg7y4gAQtQx3g76Vn8sKwwXpO8AJJPQG+pZjCn
 H3MfevuM3EkICFVxgkLYrj6xJbkOnZ0p1OG4hF/kTj2aSYPESiByMGB9oA2thC/qz3sNzlh3cci
 xTn65W9W6znFlKzNfDQ7eIm02XIL9BulkTtTUvRWSwUmPF7ozmkWw4VR3g3fz6pPy1B1bFpB0tg
 Yu/qUUyojKd3l1zhiGC6s1AwCI4luki4OMJ2tYVKd1NmSqy1V70MpZliiMUPGvDvOUejpkcXQAj
 qdNvy8i+oYM8m4QXMDggUbgilrmsaECIkYylwSaZgQu2MuqSDLueSnSw7nNJlcleGzsjtaYs9TY
 MBg3QP7DVac3GBgNApfw1rr1xcmJNkuHGV2kG3H6KLTx0vIhbPRBeqOgmRX87ihjN8bwEi/r0T6
 ckEqUt6uP4zoABVsZ3g==
X-Proofpoint-ORIG-GUID: QWEx8aAT5umSuz5xb05r_cPUUs24C2KV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250054

On 12/25/2026 2:26 PM, Jiangtian Feng wrote:
> policy_set_boost() updates boost_freq_req from policy->cpuinfo.max_freq
> after invoking the driver's set_boost() callback.  For drivers using
> cpufreq_boost_set_sw(), that callback calls
> cpufreq_frequency_table_cpuinfo(), which only raises cpuinfo.max_freq
> (to preserve driver-set values above the table maximum, as introduced
> by 538b0188da46).  After boost is disabled, cpuinfo.max_freq therefore
> still holds the previous boost ceiling, so boost_freq_req is updated
> to the stale boost value instead of the non-boost maximum.
> 
> On a subsequent limit refresh, cpufreq_set_policy() reads the aggregated
> QoS maximum (which includes boost_freq_req) and can restore policy->max
> to the boost ceiling even though boost is now disabled.
> 
> For cpufreq_boost_set_sw() users, compute the boost ceiling directly
> from the frequency table when boost entries are present, instead of
> trusting the one-way-guarded cpuinfo.max_freq.  On enable, use the
> highest table frequency (including boost entries); on disable, use the
> highest non-boost frequency.  When no non-boost entries exist (all-boost
> table), fall back to the full table maximum.  Policies with a private
> set_boost() callback, without a frequency table, or without boost
> entries keep using cpuinfo.max_freq, preserving the behavior of CPPC,
> amd-pstate and acpi-cpufreq (MSR).
> 
> This is an alternative implementation of the fix proposed by Ananthu C V
> in the schedutil boost-frequency series, without adding a max_base_freq
> field to struct cpufreq_cpuinfo.

This duplicates Ananthu's v6 1/3 [1]: it fixes the same bug, under the
same Fixes tag.

It also misses rcpufreq_dt, whose ->set_boost is a Rust trampoline
rather than cpufreq_boost_set_sw(), so the bug remains there.

So I think this can be dropped.


[1] 
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com/



> 
> Link: https://lore.kernel.org/all/20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com/
> Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
> Validation:
> - Build: W=1 drivers/cpufreq/cpufreq.o on ARM64, no warnings.
> - Direct production-function A/B harness (56 checks):
>    - Base arm: boost_freq_req stays at 3000000 and policy.max resurrects
>      to 3000000 after mixed-table boost disable (2 failures).
>    - Fixed arm: 28/28 PASS, covering mixed-table enable/disable/refresh,
>      user-cap interaction, no-boost-table, CPPC-like no-table,
>      private-callback preservation and all-boost disable failure paths.
> - Independent adversarial review: no Critical/High findings.
> 
>   drivers/cpufreq/cpufreq.c | 38 +++++++++++++++++++++++++++++++++++++-
>   1 file changed, 37 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..f20d00fd325b 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>   
>   static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>   {
> +	unsigned int max_freq;
>   	int ret;
>   
>   	lockdep_assert_held_write(&policy->rwsem);
> @@ -596,7 +597,42 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>   		return ret;
>   	}
>   
> -	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
> +	if (cpufreq_driver->set_boost == cpufreq_boost_set_sw &&

The "set_boost == cpufreq_boost_set_sw" check misses rcpufreq_dt.


> +	    policy->freq_table) {
> +		struct cpufreq_frequency_table *pos;
> +		unsigned int max_base = 0, max_all = 0;
> +		bool has_boost = false;
> +
> +		/*
> +		 * cpufreq_boost_set_sw() updates cpuinfo.max_freq via
> +		 * cpufreq_frequency_table_cpuinfo(), which only raises
> +		 * the field to preserve driver-set values above the
> +		 * table maximum.  After boost disable the field may
> +		 * therefore still hold the previous boost ceiling.
> +		 * Compute the correct ceiling from the table instead.
> +		 */
> +		cpufreq_for_each_valid_entry(pos, policy->freq_table) {
> +			if (pos->flags & CPUFREQ_BOOST_FREQ)
> +				has_boost = true;
> +			if (pos->frequency > max_all)
> +				max_all = pos->frequency;
> +			if (!(pos->flags & CPUFREQ_BOOST_FREQ) &&
> +			    pos->frequency > max_base)
> +				max_base = pos->frequency;
> +		}
> +
> +		if (has_boost) {
> +			max_freq = enable ? max_all : max_base;
> +			if (!max_freq)
> +				max_freq = max_all;
> +		} else {
> +			max_freq = policy->cpuinfo.max_freq;
> +		}
> +	} else {
> +		max_freq = policy->cpuinfo.max_freq;
> +	}
> +
> +	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
>   	if (ret < 0) {
>   		policy->boost_enabled = !policy->boost_enabled;
>   		cpufreq_driver->set_boost(policy, policy->boost_enabled);


-- 
Thx and BRs,
Zhongqiu Han
