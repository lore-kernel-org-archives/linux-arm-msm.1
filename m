Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067682;
	b=tuc1z5gFllFTppJ9x+WEtcPng78g083w5PaHCCxc0HLjWZlADCcZLn7G2y1DHIuk2VrM
	 zS747hTIpNenX4NYbRaKt2AlZ/kRM1FBz2nw37mDyQfjMJ3GKhvl6w1xq8foUBwB/wFNd
	 Cx08JI94HcwgO5ddbC+OxIf8/cp2T20koYhcNFIdYKhrkPgKdIoaNsAHUr0COqk2qmqsy
	 zvVjSkm8YjC3ab8Hinkjshy1LvR1hGccNftGcefgYVbdJXkuAx59obkxjOG/PoJCmdIW4
	 rJ3Ek2+VcUS9ZfKYNyNaaeV/taRc/hBpv+7YKdPugjgLq/ETAwPxUpHYFXGSyD4gOdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
	b=DIUIy+c3HXXfpnNOrE/rUxofpSmRrFiJmsWZBdbfHDbKuQvha0HEClvazeulk9IHyqCi
	 Ry9hZ6HPpt5098qCbg/3Qtbd/1JsxvgvpSHvzyN94JzktNcn3yYUlusSTRP6AFXnS7Gwu
	 2Ckq8a+7jfnVbXbRkiGIsmqjpwbormqFRseCxR1cKmeL3n8Qc/ZKrWzaxlzWd26gl9BDi
	 ZhhZbWUaRR1n6oZBHVIe+RX1ttKdiG5sV/k53h+7qu7xrDyCNsKZkxaBL4OYGM8nywidp
	 rG5NxavzWDJ2IUrbgnxU9WQ8IpQi1OMFYn+P1wJAon5gL4RW5K6PynkfzAXhT6pbong==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn+l5BNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A811B606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 19:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A811B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn+l5BNa
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so112568305e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:41:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067680; cv=none;
        d=google.com; s=arc-20260327;
        b=HyLe0VGFS0pNDBfpD6GXKRTlrBxmcHMu6Pz3nEhVwU4fmMqzWS4EjMAd5ZHalfb2dl
         CmePbrH1gU2vx2WTl8NbwAK3YKHKx6hWS1/KqWkyIfJcGZIF2vzyUwNYTCfjQ06CRhhW
         Jd5SZMQ32n2NneypzfhlKbGiBozddjJZ6W19q+MNKi22UCCjCpXHcv3un3GTDd4dFojM
         WJRTTwidtd1qV+Mh8V8ONd4NV3fqPkiKN1GPgFYTn/JYwmWmknz0gns0DcMYGuT+bmOv
         BLhbF6euurG+JB2ievYh6wVXI24qXXvamtHBScHpSJd1jM0N/pSB2qp3natIP2iFNg4k
         zcZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        fh=BIqCjd+JSaX307GM5FxqWRK0igAdvQOzF5nKqrrWZkU=;
        b=m4F+C/cCENxPaVnIAm7kvFzzh0icP+Z4YMCKmlwYTni0Yny7FaNVj3ZIx9wnrlTsuF
         32uRKj8hQaEtfXiCkVHyfBPzMdSsb0s3BK7EH3e9h29SY9tlkQvG2mQGvJr2aCmMZdc/
         EehmqRCSJuFIAsLvBWWuGsLtZnk1YzFnJLb7Axz3R/N9KCHqe3ji73rNSX7G7pUmLyt7
         6By5RBLxtQbzP9KDbmHAdOMcL5BSd73qq0NVxdikUUYGYHP7/O7rSMX8egaeQBAik5JY
         LqMlzNqFm603D9f90yqQuK7jRTjn3Mmv0J6VFvmavixcHmMECHxqCB6fJ242Jq4I1eJT
         NwNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067680; x=1796672480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        b=Dn+l5BNaF67/ragAPuP2FOuxigfGlXMrTeE+CYy194ukuG+ojdPfnTHz/c+nydIa6J
         31oB3Sgzb19kfo5Zc3AOeMitve4mtJ99V3dXt3ZDuUFsSyO1pyLVHJJRVhEjJvxk3nFY
         ZTOoHSKdbfSzGT8eKNi4/+lG4V9cQHCoWO7jXDoyHUgAISYtbunW3Eg9YezQsmq7ic57
         vPdY9Ck+WZwFGuVuFi560xVHsV7zYTC2TsPf4GuUPb8ubPAwfsugyVlBUbEMekt0J2zF
         9VMEQe2NaQGDKNuKkrmIq6geTKPPUVhOVAXjbWecZ90q7fgb3rcCvgW+SePnSNdbWECO
         v9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067680; x=1796672480;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        b=Rfk1ffjy5qI3sRITUdjcpfa16kmR3Dt08aq2tq46S8pxmFUT7O83ZbiQwcFm7oORyQ
         S+FGSRP/Qm3ZqAI/WlreIYPEuzFTNc50OZF7/QzfntN9Qbz37ww0VNC8bpqMeqbiyuOW
         3wnwd5O527NYz3atuhRt2XksrF2wXCUsv2ryvbFzxsc5zPbFjp9TKO9M8JPVrbSS86ki
         wy6fuQnDWfBztUNht1tg6ql2IfobAad4Exf2If3ul2OejDn4DgmKNriggO86GMQgH/kd
         LHwRGy2l/91JNENikvYgj6hQP9mh7eXpjLvfQfxcycKCNV6L00893UD+1hzkGcJPyzKr
         yjLA==
X-Forwarded-Encrypted: i=1; AL+hErGPZCWzx0UGQ9dMfDdTG7L9TLVaHqxeM8jai8Nl61cQsmXz7ePo6Gm43XXGyfM6iLaJtTUD1WFhD5lNVKSj@vger.kernel.org
X-Gm-Message-State: APuU4Z9c1znJoMOhNEv20h3uEqZyce9PSe+f2gaS6cQBGMdJmA269KPw
	50GKB1caVx2dXShBJnLK7ZQPFbEA/AWdwdapBc4JRBQOJl8FrHC5TdrmY0tJuDwshSjjdEby1oi
	e41K4RM8xQFr7XuuN8QFoxMQpJ33zUE8=
X-Gm-Gg: AZFdTZcpfkwWs1HI90QTbM9MebW5s0J/bJfBu4aKvY35WXGNBbfZy27UDhSofDWCJnc
	anv8HvoU0PUAlbxR+noqevhtOWAewDiG/lPuFDp9UozdrD4n1l3zP35anzHYk3CAwz4nb1vN67g
	raFi8AvgweB90Q0CJc8wsI4aGr+eTHgi52FhfNGBFa5lBR/lkTYOzyhlaq/5SwAl8QXhqyZ3u2h
	jADTfP/gfvbZAKlrTNAiEi+w3LCAtCfHde1QkOAPtPuh52An3OVJnvLCtrPKwbXPns34dwk2kap
	WSSCgAMv6AVz/8D6xbcSK9FuA3EBPNmeLEqC9BeCr+bN0HRNBU4ro5dIEIHfaBa0WkZVCXdfnqZ
	bdmrH0DqK3Hi7OJ78sPOBITWcvBcSw4q4XlKM
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id
 5b1f17b1804b1-4bb88820436mr711631665e9.35.1796067679885; Mon, 30 Nov 2026
 11:41:19 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
 <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
In-Reply-To: <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
From: Alex <alex.andries.aa@gmail.com>
Date: Mon, 30 Nov 2026 20:41:08 +0100
X-Gm-Features: Aa3M54rTurDsdjRE3Yuv0BgnMSiNnlQPr8yRsj8qV8Iiz5hJU47yb4bb0hR_wiE
Message-ID: <CAJ=fs+THbsY=0V7MKhathsOhnncA0YZ6qw25Y0tujH08MzCKyA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dpu: use single DSC encoder when slice_count is 1
To: Marijn Suijten <marijn.suijten@somainline.org>
Cc: =?UTF-8?Q?Alexandru_Andrie=C8=99_via_B4_Relay?= <devnull+alex.andries.aa.gmail.com@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for catching that, Marijn, and sorry for wrongfully attributing
the "Fixes" tag. I mailed a v2 of the patch, pointing to 7e9cc175b159
("drm/msm/disp/dpu1: Add support for DSC in topology") where
num_dsc = 2 was originally hardcoded regardless of slice_count.

https://lore.kernel.org/all/20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com/
