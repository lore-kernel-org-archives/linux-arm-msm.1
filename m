Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364954;
	b=ndg1S8GwcWd79mZRuiSCyqdDnLk3x0nRJE9V3e/gEsJZskP42zXo4Kjof/Dq/KoBsU8l
	 NS/oBM0RqslSEP736/y1xIDPHi48fjw7n11YJAo99hBTRO3S1uVqEEX+N/rY7HsZIi4O5
	 aJesXTLRGDL+s+mNa07xeLMAkSbgRKyprkCv1wx11QMlsP/6djbM6kctUusi+3F2NCab6
	 mLPJ78OqtuH1SxxOnMc1a/IEl3bZSe1UCjqzgN++YGoW/Obs7dXu65y52mOTnBdlx+QMI
	 41fZ2PLNKQ0kAS+q8lg4QBIG6e7e5s6KlJyEGtI95Bf4isEr6xJSJZxu4yk9nAkPZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
	b=RWUFe9i+fNfqmjT83TOS/ntttpGRutO4xdWZkJU0FPZjXr86U0gV0kgZC3/muSjjUSQb
	 sp6Cta/Z9gpn4/DChiX4kSggOpyrqbqKIj222zrA4Vp4j0b7K9TMZvaKUTzoJaucfJDre
	 kFO/P9gvFFSbXn3+mEAkBeS8a+xgoVIrsR1QL7Uh24/WwrPiqQaob8xJyhHX4ifSKodoD
	 Fdp8fkoKetcN6z4iHrGaY/q8CvimhcIu5YZ+38+GVdg/I3GFuyJG3Mq7bb5poRGxzbvIh
	 rfEhZXR4F/grj6yqT51oUrT0d3Y7KdvQunz22vH3X8dBuy6cHAQXLROcY/3AC3Ol+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyzkt4FK;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F63606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 09:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyzkt4FK
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-930c0f9c1b1so639724585a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 01:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364953; x=1798969753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
        b=gyzkt4FKLm+OYOCTFVCYihGp8SXgT+Ow/4NEKq8+5JrYZSeNum54pXGWzD+fcV8YN3
         IJnwa2KnxjzOjNOMoKgHeNOxlJnkc9PG/2fnkLeHBpiNx7FFonatX+nC0DN/lGSnERpV
         kgN3fWywqgW1jFzfzXUKtgRXxl63anLVEJscrlP6tMlmML9v9b/72IeV8hZYyTlkkqYX
         AnZToWefcdfUb6hOeYb5KV6Oe74LRJOTaQb7a7nezRIR8bb6rYsWGBcKjHRzGkCqVDFK
         qnnzGo6V7r/JqSUIJopJ/A/o210TOxCYiMKOB6TSubnjgrJBD0zkNAax2X3eknxksv2k
         UOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364953; x=1798969753;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
        b=BK1fMlAU2n7tdvLVepunpKvwcSWconaovDPMYGULgtzcGaQmyrqYCKOR07QeqNcqXs
         eq8lJPfChIEh1pkTt0Seelm3+QvuQKiaioyBGuVqWmna4JCxU+l4b54NWdK4GYLnwQCz
         9VW/25pdVC4HCM+ErErpi1OKFiatfASPatxAdvxBg0xLzNudhx4ROJWb6n2vocFMWEHh
         tcem8eApCfPbkGWEBaEvQJ7upzx9LvJAvpfNwrK0Zhow6o2x2H6EnEZCeY/s1ZuBycgF
         sOeEHKKOUTgpXiIhMr9IHmohHanVy+t9ngfpSO7b4Ik/ZWBKeREa476XmCsWtT12g66n
         h/Fw==
X-Forwarded-Encrypted: i=1; AL+hErF0+GNnJJEIkTGxxP9W8wQR0khHqfAOFZYAe96llKGLfe8qmS8wRZeksCnsJQtteutECcE01V31xrdbPGh+@vger.kernel.org
X-Gm-Message-State: AB4q+uGnXEFwpHxmm+fBLMYNHrWfl9dX8DcAF+1Nh8AHyVzBu+XvrM3/
	tFx0h+eCgB7JwoXfyW5tx2WmxfisSYsFaiZ+ox2NRecSnzTLTHUdbADf
X-Gm-Gg: AZFdTZexbP81NpNKo8bajy3fX7Slhpio60DBvMUinNUtuOEh4Y08GRjoKvDpXBGctKW
	KWU+hzSlGz9dodjboq4q6BTLhMkuHQ2XekU2/QjE1dWj+S3OhERrRAkyAgw0KhoS0HIgmvSEKEQ
	ThOZ63/SyX2BJWwt6L0g4Pd2owjHagIfqiK7u+fMXBLgoX6Vmzu1ImuxmnVBBnqy/Bku+YCJoh+
	3ADOI5mKfMfZknBJapNrSZXjjTPctdZ21T6YJ0lR34Yg0alVSAtN5U92fQ+HB5dNUnWGG+GGIFw
	IulP0gXPVvi4I2NaW+XIWclTsITVk7YNpfxzFbeoRdumRZAI1OSp4KLSgpB32Ib8F9Ui7No8Xu8
	tzyGtL7Tk95jQ2CPYFh1X2ErtLYyzCKPwL38lynXvSn6l+Nt+4qPd3ANPpRnGahypUb2rqQsGme
	jqHSfdP7ndHhzoDPGnZWOX6quBRaD6v0ZU8xAOiX0C+I278D2tXG0dLy/JBoFOIPkT10Jvp9xCo
	VMv5wspVGFXgAXPlXS4rLjD38CoB1jk5Da+CkrIOTCIXDDlTTqNlg9HNH1agtyCVqU2RMkBFtcG
	ypRQlPmggHAQyWkdQQ99G3HgfiJdHEoU28k8slBF6042m/jRcSPIpBbycxv5vy3c9s+NZf24BlW
	VVSfog5G2h/ZTljvzx2iAa8wX959N+CIkdh2coS2d39gf8JTryMuQWaraef4GFRuUtD8bSQFGD9
	vLNbZktD/zZ4//kxHFVgTm9sjZfckP6/9ZyY6OdKXtzI46BPpuYgGn8g==
X-Received: by 2002:a05:620a:1714:b0:953:83dd:d0aa with SMTP id af79cd13be357-9562a6c5ae4mr3211633985a.24.1798364952817;
        Sun, 27 Dec 2026 01:49:12 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm1926812185a.8.2026.12.27.01.49.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 01:49:12 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <0c3186ca-6e2d-4c7c-bfa4-6b0e60e8b530@gmail.com>
Date: Sun, 27 Dec 2026 04:48:40 -0500
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/msm/gem: Don't unmap shared buffers from a shared
 GPU VM on close
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Vladimir Bely <vlwwwwww@gmail.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
 <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
 <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Content-Language: en-US
In-Reply-To: <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Please drop this patch. I missed that Vladimir Bely already has a fix for
the same bug, at v4 and with review comments from Rob addressed:

https://lore.kernel.org/linux-arm-msm/20261204231058.699120-2-vlwwwwww@gmail.com/

Dmitry had posted one in August as well. Sorry for the noise.
