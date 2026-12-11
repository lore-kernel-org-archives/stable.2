Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949994;
	b=WhnbAzF0jwtt2xvLpUz97ZoErh1cmMnBgANMn0OMM8ONuHFMs3iSeymPH7fekfsEPzUD
	 SrQJ27R0hs+M2Bh89TUgNEf9SPlYvSVbRUtSaDsMTRqiL/uw+YlqGdxtj4NfYCQjbNRCY
	 zNdvNvZf9L/uQEec7i6+gC32hh5xzFO1KOuFeN305fF+flBsH1Dqxch/nTkdSPRkVgNoS
	 wi0G0IbqP8Q8gOGl/AwN7KdStMZW1bgtsIG97yei2lKP+/zDkY1THkfausqa8kcEffwEQ
	 bwB7J34CZ0CAfHT01kf1h0hnIsbicpMLodFyinnO4mI1qNNF3rEbP9IWvGBba8c1UpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949994;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KXrIakbwtbSbLn6aiwdyxRByAXpGbQadf9bX7oL/3Ak=;
	b=CF2w0S+76DnPvepNaRVUO7H+S8z/z90RZ4gZPLFKFWMG5hGen5B73XL5G0/BL4SoVHSu
	 Q/z1fZc+USkxwYb9u+4MWCm9K4bCr9NMdgFgzUU3mo3/dBQLaFbaLncTa+QCWmDVE+rSJ
	 EZb+lsI9FDVPVMAgqDyvvLRBfYs/IwxnmKyIs8KYbFvOdQ+hWMekSiUWZWBljFQ+s2ICs
	 M97roXnmacaT8ID4izZ2sIkDw3zy0HYAEtFOEnCgQ93/zt3hFf3UfNlkZW2swwtoWcEhE
	 lg12N/1ae66D6Qy0v1Nrc3PJCE6q/WxCKgy300iPM1CtXGTonCnxKggO3TlGvxCjQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTQLT5Ke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF48606A31A;
	Fri, 11 Dec 2026 00:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTQLT5Ke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F48A1F0092B;
	Fri, 11 Dec 2026 00:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796949994;
	bh=KXrIakbwtbSbLn6aiwdyxRByAXpGbQadf9bX7oL/3Ak=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iTQLT5Kevk27Sfgi/tbVn1Iw6glmsEriT+3gsBsRWYY8DQrpczYrGcXGhNc2PaWia
	 IQeDB39MDt2YjoxC1pJmh+PDHnHF9mq5ZzKqZbD+BoplwpC6qFTezS26l7e+3uPJbm
	 85UJ7vMsOIxGbA2UiuQawuwBYVli2h/rm7rrIv3zh+ZG7sWyqi0PIws3B8FWv08MLd
	 cOHft850KGaC4d3pafKlkSk5196LhZAkLNRDvr8qD2yDkn0t5D9uo0Hk1koAwXjtf/
	 HQMyohIHciJxg0ZnABsr2sDDDmCtm2d4Z7xmadf6SHDHGOAq8Y50wYh4pldayB//3t
	 IwdL5NVN1eY3Q==
Message-ID: <2f88ec31-093c-4094-bc87-df9ee3fdf7f7@kernel.org>
Date: Fri, 11 Dec 2026 00:46:30 +0000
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
To: Bryan O'Donoghue <bod@kernel.org>,
 Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
 <gSh1kbsZwIGr2fp7eyoTNMaJ_1x_E7goIopFXymQ2mudgDmmA5EVxars6GLNhnDvXFXTMbXZw1z9zUOuk8eRVw==@protonmail.internalid>
 <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
 <3d6e5cfd-fb7f-4ed5-9f1e-9475e44c65f8@kernel.org>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <3d6e5cfd-fb7f-4ed5-9f1e-9475e44c65f8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 00:18, Bryan O'Donoghue wrote:
> struct iris_core {
>          enum iris_core_state                    state;
> <snip>
>          struct mutex                            lock; /* lock for core 
> related operations */
> };
> 
> So... is core->state, the literal state variable for the whole core 
> protected by this mutex or not ?
> 
> This code looks pretty racy to me right now.

struct iris_core{} is an absolute leviathan of a thing its as clear as 
mud what the core mutex actually protects - the whole iris_core struct 
would be the obvious thing but - I'd guess if we audited the code we'd 
find some pretty flaithiúlach [1] use of mutexs in this respect.

Actually I'm suggesting exactly that. A sober, incisive look at what 
exactly struct mutex is supposed to protect "lock for core related 
operations" ?

Means almost nothing - operations is what a CPU does constantly. Which 
operations ?

I'm picking on iris_core->state but it seems to me that a variable that 
lives in iris_core is therefore protected by iris_core->lock. Clearly 
that is not strictly enforced so to me the locking strategy here looks 
.. random.

The lock should spell out explicitly in as excruciating detail as 
possible what it in fact does and does not protect "core related 
operations" ain't it - I have no idea as a reviewer what that pertains 
to - not the state variable of iris_core ? There can't be a more 
important representation than the current state of the core.

[1] https://www.teanglann.ie/en/fgb/flaithi%C3%BAlach

---
bod
