Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917385;
	b=ZvDWTuoQ81G5k5REM2ZE8NS8fyQbt7jk4GRalhnUh7kcc4otcNEmB/GtXNOGUc8wBMli
	 qzmnbY/zTmyLHnbwm542dLJRud4OtlyDQfjsH3OKn+/6DmotqGZdZe1E+RujoGd97XfDk
	 0zmJmBy6LU2Hik35qoUwJgLlH+V6YI8s/RCYE0R2xCJOeRMlPf1MZfWTAm7UW79hsg31O
	 YCGK6Yyem1G5iAtBPouyrmKEOsTjBkxr1YoLj4iiZf51YoQjQVknlHMRS7lBci299XNv4
	 CHQ7F7hG7WEvK2C/3fd9xYrQExxQ3541uo+K4t8SyxtIeXd2lIJky/lFy5PHmQKkNmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917385;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CoYE0tVxIB2LvroHfeUE7EoU//sD2DQ8l+tIk8xqJt8=;
	b=48NiFeft4N1GqrFk11iekXXtsdnql8d4ZwzDhI3ppY+UR8TZ//AgeaXDzMiHQ3geR/2y
	 bzou7LueGhpaj0vCZ5ypS5rSg0s4xaOMFkvstQT5/p2cmZ2L2KE3W9ultiKrvVQO8nve2
	 EF4rhwid4w0bxtwU7QjTGyGl5A4L62lkdRQr86YpKpFv7hkxQv9F5c2PVZwDYFmLaB4yE
	 h+adtaZFsB3v0VnJwzOCXqfVLwbDxKmtvgRrNhp2XG7Z75nVqci9oApRt78AqbtrPNexG
	 U4R5uqU4vNR8FiMWu2SFXBeMKDjR62JzmXBPY15arcZrX0S6jaCQDSI8s+61Jy49VSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=b190GS4Z;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4D7606A31A;
	Thu, 10 Dec 2026 15:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=b190GS4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=CoYE0tVxIB2LvroHfeUE7EoU//sD2DQ8l+tIk8xqJt8=; t=1796917385; x=2112277385; 
	b=b190GS4ZOS4zkCf2xOXgdtqGYqjK/BHcVBF58BrlgUvwYEMjPksGwGO0Uhk2BAyzwxV+6d/yF9U
	zV7nhnPj61sU2PunNK/8utBvq51TRsBxI+vifbkjLJ+lbl6rnJ/UYF3HEDHhxzcqSe0l2XH+F7A5U
	+hR8866z5etNV6gZb1+CJMqulKrPSyr615KaWq1hGZWH9ZQn5RcOot9iN5iHwIsbEJKLxvPgrmmJD
	4HIN+f1eiTMvRhheVOa6KwoZMXj067eF3Btb6Mf/4L/Zv8gdBeq9d6ttsSJfqwxJloeFfccEqpkNj
	nB1wME+ZXUTZgZRr8IPNXDGmwPj6eerzx+6w==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xbgIQ-00000004Tgw-13ar;
	Thu, 10 Dec 2026 16:43:02 +0100
Message-ID: <0420c48b-ae45-497e-96d0-7f51b004559e@igalia.com>
Date: Thu, 10 Dec 2026 15:43:01 +0000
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
Subject: Re: [PATCH] drm/msm: Check drm_sched_entity_init() return value
To: rob.clark@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org
References: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
 <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
 <CACSVV02YGRzEEnvz7Njp8gp8cAeCVHS+hLWUs9cnFXbK9TkvHw@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <CACSVV02YGRzEEnvz7Njp8gp8cAeCVHS+hLWUs9cnFXbK9TkvHw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 09/12/2026 14:04, Rob Clark wrote:
> On Wed, Dec 9, 2026 at 1:34 AM Tvrtko Ursulin <tvrtko.ursulin@igalia.com> wrote:
>>
>>
>> Gentle reminder if anyone on the msm side would be able to give this fix
>> a smoke test and r-b.
>>
>> Thanks,
>>
>> Tvrtko
>>
>> On 03/12/2026 14:38, Tvrtko Ursulin wrote:
>>> Check drm_sched_entity_init() return value since ever since commit
>>> fd177135f0e6 ("drm/sched: Account entity GPU time")
>>> drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
>>> the input parameters.
>>>
>>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>>> Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
>>> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
>>> Cc: Dmitry Baryshkov <lumag@kernel.org>
>>> Cc: linux-arm-msm@vger.kernel.org
>>> Cc: freedreno@lists.freedesktop.org
>>> Cc: <stable@vger.kernel.org> # v7.2+
> 
> Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

Thanks a lot, pushed to drm-misc-fixes!

Regards,

Tvrtko

>>> ---
>>> Compile tested only.
>>> ---
>>>    drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
>>>    1 file changed, 7 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
>>> index 8d550d281704..16852cf0c081 100644
>>> --- a/drivers/gpu/drm/msm/msm_submitqueue.c
>>> +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
>>> @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
>>>
>>>                queue->entity = &queue->_vm_bind_entity[0];
>>>
>>> -             drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
>>> -                                   &sched, 1, NULL);
>>> +             ret = drm_sched_entity_init(queue->entity,
>>> +                                         DRM_SCHED_PRIORITY_KERNEL,
>>> +                                         &sched, 1, NULL);
>>> +             if (ret) {
>>> +                     kfree(queue);
>>> +                     return ret;
>>> +             }
>>>        } else {
>>>                queue->ring_nr = ring_nr;
>>>
>>

