Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818612;
	b=TrlItoO5sbxmnsYgszDQygoKIWFlIOEB9qINqq0QGUIxMkh7eDJBWa6lCGizuSEx3hOA
	 g+MsC+4hDHMDys1JzU9J4erlXO+8lfy1i2qFl6c4fbxSyH08rGz4TrmUZbfh9pgtIjVWD
	 IncUddGq0Lvr6knpo3YwwFYLxckfsarrKA6g0ZPho4PHV/aR9wQkfIAtfS7q+q25MqO6h
	 hAFHtwm6+ta1/2FNUIBgk+v/R+SYaMejCcHhH8z/0jBuXFKLqm2B/ZLlFWxvlhrKitSMe
	 B4cugtbTV7Cap/Ouh0ILiEuxGDi03jAWDEhszejCg7LuQ7421PPHD8OQjBt5r581yGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
	b=BZmGGXqojU1Tt4CqUihgt7qJEMnmJh3+UIYg2GXM/GlZToyyKNeOmzpjWQ1NcqvRX0aZ
	 Wa0qEwxWN2dqOK3qNBJmuVKhQQvi/mDihqetjVaDry71hH+rcJjzTm5HHMepspJ8zeJ/9
	 72UfNZToU/FeHkzw8zxPzLD4rTrXJykK8kikackwMicwt0VnP8UbJedYHBG+wt+Of2MEs
	 30jGtPXJeNevPfDneI9pU62XwRGJoUdGdbjB/GGpMhNcqbiS+qUsthz3XSBOxfmys72ZS
	 /D3kI8mf2vFr7o4l75odhPXV1BR0XmRcxvaPRLXYv1623KdN3VgRVVWo42vEhvitXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=JzUX+8n6;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B4F606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B4F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=JzUX+8n6
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1558737c88.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818611; x=1797423411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=JzUX+8n6tLnTWz20wFj3RjqWnz3xNHjpSgxpNDiOVEAtqNZaI+95/Gyfd+zEq7ND0/
         95zKyybxp7MkG862n7YE8N/tHdGnMTGVTZYYRL0ipPj7NkgT/F++w9M8T1hAGABesar/
         Zub4JOu7EMSj6pN68eB9eOsaNCHzetBPwzfGc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818611; x=1797423411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=ehE5NddLNUhtc/iVC++ogX+bsWyIDVNMHE5xc2cOs6SEdVX6kF432/BRVcLEbTova9
         Mgvpfw4J4Ut1phP25a4wAUGRjF7NXJip+xFOLWafTIjNKRZYdNQVFxLpw1StWpd5qBQE
         eHipJQ3cXrqbbf4ZqevfkrcVybdmFNYX0OyqfyT21fUdlq1h9/Z6wuhUQCzKmG0OFyK+
         XVlyGGCoJh6bRGInaGhwQ1nbMSNRmzFr+11A/KFiCB/HhHOhrf2ewB1qC2riAH2WbeQE
         kEIfqM1PxVDtHMds72KkVjpJN5ejJIMsAC9PEVrVH9Faeyj+xi87DBDpP9qDxavFx/Fx
         Ef+w==
X-Forwarded-Encrypted: i=1; AL+hErHH7BeDU2xW+uIFXj9kP7HqWbMhGJOdQi7xfsm0KGP4w7iS6HTlWoC7YlNarIsh30pHdaqFA+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CfWShOmoxIxMpCFQsFVHIibkWoE/20ysP/1QCQz3gc7m5c4YN
	qjhagA0XtIHhSbdWAoz6f/X4hZRelzHJApvkHiv+lIC3doYS4+OHmNMzRa6TUsjoP/0=
X-Gm-Gg: AZFdTZeYIXkUX4uEE5JtMU4hRww5d5ZN3q2O6wyZMjiMu51QsW8InApZeYqI/vtaz3D
	JoAlWPiEWvrq5GGHjB/w4PsvM9dFdCn1YWNUFH/2tVORygIIyS9GGDsjbDTPgvXwee1qmCBgJ4P
	dL12PXC3O/ApB3DTMRrkWer6TYpcZsy58A/Cuou+Xer69Zp3nNZ9CMC99KkNFQ7OqS/JkaYpIvF
	7skbTiUbu/bDRnnSbQhIWIum5tt3Ig+Pf8epl6Mjwwg0rYGhBuS/JREdLDScNmmH/WDqzT0s3Od
	CXjTahIaSBD0C9JBCfHgJYnR5NxSmfwGxJ6Qd4SXv4ohk6ISKDNBPakZcSjsIAY5dT6yBpt6gTf
	X4i/m/O7a06CDmOiERy/weJIdVjc3fShK5x9mGgHhnXfCcVbdiKzIdpVZV3Xs6OVg9fAOVWwXXG
	oGWU7Pt2llWDpYy8VIBZMA6rTNrzVrQpuiEpzsZZBydLKLP9EZS2CIZTpNMxWxxzSovUjWAwi4V
	+9nO/ljLrC1XoSPgg//aoLefzo4PAhs9M8VIUH2NJV8+5FuvIK8lo0+AaLW55na00HufWehKv+Y
	H2B4LLdXX7uFWe4CWddfTXbTBDsG5Io/0S9TfSSpaE6p4eT4p8eBGms36cGw6eEtAoFnnwjyYQf
	gGnwX9ihILKg+qEwuPKazXoJZxaSEAJx8rQ==
X-Received: by 2002:a05:701b:4343:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5fe86585bmr2255793c88.31.1796818610794;
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 3/7] accel/rocket: Stop the scheduler before releasing the IOMMU group
Date: Wed,  9 Dec 2026 21:16:18 +0900
Message-ID: <20261209121618.432800-3-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:14AM +0000, Arun Iyengar wrote:
> A job that times out in between runs
> rocket_reset(), which detaches a NULL group and drops a runtime PM
> reference of a disabled device.

Nit: iommu_detach_group() takes group->mutex, so this is a NULL pointer
dereference rather than a detach. The cover letter says so, the commit
message could too.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>

Thanks,
Sidong
