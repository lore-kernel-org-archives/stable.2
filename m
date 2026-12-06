Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570036;
	b=jFGYPKY8n8kC3F/+42KJnvPttEb3DFUnM/6K2c/iI36Sc5gV5pwxJvEzXqWsNayOZtTa
	 YjqQ1Y7iDFHzIgHd1lNEV+wkfjUh4hAuMujy+jwDe26N/uaepnPmBch9+FA74Gwtx0iak
	 hqI8u49T8xIP3PFint1Sa+YE2clpX+vapYvFo417A8T1R3sUn6eIfamdFr289c4Kodnt0
	 5OipbJuzA4x9sWgPEPle+dGxX+hLpiOx9Eicu6OSWDm8DeikRm56EKXqu6Q4ugcLwkRZ9
	 881F2lGwOyQR6cb8LR27VADFdci7DrmzRkb0cUFSMr7cRSEj3PYClGpPMuxzxPf2szw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
	b=CuB9BLBWlzuvEFfJcIamozjDparK4nbgZX17zxhvlpC57ifNgOmOKbZEqjFr/+0IXiFd
	 TE8WYOG8A3Rf81/VShCIDYAusMPlyi6pQJ7fIFQAbx4Ttc4nhLMmHp+YUd9OuQ4LyMWhU
	 v9S6U6w6Et7/2BibmpTtqQemqHDUAVExCbcGFmSLcYB7Y99Kmt0zpNsoIHKJEy7y34sYy
	 Dam12dTyeusjwt8ifzUhthV6/XEuy65s3iEMhOCjsISgigOO26ZsIfRk2qHOvhFbM75Va
	 RQH/7qsEwM1FGRhZKK9FaNa7UK+dybvP6aAVqIViKHZoxG5GZ6I3r3P0XAco5eUWf0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFKkEu8M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4A7606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 15:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFKkEu8M
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d2b4a99d4so25829881cf.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 07:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796570035; cv=none;
        d=google.com; s=arc-20260327;
        b=EUpwIrqPGrZtbHR1dSF3M8vrJeaeoZVkQFEPTrVsQ6EjIjbdHUHUyPRn5kwLFwurir
         enRafzB0jrrg8QL2izDfOEEJqd+omrOJNWeOyJ4W/KfzC0nFobJTtPRNzOrPO1dJG+kC
         jDI6hUQw3W5eIui2PhjwiuzK9crFNOyZomYkS+4rXXg0lp7pEImfLTbYXv7IwtdNiDqn
         Lag8Yx9Vz/jj0BzsBiO4xcpIb64M51xBJO90PTxi+eZBcrHuyD6lxLKijLVP2JumB/3W
         PTR9uIMIjPF4PuDpRETK3L9+jrsKC/AMOnZ4Nblg/pvp2dBKqRXU8F+vod5W68D6vHSm
         gLHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
        fh=5htyTnXPzYwLao/wVE/IIVLFyODeyVzsB5Uw9E91QqU=;
        b=kbGLlJ3N63/9cNLcqFwcOnXa6FuZqSrDTBHQk5Jdc6CDnTThEEl9QP9oDU59rnabTS
         8FLt0MOKXijdoJ/M5xffTcaKkA7ZJldbrYYNMuqwFu/7+z4p2CngqFK1aBYfKUpX5Qta
         Ik8Bw4oLv+WV9zYXTmaEjkoiLIuXu0Fsz7j9m3mCqS+kVWZ9E7Y2EQ40sXfeKNobIZE2
         enZkDQpgY+9mTBxJT+DMgnt0RGCccfvnzr+HjP/r1mMTuDTSMUuGIW2T4uN4rsIA8cIn
         ro0QTFZN+8bS5uJtgJu89Jyq3PcxgoO5u+A88fqT+k+nQnMdKD0/OdpPMddkmQ++hnrM
         /T6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570035; x=1797174835; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
        b=mFKkEu8MmxoLnCx5+PvPRHxl1P4/wp3zK4JB1zWGAlG2Y9cq9kJ9RVoGIyhZQTWBl+
         z+1S/gAUnyAB0oT3b4k9dn+uAOmgDGdk3XZiULJAOPO65O8Z/KWW80LhHvF3ffVB9tKW
         MxfMPojsM7slhSnNnF5osjuBUiDwat2Yy9fzS17bisnbnAPeoTgyNALI2lJDpk4KucbC
         Jz2EFvo9/G4OojFyIDFd4hhjCU6tC5spYdZCWiYQjqB2+awAO4ne2aqkY5dXrRkbcbqy
         HVP4hTB+aaT/EcseztwTKQvpSo2KHKmPOyYdXeZVxh/NFP8YeznUdXTMueqJ+7cog+7z
         sxnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570035; x=1797174835;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
        b=HGev3rUxsn0NQj4PuFd+8oI+i5utk1p0y/JOq/18/PepkFGsg3sjjjm9K9mzAiIe8E
         /rK5oqB9EKFT09xKJ7VYDjzyPyAT+aMPXtSvQCyytw3ZDDP0zRO6mxFQzmvWgK6f96WI
         hni9Fwm8v21xoRrfSKmgR+8mYTmTnBvImC7ZQIGzUjUR6ukiW4UpKgzeBShxeEMWvX+2
         fBF4ue/0EoHqv8CvtT4veqRlV/mIR1KBCkD1bXuX7AEHzovT4Z+yHrF+v+5o7U+8ExI9
         HF8Ad/htVXlBwI1lj9EGwC3B9rpcSeF98qRhHo7k2Erh/Tx0uS6djpMf4C5IOhxhwZkx
         SI4g==
X-Forwarded-Encrypted: i=1; AL+hErET8zG7bqv/WjW+8StOFYBIwTVXmFTMJbkj0AsqMe4g7ecmbMwOmm8pbP8A0WWu4DtFUKSa1Kk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ofh1tLksk+2n2RTVrMnBtmDSG2eXzEwP9wGpguiLtIS/D5U9k
	7xAAxL0rIiQkf0+6nXe6e+1us9mUGfWJOlw8oA4a3OzgXVIXz6kl3OFomNgjdseUHbzXMORh27g
	HsNUT5EktPUmGX0XbquPriyAl3IFyiEA=
X-Gm-Gg: AZFdTZfGDZ4B72bChfbHqHX2agyBssFtAkKaOsOBumXIBA1y0CEAPMF3SXNgvaiequU
	IYwjIel7nCjLEzbJBBMt70FDN2VhHxzGu7I4IkcUKWqCzUvj6+QZuyoHkboAx0crWSjCvnJ7g3Z
	qAMeCvCQntQ37mDd12SweAEu1q4I96sTD1lBQo9tWiN84AyJl5Pns/SHK3GZ4EEyUxXugPz+W0e
	SeeR5NCrRKLqjMVtt/DGEsi9D1bYa4yV1gjns7vdcWhWpgYUiFZuiosTAPycYuVbgMrFQerYUGL
	UKirFBbLRIyv1mivAPLtAoR8Zah5u6sJQz91rSF/CkL0Q/Sb1Qt/kVKI9u0irsDyECPXD7GjiVD
	Paz5I3Va6j9wRa7nM6kDp4Lid998j/4VqXo8+P9v6zRkND0B3b+pIQS1xYWRRLpOA44uYWITDev
	hjkeOmbPJsm4fQyN/1kA==
X-Received: by 2002:a05:622a:5e0c:b0:533:972d:ff91 with SMTP id
 d75a77b69052e-55e3895bf9emr113567881cf.26.1796570034554; Sun, 06 Dec 2026
 07:13:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: ukw2d <kromerx@gmail.com>
Date: Sun, 6 Dec 2026 18:13:43 +0300
X-Gm-Features: Aa3M54oYmKV12ZkKTBR-4FxY1wUHTsbvLfUWhq6rnsmUeYFio1z8WHkrrqL-ULY
Message-ID: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
To: talesam@gmail.com
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com, 
	rodrigo.vivi@intel.com, daniele.ceraolospurio@intel.com, 
	jani.nikula@intel.com, julia.filipchuk@intel.com, stuart.summers@intel.com, 
	Navon John Lukose <navonjohnlukose@gmail.com>, intel-xe@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tales,

This patch makes every s2idle resume on my Arrow Lake laptop (Arc Pro
130T/140T, 8086:7d51, GuC 70.53.0) about 2.1 s slower. The time is
spent in xe_guc_ads_populate() for the media GT, which per the
function_graph tracer takes ~2.08 s on each resume:

  $ 2075722 us } /* xe_guc_ads_populate [xe] */
  $ 2096977 us } /* xe_guc_upload [xe] */
  $ 2145782 us } /* xe_gt_resume [xe] */

None of the functions it calls takes 50 ms or more, so it looks like the
memset/fill of the ADS through the new uncached CPU mapping, not a wait
on the hardware.

xe pci_pm_resume, vanilla kernels, 3 resumes each:

  v7.3 311-314 ms
  v7.3.7 2420-2432 ms
  v7.3.7 + revert c760e6b0cb7c 315-325 ms

The stable backport (c760e6b0cb7c) is in 7.3.y since v7.3.4, so stable
users see this too.

Your commit message says a CPU-WC mapping was equally effective against
the stale G2H reads. That might avoid the slow ADS writes. I'm happy to
test patches on this machine.

Details, logs and trace:
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

#regzbot introduced: d5b0bf3f37f1
#regzbot title: drm/xe: s2idle resume ~2.1 s slower on ARL since
Wa_22016122933 (uncached ADS)
#regzbot link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

Thanks, Vlad
