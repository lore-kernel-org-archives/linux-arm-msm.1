Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679789;
	b=DsMKzzjaHswXUoT5IZ67hIxVE4/y9nqy7vuEwCoCPaffBF/qq2FLQWQPWqYkh+ndc+BQ
	 qaHT6/k+tlIx1LlFfIV+2t/LlThsKe360nTjDCvsplp6z1Yh2D6yVJKukZ0k0Oe8N4Lxa
	 qmj0lBYvmuvGfoYISUdSr5ZpTwMXzVOZ6oS2VbFqDEC0l06NPGeS+ymppnzonsm5hPwmK
	 CbDwxO8LSiLc6YKTKCxcnQ64l6IO9/ZcJ67Y81pSbEO+991elWmtc3OX+wNuLV1rlBg8s
	 Yuwy6/8PFXWsWAB0K5VI8cIuRYLojXLdx6+4SzzodTia/ALwpvt6gjIIkCMEyaeNh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
	b=0oqSRuHbV5BICrF8/fuwrQ5vNd/QeTvlc6v+L5qS+ttgmoS5TF59hp1grQTRqYIZDHpd
	 3kNr2kuwJliX6yph8SOTLYiUcAMAGi3xHUnQ+mZGjcJ2VCwe+9hbOqKQcGMay2fETUyoA
	 1yXKxtFBu+6BKMr6M4POztBgCYzCJ7a3hORYP/KV2SdkSCsNOsPco2OHC7dHEtHFovEm1
	 8XypImMOQKw3pAv/1UsZ+LiKRT3/hGzhHqqsWaK527OMsVdOyKDq/fmglCIxy0Zt7uVVs
	 VIu8k8ZZA3lJ37McZC0e966RspchauM9zIUt8+aRgxvEomzVjQRc2gWKbEOVxdrO+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KdzleV+Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A72606A337
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A72606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KdzleV+Z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uGBg428970
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=; b=d6K7xRwLlAzlfxrM
	G+pYuYDfyN3kCzIbBgQTDvsvRwlpv3OrKLni1NJv4PjcGbCzL9XQIf8g5OlyGTkC
	9FBG0VjVSyudkxTKCySTZDa0x5TYhxoSj0dTfGGaUiH7PRUfTlodtkG7xg02fU+D
	PSdt3/o4+tSysUQEUNsxIR8lKjOKvVdKitkjDPP/FzKWWJXd4Nrh1lnbOCqjqi+c
	hKe1B926bPGdavum4qLb+dtrXGJsWHXM+34aEoyYCcxWrYoovG74lQJGxCMbN2U4
	6T2vtDlf8fS5FjV14NSg/WCW8zyVQEtxqfIBj1ueoVwkL7jcCKjlFEGTlCWEXfhm
	I/QgHQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs015-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92479c6cd5eso574506d6.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679788; x=1798284588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=KdzleV+ZTzdbmEYZE9UW8QVDVBYcKjoLJpddAzJojDR+FUcZmsRUxQX22evYUxnkCp
         TaOHtffRr5wfMkvFxZd0A6pDK61gl2oongo8qHBwKpj/2wcCqQux8epUW6Lu2u893H7v
         i2XZzd7UbvydmZRmdrehmLFh7+DU3L4S4ecOXWYzIzcKODaaiiFP/a4FqLPZqvUw8Z+/
         BymbUE+kRphkwiF7OFea+H/BMft+JJ8w0fluHMQDHkoc8ycV6LyaCL7EpTwlWLY1xVrp
         BHwO/8aDRkOzni5U5dokpH5jeRd3KNTsFfLmsqrE8yxg690hITp1RKwX0Ma00/HE3fN4
         HckA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679788; x=1798284588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=whesMcOeR5ilYLU2X95sIIyT+0gu3TRbQ0f7geF8Wt4yBJfnFH/ouWTQyo7Z0QxfDd
         s6pbCBOUdiMuVg3zZow8JuAiG6RydMoqjCvJMTdlc2OKewAy4Q0uYV8GKrOxao9VrRYg
         OxtcspeNPbpirCqWRsdAgJNyDTbbNFEgtv9aSTcITa/sh1EFXMyvOaqH6EOWFEJbIiIZ
         mbkA9lX1SQ1exHkmFDjAC06ipnXBXF+OSIARhsPiV/n6wkkVPqt7WZwEn2FjUrZYeGPd
         3Tq9XU8DJRqduvLfbmG6jbFHcLHANnaciQ1u6wZU57MwC6Hle9lNCpg4gTwCoCdIBO/8
         MUEg==
X-Gm-Message-State: AB4q+uEho9OeViBYRsuRapxVvRQUf1SrFxo5ksqGjlXgpad5Bj9VGVyz
	A58haQctR4vEwujhZ8OF3K7qD3yixuYMHubSyslQxVS2MplVbjvzrC4dRFjqrZtCFJN80lkv1HH
	mCm+swKdUdgPEHZms4q05SfOctmM/v2ceorObTje7JHgHan14k4mMAy74BMITN0sW5S+C
X-Gm-Gg: AZFdTZcSxtrqnrm1/jjR3+MoWnkTJM0+TNeC788EeydFGP+rOmMFPI3Xg5Mn72J1ELW
	QtEOEqlIZDeKJcjrW8RxElmlSwekl5IW4kefy71oNmZRlG18x7DI+waCCQNHzJS3ieSg/iS7TVK
	frpNS9n3revfkjrIyBi60zMKb4T2H7GgBjWPvxp9eEU6kK/XlA334jcCEnAhj+ay9eblXI6L2/C
	xjqzWrBRMEsllYK+/HzGeobXf7YFP7R3/p1QgfzJ/QFGLGDFKHyANU6UydeEF4pczNKwgy8H0fV
	A6MbgONPYdpg68Mik1f/iCYZ3X/mj698qjwx5agBMc0w5Avph+fXrdfN/09MGq9lBZz6SWaeHuY
	OknvH4PCLW8Y8TBEFU7ecM8VSO2shPQAywPD9pHLxf3HuhlQbZx0Pn4pkuQ3hKsGxvQXiNi1dso
	scLEf4Vg==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096681cf.1.1797679787432;
        Sat, 19 Dec 2026 03:29:47 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096311cf.1.1797679786968;
        Sat, 19 Dec 2026 03:29:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm34411966b.17.2026.12.19.03.29.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:45 -0800 (PST)
Message-ID: <710a5f9c-caab-452a-96af-f7805d4b47fe@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:39 +0100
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
Subject: Re: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwsXF6EDYnn0G
 9XDnnkkp0EAzzILN/AwvVKwbiME4h5N9a+gWKGr8LzwrFxQD9eDF27n7p8PJsnocf0iDgxnjVOB
 IqRvZwvkzk0/FUexcDtY+UXj6fr7C44B51hSrArPXSg5myl+i7o+QDoC9dsLBkabtl0yPnQyQs3
 UcdxPUStGVxyTOxqDQcgIBVGYrTxhe+pX8ZV+nKx7Bco5bsWrRmCuKmp49OzVFdWl2HLgt72VRr
 oNrL1NoGLwXDF8MXFrovT7taNiEAY1GusBz7fhS/1tdiaraZBPr2N13jBqC/63u5nULxbvqS28I
 jxwlAmwpvL564Dz00qEW7wthnmCwUuWHtDq2K23kZMfmqsBXS6Sg3XncMJ7Nqd7Nf2iHcyrjjR+
 rxo1yZyewQWsumy5F7x7GYBvt5kDtaS6XZk4RlKaqfiqRC4C9t/WPd8Fag/2HS4uVd8BJDlzjVf
 8gWa92kolDbsvBQUEdA==
X-Proofpoint-GUID: gtkWq5EDbS7cMILB_cSzZaBrCNycbLOd
X-Proofpoint-ORIG-GUID: gtkWq5EDbS7cMILB_cSzZaBrCNycbLOd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX1lhyuFFLP5GD
 v+OnchkXazIuDr8SVfXaaB2miZDBW2uVyq8PpjhGt7kPGyYP3S6AuthshEzaShYepGX/9EW0Z+w
 0vujyFbhq/IYcRF5Kki4qMVPC3IawTM=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266aac cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The ACC settings are static configuration tables that are only ever
> passed to regmap_multi_reg_write(); make them const.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
