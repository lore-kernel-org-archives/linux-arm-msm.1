Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243200;
	b=BB0lL+xDXLxlzaMsPOPcPXwvrr6FJDOXt3iAXEx/Rj6OP3K90UiO0QLWG1Zl8W0duOWW
	 hN1xoMFARg4vmjiNXAkfzF5JjqKZHdCV2VhNCvD2t74tVKPFWWMSMTuIEMchw0LyUj/58
	 G23AJ8PyKACQspt/cjC0y1r3EenVBjgSimLpikcMBtBJey5Gzd2j2sC6l9cqefa5uPE7R
	 DP3ShFUeD6HZOA5ONPKkHlGB4oqvtX4SFnOCvKLjPywysSvFFswMceNDl4PvN+A0M2Gxl
	 1msloFGoyBg9mNjRqijYar+1ypNgPPUyGA4+VOTloinaX+CG5dq1VWT3y2yBVlKpTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
	b=REmu8rRVtINHBh2Fp0xYqkSKJHdY1JCiAOYy5uUu7ceuQ5hCVHvHCCaeV+UuvIJ6xA87
	 eT81u+u3W3zdwvgfbxkzEG/tzgkUIOXPduuy5lbs2+x6tvJ2ejRWybr4U/WO3nmXRZOGr
	 06yDPL4y9XdSPk2EyiATt/fbqFtzMoSxLRc5RZXs/FNzFn8Awz97mVzoQxkCEkHZPEfor
	 ZrjLzmAwX5Gg2qWIz+O7tnKxai3Qv0A7Isvn8ugfH5+sRQxXwyCfTlYbibWhbH6pqcciQ
	 5zj41AyMOxLybypUpRx2Q8jtTh8GnOBC/L4qoe3DbBD8CJauadXlkBLkUzpGENcLfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjpVZWei;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBC3606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CBC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjpVZWei
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so20258985e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243198; x=1798847998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
        b=OjpVZWeiCm4guMaWprd1SkfPdtIcu6aoEk+JI9ZCTq+GFSPK27N3ZTS5cBJVtDo9+V
         csdxfG6aoiae1EFogjc+jvvvB2MX4ZRTRSAgQr0BXOvun6nEXtrfNf0OSYa2Xb/TCfg+
         rORyWhnOdrA9muPIohCkU0nAvj00FX0HI1ybkIxTFmYhAexEG05xsnS0oQb8zYWwyuJj
         chu0jAhmpbGBy3KnzIgKRTMs59nf60FtOzDUrerd9lM0Et9blLGi4nKqA2NUfAeSI1Xi
         YggFkxZDIodGI3tqJp0ZTqQUI0q1rAK6U656XGd9Wu4eokWlqKie/TTdsDhRMXj2K1t5
         WySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243198; x=1798847998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
        b=ylXvKj2mqhBsdYpqHUK7435EVDYWiiwHN3g4enD51n2ZLGSq8TVFWsa9cxuC4U812k
         SbN2PW9hDQpi7c3KgryARORQYMxT1YL/wb9872hz+w6apbw7L/oh1A3BBBRrC5FZrlTl
         /8dIIrMhUHxD3+XG/+WDdXXxtPcM2yYxPIWAy87ByaDWgZsSh22fSFctUtnibMMLF/9X
         Rt34oVjgjhwpV7lQWhQrF85pfz00wOffzEambrV8SH6z9CqV+uakeX8fNY2P7zVhRzO6
         TbaUp2Q+uNcPpXS7lQCsgbWmwUAwXtrR7MNGVCcNgYSP2S5tLlksHm5Bhh4fT3Q5FanX
         1vFw==
X-Forwarded-Encrypted: i=1; AL+hErEzpVm2ZXNVSFwHnOuz4lAtli8neSUlvhjmJ+uvyeneSKjS0/mDExd/QmA4Mk4aJO96VEHlCdMPXkGTRRKf@vger.kernel.org
X-Gm-Message-State: AB4q+uEdLcEh3d1VkFwVR0Z0tjPBU5YCrGHxprTLg8ESEdLTfqQNTKib
	07PHAw0ERdp/BdphpdjcPXB8Jtdq1jK5u75jGm/UQy0MAWQgJo2G1bE=
X-Gm-Gg: AZFdTZdi6fEnBtBUZI7ehrd16ZLcGNE3WFLxh/lVP16XVVSWWG9mxv2xGzrYr3Dcri2
	uUVZEGisNRnScxzs1NKTZ+Kf/6hrhoNvssGl9xQViPbNgcmdS9QUNRO/7dNEK6wBvjgpQxBM2rp
	vDCOWD6wnEhqjUiapF3oHyMMTkeuWvy/dS3tao0IBV2iGXP1dRP52BzqB5xpjvpls1RZWr86Isi
	HBobxUYoWcHpaa7FrFpQmvwtPGdE73l+y59k9KOkvb75nzeow7Wsap+WNFLyUTyWe9D6OUE9/ui
	zA2/plm1xyC9rWRO5fFIf3ZvtaDkF/biCss1GHSQWz9RL4Fx5M3MiRlWmQ+maeXTUfsZXWfS2KO
	GjlNHBSuryd+M2SSNpQcyndzWYyOyTkcXKCrxK0QOYAxWMQ+27iJLHg1kBmzow80Vv3LRR6wvT8
	oNpgljKP6zubThkEIqb/ewZGZcxws7Xo/iyEB9KwRaZYZyMgR+w5l2/xmiensvYPSdIEFpCnmfE
	H13UZR2mxGZf2p+7xAaJS68ZQvTWl6Rrp5zH9r7YyVdfZjECeiEhvPpsB21TtCRB4zO7RCsb2wF
	OEkX1HYOb0NbznWjFJgeo2exG2vyjXbA89ZhtQsv+QK5CTbeRuXTThc5ira7Zo0g7Z0w72LB+RB
	MFH13qIZJviqvUCZP6Q==
X-Received: by 2002:a05:6000:200c:b0:4ef:ecf4:f6d4 with SMTP id ffacd0b85a97d-4effe8b98camr26267873f8f.7.1798243198478;
        Fri, 25 Dec 2026 15:59:58 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm38203548f8f.25.2026.12.25.15.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:59:57 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: 26rote@gmail.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	andrzej.hajda@intel.com,
	dri-devel@lists.freedesktop.org,
	jernej.skrabec@gmail.com,
	jonas@kwiboo.se,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on hpd_enable
Date: Sat, 26 Dec 2026 00:59:53 +0100
Message-ID: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129232930.353-1-26rote@gmail.com>
References: <20261129232930.353-1-26rote@gmail.com>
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

Hi Yongxing, Joonhoe,

We ran into the same issue on a QCS6490 board when cold-booting with a
USB-C DisplayPort monitor already plugged in.

One thing we noticed while testing a fix locally is that caching
last_status in struct drm_aux_hpd_bridge_data still leaves a window
where the initial event can be lost. Because drm_aux_hpd_bridge_data is
only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
probes, auxiliary_get_drvdata(adev) is still NULL and the notification
is dropped on the early return.

Putting the cached status and lock in a small wrapper around struct
auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
that and also gives a single mutex to serialize notify against the
replay work and hpd_disable.

Yongxing, are you still planning to send a v2? If you don't have time at
the moment, I'd be happy to send a v2 with your Co-developed-by.

Thanks,
Gianfranco
