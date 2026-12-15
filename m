Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358524;
	b=3bAl8dPIYTO2Xbz2bIJrdQsl7oo67ZGBCnx81x5YIUBttKa2B1b7LQwBohDbaCZk1KBb
	 Ski/HdlMjOPfTiGpZrOemFa/yZBrsp+fCkMJC9sdJhTiKpEb/3QFA94SY930p9HnM39uy
	 aHfCxFBcjBcytgncEHtbpmQJxr7TcPkY63b0pl+27lFeLAki84fpKvGMZ7NeXSXJ67rJM
	 sHHoNC9zTJ/f6tASyTdhldz44tR4X8DkeH+LVvJ8pbdIf0Tm8QT+tBJtc5vEtiAPeQfr4
	 gAUa/EYgZzjDxK3DRemoS1u6h+spa/4+Sut+5T3EcooA+Z0UpgYP4j+iERZtkbYouEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hh1LXqT6ZrBP5GdGEg3ioSOurEpqdWySPd3fNbENhos=;
	b=UljQm1hfbF6MD0Jc7c6/SDNQuSiue6Ee+Z7dVElWeeQMlk0IoR1l0bH54s/KoOjUZd2g
	 Xbold2onfOcp9igdJ+pQMVV1lReFoLrAe6KM5h/TAHy8ObmS+wav4z8o+qzDXoVfsg/DG
	 OiQeUOgGG14sQqlB1p336S5EOYHfn0YtYTlMxmlEbIxFVlagMPug9FgOVgjoelHAHRBqf
	 EbA3pyz0UUv2DOTDJ3gft+tGv6rEH+ERjDllsZ8vhXy7FYhHzVW3YPBumVxf4X9qRIax2
	 R31SW1t9Q06Z98Fhaa9ETpsEdayZVthFSEQhq1KoLTQgj/ij20Y/Rw9eoEZUT38DD7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBNZHGbA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.138
Received: from mail-ej2-f10.google.com (mail-ej2-f10.google.com [74.125.228.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5846D606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5846D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBNZHGbA
Received: by mail-ej2-f10.google.com with SMTP id a640c23a62f3a-c52639bf3a6so9364666b.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358523; cv=none;
        d=google.com; s=arc-20260327;
        b=egsnrN4tA/X3GC730+flH5dNLrFcnD96Bqjfw758SuDWPtFNag5MomYR+nRQH8OFxr
         K5cJliJbfwSM9bAVfTyp7/ddugdQMB5JsLHASBERAl05D8mCdy+vUSYxTzExWsR8b7E/
         mh1JXnDkX9IjESGUuw37ZJeyNIBk7dhe+Tuh9eTrv38A6RejJOlEOqAY73whCFWDUGT3
         2lA9D31csHre3x8XY02yXkp/sKNZpP+mANf85JwgTdHrYf1kNT+K7guvAeR/4InKieS2
         Y3rbIc8OFcSfVn++8E88/W7wxCS1zJeh8mLZaJWkMnV9hWFb6MD6IqRMNfK5PiNyBZAt
         0scg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hh1LXqT6ZrBP5GdGEg3ioSOurEpqdWySPd3fNbENhos=;
        fh=IKRLbjCbFsExVcaH5W/1Wh+M74pzdGD8teuk71VNgBE=;
        b=AyJr/WT+Zl6opXe4FcbeBLPanvQfgiF645TUripEbovAb4I1RmjbO7N0fW0mXCUAEL
         9qd2ecwAgb2+SCUko/YSydE8HuNplwUefrZ3st0C6tKZrQpL8jYcJ8zRbJ7tb2YLGIDw
         pJL8TmyuCmDDDShgCR++Xpx2VLek91CNBxxJ5xErX7hzHjQNatTrJ+H1fc0uV2Xkfxj9
         SqzeGGk9ftRj+w6ev8USDPJ8u68EPgo2I9PTsiyPcEvuzxLRSVz3NOxGLDpp2vCKHd45
         1eTzzbCK3jL2mSAu5AeEbvMgBYxuHPyFvZGL8zMxfBEhiyLnfpP54aPfB6rDg/OxI2MJ
         Ih7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358523; x=1797963323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh1LXqT6ZrBP5GdGEg3ioSOurEpqdWySPd3fNbENhos=;
        b=MBNZHGbAnVP+ks+loNl9xW6rnxyzLGQujbKc8xkJqyt482W/kjR3zJNjKQyg5EPju8
         YDdyu4GmWI6EldAyg6xdWRGB6Hkdn4QB2Mjy0G5EJIQRaa9YIKcxIrFZ4aUIegZeS32r
         ML988ke/zIFP4p7x9akEaaAl2hdFvfDncVxoppbGz5YiWZrEeMNh9IUB2AtVEneHD9pP
         3uMboRk01RrU0HxJDak2u9CBFuMrua95xh8El11nEerk4PIijL8aJlyl8WAzSgkNKP/o
         eGenm0yo6HZeHlhqljqKUICuq2CJpdg1Q0/RNI0Dow0M2nIwOmRPhkt7tPF1ErqwcueG
         uk6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358523; x=1797963323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hh1LXqT6ZrBP5GdGEg3ioSOurEpqdWySPd3fNbENhos=;
        b=qeIIMA44v2af2FfmXnvtXTEB/5fSDsnUjLsLS1r/htWcy82RYUUDHDqKYt/hiMGMr/
         uFWVxbaeox+9uPwU8DlZAiV81We5clLQAFFCTPLG7J7KHAH/r6Ec6VG6iccwwi4WCgwC
         aN4knhShS09rc7wbDKKDklbhkRnLZ1Ca5tMpPU+w7lVyj20jsUloY/HGSVt8QP9DXEuA
         5//sMgTkTcZvrsUkZuuWdz39iyzIOcsrxTZIuEWXDD+sc09rYonYYxqKSsjaLCHBha90
         H+BM0xapVZi7u1yNmSAcGHWqFfdczJF6/ud4eUoVK3/hfSV/KkG6o2ZG8Jbx1iMTRlnq
         I6wA==
X-Forwarded-Encrypted: i=1; AL+hErHt7sJPzxi6hei9vKdiJ8S4kCTN8YO2iMiVflM4395w6UeYDilzkjhOb5xXFdi1QtH7ecxrmKu6kxWJldBi@vger.kernel.org
X-Gm-Message-State: AB4q+uGO/UbifDp3YzcieDZQghvduR+7Yzl7GwQemAIguvzgI9Y7EmSm
	rN9ZpyTXPXlk8ZsnZ54Bk/rgkW3lLvvSyY8pWe/H7+VGNPdP4hhHmF7vKHOejUIaptGrA9yBuZQ
	lojszXHrskN3duce4Q6e1Mp1qPswAfNw=
X-Gm-Gg: AZFdTZf/tULjlPNOLZuao2KE+B6916RVWw8pfH7GHKi3LT5PmdxYTXxR8fNzXjT/LD0
	1DwJJ/UgdixBSAvBzrHwMqmpoNb1GVSZwpSw6h321g2cFz7LRYENTvwdOSpa5DvLuqFyCh0UZHo
	9hagE1wrIzLgY2COEq/mXplxBsSshurV/ANdgbGkbG3ZioK3hDt554oqnnFaesyAp6tm6fO5350
	3KIcOXw592yscBfO6EN5HN7lFYJRnjXmvaflA3mRQAWr2Ux9KH+XOQj00T/vS7kMZs5pVd+YETL
	NosDaQ/gqIyi65SfIe3yJiepx2T2FPRmDCCeLMy2n+ECXgfop8ydjWVH60YGhXfs4p0Nt+T7TlC
	YDlWuqWXJ4ZxfLDeD+RsEM7JcmiorsMpQ/LseSEvYfC0SqhL0rwmtESEVyKCPBX5FkcKFw3u8fh
	HgwOZw8ZAkZgLuAJVmuC9JxliKTN0YiBSG4YE=
X-Received: by 2002:a17:907:c241:b0:c55:9f2c:c34c with SMTP id
 a640c23a62f3a-c566e5c59damr35039966b.17.1797358522388; Tue, 15 Dec 2026
 10:15:22 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211065643.14520-1-beat@softbase.tech> <20261211070234.15862-1-beat@softbase.tech>
In-Reply-To: <20261211070234.15862-1-beat@softbase.tech>
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Date: Tue, 15 Dec 2026 19:15:10 +0100
X-Gm-Features: Aa3M54rbpnboGHng1Y7prK0t2Y1ogCmfN-p0bocr3N80xwqliCsS0RHZtVcf_0Q
Message-ID: <CAOE8VumgR-7WaFxHutRsLMnrHkKZKJQYLHw94CNzZkhiKssLQA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
To: beat@softbase.tech
Cc: dmitry.baryshkov@oss.qualcomm.com, robin.clark@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

Hi Beat,

On Fri, Dec 11, 2026 at 07:02:34AM +0000, Beat M. Liechti wrote:
> As you offered, could you repeat your tests on this v3, especially the
> first login after boot and Night Light off/on?

I retested v3 (both patches) on SM8550, on top of v7.4-rc5 plus the
board support, with KWin 6.8:

- first login after boot with the external monitor on DP, the case
that hit the swap (login screen on panel + monitor, session on the
monitor only; at the login screen DSI is on LM0/LM1 + CTL0 and DP on
LM2/LM3 + CTL1): 3 out of 3 good, the panel is switched off and DP
stays on LM2/LM3 + CTL1, no SMMU faults, picture on the monitor;
- first login after boot, internal panel only: 3 out of 3 good;
- Night Light on and off, and its preview, the colour power preference
switched both ways, and DPMS off and on 10 times, once on the panel
alone and once on the monitor: no SMMU faults, no DPU errors or
timeouts, and every real atomic commit succeeded.

One thing I should correct from my v2 report: "no rejected atomic
commits" was based on KWin's log, which does not show failed TEST_ONLY
commits. With drm.debug=0x10 I see, on both v2 and v3, that KWin tests
each frame of the Night Light transition with the new GAMMA_LUT/CTM,
gets "[CRTC:106:crtc-0] requires full modeset" (the CRTC had no LUT
before), and falls back to applying the colour itself. Nothing visible
goes wrong, but on the panel the LUT never ends up in the DSPP, so the
case v3 relaxed (clearing a LUT the CRTC already has) is not reached
there; v2 and v3 behave the same. On the DP CRTC, v3 rejected a single
test commit during the same sequence and accepted the rest.

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi
13 Ultra), DSI cmd + DP

Thanks,
Zhongyuan
