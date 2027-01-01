Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835174;
	b=j/Bxxk4EgxjuKFKXOZ0Q21QAcU84NJXZq5vHcwx+ZMH7KPu0hYjk3+qZa3iNe17t9Viz
	 9Kwe93L2q/bDh1WGa3nh4D3FcNbW04LSMS8XkTjPvW9BfitbtPnub61KElzy19LBiv4Bf
	 sb90AXmQ+UM4sD3uebnXz1gr6fjUD5RuM44rcFtu/BDOFecEvVgL10hQUfdhIFqAZyHFD
	 lf+wLjfT1fRQdS3M4GTS53B+TRvwELIlTHmWdqobZ4tKYONYDIWsjxjm41ewWgdHakD9K
	 OINiD8ZEvQ8DKplx2lxCKyLclvOHEpHUBnyJVjTaEADvblerTiU5YjNA7lWEl7NwpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
	b=kPH8uzQMGPNz1cf5RWQeEzEU+GsYd/n2+Mh181Py6FzVl3YEaJ+BWm60JFcJ0RtJhdpa
	 jhJNvr77t3fJ5Cb0b4qPuJjIM8ZghZbzPWIUmwJUMypLEOtm/cUfOq7p2JoSWMqHhRGok
	 +VjQrBgop95dz1wQjyloyeir9s+JBI8oqby7frufiQCzLLicH3BKf8l/jKf42qa2w31vV
	 Vi/xOUuUQNFr9oDpHziZTga36Orz69vXkFI8y+hRzMWIchNT/bFmisF1qbY7hCwl/uUSp
	 bfAd1gWmz/wksJ8fzEBB9lWoH79kiTo6Az5RXemkejebiqFLr9YNxUM3iWNGAg4eXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhSNaxQ2;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3004B606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3004B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhSNaxQ2
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5624bc0023fso44485441cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835173; x=1799439973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
        b=bhSNaxQ2hEQUtR1qXRFehoqSUmEwcn7tqth7F/CFLlAYsowzPpipO2b+SUDU9v6Ssn
         oC9ZxFHv2TTelmfsJ1We0P1LYN4YoIHs80RTqFbC6GF+LZTuM3tS1f+CPhYvRwtZmqTp
         dD3kACHjrNhpwXaoCjUtzd75wlH0UrEVL+xN0X90uE2ypiG/YHipuvAuvr4yki9iUDpY
         Hu3gNt133IkGKNPONMMUK5hcsSK7+OSZCU7F/n6+2e15c1XrDFe4yapGsifvL+T4Gs2v
         UmDHmNNNSZYUkZjCmbg7YVoiDJOUHvGJ4xq63XpLg8ElO9uqClG7dWOfWB4sIlD7B3Fp
         sCbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835173; x=1799439973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
        b=AICUbdmHoB2I6Asfyiv7NSg5zCWwGOl+TMt05bZ39CCfl6o1LX9cJD7lXrP/r0Q4qK
         pjYrBXMTVbcYSosaMovNN5xbX/r/lNpPu1c5jH16A8Bf8ObR1MDkX62p7XerKERuZQS0
         Ks0LnUpVLRTJ2T0s5OFN/g6DUNs7zKPt28i+oZRJyqpjh6JqgqHAlQx/HwEKSJVSgYId
         g7baeWWSzJqDz8kyd5WueDH0svuT0Diy/9UZQEhuZCg2NikaB9S1kiK+f2XS+6KpQP3B
         om/VX5ILlY/OtENt+CqigJuLWBdVi/MYxAjCobVAAh4Bibph3ozMXkrKkbqW6+MB/WUt
         AD+w==
X-Forwarded-Encrypted: i=1; AL+hErE5JkBaxke04eYwNy2CJIm0KaxaJt477j5Uch0FPdls6qxw7y1nGF1hKhsLtWWXtgSZsgxlUQDLtfPvBTMT@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Z6+dLGp6qDZ9O9TLlK5K/RIuDG+y0xB5gLXAXIqSW77GoU7L
	JxgrsZ0I0AkGq9V+03REaZUANtUrOPIno3LW6/XBG6PKO2M9U6+UNS+yL+NsNsau3DKSyW8O
X-Gm-Gg: AZFdTZcHGuJnGp9Ik0qFxJ0R4RNR8qXZjU1YQr3SiuVJVzyhRwwwUm1zJYJU2KLthPY
	ynC6ko7MDHRX6jWGTZOvVlfwh/8gQgHNRK8zOpjVik1epdifxmsMLglK3YEIOKlf1fcB6ThSQS0
	DR2swOE9w3KxJzmz37RB9gWiM28uN3iWGHr2tTjLzTbOiwgplgWHVscvB6XFVGRah+CvKrFKUJi
	zQLSc7oTHFDgoQNM2q1QyQUZ9XcGwXKjuh3TQOJqk0wDdHKN+a3NjqGHTyYwvaw+hTq4bbnXyAH
	TjZellhRVkDDJUYwsTrfvgC7CKjq0ou7SjzmeA8EoWTQFg/CuJmNdvo7LxOTaBUgJHoLjkwggWK
	/0BRwT3QtmzEuUGy12ZEjdMUh12Ivd2QLqwangUSe5M2kR9oNC+eJAfYgIHQ38ftYm0ierTEizQ
	KNGL3s4qp+IQA/55dbBjUW/QS2xkRWCPZRf4S1lrFgXKVWg+DD5Zz9OjC/Kw5ILRI9vQn6vdM2n
	WlHClBqPICLqDTt/2BYTJqsgD1Zah138oub4vcFC+Yp5iM+FDGVXFk93cMCVH4g7x6puMmrnGDe
	4WdpZVXoQHKyoEXr+ciOUfUjkst81t80JkRPBtv+4LgIXKCvpvkxTySMfwxJ0b5fKcnuIkwREPm
	F/BMCHc/61E/v+ypWbIkiGXcJauS8uNJHEhrgEPzyfb+I17/dgZKZbJgdE3wvI/8+Y1r8X1iDc+
	l8socKZJQ64EGfoH+uUoCmv3/tMYfMNLlRhfh1QnemdF44dYcmiw3V/IysxHRsas/wk8n4XGqVW
	+2N5vpTK9mwrQKq56Sun0HVvhMesvBuzetFZUUV5nN88skdmrPiSUg+hsvM5fVgFaw=
X-Received: by 2002:ac8:5f95:0:b0:560:1f68:e3e9 with SMTP id d75a77b69052e-5608f4d822fmr613291051cf.39.1798835173108;
        Fri, 01 Jan 2027 12:26:13 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:1176:ae85:f1cc:87a1])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm236474411cf.16.2027.01.01.12.26.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:26:12 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mahadevan P <mahadevan.p@oss.qualcomm.com>,
	Kuogee Hsieh <quic_khsieh@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 13/15] drm/msm/dp: enable DSC for MST streams
Date: Fri,  1 Jan 2027 15:26:10 -0500
Message-ID: <20270101202610.29834-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-13-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-13-3fb43c2cd6d8@oss.qualcomm.com>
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

Hi Balaji,

On Thu, 31 Dec 2026 00:03:49 +0530, Balaji Kalkonda wrote:
> +	mst_mode = msm_dp_mst_get_mode(msm_dp_display, drm_encoder, state);

Thanks for working on this. I tried the series on an ASUS Zenbook A16
(Glymur) and it doesn't boot: this call also runs for the eDP panel,
where msm_dp_mst is NULL.

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000580
  pc : msm_dp_mst_get_mode+0x48/0x178 [msm]
  Call trace:
   msm_dp_mst_get_mode+0x48/0x178 [msm] (P)
   msm_dp_display_set_mode_helper+0x164/0x370 [msm]
   msm_dp_display_atomic_pre_enable+0x38/0x140 [msm]
   msm_edp_bridge_atomic_pre_enable+0x64/0xc0 [msm]

Returning NULL from msm_dp_mst_get_mode() when msm_dp_mst is NULL fixes
it here. This was v3 ported to next-20261211 on top of MST v10.

Happy to test a v4 on this laptop.

Thanks,
Jesse
