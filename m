Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467613;
	b=xjqtnTshbAoz1C3N2QLIo9svhkdruR2iUWPBbZaniuQTrKON1JFjO19Iy7J0IHMD5FdT
	 TaVTowTFXaijEs+qvTIIMF4Ot819vhwNHoZrxT4GKYdcGagyfxsAcgrYHcGMum7uGytdQ
	 W2R7K+ih6J65dOfjaJQT7TgQEyeMke2s9MHZxwAmgXN7CwjZbpI/5bZYm1qfY/gQtSHnh
	 2VnHGjSQIZg++KFpkyIVxkp15ia6t0OIN//c2aFxvCPSdhoMdBSY9P4Ud3vx/hysbq1JC
	 7ow/8V8jxQySScacboZR2THdmjiSgQKhAU8WPn6c4qraIj8ZxrH1A4Zg63VanSsZptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
	b=UR0xoMynH1xmhXaOvMJ7iMs2sDNKvZ3G8q2fGVY9ltZRaNrZ8eclDeSU0iRcEdPk+3ra
	 DDmqDOKi+jxZoi6BtGhFXEjgigxKMr3czxy2ZndClcomJIq21e133pVr6annNzop052dJ
	 TCuBTCvTE/gHmw/ELsBi3EUdii6k0iegtV98efYxw+zN3ge/OJz1UIpwhRuUuiF69YTtq
	 3ss2Djsf3aispwuerHjvzRW620pccEVLWdg0GdZMeB2NbkbWWs+r5yEgtWI1jxjATK53g
	 hZDPDwNKpRtd3Rw8VMos7Piz/EHoISrzpzOe5JH8cxyNGOZ/+Xdku/p3UsNwreBaUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyRzq2+i;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7B4606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyRzq2+i
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e6cf94434so2217791cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467612; x=1798072412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
        b=JyRzq2+ifjQsmMCHSkSnMI0bPEhF2aL6ln+IZq9XhWev67hfGlpwQrTKkgOv+O6WfU
         tWnvgFFPengrMYmY+JmCAWcnKcjD+XCkI8bX+/nKxcwYLsxENsT33+yfrZrBnQVID3LN
         29jd/kYP/OXbQ9itK+v8dHWC6gMDjbT5qeE7qb//efNKrs+mpcvW43pOLPNNmNN0WG50
         /yIHKL77EPzCg8pARBZqQx4vS+Ns09HtImUo8FKqHWOr554H3A4Ueu4PhB04KwYZW4o3
         m4m8+mj3IX+F3JHvn5Aa0lRIG97+a2FDAPHBAvY3Kw9RwhnZH42lIoeoFTUV+BMmPq4h
         Bp+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467612; x=1798072412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
        b=KV2pbmIOJWKqXwu85nu0JabGb+bKT4ylz545HwTHXfKsQJ8XXqgoY0SV5Cn+iXsqe1
         +6MxRRNdR65hsZKbI9f1fbAwynZf0g0zSywrTKtP+ZMhHuMoV/BSJJbsQyFK3m1kYKUB
         M92sUKIlzGV69Eddjq09ahBq/eKHgc91X+3NPUXZV5xLhVyqkjqa644sEmUCLmRW+Ikt
         JOFzbHLRSYt5xfrKRrq+bCjiL6VucBBWh5ee2xS46xehu6teuezO1cZd30Xcq76eVg7V
         wx8ZBEnx6o18L9VTTX3NglTWisbEvH5yZY9e43V7jQTJuhY4I3F7IJLVUamhjWiTC/pf
         1cwA==
X-Forwarded-Encrypted: i=1; AL+hErH7+WkBm/Vn7P0m98zjBwwcPb5hck5TT+NLt3UBvIV/6ipCJlg+B68dg2F/uEthOMGrK+hhh2v6uZS9VGIb@vger.kernel.org
X-Gm-Message-State: AB4q+uFDr6JFVA/NBYfauVKseIiR01VI+2/puJr+nm9VJgfNNp81sDFt
	YQMneDcfdQPdEobql17B0X+IcM/auRDzz33KN3HXSLzQtEhIq0pP7lpH
X-Gm-Gg: AZFdTZcH/+QS1diHM/Yhb8sbJIC1QP6IDVxDX7n2XXZ6q4e2lOCj4DzC48xbN4hTwWx
	lwRtnnkjtYD4JznKIbQnMjRgJVg8dMj1I2CrAmvJqxAd2WJhtgRMZaj3OQ9IZmveRQHpHdjQAWX
	FxY9wAZiRkYMosqoiZ3khGDJk1Qpxm413qsLXbLkH/j6FvsKfluBMfSqeJPzc+2feqvpdVDEAZ5
	abCXf8JeY9a1Cazf2Qv3liLVLoZ1CTFWNW3hIp30cQkk/sMOocs8G7mpNKZ7jpPtm+i8W/INmf3
	dpA9vaFhFCaq7YGCNEQQzIvFc+UpUdJd3ypL5ha3t2W5tZuIge8KJnZ5wOaji0O+p5Y+WtmTdwS
	nL+bnqgrCGRDjeEnGwPz9bJ44gqJqitmtp893aglSbU//Vn4Va6aorOmrC2qMOfYcHj3jirmwLW
	pFx7sztidkA01eSp5Z2imEtBG2HHrVo+VIoiNiPyTTIRmLV+gKJ39OhQBH2aOejt7A/989L8FG9
	8wcCfOcyWjWutm1l5BLBkuPFT52zxqEW9JuAgCZ1Zl3Dtb632h4SfmVnJzKh/YzB7H3A2sFeKhM
	xf/J0ij44eM28QBJuSN8vgEmeXO/eREmI9gr5rVMEDYAYB05raWdcBYKWj+kty2UV/fjNLrBoZL
	z4xGFuUJ0a3mLSWHwCN+dFKvYBlKDrpAXnYjUz67Kt0CLbjOxHnMUA3HJpCdh7HHZItKDKXiOvh
	n10E45b1OTpWSgIKo/7uz5ILbh/npy1d/nsXtkXQFJYeOt+Bva2D30V1sgzLaGjz5wkgOXSwivO
	D+aqCulqwcDNPJDwBlraChbammpnX1IJP8QDVVWSc4OPrU4Eo3BO5GaxWb6BHCblw==
X-Received: by 2002:a05:622a:8408:10b0:535:84e7:5a76 with SMTP id d75a77b69052e-5603ffaf11emr48322241cf.59.1797467611983;
        Wed, 16 Dec 2026 16:33:31 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm32235071cf.8.2026.12.16.16.33.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:33:31 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration fails
Date: Wed, 16 Dec 2026 19:33:30 -0500
Message-ID: <20261217003330.87031-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
References: <20261110173354.41274-1-jesse.casco@gmail.com> <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com> <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com> <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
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

On 12/16/26 11:06 AM, Konrad Dybcio wrote:
> Stable kernels are more or less a thing of the past given the LLM
> advancements, so I don't think we should spend time on that.

Makes sense. I'll drop the stable angle and send a v2 using
devm_pm_genpd_init().
