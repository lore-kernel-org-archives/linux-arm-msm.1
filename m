Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838883;
	b=eu80uSZPHvBLQ9d0ceNEmVOHKl6MzXJw2SXbEYtC7aqdT5DSeEqEoROjFAiZwo37NNJm
	 gtcaT4DELcpHqY/0csLocQyYgRH7gA8gsomFk2zG+Ah2eGhshZmvmSK45T/1a+1RZKUBX
	 wTF3CJhOOMv+z2bYRBpObdlZY7IdB4Ea5BAPqPNRl+zD+r4bqJFwK+edamtaQWXiHclKq
	 ptbBPxqFRs/CZ7kksK0TLhfVOVko0WtSIQ/Ygzh8ea3B7fJNN007AeZx/REWr9OZzYRgg
	 cGKx/2tWM2M1UXySgCN3LCN41aoaqXGdIE5AvoMSTwAp2JUV1DdANhfqjeHj6LY7/Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
	b=NsSU7SqZPEJV5GIkdMl592Adv7nHVmrFrtb6mxwbJvjSSsNXZ2SX8S3PpJ3g/+C625+8
	 /j/yV1omyCzb7OOPsPT5l7A3o105m6FD4O93cXVNcPhQwakWfvYy566dvb9Tyaa3GkTTK
	 HM3xsNcPuqiXvUbIFQAp932LD0wvktnEZkrhpmurkOBA4Dv/Aln0J31hyfQJijy1RNUlb
	 CC1P7Pk+gfCAa4TnREu4oA4Xw2thTzNo8XcLe6AmbzlMSoiUDwR1pUj7XTxHjsPbdx6JW
	 CG/e51c4zFe80K1YEutR2csrijvCm5Yxou7CIUbyGpYN3peUjmThflnfMwkjs13JClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qhff95cs;
	arc=none smtp.remote-ip=74.125.228.131
Received: from mail-ej2-f3.google.com (mail-ej2-f3.google.com [74.125.228.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F42606A32A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 17:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F42606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qhff95cs
Received: by mail-ej2-f3.google.com with SMTP id a640c23a62f3a-c5270391b33so38944266b.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838881; x=1797443681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
        b=Qhff95csyGBhutF8Pe0QbSC6LgdRvBJRp5M6kROg9bpD1n/DS3wTfsbbgZ6h0wilRP
         xDH7THUb/RmWo4Q9TAmVoSo9SdmDvXNuVRA7NCTtVZceURAT2TblkFzomQWtoZe/7heL
         fWmqzNkD0dZJm6/WQyBMEHeOUOfEzWGsSno/oobQPeMin5DBht2I+z8n0aRWIjnSnG8S
         gMwlvym+FVr7AWbVXIpK54eJqCOc0E/TzCUrhlQvypyLGFVYkxBX9mhNB0G/0g+MftHA
         1tvWX466d7A1H8RxJGgSLTzeek4lu3Np61PbAizr/9Z93AHUDr/8ZTpXFI6USXCHwRZp
         BzYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838881; x=1797443681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
        b=dfr/q5lw/u+4HhJIWkeRpswQ9nCnC1jeKY+Fjz3FSCthP8n/KimofeWZ0IAqlrQmHm
         9lDEqNPBn3MUbRwB4Z9AeZrnWI+bQb+sDvg7iM+BiIZgMIWZGD9jtQtmSOdomo6ztF4l
         4OvKRx1BML80wAmLrp+TB8ReKouQthPNjXbu21EmcmPLrVA/6rUcft8f6W0VFRHcYmMb
         qSw8RXThRgLbOLlhNlkuHhNN98bHGUT3NVkcf/zgwpBTwAxIbRdWACIN3WUTg/ly6NHF
         4FBno87ka04uS9/M/vd9c8tsqQ+FxBSlsRDyFQgUNyqLE1jIqLH38t8pJgeDVCYvbspB
         qbDg==
X-Forwarded-Encrypted: i=1; AL+hErHEqf7jaHM4+Mb/dfG9LJ+aCNP+uzNvoCoyhEAGbbtGmJbzl52j3qr7Ouf7zgb5VMjpxzXeH+/Zh2hsBouv@vger.kernel.org
X-Gm-Message-State: AB4q+uEPDjX7uL09vDcePvBw7lT/7TXKYweC8ui9Kw/uJCCrezQxRppF
	zJ46NMaTny3j/RjzdOuRtODPX8j7cVcVnvsuwX8Sb9Wcnc9ehYaIYKXg
X-Gm-Gg: AZFdTZfBGM13d/Gu4VF5i5hdUPD8aPVHWJay7n+tk7di0HU+uR6jsAt3LDKrqS0yPkL
	z+Se2c8waljK0LjFb54+Q+YLSuDZpGWYYT4wf+zLGTGwLuqkFkkQ2RswbRnYp0ssXZ1eyU8jqVe
	yCvsH0qPT6EUS4Ykh84/rtMc354Yq02RAahYH34zRxr+XIQDG1p2EJ0aZp6TsKsAK2tuGePeDod
	b38pITPZ/lhn2Crdk7xhE3HzORtXhzQtOhP3+OjIYc4iHJ6uemg+3Y3qDhGAcPlNHYS9sN2kmey
	hGfVk/KItHnWWnKUbLW/21FOMKZySgDSwTFAeTrNZJDPsdoxhHF02vC0kMfX5VPfaPSOudFUZxC
	h/3BlVUtYLi3ypc/N6u6pXjlWUpn8xkd6g3bcHvGX+0qXWi94ger5IEzH0srpuIMDclKFZ89ito
	bm5hdedzfwSd0enuwx1yjr0FjKq0u+qgHHUUx0UaqTaro1XIBNntbQHeb6c7IL/HGvXvtfTpmpm
	Nsm2DgKyAjJ4bpBsSY+RPc2+usgYlC5p82GGM5pUxMjkwZ/xCUVc7xAqfzNfFjaj4DJrwCA0mf/
	AsP0MlLCwMxcaxRn9IV4R4DUPYBcsjAzphalrcvHaAhNb8zkcYtVFZptPpqOjckrmFokRZ0PDjz
	JImhR8ZPnbd62wCEhEvCuhyjdjmc=
X-Received: by 2002:a17:907:84e:b0:c55:9f2c:c351 with SMTP id a640c23a62f3a-c559f2cc628mr161081166b.34.1796838880991;
        Wed, 09 Dec 2026 09:54:40 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597983fedsm100658466b.8.2026.12.09.09.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:54:40 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: Dmitry Baryshkov <lumag@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: read the sink again when its EDID was dropped
Date: Wed,  9 Dec 2026 18:54:29 +0100
Message-ID: <20261209175429.291221-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-257246@kernel.org>
References: <sashiko-outbox-257246@kernel.org>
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

On Tue, Dec 08, 2026 at 06:18:57PM +0000, sashiko-bot@kernel.org wrote:
> - [High] drm/msm/dp: unlocked edid_blob_ptr access in
>   msm_dp_hpd_plug_handle()
> - [High] drm/msm/dp: re-running msm_dp_display_process_hpd_high()
>   disrupts active links
> - [Medium] drm/msm/dp: forced-on connectors bypass
>   msm_dp_hpd_plug_handle() and lose EDID
> - [Low] drm/msm/dp: duplicated HPD-high setup in
>   msm_dp_hpd_plug_handle()

These are right; please don't apply this version. Re-running the plug
path was the wrong place for the fix.

Shawn has since posted a fix for another case of the same commit [1]:
.detect() sets dp->plugged first, so the sink is never read at all. His
fix runs msm_dp_display_process_hpd_high() on every plug event again,
which would also cover the forced-off case here, but the bot raised the
same two points against it.

Before I send v2, which direction would you prefer?

1. If Shawn's approach is the way forward, I'll drop this patch.

2. Keep reading the EDID at plug time, keep a copy, and give it back to
   the connector in .get_modes() when the probe helper has cleared it.
   That runs under mode_config.mutex, needs no AUX traffic, and also
   covers "on" and "on-digital". nouveau handles the same case this
   way. I have it tested on SM8550: after forcing the connector off and
   then setting detect, on or on-digital, the full mode list comes back
   instead of 640x480 only.

3. Provide the EDID through .edid_read (DRM_BRIDGE_OP_EDID), so that it
   is read on every probe.

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/

Thanks,
Zhongyuan
