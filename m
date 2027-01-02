Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798865343;
	b=Ati0uiLbRczLy3/bxKCsfPsn30iyNFuwDJ8/pK/zU+OmCYKa1MOj36EI5BNlsJb9shb9
	 LiO4Dyin+5Bk8QvciOV2I0RaZf7ZvupigKEIZnLEtd2lWSmVv3Xh+FZheGWO7cJUFC1e8
	 aFmqHjjTljnHo6KkEt3pfGDIpR15uji6xCfjHhqGBLN2abW0Ivr2WvmlZER+q1t5uctce
	 FF5Qfi+gDiOuGatYvQ7TomkFXREHX3sqA3e7f0Pr2tStCMIOF6jgSOG/p38eQlRUOz58/
	 7dLuaWn7KnoeBnzR5lax9Y3mhtCmN5TN1wWHSA9pHfW0vEdxJH4DJjNloWCAEn5NtCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
	b=cFT/nJrQThgE6UChNxEf0L80Z/iLd+cnxbDl8N1VE5DNXN868cfI5rdU81hJhKwmp2Ds
	 EWJDLDLkI0F16vp+PgjRzT92FWTaSYWu9wCa3LVarkjQypEDDwqMpKRd+p190bkfpi0hi
	 84Wq1IUbMCh0rkIHn/pSiEgFvG4U+c+08tznlW5ZwuZO30BoUgHyJCl/mLHIIb7HK9Yu4
	 1BSLU0vUaD89iFNwZ5WiK5abdxOYbMUBXPVPS5Fix5ct7SPZOtGk5EW4VH4AvEH1Pn1q6
	 Bx2SR7RF4/XoW2zGgw2H+UhjANa6Umftvt8hKgIXGl0K88RuFiwkBTlr92x8LZEirog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0GQwJUh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCB3606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 04:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0GQwJUh
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so2657759a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 20:49:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798865343; cv=none;
        d=google.com; s=arc-20260327;
        b=ifUoTEb9jp7hx3RI1HYDFpe5R602vjnlK63EKENQWMVUu6TX5ZMe3jAmkMwG3QWyj5
         3RXKWQZ50dJpvJShlkV7R/Se0ZSsIKSMRnKMKJy7XM4uPkAL7T4fY73fPorrGsVnF9yc
         QZITBGkr2fFJb3dz7J2RIr0jhfj2QNZ9yhBQhH32ghmA42TNcHGVxQKsfaZNZX84GTYP
         D66kp42hocVfUkNtaVS6zAYDHn4RsZXJHWaBPVJWmBrQOMMVUAeX9O8OcRxkKgvvtMsU
         3hGr/UB/UNursGSOteZoAbepzzmNmiDgze97AbaCJCmyRVTnAsW4Q29P47RVQRT3+Lut
         +pBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
        fh=Mk5dGJF9q81uE5V4rkj9+2sF+FuBSq6wo3gFzTxF/lQ=;
        b=OnaovBINmWhI6D9H5Kr+ep74pfZJN3Iool5Cyeyy6XzItx4+5QaRrZ29NwAV45/y6F
         DdMkgXOmM7diMOc+0vOgzhEFvButxco5EJNfxsU0vZ5JSq87BOSLiMwzZ5/nmQdnGhGc
         Mha6oMzlJ2YqVsQhjFqJGFaP0F1gJjrTRWM2aH55DBDNJqPK1DretI8HEQIjObNusPEQ
         09pLzpg7Rm3V1GgChoz5eIJzXxGbzbrWoIku6fxdkLMmWw65Bw4i+0Yfu6Y3zvFswluH
         wf9X+u30D4HcRoaquovFW/QLN2eVZWYXEvyj8/zgKjDnsEHm1SIJECx02mnRI6m27hff
         FAzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798865343; x=1799470143; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
        b=U0GQwJUhNwvBE29munrXYYFoQ4jXDvjzK9/376M9M80VuctjYwKwY8+NRlxQYbGuIc
         RYgE55AuW3ARjhyznke2DODtU7e20yTKUspKDRoRyE3iUtJNEdvW1C3rbQg+4MGw7RW9
         Y5b6EgINTX0Q/WjlWSQxiVLIbwFKZOHszV0rJmDN2lwajembWDhUMIlmixuTtw+ubS5C
         BfHLJJJPSq4+3end0/cwFbQIeTniiW4meho1tvHVE/fYoJtF6FJJm0X8Etqz7q6Dy238
         ZXNqlvHW9oCQ+p43UUPg+xgTZ24lFSoHbyKbf1LKxEsrfPl0iNJdRXvVkl0kTvJUR8iP
         BxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798865343; x=1799470143;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
        b=NhcA4zy8DWJYWnLxkPckbopT1EXCzH+HhwYrNvcfDjrY/d22NWhVdnDJlkxUx2wx+Y
         OINdcxVvfMJTieGaOa19Knu5Y5PjmetgaDi34KhZ8Xj0aMQyreX3wElgIreDimOVu2gf
         8opbxhPXCSczq59K6+lChfVrU3LJtTxA3dmmzg0enKWpCgvnH/SBA7Y4y6f6ytuaMAhF
         Wxpt95bi9caRZD6A0YLzVrTgra8ALf6nZq2xWxq/S/Ku0/cJUcDyBAXT0AHN5yEY9+bE
         hMB89YdX39hpf27kPKRraozAgPa69F3L83dY9PZ2ced4PRus2t6X4xX7oH4bsBrekGnR
         Nqnw==
X-Gm-Message-State: AB4q+uFLBTdqUanUztWRAvkUzIZ38fVUNtiz8B4mqsz51hprIbvMlvPL
	uFiiL7Ly+fXnB31fUsyTS9vqLMqZDd6aPF5LcyuqFTzwQMKtH9z38MDp6cN9OpJqRSHQw3dZzD4
	Jpq6X+BJIZ/DLwDEWvuCT0R/vVzs0MCg=
X-Gm-Gg: AZFdTZd0cbYggHn/bXHEs4xJXbsVnXXMWPvUpC3wKaSIvIYOsPgiUGsWYrZED7deLXQ
	QEoXCMH5dVATtUImmWMBhA9Pj0v5oqUl8XXhL0mmcJtw6E/05HXVPAHfOd3xOVHdc8XjDyL0a3p
	FG06V6VPCCf7I8yj9RFU8UDzENWWEQaUP5lIECZ9573hU56iYjY9q92snF4wMx+hWU2QlYHm7fr
	5D/sYzfXc8sIVbBnEVQmjO4+s2UCbDxDmPmUBABq5Qnmv9JOKR34yeZgi2kC6adpyUJ8NSJ/S9P
	V6C6JzXR9k5uZQuduawEJNWgYbZ1cPGZTyiKU3isGygDdVxjPDI1CSivMzkNnWD+/TgYdJNBbAS
	Z/tQ+cz8Djr9k3XcQeXyjsftWR206HzltB8laeBkPjAWmQXEGv3XVlz8i3cY=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:7d36:bade with SMTP id
 98e67ed59e1d1-3bbbaf8d676mr26554721a91.2.1798865342557; Fri, 01 Jan 2027
 20:49:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 23:49:00 -0500
In-Reply-To: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
References: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Edward Jessen <edward.jessen@gmail.com>
Date: Fri, 1 Jan 2027 23:49:00 -0500
X-Gm-Features: Aa3M54p26yfDP9KQmCjbVhp08SsCFgoot7WHCXtYjbiH1X93zwSxW80YyMwAeEk
Message-ID: <CAHh78mi4k+A15juCysC49BR9OrqDOjjk+u96QRaxzJCxAe-Fuw@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] drm/msm/a5xx: Use the downstream GPU idle timeout
 on A508, A509 and A512
To: alexeymin@minlexx.ru, fabricioakio@gmail.com, robin.clark@oss.qualcomm.com, 
	sean@poorly.run, konradybcio@kernel.org, akhilpo@oss.qualcomm.com, 
	lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com, 
	marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	sajattack@postmarketos.org, dmitry.baryshkov@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Follow-up after live-testing 80 ms on Motorola Moto X4 (SDM630 / Adreno
508, Linux 7.4, Mesa 24.2.8):

- GBM/EGL/GLES2 stress test across 141 forced suspended->active GX/CP
  power-collapse cycles (including 100/100 cycles at 115 ms idle gaps):
  320/320 pixel checks passed, ~3.4 ms wake overhead (9.6 ms median vs
  6.2 ms active), zero hangs or dmesg errors.
- GStreamer GL (60 frames 720p) and interactive Phosh/Wayland usage
  with idle/wake cycling: smooth, zero GPU/SMMU/DRM errors in dmesg.

Tested-by: Edward Jessen <edwardjessen@gmail.com>
