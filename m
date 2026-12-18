Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593178;
	b=AX11hbkhA1nX/t7kkov97rZolrsiHhPOwRfo0rzCtKZHXEMclbwHbIBfYbj8nf+TbAGg
	 6wnOilQlbKQBQ88twqdNd5ifdoV//QmE/rrkJCWHH4CGzfeuP+QqDMdusEJ7RZM7/IdWX
	 sqd8ZONUlj/9hZHPkHFk/5428peWMoCtf3v5Ro9vLO+s1NE61TdSF9Yl96AyJJG7J6WHU
	 SXq+Vy42i55bggakx2z7+7hZO1v1s57ecdgenthh8B4f1Ea4MEjoLYfZhE5V+MPHIJlLh
	 rN0HdCjiiPmhAriX+vq3+DhwoJaAmuaFPR4PY/UeNqoL2oM2NFjlBLwXx68RuPadffA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
	b=rFTwT8UITmVvHVN2gi92pfwmg1wGHq/LPXRhiSkfnKgHAFoBW3WHylLJqRQ7gVB9VtTd
	 ztkULEuWL3oFrd7fi9J+fEeOG3UH6LIRr/XH4Om2DwcXvvuMqfNIzLvhd0TxBGYEI1z5f
	 8jnWw0z7irGiIaaQnZTC4qgMzZ2jPtSW4EuOQWF/NdbyDDNKmQUU624lczmfPiKKzgMpa
	 DHMMVvc7xzfi8xJXvBgdq/kabXqlkcDyhqyVixP2PN4GeqBCs20QE4e4ta4jPq6qG1g90
	 5eT+08AMVnreWh4G9wR9O1g3J12QlJr8PWt2oBqtIRxTGJRyQHkMTCE145QArR99MHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNHeAiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC18606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC18606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNHeAiF
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-580350eb90aso760156b6e.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593177; cv=none;
        d=google.com; s=arc-20260327;
        b=B+uQVptB6nJKOVLUpJdlwjkT6RIUIc0BA6L0slrigUCfatMvwaoFsXxGz+NmI/BYa8
         uoYKnBX38mhqAK88saHfl6UB1uPskA9AIvSZoUptcZrpvLfPG1VOU8NbAdL2b3WLL5jH
         vg1IvyqNLV/keupYxRHp+3dStZGGESCja46JpHfKOAXqDYUrTyssQih98mWAstMnmsf5
         c4gN4F400DC6cYu980cbYs1GFT4R43VF0jdd2PXXX5TwDsVPcmePW986WInD+A1FCsUm
         G4hIxuQ7xFeXsM0UiIWFbDK8VRI5BLa3WSvN+vXyIRl8j+EWybDzLM5CxYgHDrSTRnvq
         oHOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        fh=iYMKyHKBTNLAJXkPGi12tx3GaxqJyh06E+lT7zwzpm0=;
        b=iM3i4I5FZbqq3HIa9xh4bcQpCEBUF0ikU0WmHnGECgRQpIjOS8oL1wkdU2FV7PYaeV
         2n2JeTLBbgJrDjXFZOQMGC73Hqt45IefXCtrb49k3Mjp3JdmEvBB365EV3fwoU1uTPS2
         6OHUaWge+4WZQK/QIZ7Ha5sZ7ML8PAywBN4Hp3b7I/BkOOWxvEk1kjgrWpHkeZtXIzpW
         oKWBt1Svh/nJ/KhdbuxoEqfp7GNmvJwgAZGbx64Fl7aARgpaaQsEQ9S4NeQgFf+WmlNc
         yzfQ3HBS5svtBrQJMvFK4tMX384lDXGDf84qCbMrf4Z+pLUr6nUZwtdRa/JRI3FQhs7w
         a31Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593177; x=1798197977; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=FoNHeAiFNMhL0kak2ja/2kktffSZjE3+sbCOtMIicXas/5Kn8bCzasRMHMsV4vRowz
         Xdmr+awpB/jzspK/5hziSdfcxKUx6xTJ1EMEE7CgOmJrBcZuDpXTvzPT5xkS0YnYULyq
         uVXG6b8vD7M8VXud9eJy39XColZEZSmLfiECzinHYXUpS/ouLRrcAQt2vQjAje1uWXvn
         LVYsXeX1nYkF7c91uWvs8BDhDiaV4gUbxf+vXX5sNGej9cmPw2TdEflmh9hMO1UEeaBL
         zCytCCieQR4qjtn6vhaZqC4j5ExwrzI05F3mzVSzbhAtIKeDJsdsUaYTQkq+5uusmwzu
         OpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593177; x=1798197977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=Hm5+mGRS+lOgi4sAIBy9nrEuFZLHJHup7Bz/2fZ0Vtk9wZsWYeJnxW2pyUn21dUuPv
         68V7XQdfl/eZRaCm2cM8S4lSBHVTszKQtDBT3FJEKzxPQ7/ecAEx6aLJBF8RUHRNr9m2
         63yV1iOtnWFfQtLVovAG6tPdSgGRE7yn528x9fnCDyxbga8zQxRly5xHiuDhqChL4ZgJ
         Qi7y5lzjx+fpcJO4tmwONtReDhnPnLS52SXUw3Mac6XSplGcFatwml+HWs29avUs0/+/
         GKHbkjPeD2I7ckURJHGhkBipJcf1fH8+fIZCC4SwYh5NEdt5WBs1qLV3SDeTYOFGMYIO
         ipMQ==
X-Forwarded-Encrypted: i=1; AL+hErHPKtyfvOs+rR5gUBeZCHtIXtWAB5mpK0Mg8aBbEldXmkL4s5UPTzssMiCxVtMvRqZL02eZlSf0VxtwwK/1@vger.kernel.org
X-Gm-Message-State: AB4q+uECk8lIr7l7UzV3Zc84bGQnilgKNoVWbW8GGnvzCezRYH+iNAXy
	Sj4JGbuUr53SDQyVL/GuhnsKUPkS5X4J640qrnLKYcBp6ReR81Ihftq5FtPuw7lAV/IXNrtwLnq
	zi/Ju0bzI1W3LDWxorBM//iUG9ADR0RE=
X-Gm-Gg: AZFdTZefNCldULTXvRxKFMSlMxNvgLEEziP7y72HmWBVvhbx53NbzB/dxcFg41Tl5Ea
	fSQYIbA5HDjtBPTQ5+/xj92jHh7fT+fV9FzJRCSwhEjuQ795jDsMD3yy7CJRekKfg1xlnoEplL1
	bBWX37tZzRsRC7zQeNeA1/hvTJ8kUL/L0KrRQ19rAU8YPzci91v/lP1e5QSO/tKKv5kOyBSFvjX
	A0W+yPeQSZNBhX137tSPyMcQMoR9aHxrQyI0Y+R6W1tOfutv+Tmeows6PdK1dn0rdnHzXwHnxyH
	JKG62XeoHEZo4ExsGtWho3i9kJ5MKdiC+tLDuDIwxuitIsW0aiJxAeNyknC0pro60Xc98ru7DRZ
	chhuYWrL/ivmzcNsKmPSNXpSnkLp3s5sXEagCbFEgRdIN63IfmqrD78rf02Mi204S6Y/ycqNTut
	VriQOkHDfrufL6JCdVOF8aSJdptC7ShRaBUl1TySecXtUQBPh/yHF6mFGfHE1xBbfylrMTGXzV
X-Received: by 2002:a05:6808:2388:b0:53b:87e5:8c95 with SMTP id
 5614622812f47-583c05caf74mr1356640b6e.37.1797593177294; Fri, 18 Dec 2026
 03:26:17 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120103753.56194-1-dennylin0707@gmail.com>
In-Reply-To: <20261120103753.56194-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:26:06 -0800
X-Gm-Features: Aa3M54qnNCDzzyD9H8Yi_eurV05N-dCthFAWzw60Nh16sIi52o1JDev8j2d5iTs
Message-ID: <CAGEkeHcrskQrb9hcZdggMoWBTwz0sXnN+i8ScnAVtUN2qLDXfw@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 2:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
to next-20261217.

Could this be picked up?

Thanks,
Hungyu
