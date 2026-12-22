Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958735;
	b=DedbXcsEVNZ6du3YQyGHy8gSu6EKuJ5yUsf0xw6id5Nsc/7bQLLTLvc3+RMiXmc4ozCL
	 6Mso6VYXSJ1MuI0n27GEitYnRqkp4cb2oFO1gMBwGLOGECV/oTbi5IwuXyp2QR13qgxNh
	 6IVrhCr3HzFS26nLwp189m3GEKsLeZPZkezgmK5x2Kwh5DbY/NWheuOtPeW4mo8FTl7tK
	 I0UUr8ziqEDp+RjLQcChpnE9MgCztRp0KBOYzdI2SUPyvt6lHZipRX7luyzYV4N6viJvO
	 Gvilid3QSOBxfFGDs2uK9A+tQajlWXaigZHbB/Ln0Cav4bO09DYsPBoFWvTc6y5Nc+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
	b=YvY5AH3KYCDKsJIjXiRu/yJxiyZPTw4eUYTPsGv9QfzQgkoQ+fQdPL9qFl8PXKZuUOHA
	 CT4M+GHgzAkw8L9X0iOMQVj9wUZClsSiy4mAkd7sgiM2VOK3LKBTzThcrKA26+YXoZH1c
	 xvWdQGpfe6RJnXL+FJW+TKMQXZepp1u8fjnKLYX3YViDUqBo1MSpan8yEYa1G3GgYSU1v
	 0h+FIobVH/gBlG1Uwg82eNc0VLi0IZLSzYL2AgW73CMdWD/MCFjXpZ73wJKcyCZnkIUjt
	 Qc6YKqIRXv8FzuI5XxZ/pW/GbT75hGt+7xFlBLg9LvGv3nGn1eZOtALlBeokkzLFoKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qWEzI/9J";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E03606A33E
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E03606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWEzI/9J
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so1305040c88.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958734; x=1798563534; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=qWEzI/9JeaJf3OORVjYY2brrxSTA9IHzG5K9HxmkEW7zIOx7j73FEFVL+9Zt6oWqVf
         RnUsSOGDMMg5O1sLYxWFS+S6IBgAOIY3PvPO1NIFdWbjNb8Ow2GqGZXgqe2SLIY8WuMw
         lWk4UbNUQ1TAinklukWVD93JIYh7UNkeNDTy/gJsvzBTnnD+pkjTc6E7ZkQb6rGKnemP
         SJA0Di6XyskieljkhVGsVGEbLrDIjD79DNvY9uqs7vsdsbFRiNH8Bpa3QlxEMMB4YOoa
         q3hwO5aYT4lhMRfXXG/hhdbZ68ka+ubuc9MaWAbXcp5O9/Tb6B8PtjKuUkOhWHXazMQv
         gIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958734; x=1798563534;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=hCsK3e9qabUXBoy3oLdXLADjeuweljP+99qjZjggoScFC4VI6JCrXJrwGZEtpcLBAt
         lBN3DOIWONUOCMfX+nfA1B2ksREm6uTvFjfK9ye5RhPWEzbBYBG0wY8gxQ8d/WEtB81c
         Tc1DJ3iSoThRGbwy2JfZpGyZB8BTuVf4UQbZmZKJvnIJeIwPwU6p3/EFb7C48jZg/uw4
         mLK5f/msrchKKCeiY32TFdlBwlPVUpTD4iWSVhII+2AAepfnjTz3Ls39Yi46rAUFsJtf
         YKmG8CsufmiMJha+KoUINGj3nYF+N4BYwS7vUd4YeZ8jwpSTHBcrpaAGOE/4swKUUixF
         VHhQ==
X-Forwarded-Encrypted: i=1; AL+hErHeJCG8TKiqjnKYftXG8v+WmmRHI0rI3LMBvBdliVspWhcZNY3tbD/8XMUwKO8U2f9vi9RkVEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiDppsw4JnHmzVOCJkd+QNMmD1Qiu+XluuLL8cyGyT2360lbLU
	CDWo7Gk522TkcbT5JleMrTVK82Fjk6HBi1fSSmttmOquy1iznMgUK6uk
X-Gm-Gg: AZFdTZcjlz0zCb5bcuUYDBxZgeSeL9axUGi/jFExx+kbe21CQMFfo2Aah3pvzEAAZi7
	qy9p2DmxxX75NmzFVRvXOxRWoTYPeSK3ZBQLn/hELIsooQFBLzfRQIwnPrPAC8fft3HPE6uOo3D
	RFClTwVyuNjihVyM1pPVWT6weuNKc5V4oNLa1BKNRLKG/+g4Ifo54c2o623idQzK1uzWlj8YhtM
	mptRRYnocNGOXQUvZNtd80wDBXIraTNlL20puC/e9H50IM/wCuzofym4OiQuzRoOLyU5dslD9dj
	MYORJY6UL8JG8Ao4pNArnszQTlGym5cWv9uLQzdo6py8Pgby446mfOGhtEka/mYDVz8VZwwl/Ee
	gfP584Ei8u+wzU6iZkyRZtmyqtpaJnzw2xCNotWjQDXaFsEZ8li6wSynEVT0RznK8sXA+LuXaIc
	7lkYx+qF1f0fn7xSJw7cOvWkmAy0dIo1ufLdMgd9tWjEuf2Immgh8I0Brz12vcc/wgCGX5zlX+P
	j2+jyQBwxoMf8yZpyaw3TsFDBTunz0nPaKyBAOGwkHlrCNQmXuscluxorzTNW6Z5hnrIWxi7cMQ
	znHnvpev/ayjb+l66OEEe93E5BhmIN/Wx6fYGvRZKz9UPpUo+IzvckzvYMAUaQZwezZl9dqHFLf
	1wFYKpQSw9sMPiEUAdAC94ASwC93E+siRpzmfBM5u
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id a92af1059eb24-1c9b731bc18mr2302601c88.14.1797958733828;
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm23811269c88.4.2026.12.22.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Date: Tue, 22 Dec 2026 23:58:47 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Lee Jones <lee@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Julius Bairaktaris <julius@bairaktaris.de>
Subject: Re: [PATCH v3 2/5] thermal/drivers/qcom/tsens: Drop __init from
 ops init callbacks
Message-ID: <20261222165847.ahngT%mhudan21@gmail.com>
In-Reply-To: <20261217162622.3203486-3-lee@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-3-lee@kernel.org>
User-Agent: mail v14.9.25
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Your commit message names deferred probe alongside rebind. Here is a field
reproduction of that first case, with the trace, in case it is useful for
the stable argument.

On an IPQ5018 CPE, driver built in: the first probe defers (the calibration
nvmem cells come up late on this board) and the retry runs at about 9.4 s,
after "Freeing unused kernel memory" at 8.68 s:

  Unable to handle kernel paging request ... IABT, level 3 translation fault
  pc : init_tsens_v1_no_rpm+0x0/0x118
  lr : tsens_probe+0x12c
  Workqueue: events_unbound deferred_probe_work_func

No module and no rebind: an ops table pointing into init text plus a probe
deferred past free_initmem() is the whole recipe, and it reproduced on every
boot until the node was disabled. The board resets each
time, and disabling the tsens node in DT was the only way to get a bootable
system - which leaves the SoC with no thermal sensing at all.

One caveat I would rather state than have someone discover: on this
particular unit tsens calibration fails even under the vendor firmware
("tsens calibration failed" in its own log), so the change does not give
this board working thermal sensing. It turns a crash into a clean probe
failure. I still think that argues for stable: a stock kernel should not
fetch instructions from freed memory while booting, whatever the sensor
goes on to report.

A Tested-by will take longer and I would rather not offer one I have not
earned: confirming the fixed path here means re-enabling the node in DT and
booting an image carrying the change. What is above is the failure, not a
test of the fix. I am glad to do that run and send the tag separately if it
helps.

One piece of housekeeping. I sent the same change on 2026-11-21, before
your series:

  thermal/drivers/tsens: Drop __init from functions reachable from probe
  <20261121113605.jDNtw%mhudan21@gmail.com>

It covers the same nine callbacks in the same four files and is still in
patchwork as "new". Please take yours and mark mine superseded - yours has
the Fixes:, the Closes: and the Cc: stable, and a tested tag on IPQ8074
already. I mention it only so the two do not get applied on top of each
other.

Thanks,
Muhammad Huda Nugroho
