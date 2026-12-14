Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247112;
	b=aqN8EvbQmcFO7EbynQte1LRd2fH9sNnqYtzNs4jYdUZujH7hbTmquJo6IE5zp25SSnG5
	 3+TN+y4oGjyLEHMac3RJ/iM86iAc0LoQgMjvZM+85YLKndeG9YqndxApRAta2LI5nxBnB
	 UDW6OPtMoPxmnVVz8pnaSYy+pdAdodJYZ069/fwgckPeGPIbaXJxLoF/7IwImSf8pOmOb
	 Yp+0PhOgw9pXWlQKrUX5qQwhv/0wgPklPRDy/P5YHzgE0HriIZ4KPn2W/UGn6ov+19ipe
	 +4RJ7TGdc6vysGVNCWv6m/i6vRoVOZ/zmE9N6L4Jdhzi4JIxX7J7kcvO06gpsqTr3wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=;
	b=Or//XaicX7qzEyN5zOtWT5zQOiJimqxRqX8ut1FOXTtQuCWTyNLCCBKLq8Zs4+rvZ05l
	 Jtv/7KP6VohCsjAGXg2ckPU8Au3JRqJRbwfBwOmoYnZbE22xsLiRTiZZiWq3NvjmrdCFf
	 CjSx8kBUxCSJWBSP8JQpkDBY5W6EBOQyCKfT5eisAgv0+Q4UWcO64z/HGNov/JSALUd6R
	 g0jrT7zQOLTncGA3EOwrALYShuwdrjyaDTlOOft4ASNT502szQd7H/3i5QX4lKVWv5UZj
	 XrjT0E3FxSEYw6CXAj1W/ZTXtDzbgT/IXGAuPotICcKZ6+NmLRLZuW4tOBIWySyR3Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DYJVza9b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ai4/2kiA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50222606A6B6
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50222606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DYJVza9b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ai4/2kiA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPAp1995207
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=; b=DYJVza9bBAC2ls81
	ryYHJXveT1uXVEE1+ckaLHLmqzgPVt8INzAFTQenrYA26ZdEPU81aLIR/nlfg/yk
	EmjCXn1Qz7Mu46gyyNtvEb5ETtPn5a424Y+FWMBGr2UbJK3o2zA7MygG16/bCTiV
	piU0HvWG7AweEqcH4HHFylOZT95EMOSyxvVJsZYEkEZPYG+2onB1qjC6hix4Hisi
	AquKyiCx2CQN08pbdch4MV7U6KqnskBxAVLmJidcNNyfaqMuoYxP5fAbSkgfjFsg
	21Aq4kXiFw0LNl2XsXa5g8Gw5gQ2V9uw1wGVVe1GF6owCNu3E47Sb5BCsrZM+Lwx
	4RS5GA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:31 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso141378137.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247110; x=1797851910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=;
        b=Ai4/2kiAivaBKbJDJan+o8H4xaLuwo2XkiWjsYOyJCI6yHj0IJPrx6ZDjF7b/5HViw
         Qu6hREWEe8Pc4R7+daVbYCzvELEpArC6dd8S4h1J9gvZAKOrC5GMt0geIAvXrowsWbak
         PeqPpX+8Ubhjs6UM6qcSZASDbTuZmXJTHJeVD7X/H+9xJlEkyBF+Jt87XlxRGewivxdZ
         BGuhaRWwem0hFzL+SnnAjQrjm4Ami+bubFnjaGhwTKbwfsOEjHl0vP1p34aNOic11FiK
         5a/lPjGz3ai1BEsGDEO3Jd35yzpW7ay7sZoKlDgjB5xnUtePWcdQ26avo5/jxd7NPucR
         muKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247110; x=1797851910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=;
        b=OjDt5jpuqQJvsunsWHFxBdUYGayoVjX8ca+8gLVzzKEbcSO7JBCr+MDTSN8CL1jTCn
         AKfhsxDf8K/S1WJFML937kGYs/Q2GBmZpwSKYg63j9V79cY0cNcxNyphVQBmxWqfr6nQ
         zsFiih+/wilKl0OJwWjE3go452uqXOvkfVGFHuMMfNoN8wpJVlpahbVis5SM+inJ8+Yo
         iYP7uN7N4BbuteZGJQD82V45LDzujnSo/D/IAZZJSMz9TZMgRReUXJyO5OOo7L22l/W4
         R2b8HaWb2gP2lAjoSBZhVni3l3ndYI2+ZTrx5BTFIsB6MaW31F690iFkdOcd0jx3OrXa
         UsEw==
X-Gm-Message-State: AB4q+uE+KF5pkYHefvIPu88YWFovRzHUyvo75N7gZMBuCVShecQtivTk
	xgi2TjD9FAnjN0kqqr2kTnXZKodN7g4D8a1fj9OS8McPJqNs0pcVXPHR5N4l1qHBdhvargoIxCF
	WBbbkqJdPGAr3OOMKZyINyzcVHgTn+wlPr5yZH0NkYStNW3iwklYWAjHbk/Jygels+vFY79PUBr
	gL
X-Gm-Gg: AZFdTZfVbBco4E9gugupIk3KDQ57JWxwSzlEAg4tDIW0WRWcuCiWQnBsLr1NaXixs/d
	rtfJk8x+WxBksJtP+2NmCud5X6csC0uAjYDdtqtkQHKiLFEL6B7g1wlv+Nw96AZODvinUxHxuDb
	P4EitGhlyqdZ+59u9eb8UyleaNuP+WMoCgaGU+E999i+r6boTL6BqTYVUfee0it4IFZcdXscplg
	iy2fsKwwVj4iY/fq74BWFpYkGlCL+scW2MIWc8qOs1j0i+EOJKQhu+82anghxJqvKOqW+DjMCbV
	s8bzjLYWPz7uaPSR6OG40FEASmOxYbhpTCQC5Qk+qya7HR2CoUqBK2ZyotQIlYJDEc/TUSYJQka
	YCrMm1gAbS0Xtrdk17srpb6E+EXWv6+YjAB57H1+bSL+v9yUnvrp4eRBF2GJ8Dqrw9RL+2ZZ3iy
	20pz6hcxLH
X-Received: by 2002:a05:6102:4425:b0:7c1:6de4:9f67 with SMTP id ada2fe7eead31-7db88ba2a49mr3340421137.2.1797247110291;
        Mon, 14 Dec 2026 03:18:30 -0800 (PST)
X-Received: by 2002:a05:6102:4425:b0:7c1:6de4:9f67 with SMTP id ada2fe7eead31-7db88ba2a49mr3340402137.2.1797247109538;
        Mon, 14 Dec 2026 03:18:29 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Drop David as Qualcomm SPMI PMIC Arbiter co-maintainer
Date: Mon, 14 Dec 2026 13:18:15 +0200
Message-ID: <179724681408.601956.10851729352328019556.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123-spmi-pmic-arb-drop-david-v1-1-c6be14d9d22d@oss.qualcomm.com>
References: <20261123-spmi-pmic-arb-drop-david-v1-1-c6be14d9d22d@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: N4h-faUu-uWROQUnmr06fpdCmE61dUbA
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd087 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=juxCc-39pJr291nJaMwA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: N4h-faUu-uWROQUnmr06fpdCmE61dUbA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5Mrup8cHRpa4
 GhgDD1nWGjnBLOgDdqCEwIkW6RMpEPpOvDHhmS82Y07Ab6VihFcdqr0T0s7/e5xL76UZPrRKXLk
 qupCkxuu40kMYmmijsTQ4SEX4NDFMPGLKQq0GJblPbZTvFfLpj3lmJ0b8EPEraKpSyCuVR9FXfN
 R02pt4pzDvXG+6YYtqvGuf1c2Nmb4ud+u8UbZwVyYmgHlmyiwxtih4xNTV1Mb/e+0iy95m5+09C
 nWRE8ETmz//UfmgLMP5xwUAAj862GkulSpZVsiiPQjF6/ZxZoQUH5mdJPfvTLuPMmJYXciV4Gzo
 +fprRpAoVxUKreWhBjDiX3KAciC+3U+3hbBW5DMU/D5EzJQU8oHAJ9gWWSd/M3N930B/jVHSkVf
 FowI16FyZWN22dNCVT1n3lvlJS0LrMcxqLcFnKvpYOCyUWq0Uha5KQDM4mDzglmTYT3EZSMHyHV
 741vRQzittxdAZemZ0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX2zeP34LjbhV4
 /oyh4X0F2AQDzBeQM9vzU0JmzZsvRwbCeh3KmXBvq8nJ3TgK4TCYDOmWPnBelaN/p/zUc7k8K0c
 CLqGr9i9ltRky+u96ng/pZIdxw7ElHM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Mon, 23 Nov 2026 10:37:56 +0200, Abel Vesa wrote:
> David has expressed his intention of stepping down as co-maintainer of
> the Qualcomm SPMI PMIC Arbiter driver.
> 
> Remove his email from the entry.
> 
> 

Applied, thanks!

[1/1] MAINTAINERS: Drop David as Qualcomm SPMI PMIC Arbiter co-maintainer
      commit: 69c6cbdf7b4ec4fe86c369daf2c6a317cb152f1a

Best regards,
-- 

Abel

