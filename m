Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990921;
	b=R3PdhUxArrHZJ/gl/xwU/emXE4i8N1wo4/mhQNLVf95yENxZXBMha7y4m9MU/8Q/2Ltf
	 0AguRqjdMOJrgQsw5K+i8HKBMaSeUeu9rmpcOG3AbfF/Wo6xaqyTejpEQc4DkKqCYLJFf
	 NmDqGWqkJ1QAbr/pTltvvsN2UtviBrbgN9+LjWXcq1HW33frk89qDW7JBwkW+19j+ZlL/
	 COeQ48W8/lzt3sqZYMVe2tQj6zAuOLZb5Io7dxy1U0Uv+V3l+1sMZG2lBZn7Mi8y6PHDA
	 jtPZnAHJdeh9Z2mnl4j3jx+HJotHSZbGJzMmXAtGUZu/pz68+sd7IBNAFORW/Y6xVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
	b=ec3fJH74s7odMFwBj8MTU+cUL7v1e+dp8ehazgKdtqUMyHwDlYubpZmJ4aYopEn5JEYp
	 WIwzMYlwj2h1iexiCuTwRXxlBMMOmh4S37F8Gjz8STD7q45thUeuecM/h9mJVmXSnbI5i
	 14NfghTVOm0tWvv5tQnGixKk+DhhCvFerne1ULuzxAglgY1v48CLL5/leAand2SV8WRDw
	 t0UuQEU4FLm24vRBE4yTSY2b+Oa39XJ5wHadPrdNqcdasvt3SDezUzBCGSWXsatQZSHeK
	 Kn8XErzBmGfXfrFz31junEsA99IHwbARVSUtjsoDl2vDuL44SdsjAmVaXjL2o7T8CHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D075606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D075606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so1854618a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797990915; x=1798595715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=E5Hav4iBHcjyiPL1W0DvkxwyaETsc2v5vUJPn3l/pzxHY/7/SWHk3q6Dvoe+u58uA6
         OI737ELqVrrr5S+vMBI9f/u2TyWFIx4TG2QvVIZvcyijXACHoEqRxFTip3XseKRMGYUV
         ELEM2BpGDb5g0+SNXgp2+gjvpqAlSNong9Ztp1GqYPhTgiSyaurOXh/BFx1/RELKC6Tu
         mHLMhDsllqtlpXLQt0FskLDS0jO15q/9+LUu4mq6nUbEsmckd7ipLU5bp8qeD9eTsnq/
         tPXFhY2Rg2djImkrVoDys8EAT0iyF1pJgmsgvmFLk2KJdxLUBSwGk0eJ1pWo00Zk7SdJ
         lrOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990915; x=1798595715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=ZrD2wXNpYoRu/R3nw/eT8aGDI5fy81HlsZdtUxG4TyCP3VhssLT+0BKLkD6i3V+dr9
         pUyA1qalguKC/j1gnTxM4J9vUc1JdqqiBqgNnhSuSuSkUFhaEpbpgVD0eYfiETk82ko3
         DYSSZs7KBqg9HRpx3Y1Scw2LsiIU1DBbMfaqCB7M/I1oXnSw4xSrhsJMHuSvXRiamhQp
         rY/mBWipMvr/OEnABr06Kam/pSV0V3OOUFvdfjhtJwysYbnDxZgsrgF929AOt6Z0C37n
         Di5RDMLQFWt4ronEEz5QarfG/RJBCb+DXtY9D5tUImNpuv+3OqcpYjsubgtm7o00Fj2Y
         QNHQ==
X-Forwarded-Encrypted: i=1; AL+hErEnUdrWNik5Lpu5I9nKjKyn/UxgpHGdLisbesWMx1iq+PB0fGHtRL+YUfIizm3m2jM3SMZvzCvpvr3My4l6@vger.kernel.org
X-Gm-Message-State: AB4q+uH59HC8szxsCDg6yvKtGeIRCXxpfVo6/9L28A70yF+bOqiytJVX
	UE2zDGmucXmBsx3HLRAAuT2HohdGMqaJkdOmiAeNuoRuAqhMaShtrpaUbjbMsa7NjhxsV53WRn+
	e2HxUP7GB
X-Gm-Gg: AZFdTZcZ8l7FV86xfFSLAjG0KOXF8QhpOA8sOCM60Jzi3TAI8DlpcBan5LCUuu1XqJK
	ckn5MTUdyzzATgd1eQ1amEw1qF/HeIzbYVgpd3fv17EY+bV19fwsClEUqySqqpn/1BE7Ob0H8no
	FQ8gEH61ggh8al+2dfep98eDo6ymu/4MVIP2faaTg4VKiUg7R7mDIgaBH4fI0wYLOs6DeMvABjv
	3dpntoBv9fD7YMyCBzvJjlkeUzioxHF1L1bN9I8KWl17IK6zQ1y3VUQkptAA3viwh14JZiANtyn
	rlymIyaDGvkvCuNpJ6T6speRFKwo3uv2RHRtflJQldUxPEp4hds4O/ZB7ePWtG641wo/bOzShrE
	MhXxzBuiq6ZQyxFEav2bz4EKiFZFxxsNrZHtEU3614lR5+v1E5u7sIRMwJ7X3qQWd1F23qjuqJD
	5OzFTTmKOwFxtVugeGVwH+Sp6WnIVs0cKZjbI8NU8OWpQJ/9EbjfPsTphEQ6vUNMmA8KPydM+uJ
	x4LD2g2ex1xcEOZDUEBiVTQB81sfic22Lwcbfp15kEktEZhwzG3oR9os1yK15hGzD1N3V/mBI+z
	+kQ9KZScCeZug5XotoAqN+9jgJ+u9HPdwnt00f9y5Cdfp+VeTNOdBM2R5JkQbi9FSlHH3QGu6VZ
	+PkM8pgBcfe3Xh98vwYwnUACNG79zPRxFy9WA48UZ04SJGqvHjE3WEvKytJswW1cNLBBV+XL6rp
	GTyXXvS6azy3N6mDymL+KlCVpbhYb71sHqH96tXle86hkR2PkZUa1yyGExmcjKe2NTHpRnuePOG
	jN2653ME6OJP91WATFbvUNl2MyFdG+mc1Q9MKpbeLInSDy29dFAKEr38SzV3HULiqIyd2Nqw8YA
	debzTcd3TP/WDwpxc75S62SwWXacFvLKoEWINapI+l/fEzWNkyXT8fc=
X-Received: by 2002:a05:6402:2422:b0:6c5:a534:9ed3 with SMTP id 4fb4d7f45d1cf-6d2ff301f01mr2544620a12.20.1797990914566;
        Tue, 22 Dec 2026 17:55:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm1712849a12.27.2026.12.22.17.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:55:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:55:11 +0100
Message-ID: <20261223015511.2732928-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223010715.2061076-1-julius@bairaktaris.de>
References: <20261223010715.2061076-1-julius@bairaktaris.de>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 23 Dec 2026 02:07:15 +0100, Julius Bairaktaris wrote:
> +  reg:
> +    maxItems: 2

Please skip this version. Sashiko is right that it rejects valid QCS404
nodes: the driver uses "rmb" and wcss_aon_reset only on IPQ8074. v4
describes registers and resets per SoC, requires interrupts instead of
interrupts-extended, rejects cx-supply on IPQ8074, corrects the TCSR
description, puts the clocks before the interrupts and adds an example.

Julius
