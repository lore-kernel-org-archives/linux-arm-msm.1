Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069849;
	b=GL60iyoHJ72iMNVMDlRRMKCAKhuL5O4xcNUCebM4VMRphUMhOJzItDj9BcDYYtxn5BJQ
	 3u4PyeX1b2iHOc5rOn+CIkmYcJzM1bzDiR+m8Ry5SkfkZ245ubmdMfKy1oG9l24T9xlzN
	 D1HiAKoGcES1hWCFaMT1z8x8Qom794y4EMDQdYHpOwfhNlEjnAlq2CHcYxAtIRag6qIkk
	 i+ohekwITS6/bxKtzdOILhEiUcate5Q8TupSwc3BKbORFF3Q6OQ9L9NeBViWAWA/ftR94
	 P1tyhP6tx3KEPKNybugJVScq/MWDYtZG6sfBPndwbm7WVyRLWTqWQtldhuYfHtbadhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
	b=Mi7kF0Tv3UMilsMrD3SuQdLGmOG6HMwb+4dwTioYOfPSp/QgmWxXZSY34YPZTa79PhYs
	 RxL2Fg8u8Cw+1emK0QUu8epPqBuUeTd6hVCMXqV+4wsVsVRXrDM29pxgDceJ7nMx2NWwk
	 gs5vkfSl/hempH02v5xoFgoWlKd+jfOjszgDE9N3jUMhvVjCfQzkrugil3XiIhSuoMLdZ
	 8sibBuHkRKpjDkhttIH8lks/NJrNzwC+vK7BYAA8sX75pgcaMkei8ekPkf7Y2HE/KQ1K+
	 +zoEO9qPIfbP+M3F3CiLMoG4nw1qSrGLjzf0oHzJr2YwU/VjMCg76yfv18KxcomX3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEr+Nu6g;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF0D606A32E
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF0D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEr+Nu6g
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so807036b3a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069848; x=1797674648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
        b=NEr+Nu6g8DwcQzpuMo3MEJnEP98ORhPDZaRvfVaK66fuZbaGKtUH16A5HaeVzTB/OR
         2FqIuMDAG0ss2EFYjUvhtVFfB0+iGbSF1YoCs2HKVXACOwzdmaWvOzRbJ+pnsx08IGrA
         Sz0aJJIHiWnu/4Wxb4V38oyARXOH0YUkpnfLa3ED8zVEQEgoAUDv5fHt/GuQf8wvfbii
         jMkGtLvpoWDZpaGtI/cCzdXzLBNG7B3+sbmF0zS7Zjl8lIEyNWtJA60/O5qhI3snvW28
         b5ys87wufWvFZj4D7TzgSqJS3Q3vD4Hc4yiD47o71UTlF0oXwYMKq+0GWOzdDDJLp66M
         M7/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069848; x=1797674648;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
        b=vysu1nL44N18cKA/c2eL5y2js9IBNDMW/+ZmFvWTEv20JL8/AeL5HhINXJ7GXMKh+Z
         uceHQw8Kngvd6Zoe6yr7mNa65FQiqSrar+i7f3CRnbpk6AbV+AgdQUQuoYBgJCLXH/4P
         NxYp+dd8o3QHkjqTv9ljT7ODk94XYZf0pz5VaLEo+U2nDNDVeiGJzHUhT/LHYA7Nu8VT
         QAiEfODKBI1UrnYBIlzMSqEL1wtfulZy73j1PF/d6NGSy4B2GHiP9LYHybFQ8ezbtZnn
         9fV/IkIizhOuUYg1Gv55gi/OhZWkNz7drcjnCJ0X1N7ei9isw5rH4Wd1e4nQNeMRNOx9
         An3w==
X-Forwarded-Encrypted: i=1; AL+hErGo6YKOtDa+m3NSzg4SpVRgCOEC9pJQagseOB9klobMBA+p6D6TcR8eCWWcy4nOkpoJ1umDFFcNJfeWt3Qe@vger.kernel.org
X-Gm-Message-State: AB4q+uFOBweUReNL7ezKcgikrUpXZkSYfeRscwv0hZinY5oN4KK5JkTj
	uOaCuh59LZCPUzO3NGnzVluzITbHe/oi5ChxYoFYNwakWIl81LxwlAc=
X-Gm-Gg: AZFdTZexziu2GCCoGYw5GN74kXBEFY3jB3HakrU3mYBbovzthEtypdSH3ARSRCFLIE7
	Hvt4fFJC9RQZJJmPNwAMpgsgHZQKtzcbsxRsTQEaYV27JyO9tAkUrHJh4ZCTIfnSmEJjMCzaL4m
	KxVZWzjdwsltKbdb14xJbQT8PrdrSbA3RcdHIjJeEp6u6h1BKVWmPEKw8BsbTuW+x7nKE85wrX+
	hSA77HDuG23isjSZ+226MjoitGJygST1nhYpsLmC3cxXRwfPuB1Ugj5FycFfk+oCY5qJqFsVvHk
	yWXndhwqgoyyRDE1b3nAFVINQI1rxJX6uO9Y7XnNcEXsn933uZ0sQspxpdmp7WWLCqVeuK8OSQH
	OjrKIHdNJWhwcQl6OW+e27m8yRMYWONqGJHvtvW6Yz7RFadLffE3Wf1I945KC8mT1Ey+eCADXSk
	exhEo+NJ0B6RwPxnwxQOt70xjJIw72Z93LlvaCu5uLnA6bnf5k96aFDeoRm6p/+C0zlrZcPUjqo
	WVBz0Ir00w0XD05onhHvdjOsF/tshnGPxn7+EepU0RFXcs3nJfRWhe6MguV2UY7nhV4ZvqCWeO9
	jYdExutkRccAoZ+LYWLZIB2pHASA7X3mY9kq5vqRhkgpRoXjnSyFdtiYz2rd3/4=
X-Received: by 2002:a05:6a00:1d0f:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8e93e02af69mr1279032b3a.30.1797069848154;
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from [10.1.1.198] ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea06664e78sm357366b3a.5.2026.12.12.02.04.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:04:07 -0800 (PST)
Message-ID: <170f5197-775b-421c-99ec-a14a483c56de@gmail.com>
Date: Sat, 12 Dec 2026 02:04:06 -0800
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
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <regressions@leemhuis.info>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
 <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
Content-Language: en-US
From: Burke Cates <burke.cates@gmail.com>
In-Reply-To: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 06/12/2026 03:20, Dmitry Baryshkov wrote:
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Hi Dmitry,

Thanks for the review. I see it landed in msm-next. Any chance it could go into msm-fixes for 7.4 as well, since it fixes a regression from 7.4-rc1?

Thanks,
Burke
