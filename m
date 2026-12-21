Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844392;
	b=CVKUALuMMJg7ymSLb8Ymq5k9oX3VgBZQL4mMXGjSXoFw92z2Ie4GFEtOaO5f6OdInj5w
	 hlzyn4BqZu24Ram4q0sZfiD/VNS2pne33A4tWAb341FvUPlJ555+MzMjYWPN+09re7beE
	 4nRzacq2nfT3AlXkTqze8HnLa/O70n8yYQTDmU9BPO+YnaZm03Kt8PZY8drUCPExJsaDg
	 Rx2fQEMXuko17HzYb9acaLbahwqjLT4kMmo968ehOXQPGy5LqHu3UTq0G0RQhcJkKph6P
	 D9xEnS0I8ybPXjClLn8rhOk/iw2jInBw+mC2debnJTXaRRcK83VYR5pNDFdQVHT5Ylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
	b=CxNaIwTtT4fqAaL0nvibbwzBNq+8T6NEyxVIzShU1ZkmzCt0YfRGP8ujyfIU8LfjN/6e
	 mti0b6IVpDBrFR9UZfhYEaJlgvJXvoBcGbNITGBTqJCFFnB/DPV2WbRiIALJcH++Bygu8
	 66h/m3ZnrRMW5KxtaX5NCvinpc5PYCuSrT+mQ3Z510Oz/QWZ90bQbJ76TZfOJa+hvQ9Mz
	 /hSNv43a6CXMUJgR6csvNYWipWT7tXZqFVc/Ic2dNTSAYIDYpWWNOkmE2hkcVgIcneaR1
	 hKXyajn5dNsbhp5zMBJJ6jh6P87L8SZ8z1MZybMyI7Pc1v+TAzE5sjmUSZuh0oLhksA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQScDxex;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58C2606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58C2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQScDxex
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pSQd2743176
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=; b=jO3FyhDKeaBYMwnm
	4PeeSAz0oQVbHnW+hk1ZlfdYoBUZN4/z6OrAcZHFrJkJ6MvMVe+bS2XHwgpjdd0f
	pyr9fwXYWQuOMx77gdBDK+vQEe0T3+lrxQQXZSzfBRUB740hPLW58ch1kk1OTOAw
	ra6CPFQPRw+r/2CL5KnvJeDBq+R6bCKkihmlR7wd43ohfO5PFjHSOmX3Zt+sMqQS
	PjWr1WeM7dm8LDPyGUClHGP5LdU+S3kwsdRXefz6FA2RlszLRnHMQ8y9PiAb2XTV
	b8VwF4nCd3RiBlok5rYO/p81bCnsg4bEdvbaaO2WZb7gvDIaehQJGssr2Si+mBvD
	UeCAQw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188hxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:13:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-945e8a244bfso33217885a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844390; x=1798449190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=IQScDxexjiFTK/TnPiV/Rhx2CTRWLXsf9TMH/yZWB9h0MVqHLzrNLDK8Ky8NcrGUvu
         Zx3AD4ZZob0k9LVorY8caSKv68wjOWik2zG2+cuCgkjKC3+ErdEfpC62X/+RB1fEyPe7
         H52Z4HAo33gj0WlC16Frs5WzF/C5/51Gfz/MeT67AJVeZwPqKiIuZE5Mf/TDD5eiFQDA
         effKja0gvYrgCAUjJN82gVIC8k90ORL/H+wbYkL8P5aVo6vJ1hfwRGJgSNz+es1nyWBz
         lFMjsc0LMtsvb3YtDWvvCu7e0Tnh2Gbg1gOO9MEnKlTE/Afp/VBRES3APTb8ue6Z/FOU
         XVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844390; x=1798449190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=IrNzp1xpyMTnJKTxpyPDjvTpuRcz5C60EewQKwU/6v0qIfPGEvz1y+MYP4WvsKE2Or
         g2ElhEHn+J8Ahvwsh25UIrvlu43bcxZEgt/WdQX83Uz8C4AvMiUlOXV5bq7g1SXujg9p
         qiwfmBqOJujNIOa1jStKvuPb+DBGhkAXreZhQgvhWi9bevXMAHvREYgNmPWYg6ZapEqB
         JUmzjRYS4r8KsPKcnJhOOnp9DLvNQsYVauhC9dTSK+3hel8ejdQdG6Ynwv5qQ75aX4co
         ArH6CFMgpr7Ax05kwCoKrcnLI0rAORn7HrYqw6SCkBqtAbK7V2NjKZQU7Ob9pvb5Xh4P
         OzWA==
X-Gm-Message-State: AB4q+uGwr/ZFWB1YD2dWJrG0w35X/YNyZnN9yqIgAIeNam9WLqiwQnIy
	J1GrNnrdzKT/jRUHOaVtVHkj4tkL2Ako3CNeg0UWlcI3ygCiNwajagMPuloP0rfE+OYmsi7ihSB
	eZlwFo7ImLf517PkaBir90/vHFZOiDgSMeagX/uEI6lMAIviaGuoOPck7UWvBAN+QOGru
X-Gm-Gg: AZFdTZcissTwAxxwgEbCZN/p38oEJGi4K8RmCfBchiTpWMZLICv0RqQJOFX0XyhNYIl
	tS0KGDldkgKpCZU+IZgn2Y1atuDH3ZrArzYpMzZvMQjPt+DW0v5u2sxKLh0krBgne2B+SQ7Pltc
	yWGlW4kJpcL6NhsF4L928AxwaNhmCuHI8U2dc4e2SfdX6FbZ1G7z4rduAtncZXgFJe7aLokykm/
	AnXm+Z6DxoNK3Nc25HLgrOKUY/Vl1xv+RPm4WWTrOTDHDhUcZ0I6A0tKobzy8dbYCBqL0q5dfsm
	V3CKqvnqi7O5zuOAr2gD41OF/K8z073VU4PWnyoUwLPo2lOzyymgX4ibNKD2Rf3ApmeTL3A1s7v
	YO66FmLuB1tOAZuksc/dByh9qQnxZY9Gg87TAIyRby1ubUNMHbi74Ybvjb4Kx+Fjyono5WlHHks
	YJxYZW2w==
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086925485a.1.1797844390059;
        Mon, 21 Dec 2026 01:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086921585a.1.1797844389429;
        Mon, 21 Dec 2026 01:13:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm1734540a12.14.2026.12.21.01.13.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:13:07 -0800 (PST)
Message-ID: <f344d550-03cf-4494-8f2c-d574d5b2d570@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:13:01 +0100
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
Subject: Re: [PATCH v16 56/70] arm64: dts: qcom: sdm660: don't merge the
 SDM630 GPU OPPs into the SDM660 table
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
 <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NwPpg8EQkVtTUj6h2eVTJoeWyeUDt_63
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX58ZXyqqWZO3v
 RBEYSwPDvNCSpL0oVd4l3AsNklq2lJA5TXaInFhJI8UH6VfRO+2wfZtUpTbaSgWM7Oxx9d9bfld
 ZNZD4CT76UVKcg+8d0awHhCNNMAOFVk=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28eda6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=fdpKfRzaL-APqVu1oT0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: NwPpg8EQkVtTUj6h2eVTJoeWyeUDt_63
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXxW/6uaw9L/J1
 8t51UqwRXmJ+zgiFqtqZPsbMVVatRSTofcyp4CF8vDoFQvED4RzDp9nd5qBF3+tfBHFtKD3DbXC
 vh3DNHHmPcMlDWyfEMrkXozrUt7n29uYnsi2K3HHWA831IfogC2qWxwP/0e3INSofAYgb3PRL9c
 g3BtLJk/cUnmESGFh67S/RFYsdXCHODy+6j5ds3ehEXcRDjXWut5irXZQBcPCAQtW7Ya7Bdd0RQ
 1iK5JzUcNLmBHS7CmzPJhdv6Yw5lPWRfHDwCdZBnxXD1S3TwLZXsCp358V6maLrOgwWgvgdm494
 aDM0Yw3llHMRNTxQjayUpG6LtVCmsE5Yi+32rxakkXz8TdgiOMYcBcJoBCw0wFXT1IMthDDyWtX
 Or6r1MLRt4o8CUltFmpzpyzyUNxeUjsWCmmNcPd36PA30th7MWb/erlJUXA/FmKGrEHD3W+P+mn
 AJWLlqZ+BNV1zkJYkGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table is added under the same node name as the SDM630
> one it is meant to replace, so the overlay merges both: the SDM660 GPU
> ends up with the SDM630-only OPPs as well.
> 
> Delete the SDM630 table first.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
