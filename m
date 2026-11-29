Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795914867;
	b=WB+mDtzwXR6nDkMJ5Xqmup3vYMvcLeH8UDdEISXFbZQQbqcxeWHgSpXtydYfdBI/kmjh
	 hYz6GAdfWjiHL2wy7Z3gGnZmKtB2KFK97pS6H7keOQ2jg4VR0Ft0ZH5AmMLYVipvGHhiG
	 HEI3kJvlg+JY8yc6bFwttkTfYmmpE6833gTl18eayS7BZstEMm1ntqXiWrkBdk6oXL4h1
	 Y/xuK4/Z/jImx4dD1EwLMQvfSwIu+mRsPAb49AtwOh/q4stRa5XEUmO4Nz0nx9s+/EmGX
	 x0dYs+jr3/07C5g9Udhs3mOOFIs5JPtUkcYV6rh1T/RztQrODgYMVl77LjvAEmfd8YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795914867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
	b=encBuewPUH9niAA14G+Nor42Wbt4G+RQgO+qXDFPnp8H590ghFmBaxnLcNVbaDWyx8k9
	 P0C6fL93Bb5nBZYoYhYJ7IYoEatTF/wGbd3G+XgmZmR8W60ZPlrq5rDkc8QUu/REEWVr7
	 5Pi/Zn/hTh28zuL38YFKCMQiDmAOFck49NCm5dGRiU/YtODSqBGgO33V0zSnGpfOyGJU3
	 hrv7E8ijCnphPcsDysdx8292+7RyrgBkR/2O+4Alr5ezZouAn3aFeypZFVPcQ7zmNbyKq
	 PfeLnhbFozzU36WdjW6bR2Nse8PZQT8pKkZx+AdnhJdxU99W0HXS/2x00VS6ugMdvWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmwGZCw4;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4AF606A323
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4AF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmwGZCw4
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so54276305e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795914866; x=1796519666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
        b=pmwGZCw4KnqMryFZ6lR9fagY7l3fET5PmArl5uOMap1lUxAUj0n9pVRMTlO9PFwuZq
         yff5sDCydswRuxxyBfR9kyWIHeABNsDW/XUNO2SOPrl0sPzzSeDwh8H5e194Q0Jtl7wi
         yMwdF6YMd4kttSbbCN5w8kPYS+SH+Ryoh72ry65+92rpez8nopOopmAEvWOtXo4Va37/
         7v7w5az3cXd+O2fNMwyIP0nCn1pbPs3v1E7dcux9AEdwmBpEBPuYalajPHJ1hozolZN1
         w6ytGiGCpxlEPazvufSAewWUqvtU5LvxVyKetTAlwI1MMv+3IgFfITGVmjBxJuZJ2jtD
         puVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795914866; x=1796519666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
        b=zGdPw+BIsX+WYBpbK5u8ODY26AAntJdR1reTuRjRWa+dOxhgR5aGYmId5XRZbN2EYo
         vWM7wLiQCOUv9tj+0i7n8BM8It/QBs0r1CMaZmLj0S4MZ05q6U1oR4kKKErG8ZXDm8Zj
         ymMGyNhvhtUPKMweRovqXA0eEh704USNTecdHD1VvqOIg3UtkWUGOkBJNraRLNU95KN3
         1fxWz/lEjRNJa9xROvVH0k4tsIWFJ2pSX8UeN6V9C1PYZO/IU6OJSV+FElcpeBd19zu/
         jG+8zY1yMPE9iwhh8mzjjGRfUZVeroW6DHVfYPUxoIeMGicV1ubsm6rWFIqWpsRs2frL
         n4pw==
X-Forwarded-Encrypted: i=1; AL+hErGu25kDm6J4LhicJ7VNoLblveJPVL2snLloLpcBcU1NdGOiwjVWLS1FFMJWQvmZYTNB6OKtXU4oU9qZeJ+H@vger.kernel.org
X-Gm-Message-State: APuU4Z+MFgJpuU52A4dGpZafFikmk4HGyqod4M1VzIuNQhYntNKo9/he
	tLYaxbeN/IvcHm3gDd/oWqGGh1Wztpko8uRtjrfdzHWu46RzOYv3P37c
X-Gm-Gg: AZFdTZewM+Pb3HzfrGdME5syYyXsSGJpWQx+0ef46P/7Ex8ePaYAJr8Xiehv8ECLaPz
	3mYHihdesq7je9Xy/O/B/c2VpD2nJZfsEsAHO5KGu/Nf/Gqa/8Pv/KMOu0L8yivMvJQHKoQrt1t
	aLD2Xx/x1n7tcECMm++iwzJWHZz+oKqTy8oL5bnOl2Q+eM2i9c87EwB92ExNt8hMKa666Vp7/AR
	YEBzgAkd1oNHvCD69bfplipPDYPFskhhK+2uqL7KEZcX2Y7/O3hMFiUWaGh66qp3EW0mATNmtHR
	6s2HJAJgOr5weqkHjwzRzuFqU1uAD8E6KIWck2A01veNIKI1f95ZnvR1I2E7u9GhwH8QgVOxNWT
	lJt/OdX/KzZxo9Yw+BYi6IUGAK5hzxF4gfGtXWrzorarsjREsw25a+4TonfQKdo2eOak864bic3
	gC5Z5ze4XILZ4/T9dJ2FCLTSGXU64tXVmyZ5ZSkhLnNTb8tm0YPCKfXVK2o5/3KBlb9Xn35xUf0
	58Ciw0bqNt5ZI1wTHms7GtxRlwRrD7qoz19VJAOEZwJGVRnGVT0NuqyAP/4tJ3VUBB5G87XVT+F
	BDaREpG5aOdpDlh/z1qrwhQsAgGxqKKfdUQVN0HjZsVTOH9+x5g1QBO5eP23jE23TBv7531pT30
	=
X-Received: by 2002:a05:600c:670b:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bb88922df3mr554005625e9.12.1795914865840;
        Sat, 28 Nov 2026 17:14:25 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm477160375e9.3.2026.11.28.17.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:14:24 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: Re: [PATCH] drm/msm/dsi: skip dsi_wait4video_eng_busy() when BLOCK_DMA_WITHIN_FRAME is set
Date: Sun, 29 Nov 2026 04:14:22 +0300
Message-ID: <20261129011422.1009919-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-239188@kernel.org>
References: <20261129000502.983904-1-vlwwwwww@gmail.com> <sashiko-outbox-239188@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks for the review. Indeed, BLOCK_DMA_WITHIN_FRAME arbitrates
command-mode MDP vs DMA rather than video-mode BLLP, so gating the
video-mode wait on it is wrong and skipping dsi_wait4video_eng_busy()
unconditionally would risk triggering DMA near the end of BLLP on
other video-mode panels (and dsi_ctrl_config() was renamed to
dsi_ctrl_enable()).

Please drop this patch.
