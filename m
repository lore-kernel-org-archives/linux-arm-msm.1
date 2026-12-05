Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481727;
	b=vEgL3dxLeQSTLOarWJQBzZndzJ5+KvGqv2awiBQ5Y43X3mVnuNxERKsz6dlzppYDlaU9
	 e99ooPAe7DLihwte0N1r8/kustqon/P8dZD8KsGZw787emRU5c7tdtqyb8hFy0HYARcPH
	 zJXlBWt5B16+I9HPj8ZrEClS25szRwW1+Ce3xTP7PwAkCITrS6U1dyonp+tph6SsqHkya
	 PUoKJnGHNvU6EaNBpSvRQfbYJHgWbf+Nz2Actx6nZS0VuJRs2Jv15//VobPseCg4tARdg
	 Nnw54p5B8if7p3rpNM+reh6E8ip47/Mmr10li2QmmJeGPXRfVQVvXq9zckp3IIED9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
	b=GrB1qvAT7GxgcZresjOFQZ7sWEILO7VVvJuRa/25YpItdKnQg+vMSlJ/5VPF+VkNnjtB
	 eC5L0C+l/JuCtU9x19hR7cfoyRxz/8AF/8VXGNKugVZ5Ufrp43PNJg5BU0A6NU7aDnN2r
	 qz6p7TxjTx4oxArvdM5TTntWj+ZzeHfk/vY1mS1hciBSdbUOGnsYflYUuugXGxiMrEjbM
	 nDEdB4T2uKX2oQ+X/D3gkfC9HODyhlj3u1QxVlnGIU4v/zVPG+7IX6ILdD7XNSEV1UQ5V
	 m9uNq4UpiJyg5ITsB6KeYAnur0ur0+EF9UY1tjhGrmJ5bF6WVP7jrG7syW/KEJKk/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lHSgyrAD;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87389606A330
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 14:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87389606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lHSgyrAD
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91ebf4cd218so17662776d6.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 06:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796481725; x=1797086525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
        b=lHSgyrADnurUtiQFyEhKxaurwuJjKMVa/BK7VQvRJv5SQvbmNchPtg/AiEtwqegSs4
         EGtMOTFCUuoJzOcVWdeQ0mG2YkWas8dDeoHZ3b9HOwgiricEC6J7ny/TyHkT6TY5EFpL
         t19J7En07mlmassa4OZayu2Gj+O0nWEC2kdCskqZjPHYF5I5CtfCi3uCezKU36UNP+Nw
         DPB73nWOQnIWUmPXDFYM8JtCp1/d44sHA3C2HcHuhaGK5NZMy37U9NiJVNTHICVu4rUv
         1lsFYFlcQeE71xbSh9qV33RH9HA6b/CiZwCqOpog8iyw20K8t4LoxrsmohAtTgb6djUb
         ttmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481725; x=1797086525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
        b=X+e2D26mJJVQSkE9PUn+RI+Xh9z+jeG6f9gKP5AR5k2JI7jUK/lsD3jYUMcXV5c7sQ
         oDWjpHuTjtxufXj1zkEJlsPQoIyFJaZDFUyizqypGwQX0JeJ9zSMJcsQtTUOdQ49Wr/V
         ADx6I/YxqJGyiJ5NsGogSiEHTujVs8bAdMPBnHVoVmesfcqeOVwy61UdaVN2sQ4JjaLF
         Sk/59szYelaf+FR7f8Vlb1qxhWIzxuZAFW+hM9bMn945pSRA+bZI8h3GuwowaLfNk6RO
         TByOBBzd6tB+KppuT0pLJzqcCCG7ZoX3RNWmnf+S7Jr1szWMPv5mZiIcJKNVg5OE65/C
         +vSA==
X-Forwarded-Encrypted: i=1; AL+hErHQay9hPmi0pDe5e94eaOnO9a8ndwo9V0PYFr138obgthYIWBtZvuT9YN3MsQORx3Le31FawNJ0pm+YvyMu@vger.kernel.org
X-Gm-Message-State: AB4q+uF0c6fL1iPBVEZyEB8xR1jShduRQx9PiO0bbrfibPldw34XStIJ
	VmebI3wPMfEEsiUALfmd3VaIBly9Tfu7kjM51WmgQgXvctIzP+S9AEeYfSnfEiv+/L0=
X-Gm-Gg: AZFdTZfGL25ZEdK0gZr8pMlHdUBS3l4Z/tLV6rf0ObxqrfeKMoiusKmC0DeKb4nuWhQ
	OXCxWfM8H0mKmvSojjqYE/ND6gv3/tVYRZFLdwp1XhP4mjifgi3yNmYDLzV5t+h0QI4RL1Mm2Ik
	tocSEKNcKEJ239uEenbwTTlpFDSpf13GOpWAIDjZoHkyJFQpgfHakUhv/8MpqSDb7PQcbl7KCFe
	dHoEpKlkfA0AiM/m8Ksefe+8NRJRx58IKOvvKCv6RHMKASlU0PqhscQWr+jSuQ2C2IKQevP8Af3
	+9XNpApf1zlnlYgqS+u5+QnqufG76TJDW5yz856j/EuNkTyj97luwSVTyPqG8APZni7st/Cpsrp
	mVOFUMIweU/dD2YuTbERMVxcUIIXHnaAh9BghDTjBV73K5jKGEBfCLMiI3LDiKUR/2nV+WR+N9E
	iMeiNE+Mq+MEmmMpRMlQfrzQl/goh/oN9dr6Q2QOFZY6Oy49hs7gxhpH0b3jZHp4YtQDuvN4msS
	HdjAjP8Ve76vBIMEVhnen+G4OuofEh6gVnCdiyURmUjkbN1QuR1c7PN6qHSLEWO8aALrXRyUJNW
	qp/I8Q==
X-Received: by 2002:ad4:5c44:0:b0:921:39bc:92a0 with SMTP id 6a1803df08f44-921e23b9c15mr81552856d6.5.1796481725402;
        Sat, 05 Dec 2026 06:42:05 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::4])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm47436766d6.3.2026.12.05.06.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:42:05 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Burke Cates <burke.cates@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Sat,  5 Dec 2026 09:41:57 -0500
Message-ID: <20261205144157.25843-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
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

On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> A Tested-by would help if you find the time.

I am now carrying this 9-line patch on top of v7.4-rc5 on the Dell XPS
13 9345 (X1E80100) as my daily kernel. Normal boots, external DP
modesets, and hot-unplug/replug cycles work without regression, but the
organic disp_cc_mdss_dptx1_link_clk -16 failure is intermittent and has
not reproduced yet on the patched kernel, so the !power_on path has not
been exercised yet.

No Tested-by yet on the failure path, and please do not hold anything
waiting on me; I will follow up with a Tested-by once ctrl_link -16
hits organically and survives post_disable.

Thanks,
Liviu
