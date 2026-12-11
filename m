Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001793;
	b=zxBzLGqT3NpD5H9ZDS7jwk6PHD6X/HmRF7X4cAgzKOHy9DHzaqzuWAeV0mGOYdvzcxhk
	 qrkKTyZ+LzTju5sAuMtuWRelnxgMF6hxjPGh9SeNskkfKdB4WoPCWpds1mQ+IY42BNgVa
	 XbXUB9mi3N6rp+4rOi9TU+U3f68Qiqxgb9K2cMY3cGa7AK4gjYjLHKvWNX+3CyYCpwg/r
	 YzR1viYaEhKnaIxrrl/gZ+ZUHxbbjyhDcFzHj9qxWNbyPZ4NDUPixsyt5g/4UElR/w0r0
	 OKLz7jGEvaaVY1ZUwJjHrVG0ohG7nPDCv68i8T1RSBQHZrX65tKFRzRnnHirQuvn2Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
	b=uixxmKeFw/i8sSbL6YufQmmrYPMggPuz6XhgVz+0FAKOvIblOIsd+fvp7O53d9SwMtQB
	 EYaYRq1/WJdmsJZi/XKgJ6aOwogFxuOyUhhpTCJENyo2vWkY9W+t+S27fBtJrtU6tUsMe
	 MrABeWyANYYHGLtZ5xaRmg1B9N0BFRyuh6IIYKbtAq3jD8k2A7gGHHUXvF4UaauMtExqb
	 yWUs85hcccMCHiWs+UPG4inHnbYcQBRc2HUE1wjRQxMTLiFWu+fESMUW/nOcf/lgo9o6B
	 NeI8NrcLE3uDTuw4+ok6x3e/ArK+nwhuSs4fbp2kgOZqcq0lwG2niCnwfkAlp8xtw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILAE8ER2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nuu/Op6E";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEAB606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILAE8ER2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuu/Op6E
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEve452837464
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:09:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hGzF8olgRg6
	8yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=; b=ILAE8ER2wXVmO92Yu/XzXEAcfjZ
	fRpsZ6hUNcYa4dPlUq1H/mFBlUioAshrdizPdvdBQe0GgRCy1k7aNDHEXlAfx57t
	fnzOB9IsBX0AmBdNjYpCrERM8SZURXexT3F8XNTICo/ORVaaahWKoOYgKoqjW8h7
	TBtJYxQs0kTtGwzcxVaZCgXQKBqANpM6BiaoyHuwqbT0WaBp2lEcDu2twDlV2YJ6
	g+nWtV0nu9hSsRjVV8IpJITRvFKQt3DWV6cAIvyszVgbqvzMFpt7JsF0gWHq5cSm
	lj38gg4LT105sK20ouG8khDSHkTKB+QSR37rDALQuG671cfPUL5P5k8Zmxw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ut1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:09:52 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so15798465ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001792; x=1797606592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
        b=Nuu/Op6EeznFTBHegj7WX6zajTqWcHnQka82iB8TMUqGlYQsTy2d5mLNokVj4vyBVo
         juKOP4fE1Uoqo5YdGeD58slzTsc2R0Dpru0g/v50tt2H+PDapiIAjAg2+4Iac84l+z1s
         NTXAiMvW9i8CYLNWLpa8pCr43x0Etm9wArKGI6lXSTnLoF6p7+0isj4HvAYMEA4Blop1
         BF45Wls32mUoshJptXdka1vsdBNUgw/HnsVMbdH+AjrOZyCDjVmzj/nfNmO45JScc7Al
         arPFf2bcYgQD92ts1JrKwwovbgh4mcT5sySaf8tHQ3hfOEk6l8gsPtvdwvbngi8eVA3b
         MJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001792; x=1797606592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
        b=MnjaC52LyvMwWgmLUbW0mAmZbBsiXB1kBOvANiNEy1g49RHuNhVj02pGag/4N84Wxy
         B54lkgpSLUg/KsUurahsq4CVhiB3vfmfLvONjVCTIJO58lCXvNWCIhKJPaFlflXGkKnJ
         nymWGlj1vgh6G3B5ii/5CegRSPKII9K9YTw+N9bVskjTdc75fK+VsbVofIciG9XoYjkR
         jt8AwZuAaK+JsncjwtEkaD5vIDp028FKKaChyumM0nEIyZnDqAL6t6J4ANdBmgsbQ2l5
         9XTwYW9D9BVXXN1oMw5MQCZoEAEldgCQi18iJkrEz1qOQGPzPpZ3PhiOg+EucuIqd6JT
         VfDg==
X-Gm-Message-State: AB4q+uG0RvovmjCEXR1jKlLO5rCuUYX2yV80IgRwoLHsjN//cDtXPGQo
	5p/eC/CbTZEuwJbtGf11x8QpmH4rl7teHUdQLWsHtcB1W7wMNQKMdJEa0PAeiB1fBLGBHSWdukl
	5aolbp+Inuz39yCs3egBsJgSb+WGVJ85kEhcMq8c9QFWgs0IxPtdAncif0JK1dRay8eAt
X-Gm-Gg: AZFdTZfiVgzSt8F3En8Z5FpJj/WYENbZbM+0TDFrIBa4Tkuz20DLY+PD+10h5D0JRf9
	u0lRTO1XJg439exUEDblYICHHoVA4ZHFAc5L7ZPq7ti/cvEHQoe6s9C5WFme/c/zrxd42ryCftE
	XHma4xStWY7qdPBYYOR+pAoF42/i0LhsBEhdibXVvJ0gKhJsvZqitS+UyhJeTcVYBdLEyVy8HSH
	SOOvV4bVcrSmgL9DxJh7MOJ21NHXu8zgiSg8dlhHW5lyXG5V4zI6hO0+57XMoAGkueINtnC6S9d
	Yz9W5VR02Aa0g2aSIPuiBsshImu4fO6ynMbUa4Xa7w/ZFJ9nPdYsmHOlGWeiPkioCvCNKeThdAF
	vh3ec/CPirgfdE/v1Ta1A/RAzGmZiiS/XaQhsb9Pg7THTZRINWs4GUXHkxSv5bHXNhiKbFfaxJk
	znDtBYdZ176VJrtbxBBDCZWnDDpYAIHHdnd7oECA+GHo+qwI3J+7/bxHg=
X-Received: by 2002:a17:90b:548c:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b8ba6d7c1emr2404672a91.16.1797001791848;
        Fri, 11 Dec 2026 07:09:51 -0800 (PST)
X-Received: by 2002:a17:90b:548c:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b8ba6d7c1emr2404648a91.16.1797001791356;
        Fri, 11 Dec 2026 07:09:51 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4146245a91.7.2026.12.11.07.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:09:50 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: interrupt-controller: Add Seca PDC compatible
Date: Fri, 11 Dec 2026 20:39:46 +0530
Message-ID: <20261211150946.1265940-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com>
References: <69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX4du+YaCbGOw1
 9pkY4lBQZN7tbs83YbERj8VZIhSp2O7m02V6fKRAYbAAN/hMQ/Cd7PYqU3H18+sjfLLbotg9AhB
 XFMIt7iEdTHaqP5ypihq1TxxxyT36F5ell8p3V83o/kAvSA5/rft7RW5zHTrdv/Y9TBVoSxeTO4
 UZnMVTI8uxwmJg2QmJ0jepeusu+xX8WNpu9NUemJoZEmRQ8M2YJJHvRNRoJwbGGCncbK/g2Mtjv
 AghzG9R9bXzwYtzLckdRBgy/MZlu6hSj62FAnF85WwywCOEdgNl72tcC7lDQTsovmrw8hl5VXQk
 wWQsee1mf0D5ykQhvJaPYz7FLNvNoQmIHg/yhvU1iFqNwYtPCXtzr/DMwrXHtsYIqzEZwqMuiaP
 SDje3vfp7hUtnrfZoedJDwZr/Qaifcur2RqA6CPACaBy4Qjm/orC28hKAtE1fGVd8DoQW7Dl5/L
 YgQ2aN1c9unm2CHsBUQ==
X-Proofpoint-GUID: NGWPAys_NFwl8Q6XE1F6tRdI02qe52ww
X-Proofpoint-ORIG-GUID: NGWPAys_NFwl8Q6XE1F6tRdI02qe52ww
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX/GTi/qzLEdrj
 DGdAWhdbotB8zlqwCQjmp8GL4cAg8wabTMARjGCkoyUR2Xxny8SNTZ2Dz1x77wT/XP8hh0TV15G
 w9wUFOMcdjVHjdivcqW0rmZghhI2yOI=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1240 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=K6GfXRoauoc9KShRHSgA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

Superseded by v2, please drop this one:
https://lore.kernel.org/r/c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com

Yadu
