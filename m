Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740231;
	b=ITIcr1viMN4m1+AP8nniBlVBMeGGLfF8sVCekfE9AI9u18+CFPMHHP7N8vOZNodw4D/F
	 1o3unB3SivFpg0C7+do1QMQfkfItf2RqYZXAAhmlKgp2bZjzP/p5s36kQLPgKG2g4j2rY
	 hjvyXR8u+pFfEZeJd19+0HENWOFg8fw3mpR2OG+D9e2jxYsO3p0YUwgPM4F0SHESJx4Q2
	 RBZQ7KnZwf8d3qQQp0NOg+3EEP9WhbVGxbCp6li+57ri1Lwu6MPrlI8+lgi++JdhKL7X0
	 7dOed7RPbBfVLkI6yhU0A4RHWNsmvpvlN8yt/twXXr3DGqJ7ThbBBcqD+I4BvpIalWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
	b=24p7PIvxv+3g1XSoP5xZbJLppGpsVH0HmanP0/Djl/EN0Jb6ayw4eIuKMvIFsu3sRI5C
	 jGy2MovHDjMhjabk45OEjZ9UMjXJhTvipCosm50+kqmaizrScK+lmNrLLqZB3uuSs8L8U
	 TH3PDGe++M87CjLXL6yPGZ2UccPhcC1gCUXHbDQNZTb7DwQ2baACzMtNUxj4v3V6EUb+s
	 HUKVJOsOVZD7VukiwQ/EvjLuf17/ycz8ied/ryrBOodB1PG0BItK0UIKlxZnJii9Ppctf
	 sGV6h6cpTS2BygpxeQUhhfTTQWDCLPxGGHnG62g+fLN4feZIgJqIZRu0iSgZL3MBlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUFAGNrS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C431606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C431606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUFAGNrS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4895931f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798740229; x=1799345029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
        b=DUFAGNrSX4VldS7LJj+JbzKCvNldG1h7myFz1HynZmuFCqoAxl16ZX2iRfYGQsLOQS
         9kbnJiTltTcj/EAa3jk0rFMFtCVaryombIYrxBN6SWZvN9k0fHqfybgQzQeWRtxSChql
         tRF6OBWY+EsjIwGtq1OmBKcXWW00GV37Pjb9XjpFFh5JC1auK+1dgDxWqeSQxyjKTkmN
         k96EkXzflBKxSIIOcclJIDt8BNuPSJV1FyhipeDQQPTIoQB3ab7/kA36/7ZBdOY63R50
         QAiroChYPMNI9U41gVMsH8zAx+xLL/NYXsdJyEpW3TTpglpKHkouEoeYbcZMhhXv/46e
         Hiiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740229; x=1799345029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
        b=H1ztPh8G8wjUfe41S/DnOb5WPp1YDYM3kolJ8xFr+uyiVIhgdj4RHUTVyfEB7PM/N3
         98+YVoovvI0gvtfrldSRNdw80t9lbwWQqqUwTYv6hCswOAhWEw7D+IzjovEBtuiLaWDA
         6H+k9bhgd3O0q7pZlB0qX9sYNyNX/1v30yjqxXHYPbSTf7r0DAUb7YhocGchga5mfym/
         gqS7U2ki5CAFoszzU7ROewPeH3I3gycj9+HpbI+KSdMUoNInBqt2FbLCmI74rVIn2TyS
         hZOpsB8tNZdXAMK69L/qA/tOUbo/ZvQeYm+MnenALGzViFG0dkjsyF6xfts0ZnYVaedJ
         4iwQ==
X-Forwarded-Encrypted: i=1; AL+hErGYyjV7Rrb/jEzuxvkg+y2nmkS7o0QjvsizTkhx1Zq0LczKzEMFpR2RL5mXIMxKFP0G/4HdDoTaOsEdhN/o@vger.kernel.org
X-Gm-Message-State: AB4q+uFIFMaQkbhw8HtYhaAzUWUFBXiBajgE8y3R0DfBgOlt4ecVyT6b
	/N9h44LuRcw4FaBfC64mHzDhClekqIWWnGP8fPTQPIYBxvMcGhi0XmsJ
X-Gm-Gg: AZFdTZfbVCjmbap1UulXkqK0Ou1b0s9LxXnRBhel0/QIRN9y4L5wUGIfNJhngUiV6Sh
	UswRZsywSLj5EvugWiEWN4uJWzESfEPpE3mahGK7QBD4gmCtpPDJLRDNc0b++dQ/4jUc2N/JHxt
	iqU0SsWf2vGKNdV1mY1xp3txBXkXoqts0OuQEwEIE5XzoW1KiNgPmNfYO8kplhbwECPAEHzcCy1
	FpawBhtkEAT6bPjDHhu3W5k/ZJJKguKV7oh1A85GtcqyJoDEv0SrvoC8Zeh24ipWLTF5Ts8o8pj
	18ZMQqs3Z8OywI6a1pOgHu57J/VXcmwT0Z1i7fpk+4A52Q73AKrsy6KZX2rd8YYm7nroqQtdIhE
	/9dedr0aIYAn2SlGzqwk/mMrRTS9jyIBI7Y68RubxdKeETP19VUa1uRk1pc88wQHA95O4lnmhmI
	YNi/0XUQP5Sj8y1g8akgJux7OpYD2qEeEszE+bTiuKLWRVG5nLTscEZjX0LBbi+hD8WlP0ZDcTC
	YEiWXPc2pRlDFMC/g4s9Hm9A/8xYGrmZ7jx8NOV/x7ZB8kybxGO+WqOiD41m/i0ENAVMxnJrJQj
	mOlwXWN/Z0ocYhy0ZjMcoxUelIRkDlSy4CMGvULWMz7kje9bYjRXHdjZRW/dMpQlWO17s9fAzbT
	1SK/veR7Wkl+I/yA36Xp9bsjcey409Q05f72QbVulJr5Yc/EIM+jS9mzB/nCvaQ+HbOl6m6ulXk
	yQmM5f6vcRqrFtQ9ha
X-Received: by 2002:a5d:5d88:0:b0:4ef:e29:3975 with SMTP id ffacd0b85a97d-4effb7a5b69mr49066981f8f.8.1798740229124;
        Thu, 31 Dec 2026 10:03:49 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm71560516f8f.38.2026.12.31.10.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:03:48 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: nicoangelodelacruz@gmail.com
Cc: robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	akhilpo@oss.qualcomm.com,
	konradybcio@kernel.org,
	sean@poorly.run,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	cwabbott0@gmail.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 2/4] drm/msm: free the crash state asynchronously
Date: Thu, 31 Dec 2026 19:03:36 +0100
Message-ID: <20261231180336.414962-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261101175553.53746-3-nicoangelodelacruz@gmail.com>
References: <20261101175553.53746-1-nicoangelodelacruz@gmail.com> <20261101175553.53746-3-nicoangelodelacruz@gmail.com>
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

On Mon, Nov 02, 2026 at 01:55:51AM +0800, Nico Angelo Dela Cruz wrote:
> msm_gpu_devcoredump_free() then calls msm_gpu_crashstate_put(), which
> does mutex_lock(&gpu->lock) and so recursively takes a mutex the
> caller already holds.

I hit this deadlock in normal use, with devcoredump enabled, on a Surface
Pro 11 (X1E80100, Adreno X1-85) running 7.4. A game had used up the
memory and the GPU was reporting faults. The screen froze until a reboot:

  INFO: task irq/149-arm-smm:1149 blocked for more than 122 seconds.
   mutex_lock+0x50/0x68
   msm_gpu_devcoredump_free+0x24/0x60 [msm]
   devcd_dev_release+0x28/0x80
   device_release+0x44/0xf0
   kobject_put+0xb0/0x2c8
   put_device+0x1c/0x40
   dev_coredumpm_timeout+0x27c/0x2c8
   msm_gpu_crashstate_capture+0x3c0/0x4b8 [msm]
   msm_gpu_fault_crashstate_capture+0x148/0x1e0 [msm]
   adreno_fault_handler+0x218/0x2a0 [msm]
   a6xx_fault_handler+0x2e0/0x528 [msm]
   msm_gpu_fault_handler+0x84/0xf0 [msm]
   report_iommu_fault+0x44/0x130
   arm_smmu_context_fault+0xac/0x1a8
  INFO: task irq/149-arm-smm:1149 is blocked on a mutex likely owned by
  task irq/149-arm-smm:1149.

The trace goes through put_device(), so here it looks like device_add()
failed after devcd had been allocated. The kernel was reporting page
allocation failures at the time.

I saw it once. My kernel has local patches, but msm_gpu.c was unmodified.
I have not tested your patch. From reading the code, it covers this path
too, as the free callback no longer takes gpu->lock directly.

Is a new version of this series planned?

The trace was analysed with an AI assistant (Claude).
