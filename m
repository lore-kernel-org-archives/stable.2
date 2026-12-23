Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009858;
	b=GJr/kpsGuOp4MG77tr07wUmPqAqR9uEFwH7Xx3RwcyuY9S4inR6DO1PyJQJdGK0x0yf4
	 m5OAEca7bTazvH8NpvB3ty1b+tb4KBLObnkJXLWXBDrYZD96S5c3V5cBxWubLLbZq/mSL
	 ZVcW+BvkcctmpV51c1P5FjWVysqNkbLI4fAdoNQPaxj63hn69Axdf5ZvIadz3Ii47cNKW
	 wRmJVl+2QMnvTMPxBi6ayQ2S+Ydg9/ZHCF4wXBh2+hz7ia1PF2vmf4iO0EYiflx3Calid
	 6Cmf2K6B9oH0GR7pGeV0skjDH81tZHNJtgujzraejQh9tP71UJW2Uenfzgb/gvh2A0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
	b=Ic6UcOB+Hd7UNlaBd4z5clrC5gaQdPuFSwFsQzUnByi+rHDyQGHKDug5e7YDpS1HwbBW
	 lXiP3FOpMyrrGjqHhGFaAaeiAiszTUtWrIQ0Aw01/qkGbWll/eUtJ3vfzEmWgWLs9Xl3U
	 4TH2IJZtNHmOllC+GUadBrAGLN5ii0xUF3tlhhbiq5Zu8a3zb1S2zpmZGnA+Mr66j1bgP
	 tvoQ2LTDMBwwTtLP6bPNMUkdaouqTf6zk/Ezh/wkYHRFB7FeXqCIfljiOUjNX9N3vNhTA
	 NUeq8S38iklog+anmTr8DmJkefztxoAgirDxoMhIn+zKmPJw0yD2eU0UohJ63dNjRhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C185606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 07:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C185606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c7878cc4so202523a91.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 23:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009856; x=1798614656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=BcdBxh8H2b37vK83UEh1MYyx24ut3oUrZ/yl7yYK1P5exnJw7h1+SHMj5J87i/6/D6
         qFGOv0d+d004LpFQ5RZKQIcqngDNGc2JJPHMpmobWjhQgV2hC8l6wRnACB5yXwpBt9pm
         S6D3V6z8z0ZiVOrfSwF3ZOptCkmICZU/xBtziJSQizfNXxNNo5ddyPMghzqeLrIdUA8g
         8j5QGP2VdQgalTgwM/yJKB+H2atXtLwKU9H21BpS43cMKF+GpqUvVvtLIckOqOz9nskK
         2ne2ylTWY8P2dNcrsj++w756ou5AKHLsZQ00u8olrmB1IaBr1ghWUPJ1S8cdrKlXHCzf
         r+Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009856; x=1798614656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=sv+8JDbVnMh8cOO5kfVWsm6dD9TyZg5GaYuSG1P5H0CLkuRs66Mdhkd0gI03GpzJ0K
         iEG9Spx6KS27+GW3sXODv+pp47/5XeDeVnj5PA6ARM4R9NVbKTprVU6M2ftVnqAD5Q1I
         7MIEUtO/gqsASROq6HPG0YVSx4FvbOD25Y85FyzCpyHK2rMfMbKxZeeARsCZK6/1PRwZ
         wB+qWP+ipt9/4E3xeNTVOmeOUPgqTu1X82a4vAaheN65z2i1ZRVDVDsln9TWUY1+u43l
         WAXBSP2+E0gBd0IJlwenJ0/bxUwFEvqmSbWLfbL6m2XEF7jfkPTtgtl2914zhS4iQ3SF
         Gi2w==
X-Forwarded-Encrypted: i=1; AL+hErGUHLcELCEEvOQzJCIMqeqd8xSpVokFKGnIUXCFM+vfHeLry/eJCztCxm9H+/3VZUy4IwhvELg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDaFAjgYT8IuHwrCJV3gEwAx7Ml/bG8bwZBXpDG7kBRvJZthBR
	/2F+5rqofYuE3euwKfcU68BDlbxG5fpZvup/xXwHAzYiXAd1goPoNZE3
X-Gm-Gg: AZFdTZcNCjar18ungubnid+5U/AzuCn3XUbyEzpHoudXl6hhOUNRDSJH6TeG/uKLRCl
	lnGU2OUjco/nzytXgFUi/GgJl4ih0jvbQqK5NX5AWAxgat3qN3EUW6/BqrTOtj4z74rRapLuwpd
	rmI9wmTnvWfNCGJFupYLZ/KcCK8vMcAss8DAfkEtpzsKBqV4+Y+pEWUTDK/nk9PRV3VwX26ZChQ
	kG7Zn6vhVKVX/QZ6YynuSyVUExsh1hVLt9c6KFc81EVhKRLHJk5QVnMim3pYeIwJwig6rwMVFSg
	nqbuVCzlZAVFHFiMw3CSmdiNnig809stMyBepxdf+wcFCM++FylZmUC6KU9lemmoj/JP6j+SauG
	ixNZz3hTkfNfPDNDjWxpcTEeydQHyOOshW6POU7RVhQt7g2mVQ8TzJEknzPKzt7z9eDKFhyoJrE
	4Yl1VY63/9xs5zhhtJGDBpKccrLv7AQ6pA65xOZSyaVcW7tN8yEVCSapbyDkyvzex9tuXKABIdy
	FtUn7QiI0bpSmotPqDDP4L/lTfLn4IweGF4QJOcv84wi+9PZnRLPFpXT+plOH+1tUK5qUDw5ya+
	HOxC+N8EbKw0cytJIgDzEkeTSthMT36V6DxxvKzIYNaG0ojVL04V9jETjTlyA4lbBPhZYUgR6J5
	taeSnoClbGZOGx3jyLD7UXGiNw3NRJJ4qpG6xLIpLqTjAFnb/M38E05t0ApJ6NLBf5w7KyrmlFF
	9bO1yOBsZRWakqmLnJFVb92bQBx31DlCNak/C+fqKVIQmrb6IQ3a4uEK+kYm2Qxl50cETnP2TXp
	EFjqG7hkcr6nF7IVwPI7Eg9iQ==
X-Received: by 2002:a17:90b:3b8e:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3bbbc0e1267mr6270323a91.6.1798009856492;
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
Received: from cachyos-aura ([2401:4900:6877:cbbe:2edf:91c8:19fc:29d3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm18588763a91.10.2026.12.22.23.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed, 23 Dec 2026 12:40:46 +0530
Message-ID: <20261223071046.7311-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
References: <20260923022511.24932-1-navonjohnlukose@gmail.com> <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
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

On Wed, Dec 2, 2026 at 4:32 PM Rafael J. Wysocki wrote:
> But if they are now allowed to runtime-suspend at least sometimes, it
> is better to simply runtime-resume them upfront during system suspend

Tested on 7.4.0 without my patch, and it works. Over three s2idle cycles
and one full hibernate, the config space of the driverless SD reader was
the same before and after, and the reader and its root port
runtime-suspended again.

The port still reaches D3hot in s2idle, and S0ix residency is the same as
with my patch (28.0-28.5 s of a 30 s sleep, three cycles each).

Tested-by: Navon John Lukose <navonjohnlukose@gmail.com>

Thanks,
Navon
