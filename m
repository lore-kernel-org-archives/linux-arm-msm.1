Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061540;
	b=hCM4rRSxVmcMEaWWofZPk5cbfpfrMMB3nIlCnHhTI7dfVJEsXF9PQoxtFypH7CKtIuNU
	 yc1S74lbV6Ccq4Ku5ja2dMBA3kGvPlgTSg2jTTcpFU0SzM/VQRXrCmM0QBwFQ9DYwdiTk
	 xNxBuyEM7Iemjj7+HgxCN8jbRURio36WNrm+W4e9bvkPszpscUis1fAHHGyXzBry1V8Vx
	 v4Qj297Fve7cnHpGYFqJMPmilw5ztCxm5LQyu+uzMW8GsfpVMo9FScLfMSFz0/OtQYY2M
	 jFjxaPyTbuTx88m09ccNL3pPdro3WCsMCgpaonB0DRU9H3r0aJZCABN50zXtrKeWh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
	b=4O8zF6SQSh3gqlmP+aoBcZ8KdcPraNo/r7lR0A5yToTg6zNoQfFuiAUZmxlBlzlv7bDa
	 Nj+Gg7F7BdYxl+CMeEGdP1COJq2YyJV34tOe00BcytjF0izMiC63cgYUq7MvZJKpHGovp
	 2UFIaSvOmU8xbgi9GRT+Q/cSyTv2QPoZIz8VYNCT12OGUjTgKjSisYqGL47PQbjtAn/09
	 0/Y2LAp0cLUB6P9h2oDl8PYyGo5Iw1arVBBKvPFW48lZwHmqnk948J3C8JzKMiI7Noyzz
	 nDf0Mb4iu8zeGiXf/okQZ8u4/qjNWjtG258kLLWTfcl/42dgq7vvBAO+aznLHZkkLIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swb3ooHs;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFCC606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 07:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swb3ooHs
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso2599494c88.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 23:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797061539; x=1797666339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
        b=Swb3ooHsC6JS2jCNnFW3MrsrZLDMSDmZbnVTfq5NwaNoQR35USbTZ4PSGxOhI40q7b
         G9PknPrUuXuTpg9ooU7IZ3PBl8HPWnSvk/xen/RwM0amQ/RnZnDb5IhQG1XJ07VEiq2G
         p3jkNGNc2Um9B32HfhXM5k75N3EVHpap+0IY8JAUOFWtEoONwpLNbCej/NZvq268bvcQ
         V0RaVLVpc/zoFYgRfgvqevaWylKNjIH6oV6uoNpLGGwLoOkkM9d1pmpZdG6BwTkEtNNF
         lZFNaN1KnC8OVJ3RA66bS6YPK0h0GKY64mg9xADxz0+JPaMcgkJrYtVxegpMZzjdLEQw
         7FWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797061539; x=1797666339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
        b=Yidn52hNkYVko6rQ2rgOhYXy8krBu9kaWqN9LNAqr91LveeYRQksOWEaxkCqxP0n4p
         Pxc3VmKUUtikxT4PVcVeX+b67KK28wsqJhIzyBAYJcyjdf0tN2fvb3exVGenAtxAjHVR
         sJJ4UvSxwzWIqZAwDCgQ3NhW2qux971fj6GZFwoNU43T5Z5jXFpYc3YqbKOvL1eT7Buz
         WDO8fLPIjzfDz8Kcyh7y02EUH+IKBTW5pJbrW4di7vYL++HbZ6m5x1YJij624JhWQEtE
         mFD5hSdnbyPgzW0CRvh/ZlIVauEtYkbqHDqwvSkHMPzEiamE5CANsucLD/N8qoynQvm0
         RvXQ==
X-Forwarded-Encrypted: i=1; AL+hErEZEBGjW7aIGZXcGi+S1JpAhIY2LerJvIeSj1JHSsC9xuUCJ/ildC7m73sQCQzQwkgI5TuPbjTOuaB+8RiT@vger.kernel.org
X-Gm-Message-State: APuU4Z++1xmD67fR6g7Y6RVmViowQ6hqVh0AxMibl6gBWWH3SkyJFNEH
	eH3/jPD+/SNKjs44WzlWVt+SZYxpe3hecIQU/+oJF2dglWpKJwGYyQaH
X-Gm-Gg: AZFdTZeIw1qoeT771go8R5gQvBKJTdq1c6rm0ENC+qyC1YRfcz8RHi3yhQHgQBu9tv4
	AW9mroANZ5Kh9kGyVRgIkb1jcfmXWM8t+c00SPRqWGVZJR7S08eT4DxSeNoTDL8s5NwnMF3J/RZ
	vnv3p0bXqgPsqzPXKSQ/RlylM/pl08drws86GW1PLx2vA9Hyj5ygq+p8ZEdHb97GC9lS57Eu0GB
	wMmxB5xUJqU1IJh4OOWNT3CvhoLDDuQuOiWMs9ZmalrBUE5hmFmWkuCcZPbSTLjdf+FF7kBPEUX
	S34zsK1r+Zo3hc/vsVxy49qcj7S/MQ2Yb/1E7HdkeHMlWHQ3W0fyXQbS2xmNL9AOvwPqbyjklfk
	cmOlcuucSXfvyv2pTJZDQs0HbqZXsFvV4NH9aHhAX5BCNUWN0NOTlac9g/353Lr9wKiIohyQ9zT
	ig70A17iTOJWuzmXSG1qJUYq/tW+QJuBtF1RyITQpsam/haTOAPW5wX6yjI3x6pt1DdkFhMKDuN
	lXwvS0nnukstDTvKzJidzzPPe71v7y52nXzDKhzangaUDJ/kCktpTfZr8o203yP0tGqd4KJPVa8
	JWwtTgQTi3oTZB2dp0zWSso5VVk5nx2NcJbdKLTsohFBdm6bbSXPlbrPewItp/OrDJZSnV/K1ei
	ORw/u/6Y=
X-Received: by 2002:a05:701a:cc90:20b0:1b5:342a:e4f0 with SMTP id a92af1059eb24-1b621b875bbmr800732c88.6.1797061539545;
        Fri, 11 Dec 2026 23:45:39 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm3579469c88.1.2026.12.11.23.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:45:38 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: sophon@radxa.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dmitry.baryshkov@oss.qualcomm.com,
	abelvesa@kernel.org,
	dragon@radxa.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map
Date: Sat, 12 Dec 2026 16:45:24 +0900
Message-ID: <20261212074524.3544285-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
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

> -		video_mem: video@88e00000 {
> -			reg = <0x0 0x88e00000 0x0 0x700000>;
...
> +		video_mem: video@8fe00000 {
> +			reg = <0x0 0x8fe00000 0x0 0x500000>;

This patch reduced video_mem from 7 MB to 5 MB.
The iris Gen2 firmware (vpu20_p1_gen2_s6.mbn) requires 7 MB; since this
is no longer available, the process fails with the error
"firmware download failed -22."

If the Gen2 file is present, the system does not fall back to the Gen1
version.

Removing the Gen2 file allowed iris to boot using the Gen1 firmware
(vpu20_p1.mbn, 5 MB).

I tested the above three points on a Radxa Dragon Q6A (QCS6490) with
Kodi on a 7.4-rc6 kernel with this patch series and the linux-firmware
20261124 version files.

The problem was investigated with the help of Claude (AI).
