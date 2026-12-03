Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303789;
	b=1eG6y3KskQmqRKGwCsZNeapJg8tgtu2eZeZn5PuAStUp0l59l2X57ystp3/romr8dST3
	 CQbDzWaNkRLTe9w9Tx2rPsUeoRpIs73FBvzQu70rm/+edbViSidjGMu1xJkfwxu8xQFhq
	 FswMvvV/I+ZqvPrjGxkulP5Q2z7Yokb8xFlGfuy7t3Dvorx7DDQTdmdCjvZ7kdhzl8H3r
	 DkQ0xIqNaMsTGdm3gtL4eRK9WjXnY4PF6P8g17LQxE2GVgCkJCrOzHdi56cfTOZRrOE8F
	 xp4jDO4LKX43NUVDRnFp2pG6kKXKnpvWmHEpt820gsKsNwsT3a1XcZ+RO8D37i0OgIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
	b=bpDgVQq71VIpbJWCt7+wY1BLoEQRqjDfKksoTIqEQfR1CoaeCTZnYKkg/rgxK5jMusB9
	 iDTukIxouejBDdFh1c9o2gfJbp87/dwKaZAd6aLstr/8+COhujlQrcIF6m4JDoA7Lqgbd
	 ddFPJGoM4lqE6t+n8JQAEN4K7agjCZWdAWQR1cl2X+pzvmMYo+9dZSRj6xKbAJ38HhnS5
	 +jcFXmzn7ntdSiub5YtxR/m0ptWLfb9Yyf8nX19tyuoPIjdCA8BRICzmYVDy1cm37hyK+
	 +Bv8qeQY+jUCQYf6cR4Y2rZetBiPIUJtOQGAdA2l/y1vISJ7WMoWlyq/0mHBNQqueuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79586606A334
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79586606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGSZl3485499
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=; b=Bz9anAfgS+acOpyQ
	dJ+33PwteaXXNEL7koH2RskLP0bZEMzD1xW6X5n32+KVctuYM2iYcWx80Qw2dwVP
	VB3PDZ3hHQyhqUZfz0k8xHdgjSjGbWGneRiW9uYd1moE1H/bNZt4LUV9qSsFWKya
	0zCWt69jJpnPolCHwCq/ubUAb0c+j1y8kXLil9YCHMfViM7Cm+ojEX+CJXL7OJNU
	gbigI99AeXJzHnsHwiN7G+PPqYzjWh9p6foJgeh/PBV33+eYIBnq4+tI8d6MDby7
	HSOcQX49C+zduaEnPuR3c4cgxgdjH5SQodCzcKPFnGBwOTyO4i+GLacLGfqtn5AD
	Z+fR5w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41m70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:16:28 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so630877137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303783; x=1796908583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=ZPc3V5PUQxb/EMzt6WtW5JVK4EwyQfluStBfRJi9cDKP7Hu6DJyA1Zkw4uQpJX6TWO
         +Rwb5g/h1EKaEXJqLpOYuXgiNdTZ9a+UAh5tTpbxN0T1HIK9Aw02lnzUEon/p5AqXhpB
         D8+ISdXHwy2H8oJ+tT7yezS1qgZbNsGN//oBVpPhxS9wV57CexIJyQA0MO8dmkEBHqBK
         2gl9GsvJKwqEoyATRLge5J/veVJohLIhuptSnP3K7iqx/RsDOQkoEwYDV3K88wxfY3XR
         +EOBO8ebT6e4WtHSM62KEEueBI9VBktL6y1on6hEdiQUZhBlVmiUNUMelevLXCbQA9YK
         Ug+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303783; x=1796908583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=10U0d27PLUPHttgHNQsg1KQUUO6y4Z7PYULgu54Jjv/3mzALy0I7YAGLdPENAzTXdi
         9HGSrq6Pz17hJDfADPN9L4eCDGKBuDIxi783oOCBHk3a8Bh+Kjjqv+o0gSZUecAdn19q
         pLPPRK2lAx54kKr+BZonu9gQoFfGT1GMYWDBLefAScFr2nSjCgy9Dxvhx9G8oaXQQuJo
         XJ12IHvkwZy1Ej9Tmfb5RKGbsDscN2VexF5vGeQIxVWo5vvMNANQaZS2gu83klpRIvNj
         zZ5mgBVgvRWBNaOAPUx/wPJ8uTE1oNSMQ4uycWXbIxhxSv3v9B6KsRjE2N2Kf67xWwp+
         iXag==
X-Forwarded-Encrypted: i=1; AL+hErH6I/CgY5kAglfqThcIruTa2MPDX4PY0hjnlXuKy1sdHpLG9uTpIkiJKyfDdaM9U4pFG+1rRmND2ZZyHPcd@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y1NaSEdyKirifxNPfMnXP3DLQCPRqW0dEkc1U2yP8K4hUZn5G
	4KGHRFva9mdcA4TCegLwyFQPDK+Esf7MmJHi+abM8brZ9c/YlaBulvhdCcv31DsFRCGrOMdRa2Y
	MrzXV8MCGe019PdcRG4W/jFC88AtZKIdjEEpnCMxHbDIxqlVwGHXnU8KCajaPyXB7uVZF
X-Gm-Gg: AZFdTZdEUzSBMC5iTuejzBjOC3OobpWCDEzalkrWB2Zo14A0+vj6EQ+1PRz5lrR1vP3
	h5IkOVe9PWTd0+n5FmvINNVsNYjewCby8ypYkjWESvgVHO/V7KvFYhGvItyi6Sml1FQ+kEBWMvE
	tyTsiZN2veHHAKFo5/+IcaKPGyUSlPDH+vZNiXfWX0qW6JemmA8A+nKMe4PoZYJY9qxpjLnP1AF
	wBJixl3ps7u7vn9OfwAWygEpcqI8J8gne2e7Tn4KLQB98j25zAa7d+8R1ZCYzjfx64s4fLKQiMc
	ZQtmHzNNlF523NpJJ0n6vx/bqSjmKtqLfeRS+sKHQO3pGbU9KAO+PzssV8rgmH1rKrR0AyjBti/
	nnOc7HtNtuOVm6cg46qPAfbHDRuNqG3+1T4fzfWlHSkaysAIzr1YRGBD9Tq1c8bJbCRr0HA==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252219e0c.4.1796303783244;
        Thu, 03 Dec 2026 05:16:23 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252149e0c.4.1796303782750;
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1313477566b.66.2026.12.03.05.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <96f0a4eb-8f58-4f85-a526-2057dacda8d1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:18 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sdm845-google: Require modem
 socinfo
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116bac cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=5gv8d9sLQrmAMvluubcA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX8qOVOiMVVwq6
 lOCqvPpZFuTkzg6XHd4OCuv94IM2BMOayUBwjHs8RRWAUqIkKBwR/GeV1qxdy42weOuN3pvU25/
 eOqwdXgfWXz9Qm8NVNQhJdWAobGQc23jpZ02Lif9D3SwzXQ+Nk1UGA45zHSHPoA1JuJVjzNxv0y
 hiixH0/OtTgstmXd8kXvWFm7hsrUn26HUStakUgxnea2RjyAdxEV3wwut70KRv80YmypPcm1zPu
 hSykKkYEI9uwAHyWI+CbwCC3XImtNUrgMsCXObIJf4TuenOwXtZmto6iwXBi/3hr699fvENPYY1
 A4ZINe6d+u+nm3kBMsqCMCqfiC5rQjtnCpcArbdG0asLt7/N/N7Xh1DWSN5qvKAPKcOybdkP+6g
 iA20BmET8Y4YKtKtfus1MGKNa/HRDOe03tMqgC5VIIYi2Ttw784V2fIN0NQautd+jcL9jB/wSkg
 pzUUm3lePj9Ut8ydVrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXyIq+BveK9o8K
 v+ByOpDk+jl0Of5hOmhBUauZGj33Tp6gIjylp4U8+iQMavE3bMiS+L0w77t6O0HRvfh/lH4e8B5
 D5ejHsorh1cGPlYNXPHdow3uk9vrWRo=
X-Proofpoint-GUID: y6a-mrWY9H8UFjIZU6nhsc_Ll1coD0h7
X-Proofpoint-ORIG-GUID: y6a-mrWY9H8UFjIZU6nhsc_Ll1coD0h7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on the Google Pixel 3 and Pixel 3 XL reads the SoC
> platform information from the first vendor-reserved SMEM item before
> booting. Add the google,require-socinfo property to the MSS remoteproc
> node so the MSS driver publishes it.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
