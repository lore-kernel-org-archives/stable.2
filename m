Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798691065;
	b=fER7uLiTerhdIxrAoCQDWukWt2aSdtN5CgX6cBxuteTjkV6KdUhiSFDYvr5DWxHbbkFl
	 isG2SKE35DziHP98/4DD+H/8lTZAgAkGNOqw0dUV+bRrj2h6xbQhTGq+CHtFHSnknMIFt
	 sxVMcvrIjcR0ZlJ30R9EKdXqa7c5Bi26jk3Qiannrw/v+cYYCUlL2KqVFiKyRpGxGbj4V
	 QUo2O6mjAOiHKiIMpJnzQbli0GsM+hnCA7KiBkY4PEpAqD3cx4I1qP9P8zNDXzzr+BP5/
	 Abf3pLy7HVf9ZwdQnuMstThagaPhWgsO9lE8vCMSP5Qd/cS9qk1vzu7xS2xqlfI3dFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691065;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5PcuDd1ZDAAOrrbFbU0uRJYXtvnmiKOuNn4u4YmIbN8=;
	b=ESA/mKvVmMakPEOXYzFt7M821wmkPglphd2zfH23rwN6by2vEMw0v/tuOMRG/e1X1FzV
	 y2oMO87UgHd5NaAqmdUJS5OgflHDqK8y3bs7qC7UFT4Hp63CYaTZIruoxzk3Pd+3Q2yYy
	 E2Za1CatET3PHGcunH8jTFxwHBQ5luIw04tcq2VQzGmRw43icic3DeQCV16Z5aMXnqNx/
	 OGhElkjCqzCNKWtI0we6uOoZ3+OH+baCRwuot1mVXlIgcsKYHnxwsgyMXrOeAMSeBUFIw
	 FsN0t5YabuC1bSqcVgkDrn0VX+fGGsu2No12XfMtbzsIny8JgA6wBjWcDzLPP2++CFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E394C606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E394C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso2388328b6e.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:24:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691064; x=1799295864;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PcuDd1ZDAAOrrbFbU0uRJYXtvnmiKOuNn4u4YmIbN8=;
        b=idIMHO4A5A++ibnnoIPlU6JaKChfA4EP7UfOKQbDXXnHGICkXSt2rTIfh6e2BI9rPl
         mqJ2lOCZpvZemEoIleVNzPWD442verdb//3XD2qi0ME11ch5IsxA2O3RGGysMjfkBq12
         03tloatULPEzxVqmdqrTvrYqyystSOvOrrrG5LOHx2Alw+RKngJdY1aFbvYYSVgDaOKC
         7kjnGoznsbk8elWaYzLAt7OSC0ulDuXPL4kQs+CgkjdkS0hz/09Gaa067rY/8aKM6Tzy
         YLc3b/DbZNX3iXDTkbHLtJUksDMZX0oVN+R1doLly0KLwBIqZmp79QQjE7w0zB5cHWpj
         vkBA==
X-Forwarded-Encrypted: i=1; AL+hErH/b0ODcEv4cKGUCZ5ekuwjgmPw5HXhhl3tSY+UohITMg0y9GMPg5995Z4aE6WeQG2Ojn6Z46w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6FdvEXHeDq1OwGRC5EnXWFDU8LNLm5+Z2pxa/8fvohDn51fxN
	v9mtolOTCZfCaAxilMZ3nm7cMeByD0z7cTpKuxUp3fTcrCgtjOjglehG
X-Gm-Gg: AZFdTZeLWrwf+RFnRa4PSw9g+Ew5xN+XBlGwOei/9HNO7+hUTR2LtunagpHIpMSSAQh
	sI5Ex1qGHdxNgXf6dfO/FtDXphgbhlGGB+Up1KNXK/QrcsYguuu2TcSl9xzFBnuNaqiGlcB+6w5
	g5WvvzbY4ZRsUj9kVaafOXlm6d/aN8D6kmy2JO/EOr2vqUvPtm3h8o1fxWeyMGe7gql08DDy8Cd
	0ZdmGIu6Z7cAoKHR4F/Ity/heR8izTdwJ6KMUKDJKnhkIw5v9gbetWqda/jkLFdBynwImmd+40y
	DvqwRWXYK2pBDCs79YAucdA3kg008g8nT9u80M/c7bE+QN4kGfDQvfXa4vZSM5lBySn7lBZsiae
	M/H8S6NsQxpjRAmKVUyQVPXS7nmggHO64TCXCpI98sApBifP3AXOIiH2LLS582q/rPRO4rqfXKH
	eO8wkK4KWJrp3d2psdfjTnaHDOYnSdAjKOh910oCUZLGfsXevWacMj4xUEKNLauGos8S75Adc2k
	lq26nxeV2U2rwkrEi/YJ66LzVUObNjnt53R3HkgmS/hh3TxHsqhkHl9X7ZdPs4q8FWKsvqyZr7h
	funlukIZ0sGv0Yy6q1D95GfNmKBq8DgaZxWUU6+L1GbXbR0=
X-Received: by 2002:a05:6808:3c47:b0:568:1649:9c3a with SMTP id 5614622812f47-589a376b31bmr23220212b6e.43.1798691063816;
        Wed, 30 Dec 2026 20:24:23 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:fd93:1f59:9fcb:4d5e])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm25377501b6e.3.2026.12.30.20.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:24:23 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: usx2y: Release the URBs when the format or rate changes
Date: Wed, 30 Dec 2026 22:24:22 -0600
Message-ID: <20261231042422.4151101-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230-kbug-v159-v1-1-6fd0b4b3ab8a@illinois.edu>
References: <20261230-kbug-v159-v1-1-6fd0b4b3ab8a@illinois.edu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 30 Dec 2026 21:53:32 -0600, Weidong Wang wrote:
> Re-check against the
> running substreams first, to reject a conflicting request rather than
> tear a stream down.

This sentence is inaccurate. It should read:

  Repeat the hw_params check against the other substreams first, as
  concurrent hw_params calls can both pass it with different settings.

The PCM core sets runtime->format and runtime->rate only after the
driver's hw_params callback has returned and dropped pcm_mutex.
No code change.

Weidong
