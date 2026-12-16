Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413200;
	b=0sF7M/jBW6cTeFHepHZh0IMpWaAlB69yY8mb6qZeP7Q+GB9Y0IHsFR+mDrABLwOQHR8E
	 kxES/7zCZbEjCf6Kc/woqLmN1cJfUQITwY08jeZEPfN0AVRGMOmzd1WoAYoipG5w2BT1T
	 fkqVGMTPry5ykGs8keOrW3/QFsruHAS9YPKAM4MLBpmy972nxLauaRb9aup6l4Sfs5wu0
	 is3IAZ3UfarZL5r0dJLoeV/q7M1Of1LsiiHVhq8ARNaApTd+I4iw1h4IYlzYqjyruwkqW
	 ufmfJvBaBy4lykfxdoreaKKabZ16zceuflJMjcg8hNZq5a9YWrBgZgDyG+zUexE8bFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
	b=yAZ+M1zP+uBcS4umIsW+/8PY/NAcDhy8erK4lWyLRx41As81oNGtKMsQ4FSMa9241WBJ
	 d/plqq5VlInTG7zvA29XnoRoYdtSA0a16YmYCg2WI05FX7LLE/6PKHN+p9nrR1N+KZn9s
	 3tHVNu5NChvEMQd968eNAFCQjIqgqpgh/4oID9j6lizM4+m2646pUsIseH+iAIlGz+yPW
	 F/pP24KBNO0+R88zjb+MAG9vFcNOII6zS6jgyCtz67BlCzC627OPOXNYHqt54C3KpSvBh
	 1bE7ZzlCd9EWzekF97O6GXIhdEFESqxJFPdXJSukFGsxhI67evMGML2+JZNvYmL5Hdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA1ZjLvG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDLBxbyF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B543606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B543606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA1ZjLvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDLBxbyF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Ztbk2965111
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:26:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=; b=MA1ZjLvG68CZAsdt
	yXVCWD2x40Gpdh3Nl6EAtc6hBPBA/kwsYyeKf+Fpn1wscX/XY6i0gdw+L/NeuYz6
	dDS9R8IF6ZVN4W8IF/mFlN/tKF+USxnEXbu08tUMzX1+TuAFoAIo6WqI6sBeEVn5
	HNUU3hL6sxDtD+pS59hDZTmNM2NFSpaQlH7glqsYAdiT7Dyod0ToKCuXYL6vcfyH
	apOgCOho5xtXQJMUxG9yV50/TgIM+5wui0oi2Ej7uYjM7X2BEyryf8kzP4J989Ui
	ocUoPsEd6AJA7xpZaVAInLxmsuwd3QZA7nqVft6Mb//LiqlN5/YkTAfFjrDNyao+
	hQB9Hg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8841-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:26:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso33082285a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413198; x=1798017998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
        b=IDLBxbyFo/UxvHZQetxNVcUt3Q9ulbqQu7xJkzbrdhqxsrA7wQG2GQLJa46937jKF3
         Ew3cB2x2Bv5xRZVnAZOyUoWgJtw/ufLluJnXKBYxCGQK/q4BjiWL+uFw0nrbKzkwzKVF
         +dKADKh0/JrZxVFnh9Fuw9IHzj2t9hFaXKXVXwpI+cdlnjqfLq9VeTFHiSOU1/7EEWkB
         irwDgt7XfVJSJsQHeUFwMHyGHULagmaSPQQt+Yv33+JZn0rgHsM4qKOHbfPm9M0dtff1
         c3zsfLzxGYXUsXpsK2AMTmuPUpNpwvWCWF3zz7PCaZFDnVhZf6t+211IAXHTDVz4LheM
         kWyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413198; x=1798017998;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
        b=JJeZlcX0T6SGr6/ou+5kW4ki/aZSoWrxAH61M4X/xS1Fck6+I2z1yUYi5Bmx/PmxR4
         WYVSe8FGk8HuXPev9Zh/EmQ2jtnVpW6ZvLGmuF89DCN1WB/Hyw+ucTscJeLMOIACufIj
         BBiOjfDYzzTyfQLD+KqglXFU1jwxItKuIch4Kteemz3Z3CGAwKELpsm7z4TSihKWElxy
         U79KpJBF1JltfKhLSM5dlHaEFOcNIVER8G6CNRONHMofKOoVCXgJHX0ZTa9G/CSRE7gk
         evCZ9saKLm2Ho+2mpjAg9z4p/dNo1YBhtOhxVORJJIx2dRGpLWz1XUkka4AdUdLwSVdu
         AmAw==
X-Gm-Message-State: AB4q+uG5m17r3X5wX7HrJsO5wsja7N/TisF35h4IH/QKN7xVezy3gcqW
	SZr+ibitRVB4fJWpJZ2x+l9d4QSX7TcQSpcgryBsqH203C6T5Yd8N7XDxEiNOJ8L9eRYKEMXOv9
	gZYYuDTLqQbXFT0RxojqzEhPTz+jW7v2BzQexjND3s2AXCzwMhYwIwhW1Wpu8asRBjCLg
X-Gm-Gg: AZFdTZc0wi3nhhl1i3/wWVNSAsBlqSSEPv3aDXqnyAzl5Z0fdmtYfHFmJG5CF+S9+gP
	rZ5ZfxVxV/2rzPBNWxSY6m3987Z+5fPHSMESa5pqMHThMJzAGiZfDechRvv5q1Mt57C3TJ+DQME
	gUxfMzViGlkVSD/IlHsMx3OMK2x9BPv1+TVUdxybVICzadE17WhI82csDs49gOkBGkD7fdwfmd0
	seCklhWF6as2urw7JSTHFFwBfPmvLBDxfN9xNyFFyY+KGczeX3Ltl4B4kZodEHjb7gvqnoFhch7
	uKQUfCBmDtu0sgbgohk7P484LBxBLeE12hmvzli8Hf1dyFc2s9YxHoZpIlx9U3Dibq9lGgJI7AW
	kkj71v18lP0TsG15t4Lj0f/MDT0bpIdRlks9qRHtLzOr7GqIF2Dd8v3liQI+uBoP2S/rMAym++D
	RypBkl+A==
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331983685a.3.1797413197811;
        Wed, 16 Dec 2026 01:26:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331979785a.3.1797413197243;
        Wed, 16 Dec 2026 01:26:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9986661cbsm422905a12.5.2026.12.16.01.26.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:26:35 -0800 (PST)
Message-ID: <d436de34-807f-4f21-af44-aba95e05b103@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:26:32 +0100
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
Subject: Re: [PATCH v3 11/18] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22594e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NmraHmMJ8yLpe5Xe7oQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: vu2roLzZMrJFWgHhdig7OFR7cF-t_u2P
X-Proofpoint-GUID: vu2roLzZMrJFWgHhdig7OFR7cF-t_u2P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXzY0jN3zieN3s
 aQLPMje+Dl6ODhzVkCItrhBDe0IUim5edm4UbP4UQTTCpQOfQ0QBuHNc7avJ3USeKwcCBBbfy9L
 G2jt0K06dgYyrxrWftTCtEUGpvNf/kI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX0Wrmpz2uodia
 ySLUVHDN5bYN8LerPKB30gu8ihmD7H9CX0OGEYb5kIvfRpPJZKwaxrIYrOa/nnDt+1YqZt+aev3
 HjDsPWOwIgAxX03Hw4RLFoyidIGCgevoPHmqg+0FoTWwrEpjhr0IdMpcVTMcCjNN0dLGi45R3u9
 TVRIKlu1Grp2Bcst+FmkhkfG+b7oxyVJT6M6SW3DoXtShoJI20BIiNvWpAy0UzJTe24/kuXxJ2q
 KiC1stHMH0538AEYwIj5GVe9y8FCJtbqU6g80jX2tFE2MFuTRpa9ww12N1MajaF94SN3JjmDcNe
 eLU/iqYL6fouDqhiYhM9+MxeMa8uSJOJszRMc5nWMnxUIW4Q/2bw6EPBlpbksrCWQ2j1hwDswei
 1U3JfQ/b6QFBuiveCWFCMCSYt2A7lmn/27qZCBRbB95sJB8eCfo9L42VSg605G4Tb/Nh+SNuitD
 WR/gSuKW41FP1rNoVtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The driver reads the transmit de-emphasis override from
> qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
> so a device tree following the binding is silently ignored and the
> default is used instead.
> 
> Parse the property under its documented name, falling back to the
> undocumented spelling, which existing IPQ8064 device trees use.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
