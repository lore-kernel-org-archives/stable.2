Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782697;
	b=aCB2Tdm4Kap6LXDb94nta4usUcCZZQNYAhzh/3fRhlegWORes8A30xsfXDQFYUarYHRb
	 XMOIGoK1wtCmKd3wl/tzabxTQhlIt4eTsEbhcRUYbn1aNOBFjV4hC+aEH0k1t4DL4ZiY3
	 i1UPORwsDGfsHZ2TRYnSNyKxb23rzYSPsXo1oeUXBWjmpbN992ArbzR2MroIPECLMP5+n
	 Swkl5ur98k1OYQkvEVXv1xyDJrLZmFslCA+CKeND2TxP661iQ80odE4qMDdXDEtmkwc9q
	 Pl8649H/VY68pxa0615PCWk4ZeT9lMTKWlmohvbbGHB59Ybm148Yoa5NCNtB6So3S4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
	b=R8DuFfEwoziCrFwVTKdMZ0Iw3sJ4ZLM2eMNGp4icGcjK5rwxOVPCKKxU6b1CSty1TJwX
	 tNh2isgu9Z1WQistx37DOXHjqbhQ9D04ytZrfz+iZR3UFSgEAmm/M7H74Ql5DT8CflClx
	 t1fqP5AT/7F6cCcFxDaz+pHIO3Ojak3NE+zYEZ7sFIYcc5H3dJ5KUix2EVQrfD2biPYu5
	 HG6vsX5LofLQ7ZqWshr3gF1AGIW86hQWx4C2NRY/d5LDuTejFUTX/7hfOa2WYtbUf78Rb
	 2gBneenB9YXbsWYAgrCWg+RSu4Y87V/qf4h3Hq6nbP1YSDXO6swJWQjZQ7oOjxOw/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R14Irw0V;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC29606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC29606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R14Irw0V
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so601070eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782696; x=1797387496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
        b=R14Irw0Vwa3a6VA6lNpgo1uzayiGvzxB3NRrz0yi5sABDZ6SeRxr9OYFtVhB/oaX+I
         vxDgwRTXr8X0dh+Rf440e+0Vziq2Aj0MIiIOIq4TVNZJNIVl/2sFrwBZkz1NAVOx5bO4
         EoNAGwP6+JBUXP0lmCNV2Qr6R8DUzKmh+ehLUFitGolQVE4BXHpuirSIo+i6zR7Q2d7A
         PHw/wy0v6qvyzA3+nB6pd0/9Kd8YGEjFGu/PxsAiFWW8uIvoKAonLbC0wcvkvxLDkI3W
         1dqZJruHIqJOyKZSj7U0magtVIspyDCztCBHPD8FGA+0LXg3I8dp8p0yOxsL9eCL9PA3
         JarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782696; x=1797387496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
        b=27iiDCw1U8eudGXjm3P+ZlAqrxAytbbbH5JAcmVTirkdSnsVR+xN5hmUT1CU3y+8x0
         lHbYkYdEW1LJPucEdWChI3viskY4hY/wSeL+WgXiX6TYOpeAQkeYvfKKrb95/szjLMRC
         LjNpt2BeEvFdTM0cSs0jvg9/u2lgoo9NZq6qbk3C4hZyPc2JixceW+oWXEobNBxe/1Zy
         YItNnzof7nRCPTDRTFpzqYvt48Iwbh++VX3QYuf7oGa0mtj8HlNS6BYaPPX/m+HVawBF
         gDGTf8viW/6F12LMMA7+feDvAqHL8CnW9QBf3PkiPB4AqAPDi3ozoMxWSWoB8o9BNPJZ
         5CQw==
X-Forwarded-Encrypted: i=1; AL+hErEXVisR1RP7ZbiYW+kTevG8xF23gnzMUfiChkf/m/X2MqW4+JA4E8lc4zrf0wa0eE2cvwt2Me0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWXEOLb4XMxIVq6g/n9UxpaZxI4Anflqi/I15CjiUa79OFXH1l
	3elIKGo3b18P59OsNUE2bTyveOF7EFixktOL/giqUi/Bna7AGcFq9RGe
X-Gm-Gg: AZFdTZefURdR0M/Wf/8Yj/qE7uwVJQqDVmd98zaZuyQBXVZUmVUS6Rs8MD2Yd74YBxm
	GYRoYb0qA4CYwfR3gTL6nwIo4JwQXgngpXasck3UoMmIxw+KHrENFuwUpswIpfbVXnlhiekmsXL
	3Et5dQIQeCfKD4oRIMkJHPYH+h8rVUOMA3DjitwB1WrbbLCraz89BUoKVh/Qseg+qPQxBYkFnBT
	3Q4NDhRcY0X7tunr1S8xdLmSXywD/H4zdQcgSmnlKyRVoztSO1dViE+OkZ8OFS1PbXOljThqrQN
	u61fRWlZPRBzs53HfrTsubjS9d+e8HbMTlBYb6VyZWACcarr4ToDwV8J+mvE5WpMFFBRC6uSGAV
	m9maP0gpGQuT40OMX8ZU4g6ud9GCZns2A849to+1P6avpsRiMudFRS1oYuq9BrzFtcuKumO779E
	d7H4HyaxTkgiZbhRcG7WkoQri+KTIi0CAcg8pHPGHGAMmnjvLN/ln6WyJiq3jgu2+4c2g+eOU2X
	v+GQbVMfsTO6VBCux2PjqU7fT2y3XsF8ACHTzDntm3nmeQXM2UP9ZrexMIHLnFHssU6bZMb/uv1
	t4N8RX9KjvFMFj0TjaE5fmVJFhUow0wy6DWP85Sw3lin
X-Received: by 2002:a05:7300:d0a3:b0:376:203e:7d7b with SMTP id 5a478bee46e88-389bc4229d6mr1155200eec.2.1796782695948;
        Tue, 08 Dec 2026 18:18:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm2616650eec.17.2026.12.08.18.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:18:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 23:18:12 -0300
Message-ID: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209014542.1358377-2-ivanrwcm25@gmail.com>
References: <20261209014542.1358377-1-ivanrwcm25@gmail.com> <20261209014542.1358377-2-ivanrwcm25@gmail.com>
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

Fixes: should be

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

f56de278e8ec kept the same order when moving to the new API.
8243edf44152 introduced it: ucsi_acpi_remove() unregisters the PPM,
which frees the instance, and only then removes the notify handler.
