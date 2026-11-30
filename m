Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068234;
	b=GsBrBdIJcXDruBEv3MUUR+vMxseVOefQJpHkS9X1g1rHlUG1fBrad+ITMDcJ7xTbyjqA
	 eMo1nMnPrSBwIGZJMWrGEu+qqVg4je8p1L+7zmT5j1/sfXHiUXrhdPzOO+bMHmZukSbTZ
	 bxQrmYV5q7PNg+qg1mWZwgsiwJesowVJmL7yFPyh+CwveckfQhwI473a0CXbMGf/iwciw
	 nI2jG09eemdhaCdamV7QpwHse+JNBMfvMgyuuinE747rr/VNu0rDTD5Now9Ewdyd5jTKC
	 BxrqfIfDXqpDMOtrZLngXnr8QYRtvyfAMs5MvxEg3dL5YqC7tqqG2u6tgsiuATIn3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=sfBU527eL6Aphis6S6hfolnzukr6y5/ZjHqHj+AguRA=;
	b=jJRmJ/JUf9PXp7e6YN2wxf8++LBJKeReVVTh9ResrJqgHuQhJqKB0XBgpwLgVGEp9ta0
	 3khi3FPWbXqX806vvwemmFNkevSOKXp9NRvXDyCxSbSsgm8EY60RnVqpX90QBQ+ci2lEi
	 K/4ZzCEu8v2Z45ZsEob24Ox1eevlJrXV+e6aaqAVKgWf8nl4lnSxvUiNXfdXVhXiTKeRn
	 rZMIxqTBJE35N300xlggXoo8SH0w0UDL7ZRZOmxGKfjme0VqD2Jk2lgtPwXot6JDvrVNi
	 yFjm6cK5PITFNpQFG5Kh7ZiDYTyAg45wvInHKC2KR7VG4ngm+igXVIlSsFbesrsXf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYI2zVgK;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C37606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYI2zVgK
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso10212604eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068233; x=1796673033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sfBU527eL6Aphis6S6hfolnzukr6y5/ZjHqHj+AguRA=;
        b=wYI2zVgKniJIQgonYVdLEXoc4uFSJMj2eLkHpUuce+wkQ9Nia+WBae7sifgLY9ykI2
         T+Y+HJCGon0TS71uwCztbVNf2sZohRT7AAqdez+E9oK/By72moMbj12mhfDOi70Q1shm
         I9jl293R/rkpY823w2rEAASxTCSke5hAyXN0vXCxqPKm18ioZWGQMwYnN1Hygs2fouKU
         1OMRXUpPzTcbv8vS9ThWNH15BUz988ysFdJrip6WY7SH2SbbChHCbUaiQx4HzmCbnEWr
         m+7f8aKAM6K+LysGbfTmcx+kGTe5TBftexzc1eqSQyAZsoA1G1E1MC0mSAS09iP0EKJI
         i15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068233; x=1796673033;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfBU527eL6Aphis6S6hfolnzukr6y5/ZjHqHj+AguRA=;
        b=uYQ57Qd7HvNPvw6oRchcV5baSo7b+VhhOSSBDHdU4WuauZs3TWWAvmPIzNSHIxpcpo
         VxpDkWrOlmcya4PJytSf79Cv70YY5wuJVxQDJePDXH0g/hauYdb+4CFpSwO6KT1TdxgL
         rYBzHsMkkHJiNu93GQt0wwx4juqpQ87wvRRSEUKUTBFETnC+WOPhXiqSTavOgTe5Gmrd
         6qgVT36G+nnytSNSKUpDsMLY0BaShd9GMNaLKQBcwIQ0u5OBbH8F14qVLBBcfpJ1NGZV
         wolXWjkujl7x7MKzBYWCy0dVmSI9cmKjYbDns+jOlSgpUqSjy0qXyQ2SJGySOi9lLx5F
         RVpQ==
X-Gm-Message-State: APuU4Z/8uqv5EHr8TPOkqHioKZvFSfsd4QBaKB2kaXgY2EUGjS/SwMzV
	qOe+WHprYcb4P99kSic9JfAjY1bt+6c7MTlR3IvENksA2fQZLvgIYrLh
X-Gm-Gg: AZFdTZdjgdwW8SIQM+6H5HWXI4oeBr+naLEc/6XxzZS89ePZ1eTF7hj6hvxrz31vj5k
	Wmy6zgOaT//VR5hg/h4vCcTotevm6le8zbXfdewSho9fF6iD52p/ouUiY2BlU7JQOyt+vvTxedq
	9wyUelhQOYMM7SiWagWVsnlA4qvyW4pRxlg1nSBOmJESKuiIK2CHaIG1bq3h7vuJAdF4O0FChhw
	rvyFFQDOzGH8OexiSNjPpUBpAXzNal3gEqav+mfSzG6Uppi93PAOz6zYoFqoiU2QNe73/NkjlmW
	/uMobRGKPxww5kdDkLzt1D/dRZL5KwtdW+dtk61HIQuZYkdr/grHDBaEvNI3EpDOFQNQBcRm2b6
	0w85wQBg8k3osXK/QUomZYbXEV51i0NPhZLZEYB7MNRDZqDe5XzyHbcaFJ8Q+Tp8zYGc6l4Jeby
	Inh7lZJfGOpoSGWnkdRvd6Cch4Hspp3Tsn79M9TDZDp4y8cTrV2LjPtdEF4tf+axl/MjycJeNQm
	3nC03Cya/Id/SSJXA6WRb/I+d+ex5ZSUxZh/83DdTmYdibML4vCLn+44bgb9vopUwRn7SRiuyGq
	5QHw1+kpiyVKS+jlrjCTMObNEoDSvfe4bOBXgz2DlPezycDR
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr1923343eec.7.1796068233207;
        Mon, 30 Nov 2026 11:50:33 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm174500097eec.3.2026.11.30.11.50.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:50:32 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org,
	pkshih@realtek.com,
	phhuang@realtek.com,
	kvalo@kernel.org
Subject: Re: [PATCH] wifi: rtw89: modify active scan rule for 6GHz band
Date: Tue,  1 Dec 2026 01:20:26 +0530
Message-ID: <20261130195026.48539-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026113058-confusing-such-9c8a@gregkh>
References: <2026113058-confusing-such-9c8a@gregkh>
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

Hi Greg,

This backport is for linux-7.3.y and linux-6.12.y. Both still have the
vulnerable cfg80211_find_ie() call in rtw89_core_cancel_6ghz_probe_tx()
that the upstream commit removes.

Thanks,
Tanuj
